# Fitness-wellness-dashboard
End-to-end fitness analytics project using SQL and Excel, featuring data cleaning, KPI analysis, and an interactive dashboard.
## Project Overview 
This project demonstrates a real-world data analytics workflow, from raw data handling to insight-driven storytelling. Using SQL and Excel, this features data cleaning, KPI analysis, and the creation of an interactive dashboard to analyze user behavior, workout trends, and engagement patterns across membership tiers, devices, and workout types. 

## Project Objectives

- Clean and standardize raw fitness data using SQL

- Preserve raw data integrity through backup tables

- Analyze key performance indicators (KPIs)

- Identify trends in workout behavior, intensity, and engagement

- Build an interactive Excel dashboard for business insights

## Dataset Overview

The dataset contains fitness workout logs with the following attributes:

- User ID

- Age

- Gender

- Membership level (Free / Basic / Premium)

- Workout date

- Workout type (Cardio, HIIT, Yoga, Strength, Meditation)

- Workout duration (minutes)

- Calories burned

- Device used (Mobile, Smartwatch, Web)

## Data Cleaning & Preparation

To ensure data quality and safe analysis, the following steps were performed:

- A full backup of the original imported dataset was created using:
```sql
CREATE TABLE fitness_data AS SELECT * FROM fitness_clean;
```
- The backup table (fitness_data) was preserved in its original, raw form and never modified.

- A separate working table (fitness_clean) was created from the backup dataset.

- All data cleaning, standardization, transformations, and analysis were performed exclusively on fitness_clean to ensure:

  - Reproducibility

  - Traceability

  - Safe experimentation

- Invalid ages below 13 or above 90 were considered unrealistic and set to NULL based on real-world constraints.

- Standardized inconsistent membership_level values
  (e.g., "FREE", "basic", "Premum", "premiumm") into canonical values:

  - Free

  - Basic

  - Premium

using SQL LOWER() normalization and UPDATE statements.

## KPIs Analyzed

The following KPIs were derived and validated using SQL and Excel:

- Total number of workouts

- Total unique users

- Average calories burned per workout

- Average workout duration

- Monthly workout trends

- Workout distribution by type

- Device usage distribution

- Membership-level engagement

## Key Insights

- Premium members recorded the highest number of workouts, indicating stronger engagement and retention among paid users.

- Yoga sessions showed the longest average duration, reflecting deep engagement despite lower intensity.

- HIIT and Cardio delivered the highest calorie burn per session, making them ideal for intensity-focused users.

- Mobile devices dominated workout tracking, while smartwatch users demonstrated higher workout intensity and consistency.

- Workout frequency peaked in March, while workout intensity was highest in May, showing that frequency and effort do not always align.

- Late-year users (November–December) logged longer and more intense sessions, highlighting a highly committed user segment.

## Dashboard Features

The interactive Excel dashboard includes:

- KPI summary cards

- Monthly trends for workouts and calories

- Workout type distribution

- Device usage breakdown

- Membership-level comparison

Interactive slicers for:

- Membership level

- Workout type
## Tools & Skills Used

- SQL (MySQL) – data cleaning, validation, KPI computation

- Microsoft Excel - Pivot Tables, Charts & slicers, Interactive dashboard 

- GitHub – project version control and documentation

- Data Analytics Skills - Data cleaning, KPI analysis, Trend analysis, Insight storytelling 
    
## Final Notes

This project demonstrates an end-to-end analytics lifecycle, including raw data preservation, structured data cleaning, exploratory analysis, and the delivery of actionable, business-ready insights.
