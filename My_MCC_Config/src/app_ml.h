/*******************************************************************************
  Application ML Header File (TinyEngine MCUNet-VWW0, 3-class presence)

  Image classifier: background / person / dog.
  Class ids, names and the output quantisation come from the generated
  TinyEngine/codegen/Include/model_labels.h (multiclass/codegen.py).
*******************************************************************************/

#ifndef _APP_ML_H
#define _APP_ML_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include "configuration.h"
#include "model_labels.h"   /* NUM_CLASSES, CLASS_NAMES, OUTPUT_SCALE, OUTPUT_ZERO_POINT */

#ifdef __cplusplus
extern "C" {
#endif

/* When 1, APP_ML_Initialize boots into APP_ML_STATE_IMAGE_TEST instead of
 * the live-camera loop. The model is run on the int8 test vectors compiled
 * into test_vectors.h (COCO test images per class + midgray/black/white
 * patterns). Each on-board output is compared with the output
 * the TFLite interpreter produced on the PC (see APP_ML_RunImageTest for the
 * pass criteria). This checks the deployed model
 * independently of the camera. Set back to 0 for normal operation. */
#define ML_USE_TEST_IMAGES 0

/* Class ids (must match CLASS_NAMES order in model_labels.h) */
#define ML_CLASS_BACKGROUND 0
#define ML_CLASS_PERSON     1
#define ML_CLASS_DOG        2

typedef enum
{
    APP_ML_STATE_INIT = 0,
    APP_ML_STATE_SERVICE_TASKS,
    APP_ML_STATE_SMOKE_TEST,
    APP_ML_STATE_IMAGE_TEST,
} APP_ML_STATES;

typedef struct
{
    APP_ML_STATES state;
} APP_ML_DATA;

void APP_ML_Initialize(void);
void APP_ML_Tasks(void);

bool APP_ML_IsInferenceComplete(void);

/* ---- Classifier API ---- */
/* Debounced decision (EMA + hysteresis), one of ML_CLASS_*. */
uint8_t     APP_ML_GetClass(void);
/* Raw argmax of the latest frame, without smoothing. */
uint8_t     APP_ML_GetRawClass(void);
const char *APP_ML_GetClassName(uint8_t cls);
/* Latest raw int8 output for class cls. Real logit = OUTPUT_SCALE * (q - OUTPUT_ZERO_POINT). */
int8_t      APP_ML_GetLogit(uint8_t cls);
/* Raw top1 - top2 of the latest frame, int8 units (>= 0). */
int16_t     APP_ML_GetLogitMargin(void);
/* Smoothed margin of the debounced class over the best other class, int8 units
 * (may be negative right before the decision switches). */
int16_t     APP_ML_GetMarginEma(void);

/* Kept from the 2-class firmware */
bool    APP_ML_GetPersonPresent(void);          /* == (GetClass() == ML_CLASS_PERSON) */
int8_t  APP_ML_GetPersonLogit(void);            /* == GetLogit(ML_CLASS_PERSON) */
int8_t  APP_ML_GetNoPersonLogit(void);          /* == GetLogit(ML_CLASS_BACKGROUND) */
int8_t  APP_ML_GetDogLogit(void);               /* == GetLogit(ML_CLASS_DOG) */

/* Wall-clock duration of the most recent invoke(), in microseconds. */
uint32_t APP_ML_GetInferenceUs(void);
/* Count of completed inferences, wraps at 256. The host uses the
 * increments to compute inference FPS. Counting changes in inference_us
 * undercounts when two consecutive runs take the same number of microseconds. */
uint8_t  APP_ML_GetInferenceCount(void);

/* PC-vs-MCU check. Fills getInput() with three constant patterns
 * (midgray / black / white) and prints the output logits over UART.
 * The expected values are the pattern_* entries in test_vectors.h. */
void APP_ML_RunSmokeTest(void);

/* Camera-bypass check against test_vectors.h (see ML_USE_TEST_IMAGES). */
void APP_ML_RunImageTest(void);

#ifdef __cplusplus
}
#endif

#endif /* _APP_ML_H */
