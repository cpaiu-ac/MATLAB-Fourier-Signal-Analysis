# MATLAB-Fourier-Signal-Analysis
# MATLAB Signal Processing: Fourier Harmonic Analysis & Optimal Approximation

## 📌 About the Project
This repository contains a comprehensive MATLAB implementation for the harmonic analysis and optimal approximation of periodic signals using Fourier series. Developed as part of a Systems Engineering curriculum, this project bypasses high-level built-in functions to manually implement the underlying mathematical concepts, demonstrating a strong foundation in numerical methods and signal processing. 

## ⚙️ Core Features
* **Fourier Series Variations:** Computes both the Trigonometric and the Polar (Cosine) Fourier series for a given signal.
* **Optimal Approximation:** Automatically determines the optimal approximation order of the signal by calculating and minimizing the distance (error) between the original and the approximated signal.
* **Custom Numerical Integration:** Implements the generalized Simpson's rule (1/3 and 3/8) from scratch for precise numerical integration of sampled signals.
* **Orthogonal Polynomials:** Generates sets of modified orthogonal Fourier trigonometric and cosine polynomials defined over a specific time interval.
* **Spectral Visualization:** Plots the original vs. approximated signal, the distance error curve, and the spectral coefficients (Amplitude and Phase spectrums).

## 🛠️ Tech Stack & Concepts
* **Language:** MATLAB
* **Mathematical Methods:** Fourier Transform, Simpson's Integration Rule, Orthogonal Polynomials, Signal Error/Distance Calculation.
* **Use Cases:** Signal filtering, data processing, and system identification.

## 📁 Repository Structure
* `Analiza_armonica_trig.m` / `Analiza_armonica_cos.m` - Main scripts running the trigonometric and polar Fourier approximations.
* `a_fourier_tr.m` / `a_fourier_cos.m` - Core functions computing the Fourier coefficients and the signal approximant.
* `simpson.m` - Custom implementation of Simpson's rule for numerical integration.
* `fourier.m` - Generates the modified Fourier trigonometric polynomials.
* `convert_trig2cos.m` - Converts a trigonometric Fourier series into a cosine series.
* `distanta.m` - Calculates the error distance between two signals.
* `Semnal_1.m` - Test script generating a sawtooth ("dinte de ferastrau") signal.
