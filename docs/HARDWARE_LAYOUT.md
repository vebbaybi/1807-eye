# 1807-EYE Hardware Layout

This document describes the electrical, mechanical, and wiring details of the system.

---

## 1. Components

### Node 1 — ESP32-CAM
- ESP32-CAM board
- 2 × SG90/MG90S servos
- PIR motion sensor
- Optional micro SD card
- 1000 µF capacitor across 5V/GND (brownout protection)

### Node 2 — Raspberry Pi
- Raspberry Pi 4
- Pi Camera (CSI)
- USB serial connection to LED node
- Runs backend, trackers, and LED bridge

### Node 3 — LED Node
- Arduino (Uno/Nano/Micro)
- LED matrix or LED strip
- Custom serial protocol from Pi

---

## 2. Power Model (CRITICAL)

Servos draw high current spikes.

### Correct wiring:

- A **dedicated 5V servo power supply** (2–3A preferred)
- GND of servo PSU **must** connect to:
  - ESP32 GND
  - Raspberry Pi GND
  - LED node GND

This establishes a common reference and prevents servo noise from corrupting communication lines.

### Wrong wiring:
- Powering servos from ESP32 5V pin → brownouts
- Isolated grounds → tracking glitching, serial corruption

---

## 3. ESP32 Wiring

| Component | ESP32 Pin |
|----------|-----------|
| Servo Pan | GPIO 12 (example) |
| Servo Tilt | GPIO 14 |
| PIR Signal | GPIO 13 |
| 5V to Servos | External PSU |
| GND | Common ground |

Exact pins defined in `configs/servos.yaml`.

---

## 4. LED Node Wiring

| Component | Arduino Pin |
|----------|--------------|
| LED Data | D6 (example) |
| Serial RX | USB from Pi |
| Serial TX | USB to Pi |
| GND | Common with ESP32 + Pi |

LED patterns are defined in `configs/led.yaml`.

---

## 5. Mechanical Layout

### Pan-Tilt Mount
`assets/mechanical/pan_tilt_mount.stl`

Printed and assembled into:

- Base plate
- Pan servo
- Tilt servo
- Camera platform

### LED Bracket
`assets/mechanical/led_bracket.stl`

Mounts LED node securely on or near the Pi.

---

## 6. Wiring Diagrams

- `assets/schematics/wiring_diagram.png` — full system electrical overview  
- `assets/schematics/led_wiring.png` — Arduino LED wiring  
- `assets/schematics/serial_topology.png` — Pi ↔ ESP32 ↔ LED serial/network paths  
