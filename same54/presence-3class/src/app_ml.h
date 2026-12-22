#ifndef _APP_ML_H
#define _APP_ML_H

#include <stdint.h>
#include <stdbool.h>

#include "model_labels.h"   /* NUM_CLASSES, CLASS_NAMES, OUTPUT_SCALE (codegen/Include) */

#ifdef __cplusplus
extern "C" {
#endif

/* 1 = camera-bypass deployment check: run the TFLite reference vectors of
 * test_vectors.h through the model once at startup and print the comparison.
 * Can be overridden from the build: -DML_USE_TEST_IMAGES=1 */
#ifndef ML_USE_TEST_IMAGES
#define ML_USE_TEST_IMAGES  0
#endif

/* Output index mapping of the 3-class MCUNet-VWW0 model (multiclass/train.py).
 * 0 and 1 keep the meaning of the original 2-class model (no-person, person). */
#define ML_CLASS_BACKGROUND  0U
#define ML_CLASS_PERSON      1U
#define ML_CLASS_DOG         2U

void APP_ML_Initialize(void);
void APP_ML_Tasks(void);
void APP_ML_RunInference(void);
void APP_ML_RunSmokeTest(void);
void APP_ML_RunImageTest(void);

/* debounced (EMA + hysteresis) and raw-argmax class, 0..NUM_CLASSES-1 */
uint8_t     APP_ML_GetClass(void);
uint8_t     APP_ML_GetRawClass(void);
const char *APP_ML_GetClassName(uint8_t cls);
int8_t      APP_ML_GetLogit(uint8_t cls);      /* raw int8 logit of the last frame */
int16_t     APP_ML_GetLogitMargin(void);       /* raw top1 - top2 (int8 units) */
int16_t     APP_ML_GetMarginEma(void);         /* smoothed: current class vs best other */

/* 2-class compatible accessors */
bool    APP_ML_GetPersonPresent(void);         /* debounced class == person */
int8_t  APP_ML_GetPersonLogit(void);
int8_t  APP_ML_GetNoPersonLogit(void);         /* = background logit */
int8_t  APP_ML_GetDogLogit(void);

uint32_t APP_ML_GetInferenceUs(void);
uint8_t  APP_ML_GetInferenceCount(void);

#ifdef __cplusplus
}
#endif

#endif /* _APP_ML_H */
