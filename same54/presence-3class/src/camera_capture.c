/*
 * camera_capture.c — DMA + EIC/EVSYS state machine for OV7670 parallel capture
 *
 *   - PCLK drives an EVSYS channel; each edge triggers one DMA byte transfer
 *     from PORT->IN into the frame buffer.
 *   - VSYNC arms the DMA for line 0. The HREF *falling* edge (end of line N)
 *     arms it for line N+1, so the channel is ready long before the first
 *     pixel. Arming on the HREF rising edge instead races the pixel stream:
 *     a varying number of leading bytes is lost, and one byte more or less
 *     swaps the RGB565 bytes of the whole line (rainbow stripes).
 *     This relies on the sensor gating PCLK during HBLANK (COM10 = 0x20).
 *   - Every line must deliver the same, full number of bytes; a frame with a
 *     short line is dropped and the next one is captured instead.
 *   - A finished frame is held (no DMA) until the consumer releases it.
 *     Capture only ever (re)starts on VSYNC, never in the middle of a frame.
 *
 * on_hsync() and on_vsync() must run at the same interrupt priority: they
 * share the line state and must not preempt each other.
 *
 * All peripheral access is behind camera_hal.h; this file is portable
 * across MCUs with EIC + EVSYS + DMAC.
 */

#include "camera_capture.h"
#include "camera_config.h"
#include "camera_hal.h"
#include "ov7670.h"
#include <stdio.h>
#include <string.h>

typedef enum {
    CAP_PAUSED = 0,     /* DMA off until unpause()                      */
    CAP_WAIT_VSYNC,     /* start with line 0 at the next VSYNC          */
    CAP_ACTIVE,         /* lines are being written to the buffer        */
    CAP_HOLD            /* complete frame in the buffer, not yet released */
} cap_state_t;

static uint8_t             *s_frame_buf     = 0;
static volatile cap_state_t s_state         = CAP_PAUSED;
/* Two flags on purpose: s_frame_done is raised in ISR context and consumed by
 * service(); s_frame_visible is raised by service() only after cache
 * maintenance and byte pairing, so the consumer never sees a half-done buffer. */
static volatile bool        s_frame_done    = false;
static volatile bool        s_frame_visible = false;

/* Owned by the HSYNC/VSYNC ISRs. */
static volatile uint32_t    s_line_index    = 0;
static volatile uint32_t    s_short_lines   = 0;    /* in the current frame */
static volatile uint32_t    s_tail_missing  = 0;    /* 0 or 1, see CAM_LINE_USED_BYTES */
static volatile uint32_t    s_reject_streak = 0;

/* Statistics for the [CAM] log line. */
static volatile uint32_t s_dbg_hsync_count   = 0;
static volatile uint32_t s_dbg_vsync_count   = 0;
static volatile uint32_t s_dbg_done_count    = 0;
static volatile uint32_t s_dbg_reject_count  = 0;
static volatile uint32_t s_dbg_forced_count  = 0;   /* delivered although bad */
static volatile uint32_t s_dbg_short_total   = 0;
static volatile uint32_t s_dbg_last_missing  = 0;   /* bytes, last short line */
static volatile uint32_t s_dbg_frame_lines   = 0;   /* lines in last frame    */
static uint32_t          s_dbg_svc_calls     = 0;

#define CAM_LINE_BYTES  ((uint32_t)(CAM_FRAME_WIDTH * CAM_BYTES_PER_PIXEL))

/* The PCLK edge of a line's last byte may never come, depending on the PCLK
 * phase. That is accepted if it is the same for all lines of the frame, and
 * the last byte is never used: pair_pixel_bytes() repeats a pixel if needed. */
#define CAM_LINE_USED_BYTES     (CAM_LINE_BYTES - 1U)

/* Which raw bytes of a line form pixel x: high = raw[2x + hi],
 * low = raw[2x + hi + lo]. The relation is constant within a frame but was
 * seen to differ between runs of the same sensor setup, so it is measured. */
typedef struct { int8_t hi; int8_t lo; } pairing_t;
static const pairing_t PAIRINGS[] = {
    { 1, -1 }, { 1, 1 }, { 0, 1 }, { 0, -1 },
    { 1, -3 }, { 1, 3 }, { 0, 3 }, { 0, -3 },
};
#define NUM_PAIRINGS  (sizeof PAIRINGS / sizeof PAIRINGS[0])
static uint32_t s_pairing          = 0;
static uint32_t s_dbg_pair_changes = 0;

static void arm_line(uint32_t line)
{
    cam_hal_dma_arm_line(s_frame_buf + (line * CAM_LINE_BYTES), CAM_LINE_BYTES);
}

/* ISR context: all lines are in, or VSYNC ended the frame early. */
static void finish_frame(void)
{
    bool good = (s_short_lines == 0U) &&
                (s_line_index >= CAM_END_OF_FRAME_LINE_THRESHOLD);

    cam_hal_dma_stop();
    s_dbg_frame_lines = s_line_index;

    /* Never go blind: if every frame is bad, still deliver one now and then
     * so the fault stays visible on the host and in the log. */
    if (!good && (++s_reject_streak <= CAM_MAX_CONSECUTIVE_REJECTS)) {
        s_dbg_reject_count++;
        s_state = CAP_WAIT_VSYNC;
        return;
    }
    if (!good)
        s_dbg_forced_count++;

    s_reject_streak = 0;
    s_dbg_done_count++;
    s_state      = CAP_HOLD;
    s_frame_done = true;
}

/* HREF falling edge: line s_line_index has ended. */
static void on_hsync(void)
{
    s_dbg_hsync_count++;
    if (s_state != CAP_ACTIVE)
        return;

    uint32_t missing = cam_hal_dma_line_missing();
    if (s_line_index == 0U)
        s_tail_missing = missing;
    if (missing > 1U || missing != s_tail_missing) {
        s_short_lines++;
        s_dbg_short_total++;
        s_dbg_last_missing = missing;
    }

    s_line_index++;
    if (s_line_index < CAM_FRAME_HEIGHT)
        arm_line(s_line_index);
    else
        finish_frame();
}

static void on_vsync(void)
{
    s_dbg_vsync_count++;

    /* Normally the last HREF already finished the frame. */
    if (s_state == CAP_ACTIVE)
        finish_frame();

    if (s_state == CAP_WAIT_VSYNC) {
        s_line_index  = 0;
        s_short_lines = 0;
        arm_line(0);
        s_state = CAP_ACTIVE;
    }
}

void camera_capture_init(uint8_t *frame_buf)
{
    s_frame_buf = frame_buf;
    s_state     = CAP_PAUSED;

    cam_hal_dma_init();
    cam_hal_eic_register_hsync_cb(on_hsync);
    cam_hal_eic_register_vsync_cb(on_vsync);

    /* MCLK must be running before I2C — the sensor's state machine is
     * clocked by MCLK. */
    cam_hal_mclk_start();
    ov7670_init_rgb565_qqvga();

    camera_capture_resume();
}

void camera_capture_start(void)
{
    camera_capture_unpause();
}

void camera_capture_stop(void)
{
    camera_capture_pause();
}

void camera_capture_pause(void)
{
    /* State first: once it is written, no ISR arms the DMA again. */
    s_state = CAP_PAUSED;
    cam_hal_dma_stop();
}

void camera_capture_unpause(void)
{
    /* May run in the USB ISR, so it only requests a start; on_vsync() does
     * the DMA work. An unreleased frame must not be overwritten. */
    if (s_frame_visible) {
        s_state = CAP_HOLD;
    } else {
        s_frame_done = false;
        s_state      = CAP_WAIT_VSYNC;
    }
}

void camera_capture_resume(void)
{
    camera_capture_pause();
    s_frame_visible = false;
    camera_capture_unpause();
}

bool camera_capture_frame_ready(void)
{
    return s_frame_visible;
}

const uint8_t *camera_capture_get_frame(void)
{
    return s_frame_buf;
}

void camera_capture_release_frame(void)
{
    s_frame_visible = false;
    if (s_state == CAP_HOLD)
        s_state = CAP_WAIT_VSYNC;
}

/* Green takes 3 bits from each byte, so a wrong pairing makes it jump from
 * pixel to pixel. Sum of those jumps over a sample of lines. */
static uint32_t pairing_cost(const uint8_t *buf, pairing_t p)
{
    uint32_t cost = 0;
    for (uint32_t y = 4U; y < CAM_FRAME_HEIGHT; y += 8U) {
        const uint8_t *hi = buf + (y * CAM_LINE_BYTES) + p.hi;
        const uint8_t *lo = hi + p.lo;
        int prev = -1;
        for (uint32_t i = 8U; i < CAM_LINE_BYTES - 8U; i += 2U) {
            int g = ((hi[i] & 0x07) << 3) | (lo[i] >> 5);
            if (prev >= 0)
                cost += (uint32_t)((g > prev) ? (g - prev) : (prev - g));
            prev = g;
        }
    }
    return cost;
}

/* Change the pairing only on clear evidence: flat or saturated scenes look the
 * same with every pairing and must keep the current one. */
static void update_pairing(const uint8_t *buf)
{
    uint32_t current   = pairing_cost(buf, PAIRINGS[s_pairing]);
    uint32_t best_cost = current;
    uint32_t best      = s_pairing;

    for (uint32_t i = 0; i < NUM_PAIRINGS; i++) {
        uint32_t c = (i == s_pairing) ? current : pairing_cost(buf, PAIRINGS[i]);
        if (c < best_cost) {
            best_cost = c;
            best      = i;
        }
    }
    if (best != s_pairing && current > best_cost + (best_cost / 3U) + 200U) {
        s_pairing = best;
        s_dbg_pair_changes++;
    }
}

/* Turn the raw byte stream into little-endian RGB565, in place. */
static void pair_pixel_bytes(uint8_t *buf)
{
    static uint8_t raw[CAM_LINE_BYTES];
    const int hi = PAIRINGS[s_pairing].hi;
    const int lo = hi + PAIRINGS[s_pairing].lo;

    /* Pixels whose two bytes were both captured; the rest repeat a neighbour. */
    int first = 0;
    int last  = (int)CAM_FRAME_WIDTH - 1;
    while ((2 * first) + lo < 0)
        first++;
    while ((2 * last) + ((hi > lo) ? hi : lo) >= (int)CAM_LINE_USED_BYTES)
        last--;

    for (uint32_t y = 0; y < CAM_FRAME_HEIGHT; y++) {
        uint8_t *row = buf + (y * CAM_LINE_BYTES);
        memcpy(raw, row, sizeof raw);
        for (int x = 0; x < (int)CAM_FRAME_WIDTH; x++) {
            int sx = (x < first) ? first : ((x > last) ? last : x);
            row[2 * x]        = raw[(2 * sx) + lo];
            row[(2 * x) + 1]  = raw[(2 * sx) + hi];
        }
    }
}

void camera_capture_service(void)
{
    if ((s_dbg_svc_calls++ & 0xFFFFFU) == 0U)
    {
        printf("[CAM] hsync=%lu vsync=%lu good=%lu rejected=%lu forced=%lu "
               "lines=%lu short=%lu missing=%lu tail=%lu state=%d pair=%d/%d changes=%lu\r\n",
               (unsigned long)s_dbg_hsync_count, (unsigned long)s_dbg_vsync_count,
               (unsigned long)(s_dbg_done_count - s_dbg_forced_count),
               (unsigned long)s_dbg_reject_count, (unsigned long)s_dbg_forced_count,
               (unsigned long)s_dbg_frame_lines, (unsigned long)s_dbg_short_total,
               (unsigned long)s_dbg_last_missing, (unsigned long)s_tail_missing, (int)s_state,
               (int)PAIRINGS[s_pairing].hi, (int)PAIRINGS[s_pairing].lo,
               (unsigned long)s_dbg_pair_changes);
    }

    if (s_frame_done && !s_frame_visible) {
        s_frame_done = false;
        cam_hal_dcache_sync_after_capture(s_frame_buf, CAM_FRAME_BYTES);
        update_pairing(s_frame_buf);
        pair_pixel_bytes(s_frame_buf);
        s_frame_visible = true;
    }
}
