# LED Display Node (Arduino) — Patterns and Serial Protocol

The LED node is responsible for visualizing system health and motion events. It is driven by the Raspberry Pi using a lightweight serial protocol.

---

## 1. Hardware

- Arduino Uno/Nano/Micro
- LED matrix (8×8, 8×32, or similar)
- Optional buzzer
- Powered from external 5V rail
- Connected to Pi over USB serial

---

## 2. Serial Protocol

Baud rate: `115200`

### Packet Format

<PATTERN_ID>|<BRIGHTNESS>\n

Examples:
heartbeat_ok|180
motion_event|255
warning|200
offline|50

### LED Node Behavior

Upon receiving a line:

1. Parse pattern ID  
2. Parse brightness (0–255)  
3. Animate LED panel according to selected pattern  

---

## 3. Pattern Definitions

Defined inside:

