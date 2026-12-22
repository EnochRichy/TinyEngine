/*******************************************************************************
  TinyEngine MCUNet-VWW0, 3-class presence (SAME54 + OV7670)

  64x64x3 int8 input, NUM_CLASSES (3) int8 logits:
    out[0] = background, out[1] = person, out[2] = dog

  Per frame:
    1. camera_capture delivers a 160x120 RGB565 frame.
    2. rgb565_to_modelinput_vww() bilinear-squashes it to 64x64 HWC int8
       (int8 = uint8 - 128) directly into TinyEngine's input buffer.
    3. invoke(NULL) runs the generated graph (timed with DWT CYCCNT).
    4. Per-class EMA of the logits + hysteresis -> debounced class.
*******************************************************************************/

#include "app_ml.h"

#include <stddef.h>
#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "app.h"
#include "camera_capture.h"
#include "camera_config.h"
#include "img_preprocess.h"

extern "C" {
    #include "TinyEngine/include/genNN.h"
}

#if ML_USE_TEST_IMAGES
    #include "test_vectors.h"
#endif

#define CPU_FREQ_HZ  120000000UL

/* ---- Decision smoothing: per-class EMA on the logits + hysteresis ----
 * Each class's logit is low-pass filtered (Q8.8, alpha = 1/2^ML_EMA_ALPHA_SHIFT).
 * The debounced class only switches to class c when c's smoothed logit leads
 * the current class by ML_SWITCH_TO_LOGIT[c] (real-logit units). The defaults
 * match the tuning of the 2-class firmware (enter person +4, leave -8 int8
 * units at its output scale 0.098 = 0.4 / 0.8 logits). Dog uses the stricter
 * 0.8: background->dog false alarms are the current model's weak point.
 *  - laggy switching        -> lower the threshold or ML_EMA_ALPHA_SHIFT
 *  - flicker / false alarms -> raise the threshold or ML_EMA_ALPHA_SHIFT   */
#define ML_EMA_ALPHA_SHIFT  2
static const float ML_SWITCH_TO_LOGIT[NUM_CLASSES] = {
    0.8f,   /* -> background */
    0.4f,   /* -> person     */
    0.8f,   /* -> dog        */
};

static int32_t s_switch_q8[NUM_CLASSES];             /* Q8.8 int8 units, set at init */

static volatile uint8_t  s_class = ML_CLASS_BACKGROUND;  /* debounced */
static volatile uint8_t  s_raw_class = ML_CLASS_BACKGROUND;
static volatile int8_t   s_logits[NUM_CLASSES];
static volatile int16_t  s_logit_margin = 0;
static volatile int16_t  s_margin_ema = 0;
static volatile uint32_t s_inference_us = 0;
static volatile uint8_t  s_inference_count = 0;
static int32_t           s_ema_q8[NUM_CLASSES];
static bool              s_ema_valid = false;
static bool s_initialized = false;
static bool s_frame_processed = false;
#if ML_USE_TEST_IMAGES
static bool s_image_test_done = false;
#endif

static inline void dwt_enable(void)
{
    volatile uint32_t *demcr  = (volatile uint32_t *)0xE000EDFC;
    volatile uint32_t *cyccnt = (volatile uint32_t *)0xE0001004;
    volatile uint32_t *ctrl   = (volatile uint32_t *)0xE0001000;
    *demcr  |= (1u << 24);
    *cyccnt  = 0;
    *ctrl   |= 1u;
}

static inline uint32_t dwt_get_cyccnt(void)
{
    return *(volatile uint32_t *)0xE0001004;
}

static uint32_t timed_invoke_us(void)
{
    uint32_t c0 = dwt_get_cyccnt();
    invoke(NULL);
    uint32_t c1 = dwt_get_cyccnt();
    return (uint32_t)(((uint64_t)(c1 - c0) * 1000000ULL) / CPU_FREQ_HZ);
}

static uint8_t argmax_i8(const signed char *v, int n)
{
    uint8_t best = 0;
    for (int i = 1; i < n; ++i) {
        if (v[i] > v[best]) best = (uint8_t)i;
    }
    return best;
}

static int16_t top_margin_i8(const signed char *v, int n)
{
    uint8_t b = argmax_i8(v, n);
    int second = -1000;
    for (int i = 0; i < n; ++i) {
        if (i != b && v[i] > second) second = v[i];
    }
    return (int16_t)((int)v[b] - second);
}

static void update_decision(const signed char *out)
{
    if (!s_ema_valid) {
        for (int c = 0; c < NUM_CLASSES; ++c) s_ema_q8[c] = (int32_t)out[c] * 256;
        s_ema_valid = true;
    } else {
        for (int c = 0; c < NUM_CLASSES; ++c) {
            int32_t raw_q8 = (int32_t)out[c] * 256;
            s_ema_q8[c] += (raw_q8 - s_ema_q8[c]) >> ML_EMA_ALPHA_SHIFT;
        }
    }

    uint8_t cur = s_class;
    int other = -1;
    for (int c = 0; c < NUM_CLASSES; ++c) {
        if (c != cur && (other < 0 || s_ema_q8[c] > s_ema_q8[other])) other = c;
    }
    int32_t lead_q8 = s_ema_q8[other] - s_ema_q8[cur];
    if (lead_q8 >= s_switch_q8[other]) {
        cur = (uint8_t)other;
        lead_q8 = -lead_q8;
    }
    s_class = cur;
    s_margin_ema = (int16_t)((-lead_q8) / 256);
}

static void run_classification(const uint8_t *frame)
{
    signed char* in = getInput();
    rgb565_to_modelinput_vww(frame, in, CAM_FRAME_WIDTH, CAM_FRAME_HEIGHT);

    s_inference_us = timed_invoke_us();

    const signed char* out = getOutput();
    for (int c = 0; c < NUM_CLASSES; ++c) s_logits[c] = out[c];
    s_raw_class    = argmax_i8(out, NUM_CLASSES);
    s_logit_margin = top_margin_i8(out, NUM_CLASSES);
    update_decision(out);

    printf("Class: %-10s raw=%-10s logits=[bg %4d, person %4d, dog %4d]  margin=%d  ema=%d  inf_us=%lu\r\n",
           CLASS_NAMES[s_class], CLASS_NAMES[s_raw_class],
           (int)out[0], (int)out[1], (int)out[2], (int)s_logit_margin, (int)s_margin_ema,
           (unsigned long)s_inference_us);

    s_inference_count = (uint8_t)(s_inference_count + 1u);
}

void APP_ML_Initialize(void)
{
    dwt_enable();
    for (int c = 0; c < NUM_CLASSES; ++c) {
        s_switch_q8[c] = (int32_t)(ML_SWITCH_TO_LOGIT[c] / OUTPUT_SCALE * 256.0f + 0.5f);
        s_logits[c] = 0;
    }
    s_initialized = true;
    printf("[ML] TinyEngine VWW0 %d-class initialized (%s, %s, %s)%s\r\n",
           NUM_CLASSES, CLASS_NAMES[0], CLASS_NAMES[1], CLASS_NAMES[2],
           ML_USE_TEST_IMAGES ? " [IMAGE TEST MODE]" : "");
}

void APP_ML_Tasks(void)
{
    if (!s_initialized) return;

#if ML_USE_TEST_IMAGES
    /* Camera-bypass deployment check, runs once. */
    if (!s_image_test_done) {
        s_image_test_done = true;
        APP_ML_RunSmokeTest();
        APP_ML_RunImageTest();
    }
    return;
#else
    if (!camera_capture_frame_ready()) {
        s_frame_processed = false;
        return;
    }
    if (s_frame_processed) return;

    camera_capture_pause();
    const uint8_t *frame = camera_capture_get_frame();
    run_classification(frame);
    s_frame_processed = true;

#if !USB_STREAM_ENABLED
    camera_capture_release_frame();
    camera_capture_unpause();
#endif
#endif
}

void APP_ML_RunInference(void)
{
    if (!s_initialized) return;
    const uint8_t *frame = camera_capture_get_frame();
    run_classification(frame);
    camera_capture_release_frame();
}

/* ---- accessors ---- */

uint8_t  APP_ML_GetClass(void)          { return s_class; }
uint8_t  APP_ML_GetRawClass(void)       { return s_raw_class; }
int16_t  APP_ML_GetLogitMargin(void)    { return s_logit_margin; }
int16_t  APP_ML_GetMarginEma(void)      { return s_margin_ema; }
uint32_t APP_ML_GetInferenceUs(void)    { return s_inference_us; }
uint8_t  APP_ML_GetInferenceCount(void) { return s_inference_count; }

const char *APP_ML_GetClassName(uint8_t cls)
{
    return (cls < NUM_CLASSES) ? CLASS_NAMES[cls] : "?";
}

int8_t APP_ML_GetLogit(uint8_t cls)
{
    return (cls < NUM_CLASSES) ? (int8_t)s_logits[cls] : (int8_t)-128;
}

bool   APP_ML_GetPersonPresent(void)  { return s_class == ML_CLASS_PERSON; }
int8_t APP_ML_GetPersonLogit(void)    { return APP_ML_GetLogit(ML_CLASS_PERSON); }
int8_t APP_ML_GetNoPersonLogit(void)  { return APP_ML_GetLogit(ML_CLASS_BACKGROUND); }
int8_t APP_ML_GetDogLogit(void)       { return APP_ML_GetLogit(ML_CLASS_DOG); }

/* ---- smoke test: constant patterns (expected = pattern_* in test_vectors.h) ---- */

static void smoke_run_pattern(const char *name, signed char fill)
{
    signed char *in = getInput();
    memset(in, fill, MODEL_IN_BYTES);
    uint32_t us = timed_invoke_us();
    const signed char *out = getOutput();
    printf("smoke[%s] logits=[bg %d, person %d, dog %d]  decision=%s  %lu us\r\n",
           name, out[0], out[1], out[2], CLASS_NAMES[argmax_i8(out, NUM_CLASSES)],
           (unsigned long)us);
}

void APP_ML_RunSmokeTest(void)
{
    printf("---- TinyEngine smoke test (input %d B) ----\r\n", MODEL_IN_BYTES);
    smoke_run_pattern("midgray",   0);
    smoke_run_pattern("black",  -128);
    smoke_run_pattern("white",   127);
    printf("---- end smoke test ----\r\n");
}

/* ---- image test (camera bypass) ----
 * Every vector of test_vectors.h is copied into getInput(), invoked, and
 * compared with TEST_EXPECTED (TFLite interpreter output on the PC).
 * TinyEngine's _fpreq kernels truncate when requantising, TFLite rounds, so
 * small differences are expected:
 *   EXACT    : identical
 *   CLOSE    : max |diff| <= ML_VEC_TOL
 *   MISMATCH : larger (wrong weights / kernel / memory layout)
 * Pass: same argmax as TFLite for every vector and no MISMATCH. "label" is
 * the image's true class; a WRONG there is a model error, not deployment. */

#if ML_USE_TEST_IMAGES

#define ML_VEC_TOL 4

void APP_ML_RunImageTest(void)
{
    printf("---- TinyEngine image test: %d vectors, %d classes ----\r\n",
           NUM_TEST_VECTORS, NUM_CLASSES);

    int n_exact = 0, n_close = 0, n_same_as_tflite = 0, n_labelled = 0, n_correct = 0;
    for (int idx = 0; idx < NUM_TEST_VECTORS; ++idx) {
        signed char *in = getInput();
        memcpy(in, TEST_INPUTS[idx], (size_t)MODEL_IN_BYTES);

        uint32_t us = timed_invoke_us();

        const signed char *out = getOutput();
        int maxdiff = 0;
        for (int c = 0; c < NUM_CLASSES; ++c) {
            int d = abs((int)out[c] - (int)TEST_EXPECTED[idx][c]);
            if (d > maxdiff) maxdiff = d;
        }
        if (maxdiff == 0) n_exact++;
        else if (maxdiff <= ML_VEC_TOL) n_close++;
        const char *diff_verdict = (maxdiff == 0) ? "EXACT   " : (maxdiff <= ML_VEC_TOL) ? "CLOSE   " : "MISMATCH";

        uint8_t pred = argmax_i8(out, NUM_CLASSES);
        uint8_t pred_tflite = argmax_i8((const signed char *)TEST_EXPECTED[idx], NUM_CLASSES);
        if (pred == pred_tflite) n_same_as_tflite++;
        int label = TEST_LABELS[idx];
        const char *cls_verdict = "  -  ";
        if (label >= 0) {
            n_labelled++;
            if (pred == label) n_correct++;
            cls_verdict = (pred == label) ? "ok   " : "WRONG";
        }

        printf("vec[%2d %-24s] out=[%4d %4d %4d] tflite=[%4d %4d %4d] %s maxdiff=%d  pred=%-10s vs_tflite=%s  label=%-10s %s  %lu us\r\n",
               idx, TEST_NAMES[idx], out[0], out[1], out[2],
               TEST_EXPECTED[idx][0], TEST_EXPECTED[idx][1], TEST_EXPECTED[idx][2],
               diff_verdict, maxdiff, CLASS_NAMES[pred], (pred == pred_tflite) ? "same" : "DIFF",
               label >= 0 ? CLASS_NAMES[label] : "(pattern)", cls_verdict, (unsigned long)us);
    }

    int n_mismatch = NUM_TEST_VECTORS - n_exact - n_close;
    bool ok = (n_same_as_tflite == NUM_TEST_VECTORS) && (n_mismatch == 0);
    printf("---- result: exact %d, close %d, mismatch %d of %d | same class as TFLite %d/%d | true label %d/%d | %s ----\r\n",
           n_exact, n_close, n_mismatch, NUM_TEST_VECTORS, n_same_as_tflite, NUM_TEST_VECTORS,
           n_correct, n_labelled, ok ? "DEPLOYMENT OK" : "DEPLOYMENT CHECK FAILED");
}

#else

void APP_ML_RunImageTest(void) { }

#endif
