# Forecasting Massachusetts Natural Gas Consumption

ADS-506 (Applied Time Series Analysis) Final Project, Group 6

By: Cameron Moran, Nandini Kasibhotla, and Meeki Mee

This project forecasts annual natural gas consumption in Massachusetts (million cubic feet) using data from 1997–2019. The dataset is extracted to CSV from the USGas package in R. It applies the forecasting methods covered in ADS-506 Modules 1–6.

## Repository Contents

| File | Description |
|---|---|
| `python-project.qmd` | Quarto notebook with all code, output, and commentary |
| `python-project.pdf` | Rendered notebook as PDF |
| `data/extract_to_py.r` | R script that exports the USGas dataset to CSV for use in Python |
| `data/us_total.csv` | Extracted us_total dataset from the USGas R package |
| `data/us_total_massachusetts.csv` | Massachusetts subset of us_total.csv (unused) |

## Notebook Sections

| Section | Description |
|---|---|
| Introduction | Project description |
| Load Data | Read us_total.csv and filter to Massachusetts |
| Exploratory Data Analysis (Text) | Output summary stats, missing values, outliers and KPSS stationarity tests as text |
| Exploratory Data Analysis (Visuals) | Basic time series plot, 5-year moving average, year-over-year changes, and ACF/PACF plots |
| Data Preparation | Train-Validation split and base and log-transformed sets |
| Modeling | Fit 11 models (AutoETS, AutoARIMA, TSLM, Prophet, MLP) x (original data, log data) and a Naive baseline |
| Evaluation | Training and validation accuracy (RMSE, MAE, MAPE) and validation forecast plot of models |
| Best Model | LogProphet is best model, retrain and forecast 2020–2023 with 80% and 95% intervals |
| Conclusions | Summary, model selection, limitations, next steps |

## Run

Requires Python 3.13 and [Quarto](https://quarto.org) (with TinyTeX for PDF output).

```bash
pip install numpy pandas matplotlib statsmodels statsforecast fpppy prophet neuralforecast
quarto render python-project.qmd --to pdf
```

## Data Source

Rami Krispin, [USgas](https://github.com/RamiKrispin/USgas) R package (data from the U.S. Energy Information Administration)