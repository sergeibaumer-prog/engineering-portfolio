# Engineering portfolio

Six coursework projects from TalTech Virumaa College. Each example pairs a drawing or calculation with a check that determines what can be concluded from it.

[View drawings and diagrams on LinkedIn](https://www.linkedin.com/in/sergei-baumer/overlay/1797457454495/single-media-viewer/?profileId=ACoAAG1s8l4Bg2jgF6TG2A76c8Npv_za7BuSa4c) · [Run the MATLAB calculations](drive_checks.m)

## 1. Electrical enclosure · AutoCAD

I drew five orthographic views and compared dimensions across projections. The front and top views share a width of **210 mm**. The two sides agree on a height of **215 mm**, and the four edge views show a depth of **40 mm**. The inner rectangle is 190 × 185 mm. The dimension differences give total clearances, but they do not establish the offset at each edge.

## 2. Desk lamp · SOLIDWORKS

In a three-person team project, I worked on the component model and drawings. The mounting plate has two 60 mm holes spaced 500 mm apart. The assembly report gives a mass of 19.053 kg. To assess tipping, the projection of the centre of mass would need to be compared with the support footprint in the same coordinate system.

## 3. Conveyor control · SOLIDWORKS Electrical

I traced the control supply across two sheets and compared the circuit with the parts list. The K1 auxiliary contact is parallel to S1, keeping the coil energised after the start button is released. Opening S2 interrupts the circuit.

**Review finding.** T1 supplies 24 V DC, while the listed K1 coil requires 24 V AC. The matching voltage numbers conceal a supply type mismatch. The component selection needs revision before construction.

## 4. Transformer sizing · 110/10 kV

Could a single transformer carry both bus sections during an outage after 20% load growth?

| Calculation | Result |
| --- | ---: |
| Active power | 8.0519 MW |
| Reactive power | 3.9226 MVAr |
| Apparent power, √(P² + Q²) | 8.9566 MVA |
| Demand after growth | 10.7479 MVA |
| Spare capacity on one 12.5 MVA transformer | 1.7521 MVA |

Of the three ratings considered (10, 12.5 and 16 MVA), **12.5 MVA** is the smallest that covers this load. The study uses two units with separate bus sections and a normally open tie. This check covers steady-state loading only.

## 5. Five-tonne hoist · MATLAB

Two rope segments support the load. With a 0.60 m drum and a 14∶1 gearbox, the motor turns at +222.82 rpm while lifting at 0.25 m/s and −401.07 rpm while lowering at 0.45 m/s. Reversing the motion changes the sign of speed. The reflected load inertia stays at **0.5740 kg·m²** because it depends on the square of the transmission ratio. Rotating hardware adds further inertia.

## 6. Pneumatic lift and transfer · 24 V DC relay control

| Input | Cylinder motion | Effect |
| --- | --- | --- |
| S0 and B3 | 1A1 extends | Lift the workpiece |
| B2 | 2A1 extends | Transfer the workpiece |
| B4 | 1A1 retracts | Lower the lift |
| B1 | 2A1 retracts | Return the pusher |

The bistable valve holds its last position after the initiating signal drops out. I traced continuous operation from the circuit diagram. The lab documented the basic cycle without timing or force measurements.
