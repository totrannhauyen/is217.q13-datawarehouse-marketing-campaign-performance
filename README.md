# is217.q13-datawarehouse-marketing-campaign-performance
Focused on building a Data Warehouse for Marketing Campaign Performance analysis. Includes ETL pipeline, data cleaning, dimensional modeling, fact &amp; dimension tables, SQL queries, dashboards, KPI tracking, campaign ROI evaluation, customer insights, and business intelligence reporting for decision-making.

# Marketing Campaign Performance Data Warehouse & OLAP

## Introduction

This project focuses on building a complete **Data Warehouse and OLAP system** for analyzing marketing campaign performance data.  
The system integrates ETL processing, multidimensional analysis, dashboard reporting, and data mining techniques to support decision-making in digital marketing.

The project was developed as part of the **Data Warehouse & OLAP** course at the University of Information Technology - VNUHCM.

---

## Objectives

- Build a **Data Warehouse** using a **Star Schema** model.
- Perform ETL processing with **SSIS**.
- Create OLAP Cubes and multidimensional analysis with **SSAS**.
- Design interactive dashboards using **Power BI** and **Looker Studio**.
- Apply **Machine Learning** models for marketing performance prediction.
- Analyze campaign effectiveness across:
  - Campaign types.
  - Customer segments.
  - Marketing channels.
  - Geographic locations.
  - Time dimensions.

---

# Dataset

## Marketing Campaign Performance Dataset

- Dataset Source: [Marketing Campaign Performance Dataset](https://www.kaggle.com/datasets/manishabhatt22/marketing-campaign-performance-dataset)
- Author: Manisha Bhattachcharjee.

### Dataset Overview

- 200,000 records.
- 16 attributes.
- Marketing campaign data collected in the United States during 2021.

### Main Features

| Feature | Description |
|---|---|
| Campaign_ID | Unique campaign identifier |
| Company | Company running the campaign |
| Campaign_Type | Type of marketing campaign |
| Target_Audience | Target customer group |
| Duration | Campaign duration |
| Channels_Used | Marketing platform/channel |
| Conversion_Rate | Conversion performance |
| Acquisition_Cost | Customer acquisition cost |
| ROI | Return on investment |
| Location | Campaign location |
| Language | Campaign language |
| Clicks | Number of clicks |
| Impressions | Number of impressions |
| Engagement_Score | Customer engagement score |
| Customer_Segment | Target customer segment |
| Date | Campaign start date |

---

# Data Warehouse Architecture

The project uses a **Star Schema** consisting of:

## Fact Table

### `fact_campaign_performance`

Contains campaign performance metrics:

- Clicks.
- Impressions.
- Conversion Rate.
- Acquisition Cost.
- ROI.
- Engagement Score.

---

## Dimension Tables

### `dim_company`
Stores company information.

### `dim_campaign`
Stores campaign characteristics:
- Campaign type.
- Duration.
- Marketing channel.

### `dim_customer`
Stores customer segmentation information.

### `dim_location`
Stores geographic data.

### `dim_time`
Stores temporal information:
- Year.
- Month.
- Week.
- Quarter.

---

## Star Schema

- 1 Fact Table.
- 5 Dimension Tables.
- Foreign key relationships for OLAP analysis.

---

# Technologies Used

## Data Warehouse & ETL

- Microsoft SQL Server.
- SQL Server Integration Services (SSIS).
- SQL Server Analysis Services (SSAS).

## Data Visualization

- Power BI.
- Looker Studio.

## Programming & Machine Learning

- Python.
- Scikit-learn.
- XGBoost.

## Development Tools

- Visual Studio 2022.
- SQL Server Management Studio (SSMS).

---

# ETL Process (SSIS)

The ETL pipeline was implemented using **SSIS**.

## Main Steps

1. Load CSV dataset.
2. Data cleaning & preprocessing.
3. Transform duration into numerical values.
4. Extract time attributes.
5. Create dimension tables.
6. Build fact table.
7. Apply foreign key constraints.
8. Load data into Data Warehouse.

---

# OLAP Analysis (SSAS)

The project builds a multidimensional cube for campaign analytics.

## Implemented Features

- Measures.
- Hierarchies.
- Dimensions.
- MDX Queries.
- Pivot Analysis.

## Example Analytical Queries

- Top ROI campaigns.
- Campaign performance by month.
- Conversion analysis by audience.
- ROI comparison across channels.
- CTR analysis.
- CPA analysis.
- Customer engagement analysis.

---

# Dashboards & Reporting

## Power BI Dashboards

### 1. Marketing Performance Overview
- ROI trends.
- Conversion rate.
- Acquisition cost.
- Funnel analysis.

### 2. Customer Segment Analytics
- Audience behavior.
- Segment performance.
- Engagement analysis.

### 3. Geo & Channel Analysis
- Geographic campaign performance.
- Channel comparison.
- Location-based insights.

---

## Looker Studio Reports

Interactive dashboards with:
- Cross filtering.
- Geographic maps.
- Scatter plots.
- Tree maps.
- KPI scorecards.

---

# Data Mining & Machine Learning

## Data Preprocessing

- Missing value checking.
- Feature engineering.
- Encoding categorical variables.
- Datetime transformation.
- Numeric conversion.

---

## Machine Learning Models

### Random Forest

Used for campaign performance prediction.

### XGBoost

Applied for optimized prediction and evaluation.

---

## Evaluation Metrics

The models were evaluated using:

- MSE.
- MAE.
- RMSE.

---

# Key Insights

- Social media and search campaigns showed strong engagement.
- ROI varies significantly across customer segments.
- Conversion rate depends heavily on audience targeting.
- Geographic regions impact marketing efficiency.
- XGBoost achieved better predictive performance than the baseline Random Forest model.

---

# Team Members

| Student ID | Name | Responsibilities |
|---|---|---|
| 23521427 | Nguyễn Thành Thắng | SSIS, SSAS, MDX |
| 23521765 | Tô Trần Nhã Uyên | Data Processing, Visualization, Machine Learning, XGBoost |

---

# Course Information

- Course: Data Warehouse & OLAP.
- Class: IS217.Q13.
- Instructor: ThS. Đỗ Thị Minh Phụng.

---

# License

This project is developed for academic and educational purposes.
