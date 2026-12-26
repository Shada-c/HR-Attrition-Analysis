use project;
select count(*) as total_count from HR;

# Overall attrition Rate
select count(*) as total_employees,
sum(case
		when Attrition = 'Yes' Then 1
        when Attrition = 'No' Then 0
    end) as left_company,
round(100.0 * sum(CASE when Attrition = 'Yes'Then 1 
			      else 0 End) / count(*),2 ) as attrition_Rate from HR;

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

-- Year since promotion - do stuck leave?
select 
case when yearssincelastpromotion = 0 then 'Just Promoted'
when yearssincelastpromotion between 1 and 2 then '1-2 years'
when yearssincelastpromotion between 3 and 4 then '3-4 years'
else 'Over 5 years'end as promotion_gap,
count(*) as total_count, 
sum(case when attrition = 'Yes' Then 1
	else 0 
    end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from hr
group by promotion_gap
order by attrition_percentage;

-- profile of employee wwho likely to leave
select department,jobrole,overtime,
round(avg(monthlyIncome),0) as avg_Monthly_salary,
round(avg(Yearssincelastpromotion),1) as avg_years_since_promo,
count(*) as total_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from hr
group by department,jobrole,overtime
order by attrition_percentage desc
LIMIT 15;

-- attrition rate by Job role
select jobrole,department,
sum(case when attrition = 'yes' then 1 else 0 end) as left_count,
round(100.0 * sum(case when attrition = 'yes' then 1 else 0 end) / count(*) , 2) attrition_percentage
from hr
group by jobrole,department
order by attrition_percentage desc;



