# Hardware and bill of materials

This bill of materials is transcribed from the parts spreadsheet supplied by the project author. It records the components the author says were used for the build. Some prices and quantities were not recorded, and the pen-holder description is partly cut off in the screenshot.

## Components recorded by the author

| Component | Recorded product / description | Price shown | Quantity / source | Reference |
|---|---|---:|---|---|
| Stepper motor | NEMA 17 high-torque stepper motor | ₹1,000 | 2 | Robokits India product was named in the sheet; its URL was not visible |
| Motor driver | STEMROBO L293D motor-driver bridge | ₹176 | 2 | [Amazon India product](https://www.amazon.in/dp/B096MHS59K) |
| Servo motor | TowerPro SG90 9 g mini servo | ₹125 | 1 | [Robu.in product](https://robu.in/product/towerpro-sg90-9g-mini-servo-9-gram/) |
| Drawing surface | White board | Not recorded | 1 | — |
| Pen holder | Pen-holder item (spreadsheet label is truncated); made using a 3D printer | Not recorded | Quantity not stated | 3D printed |
| Motor-driver / servo board | L293D motor-driver servo shield for Arduino | ₹135 | 1 | [Robu.in product](https://robu.in/product/l293d-motor-driver-servo-shield-for-arduino/) |
| Wiring | Jumper wires | Not recorded | Supplied by club; quantity not stated | Club inventory |
| Motion transmission | Timing belt + pulley | ₹800 | 1 | [Amazon India product](https://www.amazon.in/dp/B0DW9L4B19) |

### Cost interpretation

The spreadsheet displays **₹2,236** as its total. That figure is the sum of the five entered price cells counted once. If those prices are unit prices, multiplying by the listed quantities gives **₹3,412** for the priced components. The spreadsheet does not make clear whether the entered prices are unit prices or line totals, so neither figure should be presented as a verified final project cost until checked with the original receipts. The white board, 3D-printed pen holder, and club-supplied jumper wires have no recorded price.

## Electrical compatibility note

The parts list includes NEMA 17 stepper motors and L293D-based driver boards. Do not assume that this pairing is electrically suitable from the component names alone. The L293D IC is specified for 600 mA output current per channel (with a 1.2 A non-repetitive peak rating); the actual driver-board thermal and power limits must also be respected. See the [Texas Instruments L293D datasheet](https://www.ti.com/lit/ds/symlink/l293d.pdf). Before reconnecting or recreating the machine, identify the exact motor model and rated phase current, identify the exact driver-board revision, and compare the motor requirements with the driver's current and thermal limits. Set up the power stage according to the relevant datasheets and test one motor at a time. The original wiring and driver settings are not available in this archive.

## Details still to verify

- Exact Arduino board model and pin mapping.
- Exact NEMA 17 motor model / nameplate rating and coil wiring.
- Which driver board controlled each motor and how the boards were interconnected.
- Motor supply voltage/current and any protection used.
- Timing-belt pitch, length, pulley tooth count, and axis geometry.
- How the pen holder was actuated by the SG90 servo.
- Frame dimensions, usable drawing area, and mechanical layout.

## Before powering a recreated build

1. Confirm the motor winding pairs using the datasheet or a meter.
2. Confirm driver-board logic and motor-supply voltage limits.
3. Check driver current limits and thermal requirements against the exact motors.
4. Verify supply polarity, grounding, and wiring before connecting power.
5. Test one axis at a time with the mechanism clear of obstructions.
6. Keep hands, cables, and loose objects away from moving parts.

This file is a parts record, not a wiring diagram or a validated electrical design.
