# Technical notes

## 1. Plant representation

The original study uses the continuous-time linear form `x_dot = A*x + B*u`, `y = C*x + D*u`.

- States: pitch angle, yaw angle, pitch angular rate, yaw angular rate (in that order).
- Inputs: pitch and yaw motor voltages.
- Outputs: pitch and yaw angles.
- The pitch equation includes a linear restoring stiffness; both axes include viscous damping.
- The off-diagonal terms of the lower part of B represent cross-axis actuation.

The authoritative numerical implementation is the extracted original MATLAB code in `matlab/quanser_aero_plant.m`.

The original report lists motor torque constants and damping as experimentally found. The supplied files do not contain identification datasets, fit metrics, or an estimation procedure; their provenance is therefore not independently verified here.

## 2. Controller structure and configuration

| Evidence | Description |
| --- | --- |
| [MPC structure](figures/mpc_structure.png) | Two manipulated variables and two measured outputs |
| [Constraints](figures/constraints.png) | Hard input voltage limits; soft angular bounds; no hard input-rate limits |
| [Weights](figures/weights.png) | MV, MV rate, output and slack weights |
| [Scaling](figures/channel_scaling.png) | Input scale 36 V; output scales approximately 1.3963 and 5.236 rad |
| [Tuning](figures/tuning.png) | Sample time, horizons and graphical performance/estimation tuning |
| [Simulation scenario](figures/simulation_scenario.png) | 20 s nominal internal-plant test with simultaneous output pulses |

The original saved MPC Designer session is preserved unchanged. The graphical tuning settings are not reconstructed as a new controller script.

## 3. Nominal disturbance-response test

Both references are zero. The output pulse amplitudes are approximately −0.57596 rad (pitch) and +1.7453 rad (yaw), starting at t = 0 s and lasting one second. Load disturbance signals are constant at zero. The original screenshot and report indicate that unconstrained MPC and preview of measured disturbances were disabled.

The [response plot](../results/disturbance_response.png) shows:

- Voltage commands reach approximately ±18 V in the early transient.
- Pitch and yaw responses cross zero and exhibit transient excursions on the opposite side.
- Both converge visually toward zero, without sustained oscillations in the plotted window.

The plot is a screenshot, not raw time-series data. Exact settling time, overshoot percentage, RMS error, constraint violation counts, and computation time are not available. A formal settling-time threshold and raw logged signals are required for quantitative validation.

## 4. Source consistency and interpretation

The original `.mlx` is retained for provenance; its claims are not silently edited. In particular:

- The printed body inertia exponent in the prose appears inconsistent with the code. The code expression evaluates to approximately 2.1352e-4 kg m².
- The text lists pitch stiffness as 0.037465, while the code uses 0.037463; the extracted script preserves the implemented value.
- The original conclusion describes no overshoot, but the plot visibly shows sign reversal and subsequent transient excursions.
- The original 2–4 s recovery claim is qualitative, not a formally defined settling-time result.
- The nominal internal-plant experiment does not establish robustness to plant-model mismatch or large-angle nonlinear physical dynamics.
- Soft output constraints are optimization bounds, not a physical safety guarantee.

## 5. Evidence boundary

This study documents simulation-based modelling, MPC configuration and nominal disturbance response on an educational two-axis plant. No raw hardware data, firmware, Simulink `.slx` model, parameter-identification dataset, or physical test video was provided with these files. Those are not included or claimed here.

The original MATLAB live script and MPC Designer session were copied byte-for-byte. The plant `.m` file was extracted from the live script's code cell. MATLAB was not available in the packaging environment, so execution and replay remain unverified.
