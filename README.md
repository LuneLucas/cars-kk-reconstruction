# CARS Spectral Reconstruction in MATLAB

A MATLAB simulation of time-domain Kramers–Kronig (KK) phase retrieval for coherent anti-Stokes Raman scattering (CARS). This project grew out of a course experiment and explores how the nonresonant background and finite spectral window affect reconstruction.

## What the simulation does

1. Combine three Lorentzian resonances at 500, 1000, and 1500 cm⁻¹ with a real, slowly varying Gaussian background to generate CARS intensity.
2. Recover phase from the square root of the intensity. Use an inverse FFT of the log-amplitude, replace its negative-time samples with those of the assumed background, then transform back to the spectral domain.
3. Recover the Raman response from the imaginary part of the reconstructed complex spectrum. Compare it with the simulated ground truth and a control that uses the known phase.

![Ground-truth and recovered phases with pointwise reconstruction error](results/phase-comparison.png)

## Run in MATLAB

Open the repository folder in MATLAB, then run:

```matlab
kkReconstructionDemo
kkErrorAnalysis();
kkBackgroundSensitivity();
```

`kkReconstructionDemo` plots the signal, time-domain function, phase comparison, and reconstruction. The analysis scripts report pointwise, regional, and peak errors and compare different background assumptions. The two functions shared by these scripts are [simulateCars.m](simulateCars.m) and [recoverKK.m](recoverKK.m).

Run `exportCarsTables` to regenerate the five CSV tables. It writes them to `error_analysis_results/` and `backgroundSensitivityResults/` in MATLAB’s current folder. The [results folder](results/) contains the reference tables and plots. For a simpler example, start with `singlePeakPhaseCheck`.

## Background sensitivity

Each run uses the same simulated intensity. Only the background supplied to phase retrieval changes.

| Reconstruction background | Full-window RMSE (a.u.) | Peak height error at 1500 cm⁻¹ |
| --- | ---: | ---: |
| Exact background | 0.607 | −3.19% |
| Uniformly scaled by +10% | 0.607 | −3.19% |
| Linear tilt from −10% to +10% across the window | 1.097 | +8.64% |
| Negative-time samples set to zero | 9.487 | −32.71% |

Uniform scaling adds a constant to the log-background, which changes only its zero-time sample. The algorithm takes that sample from the total signal, so the recovered phase stays the same. A spectral tilt changes the negative-time samples and therefore changes the recovered phase.

![Background sensitivity near the weakest simulated peak at 1500 cm⁻¹](results/background-sensitivity.png)

The experiment uses noiseless synthetic spectra over 200–3500 cm⁻¹. The [sampling and endpoint controls](results/controls.csv) show how errors change with grid spacing and endpoint extension for this simulation.

## Reference

Yuexin Liu, Young Jong Lee, and Marcus T. Cicerone. “Broadband CARS spectral phase retrieval using a time-domain Kramers–Kronig transform.” *Optics Letters* 34(9), 1363–1365 (2009). [DOI 10.1364/OL.34.001363](https://doi.org/10.1364/OL.34.001363)
