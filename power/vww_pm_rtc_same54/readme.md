# VWW power measurement – ATSAME54P20A (SAM E54 Xplained Pro)

This is the SAM E54 port of `../vww_pm_rtc` (PIC32CX SG41). The application, model, dummy images, clock setup and build settings are the same, so the two devices can be compared directly.

It is based on Microchip's `csp_apps_sam_d5x_e5x/apps/pm/pm_wakeup_rtc` (sam_e54_xpro) example, which provides the MCC config, startup code, linker script and DFP.

## Operation (same as PIC32CX)
RTC CMP0 every 500 ms (2 FPS) → wake from STANDBY → copy the next dummy image to the model input → TinyEngine `invoke()` → print the result on UART → STANDBY.

UART: SERCOM2, 115200 8N1, on the EDBG virtual COM port (DEBUG USB connector).

## Changes from the SAM E54 pm_wakeup_rtc example
These changes make the operating conditions identical to the PIC32CX build:

| Item | Example | This project |
|---|---|---|
| CPU clock | DFLL 48 MHz | DFLL 48 MHz → GCLK2 ÷48 → FDPLL0 ×120 = **120 MHz** (`plib_clock.c`) |
| SERCOM2 clock / BAUD | XOSC1 12 MHz / 55469 | GCLK1 = DPLL/2 = **60 MHz** / 63522 |
| External crystals (XOSC1, XOSC32K) | enabled | not used (as on PIC32CX) |
| Flash wait states | RWS 1 | **RWS 5** (+ AUTOWS) |
| `CPU_CLOCK_FREQUENCY`, `SYSTICK_FREQ` | 47972352 | 120000000 |
| Compiler | XC32 4.60, `-O1`, strict extra warnings (`-Werror-implicit-function-declaration`, …) | XC32 5.10 PRO, `-O3`, no extra warnings (matches PIC32CX). TinyEngine's unused int kernels do not build with the strict set. |
| Linker | – | response file enabled |

Application changes (`src/main.c`, same as PIC32CX):
- NVM line cache enabled, CMCC instruction and data cache enabled
- RTC MATCHCLR fixed period
- SysTick stopped
- DWT timing
- Marker LED is LED0 (PC18, active-low)

Added: `src/TinyEngine` (vww0), `src/test_images.h`, `src/packs/CMSIS/CMSIS/NN/Include`.

**Note:** `plib_clock.c`, `plib_nvmctrl.c`, `plib_sercom2_usart.c`, `plib_systick.*` and `definitions.h` were edited by hand. Regenerating with MCC will revert them unless the same settings are made in the MCC clock and NVMCTRL configuration.

## Build options
Same as PIC32CX: `VWW_FRAME_PERIOD_MS` (500), `VWW_UART_LOG` (1), `VWW_GPIO_MARKER` (0), `VWW_CMCC_DCACHE` (1).

## Measurement
Measure the MCU current on the board's current-measurement header (MCU supply), with the debugger session closed.
