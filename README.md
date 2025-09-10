# Marketing Analytics — Linear Regression 📈

Statistical analysis of marketing channel effectiveness using linear regression to predict sales from advertising spend across multiple channels.

## Project Overview 🧭
This project investigates how advertising spend on YouTube, Facebook, and Newspaper relates to sales. It includes correlation analysis, simple and multiple linear regression, and predictive modeling with confidence intervals.

## Dataset 🗂️
Source: datarium R package — Marketing dataset

Variables:
- youtube: YouTube advertising spend 💻
- facebook: Facebook advertising spend 📣
- newspaper: Newspaper advertising spend 📰
- sales: Sales revenue (target) 💰

## Methodology 🔬
1. Exploratory Data Analysis 🔎  
    - Correlation matrix and visualization (corrplot) 📊  
    - Identify strongest predictors

2. Simple Linear Regression 🧮  
    - Analyze YouTube vs Sales (highest correlation)  
    - Model evaluation, plots, confidence intervals, and predictions 📈

3. Multiple Linear Regression 🏗️  
    - Fit full model with all predictors  
    - Test variable significance and check p-values

4. Model Selection ✅ / Removal 🚫  
    - Drop non-significant variables (newspaper)  
    - Final optimized model: Sales ~ youtube + facebook

## Key Findings 🔑
- YouTube advertising shows the strongest correlation with sales 📈  
- Newspaper advertising is not statistically significant (p-value ≈ 0.86) 📰🚫  
- Final model uses YouTube and Facebook for prediction: Sales ~ youtube + facebook ✅  
- Model provides confidence intervals for robust predictions 🛡️

## Technologies Used 🛠️
- R (primary analysis language)
- datarium (dataset)  
- corrplot (correlation visualization)  
- Base R statistical functions and plotting

## Notes 📌
- Reproducible analysis with clear steps for EDA, modeling, and validation.  
- Use confidence intervals to quantify prediction uncertainty.