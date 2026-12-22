#include "power_mgmt.h"
#include "app.h"

void RTC_Handler(void)
{
    RTC_REGS->MODE0.RTC_INTFLAG = (uint16_t)RTC_MODE0_INTFLAG_Msk;
}

static void rtc_init(void)
{
    /* Software reset — wait on the specific SWRST sync bit. */
    RTC_REGS->MODE0.RTC_CTRLA = RTC_MODE0_CTRLA_SWRST_Msk;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_SWRST_Msk) != 0U) { }

    /* MODE0 32-bit counter, prescaler DIV1 (GCLK_RTC = ULP1K ≈ 1024 Hz),
     * MATCHCLR = clear on COMP[0] match, COUNTSYNC for safe reads. */
    RTC_REGS->MODE0.RTC_CTRLA =
        (uint16_t)(RTC_MODE0_CTRLA_MODE(0U) |
                   RTC_MODE0_CTRLA_PRESCALER(0x1U) |
                   RTC_MODE0_CTRLA_MATCHCLR_Msk |
                   RTC_MODE0_CTRLA_COUNTSYNC_Msk);
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_COUNTSYNC_Msk) != 0U) { }

    RTC_REGS->MODE0.RTC_COMP[0] = 0xFFFFFFFFU;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_COMP0_Msk) != 0U) { }

    RTC_REGS->MODE0.RTC_INTENSET = RTC_MODE0_INTENSET_CMP0_Msk;

    NVIC_SetPriority(RTC_IRQn, 3);
    NVIC_EnableIRQ(RTC_IRQn);

    RTC_REGS->MODE0.RTC_CTRLA |= RTC_MODE0_CTRLA_ENABLE_Msk;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_ENABLE_Msk) != 0U) { }
}

static void gate_unused_clocks(void)
{
#if !USB_STREAM_ENABLED
    GCLK_REGS->GCLK_PCHCTRL[10] &= ~GCLK_PCHCTRL_CHEN_Msk;
    while ((GCLK_REGS->GCLK_PCHCTRL[10] & GCLK_PCHCTRL_CHEN_Msk) != 0U) { }
    GCLK_REGS->GCLK_GENCTRL[3] &= ~GCLK_GENCTRL_GENEN_Msk;
    while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL_GCLK3) != 0U) { }
    MCLK_REGS->MCLK_AHBMASK &= ~MCLK_AHBMASK_USB_Msk;
#endif
}

void power_mgmt_init(void)
{
    rtc_init();
    gate_unused_clocks();
}

void power_mgmt_idle(void)
{
    /* Matches Microchip PM PLIB PM_IdleModeEnter() exactly. */
    PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_IDLE_Val;
    __WFI();
}

void power_mgmt_sleep_ms(uint32_t ms)
{
    if (ms == 0U) return;

    /* Stop RTC, reset counter, set compare target. */
    RTC_REGS->MODE0.RTC_CTRLA &= (uint16_t)(~RTC_MODE0_CTRLA_ENABLE_Msk);
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_ENABLE_Msk) != 0U) { }

    RTC_REGS->MODE0.RTC_COUNT = 0U;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_COUNT_Msk) != 0U) { }

    /* ULP1K ≈ 1024 Hz → 1 tick ≈ 0.977 ms. */
    uint32_t ticks = (ms * 1024U + 500U) / 1000U;
    if (ticks == 0U) ticks = 1U;

    RTC_REGS->MODE0.RTC_COMP[0] = ticks;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_COMP0_Msk) != 0U) { }

    RTC_REGS->MODE0.RTC_INTFLAG = RTC_MODE0_INTFLAG_CMP0_Msk;
    RTC_REGS->MODE0.RTC_INTENSET = RTC_MODE0_INTENSET_CMP0_Msk;

    /* Restart RTC. */
    RTC_REGS->MODE0.RTC_CTRLA |= RTC_MODE0_CTRLA_ENABLE_Msk;
    while ((RTC_REGS->MODE0.RTC_SYNCBUSY & RTC_MODE0_SYNCBUSY_ENABLE_Msk) != 0U) { }

    /* IDLE sleep until RTC CMP0 fires.
     * Poll the flag directly instead of relying on the ISR —
     * the NVIC-enabled interrupt still wakes the CPU from WFI. */
    PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_IDLE_Val;

    while ((RTC_REGS->MODE0.RTC_INTFLAG & RTC_MODE0_INTFLAG_CMP0_Msk) == 0U) {
        __WFI();
    }
    RTC_REGS->MODE0.RTC_INTFLAG = RTC_MODE0_INTFLAG_CMP0_Msk;
}

void power_mgmt_standby(void)
{
    /* Matches Microchip PM PLIB PM_StandbyModeEnter(). */
    PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_STANDBY_Val;
    while ((PM_REGS->PM_INTFLAG & PM_INTFLAG_SLEEPRDY_Msk) == 0U) { }
    __WFI();
}
