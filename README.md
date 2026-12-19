<div align="center">

# 🎧 Audio Signal Processing & Noise Filtering Pipeline

**A MATLAB-based Signals & Systems project demonstrating noise injection, zero-phase Butterworth denoising, spectral analysis, convolution smoothing, pitch-preserving time scaling, and time shifting.**

![MATLAB](https://img.shields.io/badge/MATLAB-R2020a%2B-0076A8?style=for-the-badge&logo=mathworks&logoColor=white)
![Signal Processing](https://img.shields.io/badge/Toolbox-Signal%20Processing-FF6F00?style=for-the-badge)
![Audio Toolbox](https://img.shields.io/badge/Toolbox-Audio%20Toolbox-4CAF50?style=for-the-badge)
![Course](https://img.shields.io/badge/ECE2-Signals%20%26%20Systems-6A1B9A?style=for-the-badge)

[Pipeline Overview](#-pipeline-overview) •
[Frequency Strategy](#-frequency-domain-filtering-strategy) •
[Scripts Comparison](#-scripts-comparison) •
[Interactive Deep Dive](#-interactive-script-deep-dive) •
[Parameter Tuning](#-parameter-tuning-guide) •
[Quick Start](#-quick-start) •
[Code Review Notes](#-code-review--known-issues)

</div>

---

## 📌 About the Project

This project implements an end-to-end **audio signal processing pipeline in MATLAB**, mirroring stages found in real-world audio systems such as mobile communications, digital assistants, audio editors, and multimedia applications.

Starting from a clean recording (`audio_clean.wav`), the pipeline:
1. Synthesizes **high-frequency additive white Gaussian noise** to create a degraded signal (`audio_noisy.wav`).
2. Visualizes signals in both the **time domain** and **frequency domain (FFT)**.
3. Removes noise using a **zero-phase Butterworth low-pass filter** (`filtfilt`).
4. Measures residual distortion via the **error signal** and **error power**.
5. Optionally applies **time-domain convolution smoothing** (5-point moving average).
6. Performs **pitch-preserving time scaling** (`stretchAudio`).
7. Demonstrates **continuous-time shifting** via linear interpolation (`interp1`).

---

## 🔄 Pipeline Overview

```mermaid
flowchart LR
    A["🎵 audio_clean.wav"] --> B["Noising.m<br/>White Noise + 6th-order<br/>HPF (fc = 5500 Hz)"]
    B --> C["🔊 audio_noisy.wav"]
    C --> D["Time & FFT Analysis<br/>Clean vs Noisy"]
    D --> E["Butterworth LPF<br/>fc = 5000 Hz (filtfilt)"]
    E --> F["Error Analysis<br/>e(t) = x_filt - x_clean"]
    E --> G["Moving Average Conv<br/>h = ones(1,5)/5<br/>(Denoising2.m)"]
    E --> H["Time Scaling<br/>stretchAudio(x_filt, a=2)<br/>Pitch Preserved"]
    E --> I["Time Shifting<br/>interp1, tau = 0.4 s"]
```

---

## 📊 Frequency-Domain Filtering Strategy

The noise generator restricts white noise to frequencies **above 5500 Hz**, while the denoising stage attenuates frequencies **above 5000 Hz** using zero-phase filtering (`filtfilt`, which passes forward and backward to eliminate phase distortion and double the effective filter order).

```mermaid
flowchart LR
    subgraph Spectrum["Frequency Spectrum Allocation (0 Hz → fs/2)"]
        direction LR
        S1["🟢 Desired Audio<br/>0 Hz – 5000 Hz<br/>(Preserved by LPF)"]
        S2["🟡 Guard Band<br/>5000 Hz – 5500 Hz<br/>(Transition Zone)"]
        S3["🔴 Injected Noise<br/>5500 Hz – fs/2<br/>(6th-order HPF)"]
    end
    S1 --- S2 --- S3
```

| Stage | Filter Type | Order | Cutoff ($f_c$) | Implementation | Phase Behavior |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **Noise Generation** (`Noising.m`) | Butterworth High-Pass | `6` | `5500 Hz` | `butter` + `filtfilt` | Zero-phase |
| **Denoising** (`Denoising.m`) | Butterworth Low-Pass | `5` | `5000 Hz` | `butter` + `filtfilt` | Zero-phase |
| **Denoising** (`Denoising2.m`) | Butterworth Low-Pass | `2` | `5000 Hz` | `butter` + `filtfilt` | Zero-phase |
| **Smoothing** (`Denoising2.m`) | Moving Average FIR | `5-tap` | Low-pass smoothing | `conv(x, h, 'same')` | Linear-phase (centered) |

---

## ⚖️ Scripts Comparison

Both `Denoising.m` and `Denoising2.m` run the denoising pipeline, with a few key differences:

| Feature | `Denoising.m` | `Denoising2.m` |
| :--- | :---: | :---: |
| Sampling rate mismatch check (`fs_clean ~= fs_noisy`) | ❌ | ✅ |
| Clean vs. Noisy time & FFT plots | ✅ | ✅ |
| Butterworth LPF order (`fc = 5000 Hz`) | `5th-order` | `2nd-order` |
| Zero-phase filtering (`filtfilt`) | ✅ | ✅ |
| Error signal & error power calculation | ✅ | ✅ |
| Moving-average convolution smoothing (`h = ones(1,5)/5`) | ❌ | ✅ |
| Mono conversion before convolution | N/A | ✅ |
| Time- & frequency-domain plots for convolution | ❌ | ✅ |
| Pitch-preserving time scaling (`a = 2`) | ✅ | ✅ |
| Time shifting via linear interpolation (`tau = 0.4 s`) | ✅ | ✅ |

---

## 🔍 Interactive Script Deep Dive

Click any section below to expand its exact mathematical model, parameters, and workflow.

<details>
<summary><b>1️⃣ <code>Noising.m</code> — High-Frequency Noise Injection</b></summary>

Generates zero-mean Gaussian white noise matching the dimensions of `audio_clean.wav`, shapes it with a 6th-order high-pass Butterworth filter above `5500 Hz`, scales it by `0.025`, adds it to the clean audio, plays it, and exports `audio_noisy.wav`.

**Signal Model:**

$$y_{\text{noisy}}[n] = y[n] + 0.025 \cdot \left(h_{\text{HP}} * w\right)[n]$$

**Key Parameters:**
- `fc = 5500` Hz (high-pass cutoff)
- Normalized cutoff: $W_n = \frac{f_c}{f_s / 2}$
- Noise amplitude gain: `0.025`
- Output file: `audio_noisy.wav`

```matlab
fc = 5500;
[b, a] = butter(6, fc/(fs/2), 'high');
highNoise = 0.025 * filtfilt(b, a, noise);
y_noisy = y + highNoise;
audiowrite("audio_noisy.wav", y_noisy, fs);
```

</details>

<details>
<summary><b>2️⃣ Time & Frequency Domain Analysis (FFT)</b></summary>

Both `Denoising.m` and `Denoising2.m` compute the centered Discrete Fourier Transform using `fft` and `fftshift` to compare the clean and noisy signals side-by-side in a `2×2` `tiledlayout`.

**Frequency Axis Mapping:**

$$f = \left(-\frac{N}{2}, -\frac{N}{2}+1, \dots, \frac{N}{2}-1\right) \cdot \frac{f_s}{N}$$

**What to look for in the plots:**
- **Time domain:** Clean waveform envelope vs. high-frequency fuzz added across the noisy signal.
- **Frequency domain:** Elevated spectral energy above `5500 Hz` in the noisy magnitude spectrum.

</details>

<details>
<summary><b>3️⃣ Zero-Phase Butterworth Denoising & Error Analysis</b></summary>

Applies a low-pass Butterworth filter with cutoff `fc = 5000 Hz` using `filtfilt` so the signal experiences zero phase distortion.

- `Denoising.m` uses a **5th-order** filter (sharper roll-off around 5000 Hz).
- `Denoising2.m` uses a **2nd-order** filter (gentler roll-off, softer attenuation).

**Error Signal & Mean Squared Error Power:**

$$e[n] = x_{\text{filt}}[n] - x_{\text{clean}}[n]$$

$$P_e = \frac{1}{N} \sum_{n=0}^{N-1} \sum_{c} e_c^2[n]$$

*(Note: `Denoising.m` and `Denoising2.m` divide by `length(errorSignal)`, which gives the sum of channel error powers for stereo audio.)*

</details>

<details>
<summary><b>4️⃣ Moving-Average Convolution Smoothing (<code>Denoising2.m</code>)</b></summary>

Converts stereo audio to mono using `mean(x_filt, 2)`, then convolves with a uniform 5-point moving average kernel using `'same'` to preserve signal length.

**Impulse Response:**

$$h[n] = \frac{1}{5} \begin{bmatrix} 1 & 1 & 1 & 1 & 1 \end{bmatrix}$$

**Output:**

$$x_{\text{conv}}[n] = (x_{\text{filt,mono}} * h)[n]$$

Plots both time-domain and frequency-domain comparisons against `x_filt_col` to visualize how moving-average smoothing acts as an additional mild low-pass filter.

</details>

<details>
<summary><b>5️⃣ Pitch-Preserving Time Scaling (<code>stretchAudio</code>)</b></summary>

Uses MATLAB's Audio Toolbox `stretchAudio` function with scale factor `a = 2` to change playback duration **without shifting the pitch**, then compares both time-domain length and FFT spectra before and after scaling.

```matlab
a = 2;
y_stretch = stretchAudio(x_filt, a);
t_stretch = (0:length(y_stretch)-1)/fs;
```

- `a > 1`: stretches audio (slower, longer duration)
- `a < 1`: compresses audio (faster, shorter duration)

</details>

<details>
<summary><b>6️⃣ Time Shifting via Linear Interpolation</b></summary>

Converts the filtered signal to mono if stereo, shifts the time axis by `tau = 0.4` seconds, and resamples with `interp1` using zero padding outside the original time bounds.

**Transformation:**

$$x_{\text{shifted}}(t) = x_{\text{original}}(t - \tau), \quad \tau = 0.4\text{ s}$$

```matlab
t_shifted = t - tau;
x_shifted = interp1(t, x_original, t_shifted, 'linear', 0);
```

- `tau > 0`: delays the signal (shifts right)
- `tau < 0`: advances the signal (shifts left)

</details>

---

## 🎛️ Parameter Tuning Guide

Experiment with these parameters directly in the scripts to observe their effect on sound quality and spectra:

| Parameter | File(s) | Current Value | Effect of Increasing | Effect of Decreasing |
| :--- | :--- | :---: | :--- | :--- |
| `fc` (HPF) | `Noising.m` | `5500 Hz` | Noise concentrated higher; easier to filter | Noise overlaps speech/music band |
| Gain | `Noising.m` | `0.025` | Louder hiss, lower SNR | Cleaner noisy signal, higher SNR |
| `fc` (LPF) | `Denoising.m`, `Denoising2.m` | `5000 Hz` | More brightness, more residual noise | Stronger noise removal, muffled audio |
| Filter order | `Denoising.m` / `Denoising2.m` | `5` / `2` | Steeper cutoff transition | Gentler, smoother roll-off |
| `h` length | `Denoising2.m` | `5` samples | Stronger smoothing, duller highs | Less smoothing, closer to `x_filt` |
| `a` | `Denoising.m`, `Denoising2.m` | `2` | Slower playback (longer signal) | Faster playback (shorter signal) |
| `tau` | `Denoising.m`, `Denoising2.m` | `0.4 s` | Longer initial silence / delay | Shorter delay (negative = advance) |

---

## 📁 Project Structure

```text
Noise-filtering-Project-/
├── audio_clean.wav                    # Original clean input audio
├── audio_noisy.wav                    # Generated noisy audio (output of Noising.m)
├── Noising.m                          # Adds high-frequency (>5500 Hz) noise
├── Denoising.m                        # Pipeline with 5th-order Butterworth LPF
├── Denoising2.m                       # Pipeline with 2nd-order LPF + fs check + convolution
├── Project documentation.pptx         # Project documentation slides
├── Project documentation .pdf.pptx    # Duplicate documentation presentation
├── final_presentation[1].pptx         # Final presentation deck
├── Audio-Signal-Processing-Pipeline-Denoising-Time-Scaling-and-Time-Shifting_(1)[1].pptx
└── README.md                          # Project documentation
```

---

## 🚀 Quick Start

### Prerequisites

| Requirement | Purpose |
| :--- | :--- |
| **MATLAB** (R2020a or newer recommended) | Core runtime, `audioread`, `fft`, `conv`, `interp1` |
| **Signal Processing Toolbox** | `butter`, `filtfilt` |
| **Audio Toolbox** | `stretchAudio` |

### Run Checklist

- [ ] **1.** Resolve the Git merge conflict markers in `Noising.m`, `Denoising.m`, and `Denoising2.m` (see [Code Review Notes](#-code-review--known-issues)).
- [ ] **2.** Open MATLAB and set the working directory to the repository root.
- [ ] **3.** *(Optional)* Regenerate the noisy audio file:
  ```matlab
  run('Noising.m')
  ```
- [ ] **4.** Run either denoising pipeline:
  ```matlab
  run('Denoising.m')    % 5th-order Butterworth LPF
  % or
  run('Denoising2.m')   % 2nd-order Butterworth LPF + convolution smoothing
  ```
- [ ] **5.** Inspect the generated time-domain and frequency-domain figures and compare audio playback at each stage.

---

## 🛠️ Code Review & Known Issues

<details>
<summary><b>Click to view detailed code review findings</b></summary>

During the review of all `.m` files, the following issues were identified:

1. **⚠️ Unresolved Git merge conflict markers (blocking):**
   `Noising.m`, `Denoising.m`, and `Denoising2.m` currently contain `<<<<<<< HEAD`, `=======`, and `>>>>>>> 10b713c17fb222ae97035e2ec8565690a2181cec` markers. Both sides of each conflict are identical, but MATLAB will fail with a syntax error until the markers are removed.
2. **Duplicate Time-Scaling block:**
   Both `Denoising.m` and `Denoising2.m` repeat the `%% Time Scaling (Speed Up / Slow Down) - Pitch Preserved` section twice back-to-back, causing `stretchAudio` and `soundsc` to run twice unnecessarily.
3. **Overlapping audio playback:**
   Several `soundsc` calls execute without a `pause(length(sig)/fs)` between them, so playback stages overlap when running the full script at once (stepping section-by-section with `Ctrl+Enter` avoids this).
4. **Filter order difference:**
   `Denoising.m` uses a `5th-order` Butterworth filter while `Denoising2.m` uses a `2nd-order` filter.
5. **Minor cleanup:**
   - Odd-length signals shift the frequency vector `(-n/2:n/2-1)*(fs/n)` by half a bin.
   - Typo in comments (`%dd to the audio` in `Noising.m`, `F-Domian` in both denoising scripts).
   - `Project documentation .pdf.pptx` and `Project documentation.pptx` have identical file sizes (2,381,000 bytes) and appear to be duplicates.

</details>

---

<div align="center">

Made for **ECE2 — Signals and Systems** • [View Repository](https://github.com/ahmeddeyaa04/Noise-filtering-Project-)

</div>
