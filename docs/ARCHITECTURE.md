# System architecture

## Functional blocks

1. **Path representation** — a drawing is represented as a sequence of 2D positions or line segments.
2. **Motion planning** — desired coordinates are converted into axis commands.
3. **Embedded controller** — the Arduino sequences motor-driver control signals.
4. **Motor drivers** — driver modules supply the controlled phase current required by the stepper motors.
5. **Mechanical transmission** — belts, pulleys, cables, or spools transfer motor motion to the pen carriage.
6. **Pen mechanism** — the pen contacts or lifts from the drawing surface as required by the design.

## Kinematics

The exact coordinate-to-motor conversion is hardware dependent.

- A Cartesian belt plotter typically maps X and Y displacement to axis motion using the transmission pitch and motor step configuration.
- A two-cable plotter typically computes the required cable lengths from the pen-carriage position and fixed anchor coordinates.

The original machine geometry is not present in this archive. Do not assume a specific equation, pulley radius, steps-per-unit value, or axis sign convention until the physical build is measured.

## Control-loop concerns

A recreated firmware implementation should address:

- Coordinated movement on both axes.
- Acceleration and deceleration to reduce missed steps.
- Homing or a repeatable origin-setting procedure.
- Pen up/down actuation, if supported by the mechanical design.
- Travel limits and safe startup behavior.
- Motor-driver current limits, cooling, and an appropriately rated power supply.

These are engineering considerations for future recovery/recreation, not claims about the original firmware.
