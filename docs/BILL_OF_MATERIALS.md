# Bill of materials

Transcribed from the project author's parts spreadsheet. Some labels are truncated and some price
semantics are ambiguous.

| Component | Recorded product / description | Quantity / source | Price shown |
|---|---|---:|---:|
| Stepper motors | NEMA 17 high-torque stepper motors | 2 | ₹1,000 |
| Motor drivers | STEMROBO L293D motor-driver bridge | 2 | ₹176 |
| Servo motor | TowerPro SG90 9 g mini servo | 1 | ₹125 |
| Drawing surface | Whiteboard | 1 | Not recorded |
| Pen holder | Pen-holder item (source label truncated); 3D printed | Quantity not stated | Not recorded |
| Motor-driver / servo board | L293D motor-driver servo shield for Arduino | 1 | ₹135 |
| Wiring | Jumper wires | Supplied by club | Not recorded |
| Motion transmission | Timing belt + pulley | 1 | ₹800 |

## Product references

- NEMA 17: Robokits India product name was visible in the spreadsheet; the URL was truncated.
- STEMROBO L293D bridge: [Amazon India](https://www.amazon.in/dp/B096MHS59K)
- TowerPro SG90: [Robu.in](https://robu.in/product/towerpro-sg90-9g-mini-servo-9-gram/)
- L293D motor-driver servo shield: [Robu.in](https://robu.in/product/l293d-motor-driver-servo-shield-for-arduino/)
- Timing belt + pulley: [Amazon India](https://www.amazon.in/dp/B0DW9L4B19)

## Cost interpretation

The spreadsheet displays ₹2,236 as its total, which is the sum of the five entered price cells counted
once. If prices are per unit, multiplying by the listed quantities gives ₹3,412 for priced items.
The spreadsheet does not say whether the prices are unit prices or line totals; verify receipts before
presenting a final project budget.

## Electrical compatibility

The upstream Polargraph Server A1 firmware defaults to an Adafruit Motor Shield V1 configuration
using `AFMotor.h`. The presence of L293D chips on a driver board does not alone prove that it uses
the Adafruit V1 pin mapping and shift-register arrangement. Confirm the exact board revision and
library before selecting a configuration.

The L293D IC is specified for 600 mA output current per channel (1.2 A non-repetitive peak). This
is not a blanket rating for every module or shield; thermal dissipation and board layout matter.
Compare the exact NEMA 17 phase-current requirement with the module's continuous-current and thermal
limits before powering the system. See the [Texas Instruments L293D datasheet](https://www.ti.com/lit/ds/symlink/l293d.pdf).

## Remaining details

- Exact Arduino Uno revision and board wiring.
- Exact motor driver model/revision and which board controlled each motor.
- Motor model, coil pairs, phase current, motor supply and logic supply.
- Whether the pen servo was connected to the shield's servo header or directly to an Arduino pin.
- Spool/pulley geometry, belt/cable routing, machine dimensions and drawing area.
