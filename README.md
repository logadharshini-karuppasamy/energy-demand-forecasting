# Energy Demand Forecasting using Time Series Models in R

## Project Overview
This project analyses short-term energy demand data in Victoria and builds forecasting models using time series techniques in R. The objective is to identify the best model and predict energy demand for the next 15 minutes.

## Dataset
- Source: Provided dataset (Victoria energy demand)
- Duration: 152 minutes (minutely data)
- Features: Energy demand values over time

## Methodology
The following models were implemented and compared:
- Linear Trend Model
- Quadratic Trend Model
- Cosine Model
- Cyclical/Seasonal Model

## Model Evaluation
Models were evaluated using:
- R-squared & Adjusted R-squared
- Residual Standard Error
- AIC (Akaike Information Criterion)
- Residual analysis and ACF plots

## Results
The **Quadratic Model** provided the best fit, capturing non-linear patterns effectively and producing the most accurate short-term forecasts.

## 🔮 Forecasting
Using the selected model, energy demand was predicted for the next 15 minutes.

## Tools & Technologies
- R Programming
- Time Series Analysis
- Data Visualization

## Project Files
- `energy_demand.R` → R code for analysis
- `Data2026.csv` → Dataset
- `Time Series Analysis Project.pdf` → Full report

## Author
Logadharshini Karuppasamy 
Master of Data Science, RMIT University
