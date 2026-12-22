/*******************************************************************************
  Application ML Source File (TinyEngine MCUNet-VWW0, 3-class presence)

  Image classifier: 64x64x3 int8 input, NUM_CLASSES (3) int8 logits output.
  Output index mapping (model_labels.h / multiclass/train.py):
    out[0] = background, out[1] = person, out[2] = dog
  The first two keep the meaning of the original 2-class VWW model
  (0 = no-person, 1 = person).

  Per-frame flow:
    1. Camera deposits a 160x120 RGB565 frame in panda_scaled_data[].
    2. rgb565_to_modelinput_vww() bilinear-squashes it to 64x64 HWC int8
       (int8 = uint8 - 128) directly into TinyEngine's input buffer.
    3. invoke(NULL) runs the generated graph.
    4. Per-class EMA of the logits + hysteresis -> debounced class.
*******************************************************************************/

#include "app_ml.h"

#include <stddef.h>
#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "app_cam.h"
#include "peripheral/port/plib_port.h"
#include "system/time/sys_time.h"

extern "C" {
    /* genNN.h declares getInput/getOutput/invoke. It also declares legacy
     * det_post_procesing/det_box symbols inherited from the detector codegen;
     * we never call them, so the linker won't pull anything in. */
    #include "TinyEngine/include/genNN.h"
}

#if ML_USE_TEST_IMAGES
    #include "test_vectors.h"
#endif

APP_ML_DATA app_mlData;

extern APP_CAM_DATA app_camData;

/* ---- Decision smoothing: per-class EMA on the logits + hysteresis ----
 * Raw argmax flickers when two logits are close. Each class's logit is
 * low-pass filtered (Q8.8, alpha = 1/2^ML_EMA_ALPHA_SHIFT). The debounced
 * class only switches to class c when c's smoothed logit is ahead of the
 * current class by ML_SWITCH_TO_LOGIT[c] (real-logit units).
 *
 * The defaults reproduce the tuning of the 2-class firmware: entering
 * "person" needed a smoothed margin of +4 int8 units (= 0.39 logits at its
 * output scale of 0.098), and leaving it needed -8 units (= 0.79 logits).
 * "dog" also uses the stricter 0.8, because background->dog false alarms are
 * the weakest point of the current model.
 *
 * Tuning workflow at 15 FPS: watch the UART log (raw vs ema).
 *  - laggy switching        -> lower the threshold or ML_EMA_ALPHA_SHIFT
 *  - flicker / false alarms -> raise the threshold or ML_EMA_ALPHA_SHIFT
 */
#define ML_EMA_ALPHA_SHIFT  2                         /* alpha = 1/4, TC ~3 frames (~200 ms) */
static const float ML_SWITCH_TO_LOGIT[NUM_CLASSES] = {
    0.8f,   /* -> background */
    0.4f,   /* -> person     */
    0.8f,   /* -> dog        */
};

static int32_t s_switch_q8[NUM_CLASSES];             /* thresholds in Q8.8 int8 units, set at init */

static volatile bool     s_inference_complete = true;
static volatile uint8_t  s_class = ML_CLASS_BACKGROUND;  /* debounced */
static volatile uint8_t  s_raw_class = ML_CLASS_BACKGROUND;
static volatile int8_t   s_logits[NUM_CLASSES];
static volatile int16_t  s_logit_margin = 0;         /* raw top1 - top2 */
static volatile int16_t  s_margin_ema = 0;           /* smoothed: current class vs best other */
static volatile uint32_t s_inference_us = 0;         /* wall-clock duration of last invoke() */
static volatile uint8_t  s_inference_count = 0;      /* increments after each run, wraps at 256 */
static int32_t           s_ema_q8[NUM_CLASSES];      /* low-pass of each logit, Q8.8 */
static bool              s_ema_valid = false;


/******************************************************************************
 * Helpers                                                                    *
 ******************************************************************************/

static uint8_t argmax_i8(const signed char *v, int n)
{
    uint8_t best = 0;
    for (int i = 1; i < n; ++i) {
        if (v[i] > v[best]) best = (uint8_t)i;
    }
    return best;
}

/* top1 - top2 of an int8 vector (>= 0) */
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
    if (!s_ema_valid) {  /* first frame: start the filters at the current values */
        for (int c = 0; c < NUM_CLASSES; ++c) s_ema_q8[c] = (int32_t)out[c] * 256;
        s_ema_valid = true;
    } else {
        for (int c = 0; c < NUM_CLASSES; ++c) {
            int32_t raw_q8 = (int32_t)out[c] * 256;
            s_ema_q8[c] += (raw_q8 - s_ema_q8[c]) >> ML_EMA_ALPHA_SHIFT;  /* arithmetic shift on XC32 */
        }
    }

    /* best smoothed class other than the current one */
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


/******************************************************************************
 * Inference                                                                  *
 ******************************************************************************/

static void run_classification(void)
{
    s_inference_complete = false;
    app_camData.processed_frame_data_ready = false;

    /* Step 1: camera frame -> TinyEngine input buffer.
     * getInput() points at &buffer0[16384] inside the generated arena (see
     * codegen/Source/genModel.c). Layout: 64 rows x 64 cols x 3 channels HWC,
     * int8 = (uint8 - 128). */
    signed char* in = getInput();
    rgb565_to_modelinput_vww((const uint8_t*)APP_Cam_GetRGB565Frame(), in);

    /* Diagnostic: per-channel range/mean of the int8 input every 32 frames.
     * Helps tell camera/preprocessing problems (AGC clamp, BGR-vs-RGB,
     * grayscale collapse) apart from model problems. */
    {
        static int dbg_count = 0;
        if ((dbg_count++ & 0x1F) == 0) {
            int rmin=127, rmax=-128, gmin=127, gmax=-128, bmin=127, bmax=-128;
            long rsum=0, gsum=0, bsum=0;
            const int N = MODEL_IN_H * MODEL_IN_W;
            for (int i = 0; i < N; ++i) {
                int r = in[i*3+0], g = in[i*3+1], b = in[i*3+2];
                if (r<rmin) rmin=r; if (r>rmax) rmax=r; rsum+=r;
                if (g<gmin) gmin=g; if (g>gmax) gmax=g; gsum+=g;
                if (b<bmin) bmin=b; if (b>bmax) bmax=b; bsum+=b;
            }
            printf("in stats: R[%d..%d mean=%ld] G[%d..%d mean=%ld] B[%d..%d mean=%ld]  px[0]=(%d,%d,%d)\r\n",
                   rmin,rmax,rsum/N, gmin,gmax,gsum/N, bmin,bmax,bsum/N,
                   in[0],in[1],in[2]);
        }
    }

    /* Step 2: run the generated graph (wall-clock timed). SYS_TIME source is
     * the 32-bit RTC timer set up by Harmony; SYS_TIME_FrequencyGet() reports
     * its tick rate. 32-bit subtraction handles counter rollover correctly. */
    uint32_t t0 = SYS_TIME_CounterGet();
    invoke(NULL);
    uint32_t t1 = SYS_TIME_CounterGet();
    s_inference_us = (uint32_t)(((uint64_t)(t1 - t0) * 1000000ULL)
                                / SYS_TIME_FrequencyGet());

    /* Step 3: store the raw logits, then the debounced decision. */
    const signed char* out = getOutput();
    for (int c = 0; c < NUM_CLASSES; ++c) s_logits[c] = out[c];
    s_raw_class    = argmax_i8(out, NUM_CLASSES);
    s_logit_margin = top_margin_i8(out, NUM_CLASSES);
    update_decision(out);

    printf("Class: %-10s raw=%-10s logits=[bg %4d, person %4d, dog %4d]  margin=%d  ema=%d\r\n",
           CLASS_NAMES[s_class], CLASS_NAMES[s_raw_class],
           (int)out[0], (int)out[1], (int)out[2], (int)s_logit_margin, (int)s_margin_ema);

    s_inference_count = (uint8_t)(s_inference_count + 1u);
    s_inference_complete = true;
}


/******************************************************************************
 * Harmony state machine                                                      *
 ******************************************************************************/

void APP_ML_Initialize(void)
{
    for (int c = 0; c < NUM_CLASSES; ++c) {
        s_switch_q8[c] = (int32_t)(ML_SWITCH_TO_LOGIT[c] / OUTPUT_SCALE * 256.0f + 0.5f);
        s_logits[c] = 0;
    }
#if ML_USE_TEST_IMAGES
    /* Camera-bypass model verifier, see APP_ML_RunImageTest. */
    app_mlData.state = APP_ML_STATE_IMAGE_TEST;
#else
    app_mlData.state = APP_ML_STATE_INIT;
#endif
    /* TinyEngine has no runtime allocator; weights and buffers are static. */
}

void APP_ML_Tasks(void)
{
    switch (app_mlData.state)
    {
        case APP_ML_STATE_INIT:
            app_mlData.state = APP_ML_STATE_SERVICE_TASKS;
            break;

        case APP_ML_STATE_SERVICE_TASKS:
            if (app_camData.processed_frame_data_ready) {
                TEST_PIN_Set();
                run_classification();
                TEST_PIN_Clear();
            }
            break;

        case APP_ML_STATE_SMOKE_TEST:
             APP_ML_RunSmokeTest();
             break;

        case APP_ML_STATE_IMAGE_TEST:
             APP_ML_RunImageTest();
             break;

        default:
            break;
    }
}


/******************************************************************************
 * Public accessors                                                           *
 ******************************************************************************/

bool APP_ML_IsInferenceComplete(void)   { return s_inference_complete; }
uint8_t APP_ML_GetClass(void)           { return s_class; }
uint8_t APP_ML_GetRawClass(void)        { return s_raw_class; }
int16_t APP_ML_GetLogitMargin(void)     { return s_logit_margin; }
int16_t APP_ML_GetMarginEma(void)       { return s_margin_ema; }
uint32_t APP_ML_GetInferenceUs(void)    { return s_inference_us; }
uint8_t APP_ML_GetInferenceCount(void)  { return s_inference_count; }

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


/******************************************************************************
 * Smoke test                                                                 *
 *                                                                            *
 * Runs invoke() on three constant input patterns and prints the resulting    *
 * int8 logits. Expected values: pattern_* entries of test_vectors.h.         *
 ******************************************************************************/

#define SMOKE_INPUT_LEN  (MODEL_IN_H * MODEL_IN_W * MODEL_IN_C)

static void smoke_run_pattern(const char *name, signed char fill)
{
    signed char *in = getInput();
    for (int i = 0; i < SMOKE_INPUT_LEN; ++i) {
        in[i] = fill;
    }

    invoke(NULL);

    const signed char *out = getOutput();
    printf("smoke[%s] logits=[bg %d, person %d, dog %d]  decision=%s\r\n",
           name, out[0], out[1], out[2], CLASS_NAMES[argmax_i8(out, NUM_CLASSES)]);
}

void APP_ML_RunSmokeTest(void)
{
    s_inference_complete = false;
    printf("---- TinyEngine smoke test (input %d B) ----\r\n", SMOKE_INPUT_LEN);
    smoke_run_pattern("midgray",   0);     /* uint8 128 */
    smoke_run_pattern("black",  -128);     /* uint8 0 */
    smoke_run_pattern("white",   127);     /* uint8 255 */
    printf("---- end smoke test ----\r\n");
    s_inference_complete = true;
}


/******************************************************************************
 * Image test (camera bypass, bit-exact check)                                *
 *                                                                            *
 * For every vector in test_vectors.h: copy the int8 input into getInput(),   *
 * run invoke(), and compare the output with TEST_EXPECTED (the TFLite        *
 * interpreter's output on the PC).                                           *
 *                                                                            *
 * TinyEngine's _fpreq kernels requantise with a float multiply that          *
 * truncates toward zero; TFLite uses fixed-point round-to-nearest. So small  *
 * per-layer differences are expected and are not a deployment bug.          *
 *   EXACT    : all outputs identical                                         *
 *   CLOSE    : max |diff| <= ML_VEC_TOL int8 units                           *
 *   MISMATCH : larger difference (wrong weights, kernel or memory layout)    *
 * Pass criterion: same argmax class as TFLite (vs_tflite) for every vector,  *
 * and no MISMATCH. "label" compares with the image's true class. A wrong     *
 * class there is a model error, not a deployment error.                      *
 ******************************************************************************/

#if ML_USE_TEST_IMAGES

#define ML_VEC_TOL 4

void APP_ML_RunImageTest(void)
{
    s_inference_complete = false;
    printf("---- TinyEngine image test: %d vectors, %d classes ----\r\n",
           NUM_TEST_VECTORS, NUM_CLASSES);

    int n_exact = 0, n_close = 0, n_same_as_tflite = 0, n_labelled = 0, n_correct = 0;
    for (int idx = 0; idx < NUM_TEST_VECTORS; ++idx) {
        signed char *in = getInput();
        memcpy(in, TEST_INPUTS[idx], (size_t)(MODEL_IN_H * MODEL_IN_W * MODEL_IN_C));

        uint32_t t0 = SYS_TIME_CounterGet();
        invoke(NULL);
        uint32_t t1 = SYS_TIME_CounterGet();
        uint32_t us = (uint32_t)(((uint64_t)(t1 - t0) * 1000000ULL) / SYS_TIME_FrequencyGet());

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
    s_inference_complete = true;
}

#else /* !ML_USE_TEST_IMAGES */

void APP_ML_RunImageTest(void)
{
    /* No-op when test vectors are not compiled in. Kept defined so the
     * symbol resolves regardless of the build flag. */
}

#endif /* ML_USE_TEST_IMAGES */
