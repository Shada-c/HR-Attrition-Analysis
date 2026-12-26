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

-- Attrition Rate By department

select department,
count(*) as total_count,
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from HR
group by department
Order by attrition_percentage DESC;

-- Does salary affect the attrition?
select
case when MonthlyIncome < 3000 then 'Low under(3k)'
	when MonthlyIncome between 3000 and 6000 then 'Mid (3k- 6k)'
    when MonthlyIncome > 6000 then 'Upper Mid (6k-12k)'
    else 'High (12k+)'
    end as Salary_Range,
    count(*) As total_count,
sum(case when attrition = 'yes' then 1 else 0 end) as left_count,
Round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*),2) as attrition_percentage
from hr
group by salary_range 	 
order by attrition_percentage DESC;

-- Over time and Attrition - Biggest Factor?
Select Overtime,
count(*) as total_count,
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from HR
group by overtime
Order by attrition_percentage DESC;

-- Job Statisfication
select jobsatisfaction,
case when jobsatisfaction = 1 then 'Low'
when jobsatisfaction = 2 then 'Medium'
when jobsatisfaction = 3 then 'High'
when jobsatisfaction = 4 then 'Very High'
end AS Statisfication_Label ,
count(*) as total_count,
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from HR
group by jobsatisfaction
Order by attrition_percentage DESC;

-- Work Life Balance Impact 
select workLifebalance,
case when workLifebalance = 1 then 'Bad'
when workLifebalance = 2 then 'Good'
when workLifebalance = 3 then 'Better'
when workLifebalance = 4 then 'Best'
end AS WLB_Label , 
count(*) as total_count,
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from HR
group by workLifebalance
Order by attrition_percentage DESC;

-- Age Group Analysis
select 
case when age < 25 then 'Under 25'
when age between 25 and 35 then '25-35'
when age between 35 and 45 then '35-45'
else 'above 45' end as Age_group,
count(*) as total_count,
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage,
Round(avg(monthlyincome),0) as avg_income
from HR
group by Age_group
order by attrition_percentage DESC;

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