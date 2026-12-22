#include <stddef.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>
#include "definitions.h"
#include "camera_capture.h"
#include "camera_config.h"
#include "camera_hal.h"
#include "app_ml.h"
#include "power_mgmt.h"

/* 0 (default): 3-class person/dog/background inference loop.
 * 1: standby power measurement (SYS_Initialize, then STANDBY). */
#ifndef MAIN_STANDBY_POWER_TEST
#define MAIN_STANDBY_POWER_TEST  0
#endif

#if MAIN_STANDBY_POWER_TEST
#define TARGET_FPS          2U
#define CYCLE_PERIOD_MS     (1000U / TARGET_FPS)
#define CPU_FREQ_HZ         120000000UL
/* Camera wake from PWDN + 1 settle frame + 1 usable frame capture ≈ 120ms.
 * DWT stops during WFI so this overhead isn't measured by the cycle timer. */
#define CAM_OVERHEAD_MS     120U

#endif /* MAIN_STANDBY_POWER_TEST */

static uint8_t frame[CAM_FRAME_BYTES];

#if MAIN_STANDBY_POWER_TEST

static inline uint32_t dwt_cyccnt(void)
{
    return *(volatile uint32_t *)0xE0001004;
}

static inline uint32_t cycles_to_ms(uint32_t cycles)
{
    return (uint32_t)((uint64_t)cycles * 1000ULL / CPU_FREQ_HZ);
}

static void wait_for_frame(void)
{
    while (!camera_capture_frame_ready()) {
        camera_capture_service();
        power_mgmt_idle();
    }
}

static void busy_delay_ms(uint32_t ms)
{
    const uint32_t iters_per_ms = CPU_FREQ_HZ / (1000U * 5U);
    for (uint32_t m = 0; m < ms; m++) {
        for (volatile uint32_t i = 0; i < iters_per_ms; i++) { }
    }
}

int main(void)
{
    SYS_Initialize(NULL);

    printf("Standby power measurement: sleeping in 1 second...\r\n");
    busy_delay_ms(1000U);
    printf("Entering STANDBY now.\r\n");
    busy_delay_ms(10U);

    power_mgmt_standby();

    /* Should never reach here unless woken by interrupt. */
    printf("Woke from STANDBY!\r\n");
    while (true) { }

    return EXIT_FAILURE;
}

#else /* inference */

int main(void)
{
    SYS_Initialize(NULL);
    camera_capture_init(frame);
    APP_ML_Initialize();

    printf("---- PersonPresence E54 (3-class: background/person/dog) ----\r\n");
    while (true)
    {
        camera_capture_service();
        APP_ML_Tasks();
        SYS_Tasks();
    }

    return EXIT_FAILURE;
}

#endif /* MAIN_STANDBY_POWER_TEST */
