# Day 12 – Seaborn and Advanced Exploratory Data Analysis (EDA)

## 📌 Overview

This task focuses on Exploratory Data Analysis (EDA) using Python, Pandas, Matplotlib, and Seaborn.

EDA helps us understand a dataset by identifying patterns, distributions, relationships, and outliers through statistical analysis and visualizations.

For this task, I performed EDA on the Mushroom dataset using different types of plots.

## 🎯 Objectives

- Understand different types of Seaborn plots.
- Perform exploratory data analysis.
- Analyze numerical and categorical features.
- Identify outliers and data distributions.
- Understand correlations between numerical variables.
- Write observations based on visualizations.

## 📊 Dataset Information

- **Dataset Name:** Mushroom Dataset
- **File Name:** `mushroom secondary_data_csv(1).csv`
- **Total Rows:** 61,069
- **Total Columns:** 21
- **Target Column:** `class`

The dataset contains mushroom characteristics such as cap diameter, stem height, stem width, and mushroom class.

The target column represents:
- `e` – Edible
- `p` – Poisonous

## 📚 Topics Covered

| No. | Plot | Purpose |
|---|---|---|
| 1 | Countplot | Counts categorical values. |
| 2 | Boxplot | Identifies outliers and data spread. |
| 3 | Violin Plot | Shows data distribution and density. |
| 4 | Heatmap | Displays correlations between variables. |
| 5 | Pairplot | Compares relationships between multiple variables. |
| 6 | Distribution Plot | Understands numerical data distribution. |

## 📈 EDA Activities Performed

The following analyses were performed using the Mushroom dataset:

1. **Distribution Analysis:** Analyzed the distribution of cap diameter.
2. **Category Analysis:** Compared the number of edible and poisonous mushrooms.
3. **Outlier Analysis:** Used a boxplot to identify unusual stem-width values.
4. **Violin Plot Analysis:** Compared cap-diameter distributions across mushroom classes.
5. **Correlation Analysis:** Used a heatmap to understand relationships between numerical features.
6. **Pairwise Analysis:** Used a pairplot to compare cap diameter, stem height, and stem width by class.

## 🔍 Key Observations

1. The cap-diameter distribution is right-skewed, meaning most mushrooms have smaller cap diameters.
2. The countplot shows more poisonous mushroom records than edible mushroom records in this dataset.
3. The stem-width boxplot shows a wide spread and some potential outliers.
4. The violin plot compares the distribution of cap diameter between edible and poisonous mushrooms.
5. The heatmap shows correlations among cap diameter, stem height, and stem width.
6. The pairplot helps identify relationships between numerical features.
7. Cap diameter and stem width show a positive association.
8. No single numerical feature perfectly separates edible and poisonous mushrooms.

## 🛠️ Tools and Technologies

- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn

## 📂 Folder Structure

```text
Day-12-Seaborn-EDA/
│
├── README.md
├── Mushroom_Day12_Seaborn_Analysis.ipynb
├── Mushroom_Day12_Seaborn_Analysis.pdf
└── mushroom secondary_data_csv(1).csv
```

*Keep only the files you have actually uploaded to GitHub. Update the dataset filename if yours is different.*

## 🎓 Learning Outcomes

- Learned how to create visualizations using Seaborn.
- Understood categorical and numerical data analysis.
- Learned to identify outliers using boxplots.
- Understood correlation using heatmaps.
- Learned to compare multiple variables using pairplots.
- Improved the ability to interpret data and write meaningful observations.

## 📝 Conclusion

In this task, I performed Exploratory Data Analysis on the Mushroom dataset using Python, Pandas, Matplotlib, and Seaborn. I created different visualizations such as Countplot, Boxplot, Violin Plot, Heatmap, Pairplot, and Distribution Plot.

Through these visualizations, I understood the distribution of edible and poisonous mushrooms, numerical feature patterns, outliers, and relationships between variables.

Overall, this task improved my understanding of EDA and how data visualization helps identify useful patterns and relationships in a dataset.
