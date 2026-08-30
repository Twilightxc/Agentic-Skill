**Trigger:** Load when writing or reviewing embedded/firmware code for constrained IoT devices — microcontrollers, RTOS tasks, sensor/actuator drivers, or OTA update logic.

# IoT Embedded & Firmware

Complements `skill_polyglot_coder.md`'s C/C++/Assembly idiom row — this file owns constraints specific to constrained, real-time embedded devices.

## Resource Constraints
- Assume fixed, small RAM/flash: avoid dynamic allocation after initialization where avoidable; prefer statically sized buffers
- Track worst-case stack usage per task and per ISR — a stack overflow on a device with no MMU corrupts silently

## RTOS Scheduling
- Keep ISRs minimal: defer real work to a task via a queue or semaphore instead of doing it in the interrupt handler
- Never block in a high-priority task; blocking calls belong in lower-priority tasks
- Use priority-inheritance mutexes for shared resources to avoid priority inversion

## Power Management
- Default to the lowest sleep state available between duty cycles; wake only on interrupt or timer
- Batch radio transmissions instead of sending one message per reading — radio TX is usually the largest power draw

## Sensor/Actuator Interfacing
- Debounce/filter noisy sensor input in software before acting on it
- Validate readings against a sane physical range before use; reject and log out-of-range values instead of trusting them
- Actuators fail safe (e.g., de-energize, return to a known-safe position) on communication loss — never fail in the last-commanded state by default

## OTA Updates
- Use a dual-bank/A-B partition scheme so a failed update cannot brick the device
- Verify the firmware signature before flashing (see `skill_iot_security.md` for the signing/verification primitives)
- Roll out to a canary subset of the fleet before an all-device push
