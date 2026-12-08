# Arduino XY Plotter Drawing Robot

<p align="center">
  <strong>A compact 2D drawing robot designed to translate digital paths into physical pen movement.</strong>
</p>

<p align="center">
  <img alt="Platform" src="https://img.shields.io/badge/controller-Arduino-00979D?logo=arduino&logoColor=white">
  <img alt="Project type" src="https://img.shields.io/badge/project-Robotics%20%7C%20Mechatronics-6C5CE7">
  <img alt="Status" src="https://img.shields.io/badge/status-Hardware%20project%20showcase-orange">
  <img alt="Firmware" src="https://img.shields.io/badge/firmware-original%20source%20unavailable-lightgrey">
</p>

An Arduino-based XY plotter drawing robot built as a hands-on robotics and mechatronics project. The system is intended to move a pen across a two-dimensional drawing surface and reproduce geometric patterns from planned motion paths.

> **Project archive note:** The robot was built on an older laptop, and the original Arduino sketch and development files are currently unavailable. This repository preserves the project concept, engineering notes, and build documentation. It does **not** claim to contain the original firmware, verified wiring diagrams, CAD files, or measured performance data. Those can be added if recovered or recreated and tested.

## Project overview

The project explores the integration of mechanical motion, stepper-motor control, motor drivers, and coordinate-based drawing. The recorded parts list includes two NEMA 17 stepper motors, L293D motor-driver hardware, a TowerPro SG90 servo, a timing belt and pulley, a whiteboard drawing surface, jumper wires, and a 3D-printed pen holder. The precise final axis geometry is not documented.

The central engineering challenge is converting a desired pen path into coordinated motor movement while maintaining repeatability, suitable belt/cable tension, and a stable drawing point.

## Conceptual system architecture

The diagram below represents the motion-control concept, not a verified wiring or mechanical drawing of the final build.

```mermaid
flowchart TD
    A[Drawing path / geometric pattern] --> B[Coordinate and motion planning]
    B --> C[XY motion conversion]
    C --> D[Arduino controller]
    D --> E[Stepper motor driver channels]
    E --> F[Stepper motors]
    F --> G[Belts / cables / pulleys]
    G --> H[Pen carriage]
    H --> I[Drawing surface]
```

For a cable-driven layout, the controller must translate target pen coordinates into the corresponding cable-length changes. The exact inverse-kinematics equations depend on the final anchor geometry, spool radii, and carriage arrangement; those build-specific parameters are not available in this archive.

## Hardware and components

The following bill of materials is based on the parts spreadsheet supplied by the project author. It replaces the earlier list of candidate parts with the components recorded as used in the build.

| Component | Recorded part | Quantity / source | Price shown |
|---|---|---:|---:|
| Stepper motors | NEMA 17 high-torque stepper motor | 2 | ₹1,000 |
| Motor drivers | STEMROBO L293D motor-driver bridge | 2 | ₹176 |
| Servo | TowerPro SG90 9 g mini servo | 1 | ₹125 |
| Drawing surface | White board | 1 | Not recorded |
| Pen holder | Pen-holder part, 3D-printed (spreadsheet label is truncated) | Quantity not stated | Not recorded |
| Motor-driver / servo board | L293D motor-driver servo shield for Arduino | 1 | ₹135 |
| Wiring | Jumper wires | Supplied by club | Not recorded |
| Motion transmission | Timing belt + pulley | 1 | ₹800 |

See [the full hardware and bill-of-materials record](docs/HARDWARE.md) for retailer references, cost interpretation, and electrical safety notes. The spreadsheet shows ₹2,236 as a total, but the price/quantity interpretation is ambiguous: if the entered prices are unit prices, the extended total for priced items is ₹3,412. This should be checked against receipts before claiming a final project budget.

**Compatibility note:** the parts list pairs NEMA 17 motors with L293D-based driver boards. The original wiring and motor-current settings are unavailable, so do not assume this combination is suitable for a recreated build without checking the exact motor phase-current rating against the driver board's current and thermal limits. See [Hardware notes](docs/HARDWARE.md).

## Working principle

At a high level, a plotter follows this sequence:

1. A drawing is represented as points, line segments, or motion commands in a 2D coordinate space.
2. The motion planner converts the path into target positions and movement increments.
3. The Arduino generates coordinated step and direction signals for the motor-driver stage.
4. The stepper motors move the mechanical transmission system.
5. The pen carriage follows the path and draws the requested pattern.

For a cable-driven implementation, the path planner must account for the geometry between fixed motor anchors and the moving pen carriage. For a belt-driven Cartesian implementation, the conversion is different. The exact mechanism used in the finished robot should be documented with photographs before selecting one set of equations as definitive.

## Engineering areas explored

- **Motion control:** Coordinating two axes to trace a 2D path.
- **Stepper actuation:** Selecting suitable NEMA 17 motors and compatible drivers.
- **Transmission design:** Considering GT2 belt/pulley hardware and cable/line tension.
- **Path generation:** Reproducing simple geometric patterns from coordinate sequences.
- **Calibration:** Establishing the relationship between commanded motion and actual pen displacement.

## Repository contents

```text
arduino-xy-plotter-showcase/
├── README.md
├── PROJECT_STATUS.md
├── .gitignore
├── docs/
│   ├── ARCHITECTURE.md
│   ├── HARDWARE.md
│   └── BUILD_LOG.md
└── media/
    └── README.md
```

## Demonstration media

Add genuine photos or videos of your robot to `media/` when you have them. Useful portfolio material includes:

- A full view of the assembled plotter.
- A close-up of the Arduino, drivers, motor wiring, and power stage.
- A short clip showing the pen drawing a geometric pattern.
- A photo of the final drawing beside the machine.

No demonstration images are included yet because no original project photos were supplied for this archive.

## Current status and limitations

**What this repository currently provides:** project overview, a conceptual system architecture, a provisional component record, and documentation templates.

**What is not included or verified:** original Arduino firmware, exact wiring/pin map, final CAD/mechanical dimensions, motor-driver current settings, power-supply specification, calibration constants, test results, and measured drawing accuracy.

The project should be treated as a documented past build, not as a currently reproducible, ready-to-flash Arduino code release. If the firmware is recreated, test it on the actual hardware and document the wiring and safety checks before publishing it as working code.

## Future documentation improvements

- Recover the original Arduino sketch, if it can be found on a backup or SD card.
- Add photographs and a short demonstration video.
- Record the exact Arduino board, stepper motors, drivers, power supply, and transmission dimensions.
- Draw and verify the wiring diagram.
- Recreate and test the motion-control firmware if the original code cannot be recovered.
- Record calibration procedure, repeatability, and sample drawing results.

## Learning outcomes

This project is a practical example of combining embedded control, stepper-motor actuation, mechanical transmission, coordinate geometry, and iterative prototyping. The most valuable portfolio update will be authentic evidence of the built machine: photographs, a working demonstration, and verified hardware details.

---

**Author:** Tharun  
**Project:** Arduino XY Plotter Drawing Robot  
**Repository scope:** Documentation archive / hardware project showcase
