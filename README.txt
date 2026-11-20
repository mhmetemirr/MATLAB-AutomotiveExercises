# Battery / Thermal Temperature Analysis

A MATLAB script that reads time-series temperature measurements from a text file, calculates key thermal statistics, checks threshold exceedances, and plots the temperature profile over time.

## Input Data Format
The script expects a space-separated text file named `sicaklik_verisi.txt` in the same working directory, with a header on the first line:

```text
Zaman_s Sicaklik_C
0 26.5
5 29.0
```

## What the Script Does
- Reads `Zaman_s` and `Sicaklik_C` columns using `fopen`, `fgetl`, and `fscanf`.
- Computes mean temperature, peak temperature, and temperature change between the first and last measurement.
- Counts measurements exceeding `45.0 °C` using logical indexing (`sum(...)`).
- Plots temperature (`°C`) against time (`s`) with grid and axis labels.

## How to Run
1. Place `sicaklik.m` and `sicaklik_verisi.txt` in the same MATLAB folder.
2. Set that folder as the **Current Folder** in MATLAB.
3. Run `sicaklik` in the Command Window or Editor.