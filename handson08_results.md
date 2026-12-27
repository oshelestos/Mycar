# Lecture 08 — Adaptive Cruise Control and Emergency Braking

Author: Oleksandr Shelestov

## Step 01 — Adaptive Cruise Control

| Scenario | Minimum gap [m] | Settled gap error [m] | Result |
|---|---:|---:|---|
| Constant | 38.000 | 0.0000034 | PASS |
| Follow | 30.917 | 0.222 | PASS |
| Switch | 38.121 | 0.228 | PASS |

All 21 ACC checks passed.

The controller maintained the desired following distance
without exceeding the selected speed. Both requested and
measured acceleration remained within the required limits.

## Step 02 — Autonomous Emergency Braking

| Scenario | Minimum gap [m] | Result |
|---|---:|---|
| CCRs 10 | 3.125 | PASS |
| CCRs 20 | 3.932 | PASS |
| CCRs 30 | 3.870 | PASS |
| CCRs 40 | 1.834 | PASS |
| CCRs 50 | 3.072 | PASS |
| CCRm 50 | 2.450 | PASS |
| CCRm 80 | 1.491 | PASS |
| CCRb 12/2 | 0.965 | PASS |
| CCRb 12/6 | 8.663 | PASS |
| CCRb 40/2 | 4.252 | PASS |
| Normal following | 30.917 | PASS |

Unnecessary braking samples: 0
Unnecessary warning samples: 0

All 14 AEB checks passed.

## Step 03 — Validation

| System | Passed checks | Total checks |
|---|---:|---:|
| ACC | 21 | 21 |
| AEB | 14 | 14 |
| Total | 35 | 35 |

The validation script is included in validate_lecture08.jl.

## Conclusion

The ACC controller successfully maintains the selected
speed and following distance under different driving
conditions.

The AEB controller prevents collisions in all tested
scenarios and does not interfere with normal ACC operation.

All mandatory requirements were met.

## Model source

The controllers are based on the instructor's reference
implementation, adapted to the local mycar project and
verified using the provided validation script.