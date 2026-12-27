# Lecture 07 — Radar, Camera and Sensor Fusion

## Step 01 — Radar

| Parameter | RMS error |
|---|---:|
| Range, seed 1 | 0.4058 m |
| Range, seed 2 | 0.3893 m |
| Range rate, seed 1 | 0.0973 m/s |

Changing the random seed affects individual radar
measurements, but the overall accuracy remains similar.

## Step 02 — Camera

| Sensor | Near RMS [m] | Far RMS [m] |
|---|---:|---:|
| Radar | 0.3829 | 0.4066 |
| Camera | 0.1589 | 4.4489 |

The camera provides better distance measurements at
short range, while radar maintains more consistent
accuracy over longer distances.

## Step 03 — Sensor fusion

| Parameter | Result |
|---|---:|
| Overall tracking RMS | 0.1833 m |
| Close-range tracking RMS | 0.0726 m |
| Camera gain at 10 m | 0.3193 |
| Camera gain at 20 m | 0.1391 |
| Camera gain beyond 40 m | 0.0053 |
| Camera/radar gain crossover | Between 22 and 23 m |

The Kalman filter relies more on the camera at short
distances and gives greater weight to radar measurements
as the distance increases.

## Step 04 — Doppler velocity

| Parameter | Without Doppler | With Doppler |
|---|---:|---:|
| Distance RMS [m] | 0.1833 | 0.0404 |
| Range-rate RMS [m/s] | 0.5857 | 0.0942 |
| Mean camera gain | 0.2575 | 0.0418 |

Adding radar velocity measurements reduced the distance
estimation error by approximately 78% and the relative
velocity error by approximately 84%.

## Step 05 — Camera dropout

Camera dropout period: 12–14.5 s.

| Parameter | Result |
|---|---:|
| Uncertainty before dropout | 0.0710 m |
| Uncertainty at the end of dropout | 0.2008 m |
| Uncertainty after recovery | 0.0726 m |
| RMS during dropout | 0.1925 m |
| RMS without dropout in the same interval | 0.0409 m |

During the camera failure, estimation uncertainty
increases. However, the system continues tracking
the target using radar measurements.

## Conclusion

The simulations demonstrate the advantages of combining
radar and camera measurements in a vehicle tracking
system.

The camera is more useful at short distances, while
radar provides more consistent measurements at longer
distances. Adding Doppler velocity significantly improves
tracking accuracy.

Sensor fusion also allows the system to continue operating
during a temporary camera failure, although with reduced
accuracy.

All simulations completed successfully.

## Model source

The models are based on the instructor's Lecture 07
reference implementation, adapted to the local mycar
project and verified through simulation.