# Linear and Non-Linear Joint Modeling with Dynamic Predictions in R

This repository contains an advanced biostatistical workflow for implementing **Joint Models for Longitudinal and Survival Data**. The project utilizes simulated data based on Renal Cell Carcinoma (RCC) colon cancer patient metrics to track biomarker trajectories over time and predict updated, patient-specific survival probabilities in real time.

## 📋 Project Overview
In clinical oncology, tracking a patient's longitudinal biomarkers (e.g., repeating blood panels or tumor metrics) is critical to predicting survival outcomes. This project builds a complete pipeline—from baseline sub models to complex multivariable non-linear joint models—culminating in **dynamic risk predictions**.

## 🛠️ Model Architecture & Frameworks

### 1. Baseline Sub models
*   **Cox Proportional Hazards Model (`coxph`):** Baseline time-to-event framework evaluating time-to-death or recurrence using clinical predictors.
*   **Linear Mixed-Effects Models (`lme`):** Tracking repeated-measures biomarker data to account for within-patient and between-patient variations over time.

### 2. Univariable Joint Models (Single Biomarker)
*   **Linear Joint Model:** Combines standard Cox and LMM frameworks, assuming a steady linear progression of the biomarker over time.
*   **Non-Linear Joint Model:** Incorporates regression **splines** into the longitudinal trajectory to capture flexible, curved, or non-monotonic biomarker pathways.

### 3. Multivariable Joint Models (Multiple Biomarkers)
*   Scales both the linear and non-linear (spline-based) shared-parameter frameworks to handle **multiple continuous biomarkers** simultaneously influencing the survival hazard.

### 4. 📊 Dynamic Predictions
*   Utilizes the fitted joint models to calculate and plot **patient-specific survival probabilities**. 
*   As new longitudinal biomarker observations are recorded for a surviving individual, the model dynamically updates their future survival curve.

## 📦 Required R Packages
The analysis is written in R and relies on the following packages. You can install them using:

```r
install.packages(c("survival", "nlme", "JM", "splines"))
```

## 📂 Dataset Context
*   **Data Source:** Simulated patient profiles modeled closely after standard **RCC (Renal Cell Carcinoma) / Colon Cancer** clinical registries.
*   **Longitudinal Data:** Repeatedly measured continuous tumor or blood-based biomarkers.
*   **Survival Data:** Time-to-event outcomes incorporating right-censoring flags.
