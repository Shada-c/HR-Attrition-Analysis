# HR Attrition Analysis – Business Analyst Report

## 1. Problem Statement

The company is experiencing employee attrition and wants to understand the patterns behind employee turnover.

The main objectives of this analysis are to identify:

- Which departments and job roles have higher employee attrition.
- Which age groups are more likely to leave the organization.
- How employee tenure is related to attrition.
- Whether overtime is associated with employee attrition.
- What actions HR and management can take to improve employee retention.

This analysis uses the IBM HR Analytics Employee Attrition dataset.

---

## 2. Approach

The raw dataset was loaded into Microsoft Excel and saved as `hr_attrition.xlsx`.

Two helper columns were created:

- **AgeBand:** Groups employees into five age categories: Below 25, 25–34, 35–44, 45–54, and 55+.
- **AttritionFlag:** Assigns 1 when Attrition = "Yes" and 0 when Attrition = "No".

PivotTables were created to analyse employee attrition based on:

- Department
- Job Role
- Age Band
- Years at Company

An interactive Excel dashboard (`hr_attrition_dashboard.xlsx`) was developed with the following components:

**Key Performance Indicators (KPIs):**
- Total Employees
- Attrition Count
- Attrition Rate

**Dashboard Charts:**
- Employee Count and Attrition by Years at Company
- Employee Count and Attrition by Age
- Employee Count and Attrition by Department
- Overtime vs. Attrition

**Interactive Slicers:**
- Gender
- JobRole

The slicers allow users to filter the dashboard and explore attrition patterns across different employee groups.

### Definition: Attrition Rate

Attrition Rate = (Attrition Count ÷ Total Employees) × 100

---

## 3. Key Metrics

Based on the dashboard KPIs:

| Metric | Value |
|---|---:|
| Total Employees | 1,470 |
| Employees Who Left | 237 |
| Employees Retained | 1,233 |
| Overall Attrition Rate | 16.1% |

The organization has an overall attrition rate of approximately 16.1%. This indicates that employee turnover is an important area for further investigation.

---

## 4. Insights by Segment

### 4.1 Department-wise Attrition

Based on the department PivotTable:

| Department | Attrition Count | Total Employees | Attrition Rate |
|---|---:|---:|---:|
| Sales | 92 | 446 | 20.6% |
| Human Resources | 12 | 63 | 19.1% |
| Research & Development | 133 | 961 | 13.8% |
| Grand Total | 237 | 1,470 | 16.1% |

**Key Findings:**

- Sales has the highest attrition rate at approximately 20.6%.
- Human Resources follows with an attrition rate of 19.1%.
- Research & Development has the lowest attrition rate at approximately 13.8%.
- Although Research & Development has the highest number of employees leaving, its attrition rate is lower than the other two departments.

**Business Takeaway:**

Sales and Human Resources require further investigation to understand the reasons behind their higher attrition rates. HR could examine workload, compensation, management support, and career development opportunities in these departments.

### 4.2 Job Role-wise Attrition

Based on the Job Role PivotTable:

| Job Role | Attrition Count | Total Employees | Attrition Rate |
|---|---:|---:|---:|
| Sales Representative | 33 | 83 | 39.8% |
| Laboratory Technician | 62 | 259 | 23.9% |
| Human Resources | 12 | 52 | 23.1% |
| Sales Executive | 57 | 326 | 17.5% |
| Research Scientist | 47 | 292 | 16.1% |
| Healthcare Representative | 9 | 131 | 6.9% |
| Manufacturing Director | 10 | 145 | 6.9% |
| Manager | 5 | 102 | 4.9% |
| Research Director | 2 | 80 | 2.5% |

**Key Findings:**

- Sales Representatives have the highest attrition rate at approximately 39.8%.
- Laboratory Technicians have an attrition rate of 23.9%.
- Human Resources employees also show a relatively high attrition rate of 23.1%.
- Research Directors and Managers have comparatively lower attrition rates.

**Business Takeaway:**

Sales Representatives, Laboratory Technicians, and Human Resources employees should be prioritised for further investigation. Understanding their job satisfaction, workload, compensation, and career opportunities may help identify possible reasons for employee turnover.

### 4.3 Age-wise Attrition

Based on the Age Band PivotTable:

| Age Band | Attrition Rate |
|---|---:|
| Below 25 | 39.2% |
| 25–34 | 20.2% |
| 35–44 | 10.1% |
| 45–54 | 10.2% |
| 55+ | 15.9% |

**Key Findings:**

- Employees below 25 have the highest attrition rate at 39.2%.
- The 25–34 age group also shows a relatively high attrition rate of 20.2%.
- Attrition decreases significantly among employees aged 35–54.
- The 55+ age group shows a moderate increase compared with the 35–54 age groups.

**Business Takeaway:**

Younger employees, particularly those below 25, may require more attention from HR. Better onboarding, career development, training, and mentoring opportunities could help improve employee retention.

### 4.4 Attrition by Years at Company

Based on the Years at Company PivotTable and dashboard chart:

**Key Findings:**

- Attrition is higher during the first few years of employment, particularly around 0–3 years.
- The number of employees leaving decreases after approximately 4–5 years.
- Employees with longer tenure, particularly those with 10 or more years at the company, show comparatively lower attrition.

**Business Takeaway:**

The first few years of employment appear to be an important period for employee retention. The organization should focus on improving onboarding, employee engagement, mentoring, and career development opportunities for new employees.

### 4.5 Overtime vs. Attrition

The dashboard includes a pie chart comparing attrition with overtime categories.

**Key Findings:**

- The chart allows HR to compare attrition across employees who work overtime and those who do not.
- The overtime category can be explored to identify whether overtime may be associated with employee turnover.

**Business Takeaway:**

HR should examine workload distribution, overtime requirements, and work-life balance to understand whether excessive working hours contribute to employee attrition.

### 4.6 Slicer-based Analysis (Gender and JobRole)

The interactive dashboard includes two slicers:

- **Gender**
- **JobRole**

These slicers allow users to:

- Filter the dashboard to analyse male and female employees separately.
- Explore attrition patterns across different job roles.
- Compare employee count and attrition for selected job roles.
- Examine whether attrition patterns differ across genders within different job roles.

These interactive filters make the dashboard more useful for exploring employee attrition and identifying groups that may require further investigation.

---

## 5. Recommendations

Based on the analysis, the following recommendations can help the organization improve employee retention.

### 5.1 Focus on High-Attrition Departments and Job Roles

Prioritise Sales, Human Resources, Sales Representatives, and Laboratory Technicians for further investigation.

HR can:
- Conduct employee feedback surveys.
- Review workload and compensation structures.
- Evaluate management support and workplace culture.
- Identify opportunities for career growth and internal promotions.

### 5.2 Improve the Early Employee Experience

Since attrition is higher during the first few years, the organization should strengthen its onboarding and employee engagement processes.

Recommended actions:
- Introduce structured onboarding programs.
- Provide buddy or mentorship support for new employees.
- Conduct regular feedback sessions.
- Create clear career development plans.

### 5.3 Improve Retention Among Younger Employees

Younger employees show higher attrition rates, especially those below 25.

The organization can:
- Provide training and skill development opportunities.
- Establish clear career progression paths.
- Offer mentoring and guidance.
- Encourage internal job opportunities and career growth.

### 5.4 Monitor Overtime and Work-Life Balance

Use the overtime analysis to investigate whether employees working overtime experience different attrition patterns.

Recommended actions:
- Review employee workloads.
- Monitor overtime requirements.
- Encourage a healthy work-life balance.
- Ensure work responsibilities are distributed fairly.

### 5.5 Monitor Gender and Job Role Patterns

Use the Gender and JobRole slicers to explore attrition patterns across employee groups.

If certain groups show higher attrition, investigate possible reasons such as workload, career opportunities, compensation, and workplace support.

Retention strategies should be inclusive and based on the actual reasons behind employee turnover.

### 5.6 Establish Ongoing Monitoring

The dashboard can be used as a monitoring tool to track employee attrition over time.

HR should regularly monitor:

- Overall attrition rate.
- Department-wise and job role-wise attrition.
- Attrition among younger employees.
- Attrition during the first few years of employment.
- Overtime-related attrition patterns.

The organization can establish measurable retention targets and review progress periodically.

---

## 6. Next Steps

1. Present the dashboard and business analysis report to HR management.
2. Investigate the reasons behind higher attrition in Sales and other high-risk job roles.
3. Introduce employee retention initiatives, such as improved onboarding, mentoring, and career development.
4. Monitor employee attrition regularly using the dashboard.
5. Evaluate whether the implemented initiatives help reduce employee turnover.

---

## 7. Conclusion

This analysis provides insights into employee attrition across departments, job roles, age groups, years at company, and overtime categories.

The findings indicate that Sales Representatives and younger employees experience comparatively higher attrition rates. Employee turnover is also more concentrated during the early years of employment.

The interactive Excel dashboard helps HR explore these patterns using Gender and JobRole slicers.

By using these insights to improve onboarding, employee engagement, career development, and workload management, the organization can make more informed decisions to support employee retention.