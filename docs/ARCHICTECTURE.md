# 1807-EYE Architecture

1807-EYE is a three-node vision and motion-tracking system built around an ESP32-CAM, a Raspberry Pi, and an Arduino-driven LED health display. The control surface is a Flutter console that communicates entirely through the Pi backend.

---

## 1. System Overview

### Node 1 — ESP32-CAM (Vision + PIR + Servos)
- Low-latency MJPEG stream
- PIR motion detection
- Local pan/tilt servos
- SD storage (optional)
- Receives commands from the Pi
- Sends motion events

### Node 2 — Raspberry Pi (Backend + Tracking + RTSP)
- Hosts backend API and WebSocket server
- Runs Pi camera tracking logic
- Serial bridge to LED node
- Maintains global system state
- Aggregates and forwards ESP32 data
- Main “brain” of the system

### Node 3 — LED Node (Arduino)
- Displays visual health / status patterns
- Receives simple serial protocol
- Shows system mode and alerts with animations

### Node 4 — Flutter Console (Frontend)
- Shows live camera view
- Shows node health
- Manual servo controls
- Mode switching
- Real-time event timeline
- Talks only to the Pi backend

---

## 2. Communication Topology

ESP32-CAM <—— Wi-Fi ——> Raspberry Pi <——> Flutter App
|
+—— Serial ——> LED Node

- Flutter ↔ Pi: REST + WebSocket
- Pi ↔ ESP32: HTTP commands + ESP32 MJPEG stream + MQTT fallback
- Pi ↔ LED Node: USB serial protocol

---

## 3. Streams

### ESP32 MJPEG Stream
Used for low-latency preview.

### Pi RTSP Stream
Used for high-quality tracking/recording.

Flutter console renders whichever source is active.

---

## 4. Modes

idle
scan
track
record_on_motion

Both ESP32 and Pi adjust behavior based on the active mode.

---

## 5. Configurations (YAML)

All tunable behavior is externalized in:

- `configs/system.yaml`
- `configs/camera.yaml`
- `configs/servos.yaml`
- `configs/led.yaml`
- `configs/ui.yaml`

---

## 6. Deployment Overview

- ESP32 firmware built via PlatformIO (C/C++)
- LED firmware built via PlatformIO (Arduino)
- Pi backend deployed via Python3 + systemd
- Flutter console runs on desktop/mobile/browser

The architecture is designed for modularity, rapid firmware iteration, and clean multi-node coordination.
