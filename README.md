# Quanser AERO — Model Predictive Control for Pitch and Yaw Stabilization

**Author:** Nathan Romany Fares  
**Project type:** Academic control engineering project | MATLAB / MPC Designer  
**Validation:** Closed-loop simulation against the controller's internal plant model

A constrained, multivariable Model Predictive Control (MPC) study of the two-axis Quanser AERO laboratory system. The project develops a nominal linear state-space plant with cross-axis actuator coupling, configures an MPC in MATLAB, and evaluates its response to simultaneous pitch and yaw output disturbances.

## Technical Report

The full technical report includes system modeling,
state-space formulation, MPC configuration, constraint
handling, controller tuning, and disturbance rejection
simulation results.

[**Read the Full Technical Report (PDF)**](docs/Quanser_AERO_MPC_Technical_Report.pdf)

The report is available in PDF format for convenient
viewing without MATLAB, including on mobile devices.

For clarifications regarding simulation results and
model limitations, see the [Technical Notes](docs/technical_notes.md).


## Results at a glance

![Input voltage and angular response of the simulated Quanser AERO plant](results/disturbance_response.png)

*Original MPC Designer simulation: motor voltage commands (left) and angular responses (right). The plant is simulated, not physical hardware.*

- Both angular outputs return close to their zero references after the pulse disturbances.
- Motor commands reach the configured voltage limits during the initial transient, then converge close to zero.
- The response exhibits sign reversals and transient overshoot; there is no visible sustained oscillation over the 20-second run.
- The original report describes a 2–4 s recovery. This is a qualitative estimate, not a settling-time measurement with a specified error band. Small residual transients are visible beyond 4 s.

## Technical scope

- Physical parameter-based inertia and linear state-space modelling.
- Two-input, two-output (MIMO) modelling of pitch and yaw, including cross-axis actuation.
- Constrained linear MPC configuration and tuning in MPC Designer.
- Input and output scaling, control-rate weighting, and soft output constraints.
- Nominal closed-loop disturbance-response evaluation.

## Controller configuration

| Parameter | Value |
| --- | --- |
| Manipulated variables | Pitch and yaw motor voltages |
| Measured outputs | Pitch and yaw angular displacement |
| Sample time | 0.2 s |
| Prediction horizon | 15 samples (3 s) |
| Control horizon | 3 samples |
| Input bounds | ±18 V (both channels, hard) |
| Output bounds | Pitch ±40°, yaw ±150° (soft) |
| MV / MV rate weights | 0 / 0.1 (each channel) |
| Output weights | 0.5 (each channel) |
| Slack weight | 100,000 |

The recorded scenario uses zero references and simultaneous one-second output pulses, approximately −33° in pitch and +100° in yaw. No explicit measured or unmeasured disturbance input channel was configured in the plant. The injected output disturbances are simulation signals.

## Repository layout

```text
matlab/
  quanser_aero_plant.m                 # Code extracted from the original live script
  mpc_pitch_yaw_stabilization.mat      # Original MPC Designer session
docs/
  quanser_aero_mpc_study.mlx           # Original live script and report
  technical_notes.md                   # Model, scenario, interpretation and limitations
  figures/                             # Original controller configuration screenshots
results/
  disturbance_response.png            # Original simulation figure (PNG)
  disturbance_response_original.webp  # Separately supplied figure (WebP)
```

## Open the project

The original live script was saved in MATLAB R2025b. MATLAB with Control System Toolbox and Model Predictive Control Toolbox is required for the workflow below.

1. Clone or download this repository and open it in MATLAB.
2. Run `matlab/quanser_aero_plant.m` to construct the nominal continuous-time plant and display the state-space matrices.
3. Open the MPC Designer app and use its session-opening facility to open `matlab/mpc_pitch_yaw_stabilization.mat`.
4. Review the stored controller and simulation scenario; compare the displayed response with the figure above.
5. Open `docs/quanser_aero_mpc_study.mlx` in the Live Editor for the original project report.

The `.mat` file contains an MPC Designer session object rather than a plain numeric dataset. Its MATLAB execution and exact replay have not been independently verified during repository packaging.

## Engineering evidence

See [technical notes](docs/technical_notes.md) for the model equations, configuration screenshots, evidence boundaries and limitations.

This repository demonstrates model-based control design and nominal simulation. It does **not** claim physical hardware commissioning, measured real-world disturbance rejection, embedded deployment, or robustness to unmodelled dynamics. Those would require separate experimental evidence.

## Attribution

Original academic project and supplied MATLAB files: Nathan Romany Fares. Quanser AERO and MathWorks product names identify the tools and educational platform used. No redistribution license is asserted for third-party material.
