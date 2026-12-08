# Software and firmware references

The software link supplied for this project is the Polargraph Controller desktop application.
It is written in Processing and sends drawing commands to the machine over a serial connection.
The matching Arduino-side project is Polargraph Server A1, which contains an Arduino Uno build.

## Upstream source

- Desktop controller release: https://github.com/euphy/polargraphcontroller/releases/tag/2017-11-01-20-30
- Arduino Uno firmware: https://github.com/euphy/polargraph_server_a1

The two projects are separate: the Processing controller runs on the computer; the Arduino
firmware runs on the Uno. Both upstream projects identify Sandy Noble as the author and state
GPL-3.0 licensing. Original files and notices should remain intact when copied into this repo.

## Import the upstream source

From the root of this repository, run:

```bash
./scripts/import_upstream_polargraph.sh
```

The script clones the public upstream repositories and copies their files into:

```text
firmware/polargraph_server_a1/       # Arduino Uno firmware
software/polargraphcontroller/       # Processing desktop controller
```

## Arduino Uno build notes

The firmware repository includes a main sketch named `polargraph_server_a1.ino` and supporting
`.ino`/`.h` tabs. Open the sketch folder in Arduino IDE and inspect the configuration at the top
of `polargraph_server_a1.ino` before compiling. The upstream README says the stock code supports
specific motor-driver arrangements. Its default configuration selects Adafruit Motor Shield V1
and includes `AFMotor.h`.

The parts sheet for this robot records NEMA 17 motors, L293D driver bridges, and an L293D
motor-driver/servo shield. That description alone does not prove that the board is an
Adafruit-Motor-Shield-V1-compatible clone. Confirm the exact board model, chip layout, library
compatibility, wiring, motor current rating, and supply limits before choosing a driver macro or
connecting the motors. Do not assume that the default firmware configuration is correct for this
hardware.

The upstream firmware also uses a pen-lift servo on pin 9 by default. Verify that this matches
the actual shield and wiring. Machine dimensions, steps per revolution, millimetres per spool
revolution, speed, acceleration, and pen-up/down positions require calibration for the physical
machine.

## Project attribution boundary

This repository documents a physical build and identifies the software used. The Polargraph
Controller and Polargraph Server A1 are upstream projects, not original code authored by this
project's builder. Any custom modifications or wiring-specific adaptations should be documented
separately and tested before being described as working.
