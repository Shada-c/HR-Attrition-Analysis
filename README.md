# HR Attrition Analysis | Excel & MySQL

## 📌 1. Project Overview

This project analyses employee attrition using the IBM HR Analytics Employee Attrition dataset. The main objective is to identify employee turnover patterns, understand factors associated with attrition, and provide data-driven recommendations to improve employee retention.

The project uses Microsoft Excel and MySQL to perform data analysis and develop business insights.

## 🎯 2. Business Problem

Employee attrition can increase recruitment costs, affect productivity, and create challenges for workforce planning.

The organization wants to understand:

- Which departments and job roles have higher employee attrition?
- Which age groups are more likely to leave the organization?
- How is employee tenure related to attrition?
- Is overtime associated with employee attrition?
- What actions can HR take to improve employee retention?

## 🛠️ 3. Tools & Technologies

- **Microsoft Excel:** Data preparation, PivotTables, PivotCharts, and dashboard creation.
- **MySQL:** SQL queries and employee attrition analysis.
- **Git & GitHub:** Version control and project documentation.

## 📂 4. Dataset

This project uses the IBM HR Analytics Employee Attrition dataset.

**Dataset Summary:**

| Metric | Value |
|---|---:|
| Total Employees | 1,470 |
| Employees Who Left | 237 |
| Employees Retained | 1,233 |
| Overall Attrition Rate | 16.1% |

## 🧹 5. Data Preparation

The raw CSV dataset was imported into Excel and saved as `hr_attrition.xlsx`.

The following preparation steps were performed:

- Created an `AgeBand` column to group employees into five categories:
  - Below 25
  - 25–34
  - 35–44
  - 45–54
  - 55+
- Created an `AttritionFlag` column:
  - 1 = Attrition Yes
  - 0 = Attrition No
- Created PivotTables to analyse attrition by:
  - Department
  - Job Role
  - Age Band
  - Years at Company

### Attrition Rate Calculation

Attrition Rate = (Attrition Count / Total Employees) × 100

## 📊 6. Excel Dashboard

An interactive Excel dashboard was created to present the key findings.

### Key Performance Indicators (KPIs)

- Total Employees
- Attrition Count
- Attrition Rate

### Dashboard Charts

- Employee Count and Attrition by Years at Company
- Employee Count and Attrition by Age
- Employee Count and Attrition by Department
- Overtime vs. Attrition

### Interactive Slicers

- Gender
- JobRole

The slicers allow users to filter the dashboard and explore attrition patterns across different employee groups.

### Dashboard Preview

![HR Attrition Dashboard](Excel/Hr_Attrition%20Dashboard.png)

## 🧮 7. SQL / MySQL Analysis

The file `Sql/employee_attrition_analysis.sql` contains the SQL queries used to analyse employee attrition and reproduce key Excel PivotTable results using MySQL.

### Key SQL Queries

## SQL Analysis – MySQL

The following key SQL queries were used to analyze employee attrition and identify important business patterns.

### 1. Overall Employee Attrition Rate

```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_rate
FROM HR;
```

### 2. Attrition Rate by Department

```sql
SELECT
    Department,
    COUNT(*) AS total_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_percentage
FROM HR
GROUP BY Department
ORDER BY attrition_percentage DESC;
```

### 3. Salary and Employee Attrition

```sql
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low (Under 3k)'
        WHEN MonthlyIncome BETWEEN 3000 AND 6000 THEN 'Mid (3k-6k)'
        WHEN MonthlyIncome <= 12000 THEN 'Upper Mid (6k-12k)'
        ELSE 'High (Above 12k)'
    END AS Salary_Range,
    COUNT(*) AS total_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_percentage
FROM HR
GROUP BY Salary_Range
ORDER BY attrition_percentage DESC;
```

### 4. Overtime and Employee Attrition

```sql
SELECT
    Overtime,
    COUNT(*) AS total_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_percentage
FROM HR
GROUP BY Overtime
ORDER BY attrition_percentage DESC;
```

### 5. Age Group Analysis

```sql
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS Age_Group,
    COUNT(*) AS total_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_percentage,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM HR
GROUP BY Age_Group
ORDER BY attrition_percentage DESC;
```

### 6. Attrition Rate by Job Role and Department

```sql
SELECT
    JobRole,
    Department,
    COUNT(*) AS total_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_percentage
FROM HR
GROUP BY JobRole, Department
ORDER BY attrition_percentage DESC;
```

### SQL Skills Demonstrated

- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`
- Conditional statements: `CASE WHEN`
- Data grouping: `GROUP BY`
- Sorting: `ORDER BY`
- Percentage calculations using `ROUND()`
- Data categorization and business analysis

## 🔍 8. Key Insights

Based on the Excel dashboard and SQL analysis:

- Overall employee attrition rate is approximately **16.1%**.
- Sales has the highest department-wise attrition rate at **20.6%**.
- Human Resources follows with an attrition rate of **19.1%**.
- Sales Representatives have the highest job-role attrition rate at **39.8%**.
- Employees below 25 have the highest age-group attrition rate at **39.2%**.
- Attrition is higher among employees during their first few years at the company.
- The overtime chart helps explore the relationship between overtime and employee attrition.
- Managers and Directors have comparatively lower attrition rates.

## 🧾 9. Business Analyst (BA) Report

The detailed report is available in:

`Docs/03_Business_Analysis_Report.md`

The report covers:

- Business problem and project objectives.
- Data preparation and methodology.
- Attrition rate calculation.
- Department-wise and job role-wise analysis.
- Age-wise and tenure-based analysis.
- Overtime and slicer-based analysis.
- Key findings and actionable recommendations.

### Key Business Recommendations

**1. Improve Early-Tenure Experience**

- Strengthen employee onboarding programs.
- Introduce buddy and mentoring programs.
- Conduct regular employee feedback sessions.

**2. Focus on High-Attrition Departments and Roles**

- Investigate higher attrition in Sales and Human Resources.
- Review workload, compensation, and career opportunities.
- Conduct employee feedback surveys.

**3. Improve Younger Employee Retention**

- Provide training and skill development.
- Establish clear career progression paths.
- Encourage mentoring and internal mobility.

**4. Monitor Overtime and Work-Life Balance**

- Review employee workloads.
- Monitor overtime requirements.
- Encourage a healthy work-life balance.

**5. Monitor Gender and Job Role Patterns**

- Use the Gender and JobRole slicers to explore attrition patterns.
- Investigate differences across employee groups.
- Develop inclusive employee retention strategies.

## 💡 10. Tools & Skills Demonstrated

| Area | Skills |
|---|---|
| Excel | Data preparation, PivotTables, PivotCharts, slicers, KPI cards, conditional formatting |
| SQL / MySQL | SELECT, GROUP BY, ORDER BY, CASE WHEN, aggregate functions, calculated metrics |
| Business Analysis | Problem definition, data interpretation, identifying trends, recommendations |
| Git & GitHub | Version control, repository management, project documentation |

## 📁 11. Project Structure

```text
HR-Attrition-Analysis/
│
├── Data/
│   └── HR Attrition .csv
│
├── Excel/
│   └── Hr_Attrition Dashboard.png
│
├── Sql/
│   └── employee_attrition_analysis.sql
│
├── Docs/
│   ├── 01_Project_Overview.md
│   ├── 02_Data_Dictionary.md
│   └── 03_Business_Analysis_Report.md
│
└── README.md
```

## 🎯 12. Project Outcome

This project demonstrates how Microsoft Excel and MySQL can be used to analyse employee attrition, identify workforce trends, and generate meaningful business insights.

The interactive dashboard and detailed business analysis report support data-driven decision-making and help identify opportunities to improve employee retention.

The project aims to solve the issue of employee attrition by highlighting practical retention opportunities.

## 👩‍💻 13. Author

**Shada C.**

Aspiring Data Analyst

GitHub: [Shada-c](https://github.com/Shada-c)