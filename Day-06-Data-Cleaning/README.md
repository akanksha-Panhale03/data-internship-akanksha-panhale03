# Day 06 – Data Cleaning

**Folder Name:** `Day-06-Data-Cleaning`

## Overview

This folder contains practical work based on Data Cleaning completed as part of the Data Analytics and Data Science Internship.

The objective of this task is to identify and correct errors, missing values, duplicate records, and inconsistencies in a dataset to improve data quality.

## Topics Covered

- Introduction to Data Cleaning
- Missing Values
- Duplicate Records
- Incorrect Data Types
- Inconsistent Text Values
- Incorrect Values
- Outlier Identification
- Data Standardization

## Dataset Information

**Dataset Name:** Sample Superstore

| Particulars | Before Cleaning | After Cleaning |
|---|---:|---:|
| Total Rows | 9,994 | 9,977 |
| Total Columns | 13 | 13 |
| Missing Values | 0 | 0 |
| Duplicate Rows | 17 | 0 |
| Postal Code Data Type | Integer | String |

## Pandas Functions Used

| Function | Description |
|---|---|
| `isnull()` | Identifies missing values. |
| `fillna()` | Fills missing values. |
| `dropna()` | Removes rows with missing values. |
| `duplicated()` | Identifies duplicate records. |
| `drop_duplicates()` | Removes duplicate records. |
| `astype()` | Changes data types. |
| `replace()` | Replaces existing values. |
| `to_numeric()` | Converts values into numeric format. |

## Data Cleaning Process

1. Loaded the Sample Superstore dataset.
2. Identified missing values.
3. Counted duplicate records.
4. Checked and corrected data types.
5. Standardized text values.
6. Removed duplicate records.
7. Checked the cleaned dataset.

## Folder Structure

```text
Day-06-Data-Cleaning/
│
├── README.md
├── Data_Cleaning.ipynb
├── SampleSuperstore.csv
└── Cleaned_SampleSuperstore.csv
```

## Tools and Libraries Used

- Python
- Pandas
- NumPy
- Jupyter Notebook
- Google Colab

## Learning Outcomes

- Understood the importance of data cleaning.
- Learned how to identify missing values and duplicates.
- Practiced correcting data types.
- Learned how to standardize inconsistent values.
- Improved data quality using Pandas functions.
- Understood the difference between raw and cleaned datasets.

## Conclusion

This task helped me understand the importance of data cleaning in Data Analytics. I learned how to identify and remove duplicate records, check missing values, correct data types, and prepare a clean dataset for further analysis and visualization.
