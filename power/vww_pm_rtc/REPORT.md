# PIC32CX SG41 – Visual Wake Word MCU Power Measurement

## Objective
Measure the MCU power consumption of the PIC32CX1025SG41128 while it runs Visual Wake Word (VWW) person detection at 2 FPS, sleeping between frames. No camera is attached.

## Test Setup
| Item | Detail |
|---|---|
| Board / MCU | PIC32CX SG41 Curiosity Ultra, PIC32CX1025SG41128 (Cortex-M4F) |
| Clock / regulator | 120 MHz (DPLL0), buck regulator, flash at 5 wait states |
| Model | TinyEngine VWW "vww0", 64×64×3 int8 input, 2 outputs (person / no-person). Ported from the SAM E54 project. |
| Memory | Flash ≈ 512 KB (model ≈ 400 KB + test images ≈ 74 KB), RAM ≈ 61 KB |
| Toolchain | MPLAB X v6.35, XC32 v5.10 PRO, `-O3` |
| Input | 6 dummy images stored in flash (3 person, 3 no-person), used in turn |
| Measurement | Multimeter on the MCU supply. VDD assumed to be 3.3 V. |

## Implementation
The project is based on Microchip's `pm_wakeup_rtc` example and keeps its clock, UART and power-manager configuration.

1. The RTC (1.024 kHz ULP oscillator) raises a compare-match interrupt every 500 ms. This simulates the camera's frame-ready signal.
2. The MCU wakes from **Standby**, with all RAM retained.
3. The next dummy image is copied into the model input buffer, and inference runs.
4. The result is printed on the UART (115200 baud). The firmware waits for transmission to finish, then goes back to Standby.

Changes from the example:
- The flash cache (NVMCTRL) and the CMCC instruction and data caches are enabled.
- SysTick is disabled.
- The RTC compare mode auto-clears the counter, so the period stays at 500 ms regardless of the active time.
- Timing is measured with the DWT cycle counter.

## Results

**Functional:** classification was correct on every frame (e.g. 375/375 in one long run). Outputs were identical on every pass through the images.

**Timing (per frame):**
| Phase | Time |
|---|---|
| Inference | 200.9 ms (≈ 24 M cycles) |
| UART print | ≈ 10.5 ms |
| Total active | 211.5 ms |
| Standby | ≈ 288.5 ms |
| Duty cycle | ≈ 42 % active |

**Optimization steps:**
| Configuration | Inference |
|---|---|
| Example defaults (`-O1`, only the instruction cache on, flash cache off) | 258.4 ms |
| + NVMCTRL flash cache and CMCC data cache enabled | 200.7 ms (−22 %) |
| + XC32 PRO `-O3` | 200.9 ms (no gain) |

`-O3` gives no gain because most of the compute is in the hand-optimized SIMD 1×1 convolution kernels, and `-O3` leaves that code essentially unchanged.

**Power (multimeter):**
| Metric | Value |
|---|---|
| Active (peak) current | 14.5 mA |
| Standby (minimum) current | 0.26 mA |
| **Average current** | **6.2 mA** |
| Average power (3.3 V) | ≈ 20.5 mW |
| **Energy per inference** | **≈ 9.6 mJ** |
| Energy per frame (500 ms) | ≈ 10.2 mJ |

The measured average agrees with the duty-cycle estimate: (14.5 × 0.2115 + 0.26 × 0.2885) / 0.5 ≈ 6.3 mA.

## Observations
- The awake phase accounts for about 98 % of the average current. Energy per frame therefore depends almost entirely on inference time.
- The 0.26 mA standby reading is probably higher than the true floor. Each standby window is only ≈ 289 ms, which is likely too short for the multimeter's minimum reading to settle. It needs to be confirmed with a long-standby build (e.g. a 10 s period) and the debugger disconnected.
- A power analyzer or a shunt resistor with a scope would capture the active bursts more accurately than a multimeter.

## Possible Next Steps
- Profile each layer to find where the 24 M cycles go.
- Optimize the kernels, e.g. run the hot 1×1 loops from SRAM.
- Evaluate a smaller model.
- Turn off per-frame UART printing (≈ 5 % less active energy).
