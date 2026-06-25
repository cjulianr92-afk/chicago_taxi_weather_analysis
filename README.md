# Chicago Taxi Weather Analysis

![Python](https://img.shields.io/badge/Python-3.13-blue)
![Pandas](https://img.shields.io/badge/Pandas-2.x-blue)
![SQL](https://img.shields.io/badge/SQL-PostgreSQL-green)
![SciPy](https://img.shields.io/badge/SciPy-Hypothesis%20Testing-orange)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter)

## Project Description

This project analyzes taxi trip data in Chicago to identify patterns in ride demand, popular destinations, and the impact of weather conditions on trip duration.

The analysis combines SQL data extraction with Python-based exploratory data analysis and statistical hypothesis testing.

## Objectives

- Identify the taxi companies with the highest number of completed trips.
- Analyze the most popular destination neighborhoods.
- Evaluate whether weather conditions affect trip duration between the Loop and O'Hare International Airport.
- Perform statistical hypothesis testing using Student's t-test.

## Tools and Technologies

- Python
- Pandas
- Matplotlib
- SciPy
- Jupyter Notebook
- SQL
- Visual Studio Code

## Dataset

The project uses three datasets:

- Taxi company trip counts
- Neighborhood destination statistics
- Weather and trip duration data

## Methodology

1. Data loading and inspection
2. Data cleaning and preprocessing
3. Exploratory Data Analysis (EDA)
4. Data visualization
5. Hypothesis testing using Student's t-test
6. Interpretation of results

## Results

The analysis found statistically significant evidence that weather conditions influence the duration of trips between the Loop and O'Hare Airport during Saturdays.

The hypothesis test produced a p-value significantly lower than the significance level of 0.05, leading to rejection of the null hypothesis.

## Repository Structure


chicago_taxi_weather/
│
├── data/
├── notebooks/
├── sql/
├── images/
├── README.md
└── .gitignore


## Author

Cristian Julian Rodriguez Valbuena

Electronic Engineering Student | Data Analyst Student

Montreal, Quebec, Canada