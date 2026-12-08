# Hardware and electrical notes

See [BILL_OF_MATERIALS.md](BILL_OF_MATERIALS.md) for the parts list transcribed from the author's
spreadsheet.

## Important driver compatibility check

The Arduino Uno firmware identified for this project is Polargraph Server A1. Its default build
selects Adafruit Motor Shield V1 and the `AFMotor` library. The supplied parts spreadsheet records
STEMROBO L293D bridge modules and an L293D motor-driver/servo shield, but this does not prove that
the shield is electrically/software compatible with the Adafruit V1 configuration.

Before compiling or powering the robot:

1. Identify the exact shield/module manufacturer and revision.
2. Check whether the shield is an Adafruit Motor Shield V1-compatible design supported by AFMotor.
3. Confirm the exact NEMA 17 winding pairs and rated phase current.
4. Verify driver-board continuous current, thermal limits, supply voltage, and cooling.
5. Confirm servo pin mapping; the upstream firmware defaults to D9 for pen lift.
6. Test one motor at a time with the mechanism unloaded and clear of obstructions.

Do not select a firmware driver macro based only on the fact that the board uses an L293D IC. Retain
the upstream source unchanged until the exact hardware pinout has been confirmed; document any
hardware-specific modifications separately.

## Mechanical details to document

- Photograph the complete frame and pen carriage.
- Record the two motor anchor locations and spool diameter/circumference (for a two-line Polargraph).
- Record the timing-belt pitch, length, pulley tooth count and location if belt transmission was used.
- Measure the usable drawing area and the home/reference position.
- Record the 3D-printed pen-holder geometry and pen-lift travel.

This repository does not yet include a verified wiring diagram or measured calibration values.
