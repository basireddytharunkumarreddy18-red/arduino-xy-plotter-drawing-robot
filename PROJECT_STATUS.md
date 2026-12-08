# Project status

## Archive status

This repository documents a previously built Arduino drawing robot and identifies the upstream
software the builder reports using. The original development laptop is no longer available, but
the relevant public Polargraph source repositories have been identified.

## Software sources identified

- Desktop controller: `euphy/polargraphcontroller`, release tag `2017-11-01-20-30`.
- Arduino Uno firmware: `euphy/polargraph_server_a1`, Polargraph Server A1.
- These are separate upstream projects by Sandy Noble, not original software authored for this build.
- Run `scripts/import_upstream_polargraph.sh` to copy their public source into `software/` and `firmware/`.
- Keep all upstream copyright and GPL-3.0 notices intact.

## Hardware evidence available

The author's parts sheet records two NEMA 17 stepper motors, two STEMROBO L293D driver bridges,
one L293D motor-driver/servo shield for Arduino, one TowerPro SG90 servo, a timing belt and pulley,
a whiteboard, a 3D-printed pen holder, and club-supplied jumper wires.

## Details requiring verification

- Exact L293D shield model and whether it is compatible with the firmware's Adafruit Motor Shield V1 / AFMotor configuration.
- Whether the separate L293D bridge modules were used in addition to or instead of the shield.
- Exact NEMA 17 motor model, phase current, coil wiring, and supply rating.
- Actual pin mapping and servo connection (upstream firmware defaults to D9 for pen lift).
- Actual mechanical geometry and whether the final robot used the two-line Polargraph carriage arrangement.
- Machine dimensions, spool/revolution calibration, steps per revolution, speed, acceleration, and pen-up/down positions.
- Confirmation that the imported firmware was compiled and tested on the physical machine.

## Integrity rule

Do not claim the upstream code was authored by the project builder. Do not claim the stock firmware
was tested on this L293D hardware until compatibility and physical operation have been confirmed.
Any modifications must be labelled and documented separately from the upstream code.
