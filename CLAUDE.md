# TinyEngine camera projects (PIC32CZ CA90 + OV7670)

| Folder | What it is | Capture code |
|---|---|---|
| `PersonPresence/` | PIC32CZ8110CA90208, MCUNet-VWW0, 64x64 | `My_MCC_Config/src/app_cam.c` |
| `PERSONPRESENCE_VWW1/` | same board, MCUNet-VWW1, 80x80 | same path |
| `PersonDetection/` | same board, YOLO person detector (fallback project) | same path |
| `PersonPresence_E54/` | ATSAME54P20A version, **old copy without the fix** | `E54_Test/vww*/src/camera_capture.c` |

Read `CONTEXT.md` in the first two folders for model and test details. The DMA, EIC, EVSYS and NVIC PLIB files are identical in the three PIC32CZ projects, and the capture code in `app_cam.c` is nearly so. One port should therefore fit all three.

# Open task: port the clean-capture fix to the PIC32CZ projects

Camera images can show rainbow-coloured lines and speckled outlines. Both faults were fixed on the SAME54 and confirmed on that board on 2026-12-22. The PIC32CZ code captures differently, so port the ideas; do not copy the files.

Unless the user names another project, start with `PersonPresence/`. Move to the others only once it works on the board.

## Reference implementation

- Repo: `D:\Edge AI\TinyEngine\PersonPresence_E54\E54_Test`, branch `capture-sync-fix`, commit `e2b3285`
- `vww0/src/camera_capture.c`: state machine, frame checks, byte pairing (portable C)
- `vww0/src/camera_hal_same54.c`: DMA and EIC access (SAME54 only)
- To see only the change: `git -C "D:/Edge AI/TinyEngine/PersonPresence_E54/E54_Test" show e2b3285 -- vww0/src`

## The two faults and their fixes

**1. Rainbow lines: bytes lost.** RGB565 is two bytes per pixel. Losing an odd number of bytes swaps high and low bytes for everything after it, until the next resync. White areas hide it (`0xFFFF`).

- Arm the DMA for one line (320 bytes) at a time: line 0 on VSYNC, line N+1 on the HREF **falling** edge that ends line N. Never arm on the HREF rising edge; the interrupt then races the first pixels. That race was the SAME54 bug.
- At each line end, check how many bytes arrived. One missing last byte is acceptable only if it is the same on every line of the frame. Any other shortfall rejects the frame.
- After 10 rejected frames in a row, deliver one anyway so the fault stays visible.
- Start capture only on VSYNC. Hold a finished frame, with no DMA running, until the consumers release it.

**2. Speckled outlines in smooth areas: wrong bytes paired.** The high byte was joined to the low byte of a neighbouring pixel. The correct arrangement was constant within a frame but differed between runs. The cause is not known; the sensor scaling/divider registers are suspected. **A fixed swap setting does not solve this; it was tried and failed.**

- `pairing_cost()`, `update_pairing()` and `pair_pixel_bytes()` measure and correct it on each finished frame. Green has 3 bits in each byte, so the right pairing gives the smallest jumps in green between neighbouring pixels.
- These functions are plain C and work on any 160x120 RGB565 frame. Reuse them unchanged, with their `PAIRINGS` table. Output is little-endian RGB565, which `rgb565_to_modelinput_*()` already expects.

## How the PIC32CZ code works today

From reading the code; none of this was tested on the board.

- `VSYNC_ISR()` starts **one 38400-byte DMA block per frame** on `DMA_CHANNEL_1`. `HSYNC_ISR()` only counts lines. One lost or extra PCLK edge therefore shifts the rest of the frame, not just one line.
- `VSYNC_ISR()` restarts the DMA into `panda_scaled_data` while the main loop may still be reading it, so frames can tear.
- `DMA_EventHandler()` sets `frame_ready` on a DMA error as well as on success.
- `APP_CAM_Tasks()` calls `DCACHE_CLEAN_BY_ADDR` after the DMA has written the frame. The CPU needs **invalidate** there. D-cache is enabled in `startup_xc32.c`.
- EIC, DMA and USB interrupts all have priority 7, so USB can delay the camera.

## Hardware facts for the port

| Signal | Setup |
|---|---|
| D0..D7 | PC08..PC15, read as byte 1 of `PORT_REGS->GROUP[2].PORT_IN` |
| VSYNC | EIC EXTINT1, rising, interrupt |
| HSYNC (HREF) | EIC EXTINT2, rising, interrupt. **Must become falling** |
| PCLK | EIC EXTINT7, falling, event only -> EVSYS channel 0 -> user 7 (`DMA_CHSTRT_1`) |
| Capture DMA | channel 1, 1-byte cells, fixed source, incrementing destination |

- The DMA controller is not the SAME54 DMAC: there are no descriptors in RAM. Use `DMA_CHSSA`, `DMA_CHDSA`, `DMA_CHXSIZ` (BLKSZ), `DMA_CHCTRLA` and `DMA_CHINTF`.
- `DMA_CHINTF_BC_Msk` means the block is complete. `DMA_CHSTATBC` holds the bytes transferred so far. Read it **before** disabling the channel, and check in the datasheet when it resets.
- If completion is polled at line end, disable the channel's BC interrupt. Otherwise `DMA_interruptHandler()` clears the flag first.
- `DMA_ChannelTransfer()` silently returns false while the PLIB's `busyStatus` is set. Direct register writes avoid that.
- Change the HSYNC edge at runtime in application code (disable EIC, change `EIC_CONFIG0` SENSE2, enable EIC). Edits in `plib_eic.c` are lost when MCC regenerates. The same applies to priorities in `plib_nvic.c`.
- `EIC_DEBOUNCEN = 0x6` turns on the debouncer for VSYNC and HSYNC. Check that its delay is short compared with the gap between lines.
- Give HSYNC and VSYNC the same priority, because they share state, and make it higher than USB (a lower number).
- PCLK must stay quiet between lines. The sensor register `COM10 = 0x20` already requests this.

## Cache handling (Cortex-M7)

1. Before arming: the buffer must have no dirty cache lines (clean-invalidate it).
2. After capture: invalidate it, then run the pairing step.
3. The pairing step writes with the CPU, so clean the buffer afterwards if any DMA (USB, display) reads it.

The buffer must be 32-byte aligned, or cache operations can damage neighbouring variables. `panda_scaled_data` is generated in `le_gen_images.c` with no explicit alignment. Check its address in the map file, or use a separate aligned buffer.

## Consumers to keep working

- `app_ml.cpp` polls and clears `app_camData.processed_frame_data_ready`, then converts `panda_scaled_data`. Release the frame once the conversion is done; inference does not need it.
- `app_usb.c` polls `app_camData.frame_ready`, a separate flag that `APP_CAM_Tasks()` also clears. It sends a derived image (64x64 greyscale, or the 80x80 model input in VWW1), not the raw frame.
- `app_display.c` and the Legato image asset also refer to `panda_scaled_data`.

## How to work on it

1. Save the current state in git before editing, and tell the user the commit. The working tree already has uncommitted changes, mostly build outputs; they belong to the user, so do not discard them.
2. Add a periodic `[CAM]` UART line like the reference: good, rejected, forced, short lines, missing bytes, `pair=`, `changes=`.
3. Make the timing fix first, then add the pairing step.
4. Builds use CMake. Sources are listed in `cmake/ML_OV7670_GFX/default/.generated/file.cmake`, so a new `.c` file must be added to the build; changing `app_cam.c` avoids that. If the old build cache points to a removed CMake, use the one under `C:\Users\I41645\.mplab\app-finder\apps\cmake`.
5. The user flashes and tests the board. A successful build does not prove the image is right; ask for a screenshot and `[CAM]` lines from several resets.

## Reading the result

| Image | Meaning |
|---|---|
| Rainbow on some lines, or from one line downwards | Bytes are being lost: timing |
| Rainbow everywhere | Wrong byte order |
| Speckled outlines in smooth areas, mostly green | Wrong bytes paired |
| Parts of two different frames | Buffer overwritten while being read |
| Small blocks of old pixels | Cache not invalidated |

`PersonPresence/` and `PersonDetection/` stream only 64x64 greyscale over USB, which hides colour faults. To judge the result there, look at the board's display if it shows the camera, or agree with the user on temporarily streaming the raw 160x120 RGB565 frame. The PC script must match the format.

Blown-out whites are a separate exposure and gain matter, not a capture fault.
