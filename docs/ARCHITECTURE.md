# System architecture

## Software layers

1. **Desktop controller — Processing:** Polargraph Controller loads supported drawing data, prepares motion commands, and communicates with the machine through a serial connection.
2. **Embedded firmware — Arduino Uno:** Polargraph Server A1 receives and parses serial commands, configures machine parameters, and coordinates the motor and pen-lift routines.
3. **Motor-driver stage:** The configured driver hardware energises the stepper motor phases.
4. **Mechanical stage:** The motors rotate the drive spools/transmission elements to position the pen carriage.
5. **Pen-lift stage:** A servo raises or lowers the pen for travel and drawing moves.

## Command flow

```text
Artwork / drawing input
        |
        v
Polargraph Controller (Processing desktop application)
        |
        | serial command stream
        v
Arduino Uno + Polargraph Server A1 firmware
        |
        +----------------------+
        |                      |
        v                      v
Stepper driver channels   Pen-lift servo
        |                      |
        v                      v
Two stepper motors       Pen up / pen down
        |
        v
Mechanical drive / pen carriage
        |
        v
Drawing surface
```

## Firmware configuration

The upstream Arduino Uno firmware has several motor-driver options. The checked-in default selects
Adafruit Motor Shield V1 and includes `AFMotor.h`. Other code paths in the upstream source include
Adafruit Motor Shield V2, serial stepper drivers, and a ULN2003-style four-wire driver arrangement.

The project parts list names L293D driver bridges and an L293D motor-driver/servo shield. The exact
board revision and software compatibility are not yet established. A board containing L293D chips is
not automatically equivalent to an Adafruit Motor Shield V1 clone; confirm the pin mapping, shift
register arrangement (if any), enable connections, and AFMotor library compatibility before using
the default build.

## Calibration and safety

The following values must be measured or calibrated for the actual machine before use:

- Machine width and height.
- Spool circumference / millimetres per motor revolution.
- Motor steps per revolution and any step multiplier.
- Maximum speed and acceleration.
- Home/reference position and carriage geometry.
- Pen-up and pen-down servo positions.

Do not power the motors until the exact motor ratings, driver current and thermal limits, power
supply, grounding, and wiring have been verified.
