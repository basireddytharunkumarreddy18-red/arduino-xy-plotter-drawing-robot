# Arduino XY Plotter Drawing Robot

<p align="center">
  <strong>A two-motor pen-plotter build documented with its recorded hardware and the Polargraph software used for control.</strong>
</p>

<p align="center">
  <img alt="Controller" src="https://img.shields.io/badge/controller-Arduino%20Uno-00979D?logo=arduino&logoColor=white">
  <img alt="Desktop software" src="https://img.shields.io/badge/desktop-Processing-006699">
  <img alt="Firmware" src="https://img.shields.io/badge/firmware-Polargraph%20Server%20A1-2ea44f">
  <img alt="Project type" src="https://img.shields.io/badge/project-Robotics%20%7C%20Mechatronics-6C5CE7">
</p>

This repository documents an Arduino Uno-based drawing robot built as a hands-on robotics and mechatronics project. The project used the **Polargraph Controller** desktop software and its companion Arduino firmware, **Polargraph Server A1**. The desktop application runs on the computer; the firmware runs on the Arduino and receives drawing commands over serial communication.

> **Source attribution:** The Processing controller and Arduino firmware are existing upstream software by Sandy Noble, not original code authored for this build. Their GPL-3.0 notices are retained with the imported source. See [Third-party notices](THIRD_PARTY_NOTICES.md).

## Software used

| Layer | Software | Role |
|---|---|---|
| Desktop | [Polargraph Controller — 2017-11-01-20-30](https://github.com/euphy/polargraphcontroller/releases/tag/2017-11-01-20-30) | Loads artwork and sends drawing/motion commands over serial |
| Arduino | [Polargraph Server A1](https://github.com/euphy/polargraph_server_a1) | Receives serial commands and controls the plotter hardware; includes an Arduino Uno implementation |

The desktop controller and Arduino firmware are separate projects. Import both into this repository with the script below.

## Repository setup and importing the source

Requirements: Git and an internet connection.

```bash
./scripts/import_upstream_polargraph.sh
```

The script downloads the public upstream repositories and copies their tracked files (excluding nested `.git` directories) into:

```text
firmware/polargraph_server_a1/       # Arduino Uno firmware
software/polargraphcontroller/       # Processing desktop controller
```

Original authorship and licence notices are preserved. See [docs/SOFTWARE_AND_FIRMWARE.md](docs/SOFTWARE_AND_FIRMWARE.md) for build context and hardware warnings.

## Hardware recorded for this build

The following list is transcribed from the parts spreadsheet supplied for the project:

| Component | Recorded part | Quantity | Price shown |
|---|---|---:|---:|
| Stepper motors | NEMA 17 high-torque stepper motors | 2 | ₹1,000 |
| Motor drivers | STEMROBO L293D motor-driver bridges | 2 | ₹176 |
| Pen-lift servo | TowerPro SG90 9 g mini servo | 1 | ₹125 |
| Drawing surface | Whiteboard | 1 | — |
| Pen holder | 3D-printed pen-holder component | Not stated | — |
| Driver/servo board | L293D motor-driver servo shield for Arduino | 1 | ₹135 |
| Wiring | Jumper wires | Club-supplied | — |
| Motion transmission | Timing belt + pulley | 1 | ₹800 |

See [docs/HARDWARE.md](docs/HARDWARE.md) and [docs/BILL_OF_MATERIALS.md](docs/BILL_OF_MATERIALS.md) for more detail. The spreadsheet shows ₹2,236 as a total, but the price/quantity interpretation is ambiguous; the extended total would be ₹3,412 if the listed prices are unit prices. Verify against receipts before publishing a final budget.

## Hardware compatibility — read before compiling or wiring

The upstream Polargraph Server A1 firmware defaults to **Adafruit Motor Shield V1** and includes the 
`AFMotor` library. Its README describes other supported driver configurations, but the hardware list
for this build says L293D driver bridges and an L293D motor-driver/servo shield. The exact shield
revision and its compatibility with the Adafruit V1 driver/library have not been verified here.

Do not assume the default configuration will work with the recorded boards. Identify the exact
shield, inspect its chip/pin layout, and verify motor phase current and power requirements before
selecting a driver configuration or powering the motors. The firmware's default pen-lift servo pin is
D9; verify that against the actual wiring. See [Software and firmware notes](docs/SOFTWARE_AND_FIRMWARE.md).

## System concept

The Polargraph software family is designed around two motor-driven lines supporting a pen carriage.
The Arduino receives movement commands from the Processing controller, moves the two motor spools,
and operates the pen-lift mechanism. The actual mechanical geometry, spool dimensions, and calibration
values for this particular build should be confirmed with photographs and measurements before
publishing exact kinematics or a wiring diagram.

## Repository structure

```text
arduino-xy-plotter-drawing-robot/
├── README.md
├── THIRD_PARTY_NOTICES.md
├── PROJECT_STATUS.md
├── scripts/
│   └── import_upstream_polargraph.sh
├── firmware/
│   └── polargraph_server_a1/       # populated by import script
├── software/
│   └── polargraphcontroller/       # populated by import script
├── docs/
│   ├── ARCHITECTURE.md
│   ├── HARDWARE.md
│   ├── BILL_OF_MATERIALS.md
│   ├── SOFTWARE_AND_FIRMWARE.md
│   └── BUILD_LOG.md
└── media/
```

## Demonstration media

Add genuine photographs of the assembled robot, a close-up of the driver boards and motor wiring, and a short video of the plotter drawing. No original build photographs have been supplied yet.

## Project status

This is a documentation and hardware-build repository that identifies the upstream software used. The upstream source can be imported with the script. The exact correspondence between the firmware's supported motor-driver configurations and the L293D hardware recorded in the bill of materials still needs verification. Do not describe the firmware as tested on this particular machine until that test has been performed.

## Learning areas

- Embedded control and serial communication.
- Stepper-motor actuation and motor-driver selection.
- Motion transmission, spool/belt geometry, and mechanical calibration.
- Pen-lift servo control.
- Desktop-to-microcontroller command pipelines.

## References

- [Polargraph Controller release used](https://github.com/euphy/polargraphcontroller/releases/tag/2017-11-01-20-30)
- [Polargraph Server A1 Arduino firmware](https://github.com/euphy/polargraph_server_a1)
- [Hardware bill of materials](docs/BILL_OF_MATERIALS.md)
- [Software and firmware notes](docs/SOFTWARE_AND_FIRMWARE.md)

---

**Project:** Arduino XY Plotter Drawing Robot  
**Controller:** Arduino Uno  
**Desktop software and firmware:** Upstream Polargraph projects by Sandy Noble  
**Repository scope:** Personal hardware build documentation and attributed upstream software references
