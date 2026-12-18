# FM-Angle-Modulation-MATLAB
From-scratch MATLAB implementation of FM angle modulation without built-in modulation functions: time-domain waveforms, FFT spectra, bandwidth vs. Carson's rule, and NBFM vs. AM comparison (Part B, ECE351s, Ain Shams University, Fall 2026).
# FM Angle Modulation in MATLAB

From-scratch MATLAB implementation and spectral analysis of single-tone Frequency Modulation (FM), built **without** using built-in modulation functions (e.g., `fmmod`).  
Developed as **Part B (Angle Modulation)** of the **ECE351s — Communication Systems** course project at the Faculty of Engineering, Ain Shams University (Fall 2026).

## Role & Context

This repository isolates my contribution to a 10-student Communication Systems team project:
* **Part B — Angle Modulation:** Co-implemented with a teammate (time-domain FM synthesis, two-sided FFT spectral analysis, bandwidth comparison against Carson's rule, and NBFM vs. AM comparison).
* **Part C — System Integration:** Also contributed to end-to-end system integration in the broader group project (not included in this standalone repo).

## What the Script Covers

* Single-tone FM signal generation from first principles across narrowband and wideband regimes ($\beta = 0.2, 1.0, 5.0$) with message frequency $f_m = 20\text{ Hz}$.
* Two-sided FFT magnitude spectrum computation (normalized by $N$ with `fftshift`).
* Practical bandwidth extraction using a **1% carrier-peak threshold**, compared directly with **Carson's rule** ($BW_C = 2(\Delta f + f_m)$).
* Spectral and bandwidth comparison between **Narrowband FM (NBFM, $\beta = 0.2$)** and **Amplitude Modulation (AM, $k_a = 0.2$)**.

## Simulation Results

| Case | Modulation Index ($\beta$) | Freq. Deviation ($\Delta f$) | Significant Side Frequencies | Measured BW (1% threshold) | Carson's Rule BW |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Narrowband FM** | 0.2 | 4 Hz | 2 | 40 Hz | 48 Hz |
| **Moderate FM** | 1.0 | 20 Hz | 6 | 120 Hz | 80 Hz |
| **Wideband FM** | 5.0 | 100 Hz | 16 | 320 Hz | 240 Hz |

* **NBFM vs. AM:** For $\beta = 0.2$ and $k_a = 0.2$, both NBFM and AM occupy the same measured bandwidth of **$40\text{ Hz}$ ($= 2f_m$)**.
* **Note on FFT convention:** Spectral plots and threshold checks use the **two-sided FFT** magnitude normalized by $N$ (`fftshift`), applying the 1% threshold relative to the carrier peak amplitude.
* **Carson's rule vs. 1% threshold:** Carson's rule approximates ~98% total signal power rather than a fixed amplitude cutoff, which explains why the 1% threshold spans slightly less at $\beta = 0.2$ and widens past Carson's estimate at higher modulation indices ($\beta = 1.0, 5.0$) as additional Bessel sidebands remain above 1%.

## Plots

### Time-Domain Waveforms ($\beta = 0.2, 1, 5$)
![Time Domain Representation](my%20part/Time%20Domain%20Representation.png)

### Frequency Spectrum (Two-Sided FFT & 1% Threshold)
![Frequency Spectrum Plot](my%20part/Frequency%20Spectrum%20Plot.png)

### NBFM vs. AM Comparison
![AM vs NBFM](my%20part/AM%20vs%20NBFM.png)

## Repository Structure

```text
.
├── my part/
│   ├── Angle_Modulation.m                  # Main MATLAB script (no built-in fmmod)
│   ├── Time Domain Representation.png      # Time-domain FM waveforms
│   ├── Frequency Spectrum Plot.png         # Two-sided FFT magnitude spectra
│   ├── AM vs NBFM.png                      # NBFM (β = 0.2) vs. AM (ka = 0.2) plot
│   └── Part B Angle Modulation Report.pdf  # Standalone Part B technical report
└── README.md
```

* Standalone report: [Part B Angle Modulation Report (PDF)](my%20part/Part%20B%20Angle%20Modulation%20Report.pdf)

## How to Run

1. Clone or download this repository.
2. Open `my part/Angle_Modulation.m` in **MATLAB**.
3. Run the script to generate the time-domain, spectrum, and NBFM vs. AM figures (built-in modulation functions such as `fmmod` are not used).

## Author

**Abdullah Zohdy** — Electrical Engineering (Electronics & Communication Systems), Ain Shams University  
GitHub: [@abdullahzohdy](https://github.com/abdullahzohdy)
