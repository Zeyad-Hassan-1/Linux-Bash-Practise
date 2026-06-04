# Weather Forecasting Accuracy Practice Project

A collection of bash scripts for practicing weather data collection, processing, and accuracy analysis. This project demonstrates fundamental scripting concepts including data extraction, conditional logic, arrays, and file I/O.

## Project Overview

This is a **practice project** focused on learning shell scripting skills through building a weather forecasting accuracy tracking system. The scripts work together to:

1. Collect real-time weather data from an external API
2. Compare forecast vs. actual temperatures
3. Measure forecast accuracy and track historical data
4. Generate weekly statistics

## Scripts

### 1. `weather_etl.sh` - Weather Data Collection
**Purpose:** Extract and Load weather data

- Fetches current temperature and forecast data for Casablanca from [wttr.in](https://wttr.in) API
- Extracts current observed temperature and tomorrow's forecasted temperature
- Records data with timestamps (year, month, day) to `rx_poc.log`
- **Learning focus:** API calls with `curl`, text parsing with `grep` and `sed`, timezone handling

**Usage:**
```bash
./weather_etl.sh
```

### 2. `fc_accuracy.sh` - Forecast Accuracy Calculator
**Purpose:** Measure how accurate yesterday's forecast was

- Reads latest weather records from `rx_poc.log`
- Compares yesterday's forecast with today's actual temperature
- Calculates accuracy (difference between forecast and actual)
- Assigns accuracy rating: excellent (-1 to 1°), good (-2 to 2°), fair (-3 to 3°), or poor (>3°)
- Appends results to `historical_fc_accuracy.tsv`
- **Learning focus:** File I/O, string manipulation, conditionals, arithmetic operations

**Usage:**
```bash
./fc_accuracy.sh
```

### 3. `weekly_stats.sh` - Weekly Statistics Generator
**Purpose:** Analyze forecast accuracy over the past week

- Reads last 7 days of accuracy data from `synthetic_historical_fc_accuracy.tsv`
- Converts all accuracy values to absolute values (removes negative signs)
- Calculates minimum and maximum absolute forecast errors
- **Learning focus:** Arrays, loops, conditionals, data analysis

**Usage:**
```bash
./weekly_stats.sh
```

## Data Files

| File | Purpose |
|------|---------|
| `rx_poc.log` | Raw weather observations (date, observed temp, forecasted temp) |
| `historical_fc_accuracy.tsv` | Accuracy history with ratings (tab-separated) |
| `synthetic_historical_fc_accuracy.tsv` | Sample historical data for testing |
| `weather_report` | HTML response from weather API |
| `scratch.txt` | Temporary file used during processing |