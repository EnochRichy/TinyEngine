# VWW power measurement – PIC32CX1025SG41128 (Curiosity Ultra)

This project measures how much power the MCU draws while running Visual Wake Word (VWW) inference with no camera attached. It is based on `pm_wakeup_rtc` (same MCC config, clocks, UART and PM settings). The model and kernels come from `PersonPresence_E54/E54_Test/vww0` (TinyEngine, 64x64x3 int8).

## Operation
```
RTC CMP0 every 500 ms (2 FPS, ULP1K clock, MATCHCLR)  -- stands in for the camera frame interrupt
  -> wake from STANDBY
  -> copy the next dummy image (test_images.h: 3 person + 3 no-person) into the model input
  -> invoke() TinyEngine
  -> print the result on UART (SERCOM4, 115200 8N1, EDBG virtual COM port)
  -> wait for UART TX to finish -> STANDBY
```
UART line format:
```
#<frame> img[<name>] logits=[np=<int8>, p=<int8>] -> PERSON|no-person PASS|FAIL  inf=<us> us  act(prev)=<us> us  pass=<n>/<frames>
```
- `inf`: inference time only (DWT cycle counter).
- `act(prev)`: the whole wake window of the previous frame (inference + print + UART flush).

## Build options (`src/main.c`, or add as project defines)
| Macro | Default | Meaning |
|---|---|---|
| `VWW_FRAME_PERIOD_MS` | 500 | RTC wake-up period |
| `VWW_UART_LOG` | 1 | 0 = no per-frame printing (removes UART time from the active window) |
| `VWW_GPIO_MARKER` | 0 | 1 = LED1 (PC21) is on while the MCU is active, for scope or analyzer triggering. The LED current adds to the measurement. |

## Changes from pm_wakeup_rtc
- Flash caching is turned back on. The PM example's NVMCTRL init disables the NVM line caches (`CACHEDIS0/1`), and `main.c` re-enables them. The CMCC instruction and data caches are also enabled, because the model weights are read from flash as data. Set `VWW_CMCC_DCACHE 0` for the SAME54 setting, which caches instructions only.
- SysTick is stopped. The RTC uses MATCHCLR, so the period stays fixed no matter how long each frame's active work takes.
- Added `src/TinyEngine` (vww0), `src/test_images.h`, and `src/packs/CMSIS/CMSIS/NN/Include`. Their include paths are added to the project.
- The linker uses a response file, because the object list is longer than the Windows command-line limit.

## Measurement notes
- Disconnect or stop the debugger when measuring standby current. An active debug session keeps the core clock domain powered.
- Measure through the board's MCU current jumper or with a power analyzer.
