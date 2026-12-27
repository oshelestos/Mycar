
# Lecture 06 — CAN Bus

## Braking distance

| Configuration | Distance [m] |
|---|---:|
| Direct wiring | 28.185 |
| Ideal CAN bus | 28.185 |
| Regenerative braking message | 28.185 |
| Real CAN bus, 10 ms | 29.056 |
| Real CAN bus, 20 ms | 30.018 |
| Real CAN bus, 40 ms | 30.442 |

## CAN bus load

| Bitrate [kbit/s] | Bus load [%] | Maximum response time [ms] |
|---:|---:|---:|
| 500 | 13.45 | 1.48 |
| 250 | 26.90 | 2.96 |

## CAN validation

- Missing regenerative braking transmitter: corrected.
- Duplicate CAN transmitter: removed.
- Both CAN configuration checks passed.

## Conclusion

The ideal CAN bus replaces individual signal wires without
affecting the braking distance.

Increasing the CAN message period from 10 ms to 40 ms
increased the stopping distance from 29.056 m to 30.442 m.
Keeping the main braking control loop local reduces its
dependence on communication delays.

Reducing the bitrate from 500 kbit/s to 250 kbit/s doubled
both the bus load and the maximum message response time.

The simulation results agree with the reference values
provided in Lecture 06.
