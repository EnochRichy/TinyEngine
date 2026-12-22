/*******************************************************************************
  VWW power measurement - ATSAME54P20A (SAM E54 Xplained Pro)

  File Name:
    main.c

  Summary:
    Visual Wake Word (TinyEngine vww0, 64x64x3 int8) duty-cycled inference
    for MCU power measurement.

  Description:
    Simulates a camera-driven person-presence pipeline without any camera
    hardware:

      RTC CMP0 (every 500 ms = 2 FPS)  -->  wake from STANDBY
        -> copy next dummy image from flash into the model input buffer
           (stands in for "camera delivered a frame")
        -> run TinyEngine inference
        -> print result on UART (SERCOM2, 115200 8N1, EDBG virtual COM port)
        -> wait for UART TX to drain, go back to STANDBY

    The RTC runs from the 1.024 kHz ULP oscillator in MATCHCLR mode, so the
    wake-up period is a fixed 500 ms independent of how long the active
    phase takes.

    Dummy images: test_images.h (3 person + 3 no-person, already in model
    int8 HWC format). One image per wake-up, cycling.

  Build-time options (define in project settings or edit below):
    VWW_FRAME_PERIOD_MS  wake-up period, default 500 (2 FPS)
    VWW_UART_LOG         1 = print every inference result (default)
                         0 = silent, only the start-up banner is printed
                             (removes UART time from the active window)
    VWW_GPIO_MARKER      1 = drive LED0 (PC18) ON while active, so a scope /
                             power analyzer can trigger on it. NOTE: the LED
                             current adds to the measured current.
                         0 = LED kept off (default)
 *******************************************************************************/

#include <stddef.h>
#include <stdbool.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include "definitions.h"

#include "TinyEngine/include/genNN.h"
#include "test_images.h"

/* ---------------------------------------------------------------------------
 * Configuration
 * ------------------------------------------------------------------------- */
#ifndef VWW_FRAME_PERIOD_MS
#define VWW_FRAME_PERIOD_MS     500U
#endif

#ifndef VWW_UART_LOG
#define VWW_UART_LOG            1
#endif

#ifndef VWW_GPIO_MARKER
#define VWW_GPIO_MARKER         0
#endif

#define CPU_FREQ_HZ             120000000UL     /* DPLL0 -> GCLK0, CPUDIV 1 */

/* Model input geometry (vww0). Must match codegen (getInput() region). */
#define MODEL_IN_H              64
#define MODEL_IN_W              64
#define MODEL_IN_C              3
#define MODEL_IN_BYTES          (MODEL_IN_H * MODEL_IN_W * MODEL_IN_C)

#if VWW_GPIO_MARKER
#define MARKER_ACTIVE()         LED_Clear()    /* LED0 is active-low */
#define MARKER_IDLE()           LED_Set()
#else
#define MARKER_ACTIVE()         do { } while (0)
#define MARKER_IDLE()           do { } while (0)
#endif

/* ---------------------------------------------------------------------------
 * DWT cycle counter (stops while the core is asleep, so it only measures
 * active time)
 * ------------------------------------------------------------------------- */
static inline void dwt_enable(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0U;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

static inline uint32_t dwt_cycles(void)
{
    return DWT->CYCCNT;
}

static inline uint32_t cycles_to_us(uint32_t cycles)
{
    return (uint32_t)(((uint64_t)cycles * 1000000ULL) / CPU_FREQ_HZ);
}

/* ---------------------------------------------------------------------------
 * Flash access acceleration. Code AND the ~400 KB of model weights live in
 * flash (5 wait states at 120 MHz), so this dominates inference time and
 * therefore energy per frame.
 *
 *  - NVMCTRL line caches: the MCC config of pm_wakeup_rtc disables them
 *    (CACHEDIS0/1); re-enable.
 *  - CMCC instruction + data cache (4 KB). On the Cortex-M4 the CMCC sits on
 *    the code bus only (flash/QSPI), SRAM is not cached, so there is no
 *    coherency issue for the model's RAM buffers.
 *
 * VWW_CMCC_DCACHE = 0 restores the SAME54 project's setting (I-cache only).
 * ------------------------------------------------------------------------- */
#ifndef VWW_CMCC_DCACHE
#define VWW_CMCC_DCACHE         1
#endif

static void cache_enable(void)
{
    NVMCTRL_REGS->NVMCTRL_CTRLA &= (uint16_t)~(NVMCTRL_CTRLA_CACHEDIS0_Msk |
                                              NVMCTRL_CTRLA_CACHEDIS1_Msk);

    CMCC_REGS->CMCC_CTRL &= ~(CMCC_CTRL_CEN_Msk);
    while ((CMCC_REGS->CMCC_SR & CMCC_SR_CSTS_Msk) == CMCC_SR_CSTS_Msk)
    {
    }
    CMCC_REGS->CMCC_MAINT0 = CMCC_MAINT0_INVALL_Msk;
#if VWW_CMCC_DCACHE
    CMCC_REGS->CMCC_CFG    = CMCC_CFG_CSIZESW(2U);
#else
    CMCC_REGS->CMCC_CFG    = CMCC_CFG_CSIZESW(2U) | CMCC_CFG_DCDIS_Msk;
#endif
    CMCC_REGS->CMCC_CTRL   = CMCC_CTRL_CEN_Msk;
}

/* ---------------------------------------------------------------------------
 * RTC: periodic "frame ready" wake-up source (stands in for the camera's
 * frame/VSYNC interrupt).
 * ------------------------------------------------------------------------- */
static volatile bool s_frame_trigger = false;

static void rtc_frame_callback(RTC_TIMER32_INT_MASK intCause, uintptr_t context)
{
    (void)context;
    if ((intCause & RTC_TIMER32_INT_MASK_CMP0) != 0U)
    {
        s_frame_trigger = true;
    }
}

static void rtc_frame_timer_start(uint32_t period_ms)
{
    uint32_t freq  = RTC_Timer32FrequencyGet();             /* 1024 Hz */
    uint32_t ticks = (uint32_t)(((uint64_t)period_ms * freq + 500U) / 1000U);
    if (ticks < 2U)
    {
        ticks = 2U;
    }

    RTC_Timer32Stop();

    /* MATCHCLR: counter clears on COMP0 match -> fixed period of
     * (COMP0 + 1) ticks regardless of active time. CTRLA is enable-protected,
     * so it is written while the RTC is stopped. */
    RTC_REGS->MODE0.RTC_CTRLA |= RTC_MODE0_CTRLA_MATCHCLR_Msk;

    RTC_Timer32Compare0Set(ticks - 1U);
    RTC_Timer32CounterSet(0U);
    RTC_Timer32CallbackRegister(rtc_frame_callback, 0U);
    RTC_Timer32InterruptEnable(RTC_TIMER32_INT_MASK_CMP0);
    RTC_Timer32Start();
}

/* ---------------------------------------------------------------------------
 * UART helpers
 * ------------------------------------------------------------------------- */
static void uart_flush(void)
{
    /* Ensure the last byte has fully left the shift register before the
     * SERCOM clock (GCLK1 <- DPLL0) is stopped by STANDBY. */
    while (!SERCOM2_USART_TransmitComplete())
    {
    }
}

/* ---------------------------------------------------------------------------
 * Inference on one dummy frame
 * ------------------------------------------------------------------------- */
typedef struct
{
    int      idx;
    int8_t   logit_noperson;
    int8_t   logit_person;
    bool     person;
    bool     pass;
    uint32_t inference_us;
} vww_result_t;

static void vww_run_frame(int idx, vww_result_t *res)
{
    const test_image_t *img = &test_images[idx];

    /* "Camera frame arrives": place the frame in the model input buffer. */
    signed char *in = getInput();
    memcpy(in, img->data, (size_t)MODEL_IN_BYTES);

    uint32_t c0 = dwt_cycles();
    invoke(NULL);
    uint32_t c1 = dwt_cycles();

    const signed char *out = getOutput();
    res->idx            = idx;
    res->logit_noperson = (int8_t)out[0];
    res->logit_person   = (int8_t)out[1];
    res->person         = (res->logit_person > res->logit_noperson);
    res->pass           = ((res->person ? 0 : 1) == img->expected_label);
    res->inference_us   = cycles_to_us(c1 - c0);
}

/* ---------------------------------------------------------------------------
 * Main
 * ------------------------------------------------------------------------- */
int main(void)
{
    SYS_Initialize(NULL);

    /* Same low-power regulator choice as the PM wake-up example. */
    SUPC_SelectVoltageRegulator(SUPC_VREGSEL_BUCK);

    cache_enable();
    dwt_enable();

    /* Keep LED0 off (active-low -> drive high). */
    LED_Set();

    printf("\r\n\r\n----------------------------------------------------\r\n");
    printf(" VWW power measurement on SAM E54 (TinyEngine vww0, %dx%dx%d)\r\n",
           MODEL_IN_W, MODEL_IN_H, MODEL_IN_C);
    printf(" CPU %lu MHz, RTC wake-up every %u ms (%u.%u FPS), STANDBY between frames\r\n",
           (unsigned long)(CPU_FREQ_HZ / 1000000UL),
           (unsigned)VWW_FRAME_PERIOD_MS,
           (unsigned)(1000U / VWW_FRAME_PERIOD_MS),
           (unsigned)((10000U / VWW_FRAME_PERIOD_MS) % 10U));
    printf(" %d dummy images, UART log %s, GPIO marker %s\r\n",
           test_images_count,
           VWW_UART_LOG ? "on" : "off",
           VWW_GPIO_MARKER ? "on (LED0)" : "off");
    printf("----------------------------------------------------\r\n");
    uart_flush();

    /* SysTick is not used: it would only add wake-ups in IDLE and it does
     * not run in STANDBY anyway. */
    SYSTICK_TimerStop();

    rtc_frame_timer_start(VWW_FRAME_PERIOD_MS);

    uint32_t frame_count   = 0U;
    uint32_t pass_count    = 0U;
    uint32_t prev_active_us = 0U;
    int      img_idx       = 0;

    while (true)
    {
        /* ---- Sleep until the next "camera frame" (RTC CMP0) ---- */
        MARKER_IDLE();
        /* Check-then-sleep with interrupts masked so an RTC event landing
         * between the check and WFI cannot be lost (WFI still wakes on a
         * pending interrupt while PRIMASK is set; the ISR runs right after
         * __enable_irq()). */
        __disable_irq();
        while (!s_frame_trigger)
        {
            PM_StandbyModeEnter();
            __enable_irq();
            __disable_irq();
        }
        s_frame_trigger = false;
        __enable_irq();

        /* ---- Active window ---- */
        uint32_t a0 = dwt_cycles();
        MARKER_ACTIVE();

        vww_result_t res;
        vww_run_frame(img_idx, &res);

        frame_count++;
        if (res.pass)
        {
            pass_count++;
        }

#if VWW_UART_LOG
        /* active_us is the previous frame's full wake window (inference +
         * UART print + flush), measured with the DWT cycle counter. */
        printf("#%lu img[%-12s] logits=[np=%4d, p=%4d] -> %-9s %s  inf=%lu us  act(prev)=%lu us  pass=%lu/%lu\r\n",
               (unsigned long)frame_count,
               test_images[res.idx].name,
               (int)res.logit_noperson, (int)res.logit_person,
               res.person ? "PERSON" : "no-person",
               res.pass ? "PASS" : "FAIL",
               (unsigned long)res.inference_us,
               (unsigned long)prev_active_us,
               (unsigned long)pass_count, (unsigned long)frame_count);
        uart_flush();
#endif

        img_idx = (img_idx + 1) % test_images_count;

        prev_active_us = cycles_to_us(dwt_cycles() - a0);
    }

    /* Execution should not come here during normal operation */
    return (EXIT_FAILURE);
}

/*******************************************************************************
 End of File
*/
