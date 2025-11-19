# 1807-EYE API Spec

Backend node: **Raspberry Pi (Node 2)**  
Clients: **Flutter console**, internal tools under `interfaces/`  
Upstream nodes: **ESP32-CAM (Node 1)**, **LED node (Node 3)**

All endpoints are designed for a trusted LAN environment.

Base URL (from `configs/ui.yaml`):

- `http://192.168.1.51:8080`

---

## 1. Conventions

- Content type: `application/json; charset=utf-8`
- Timestamp format: ISO-8601, UTC, `YYYY-MM-DDTHH:MM:SS.sssZ`
- Angles in degrees, `0.0 – 180.0`
- Status enums:
  - Node status: `online`, `offline`, `degraded`
  - Mode: `idle`, `scan`, `track`, `record_on_motion`
  - Severity: `info`, `warn`, `error`

---

## 2. Node Overview

Three logical nodes are reflected in the API:

- `esp32` – ESP32-CAM pan/tilt head, low-latency MJPEG, PIR, local servos
- `pi` – Raspberry Pi, PiCam, tracking logic, backend API, WebSocket
- `led` – LED health display node driven over serial

The backend maintains a single **SystemStatus** document that aggregates these.

---

## 3. REST API

### 3.1 `GET /api/health`

Simple process health ping for the backend itself.

- **Request:** no body  
- **Response:** `200 OK`

Body:

```json
{
  "status": "ok",
  "uptime_s": 1234,
  "version": "1.0.0"
}
