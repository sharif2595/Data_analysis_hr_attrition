create database employee_hr;
use employee_hr;




-- Level 1 – Basic SQL (10 Questions)

RENAME TABLE `wa_fn-usec_-hr-employee-attrition` TO emp;

select * from emp;

-- How many employees are in the company?
select count(*) as 'total_employees' from emp;


-- How many employees have left the company?
select * from emp;
select count(*) as 'Attrition_count' from emp where Attrition="Yes";

-- What is the overall attrition rate (%)?
select 
		count(*) as 'total_count',
        (select count(*) as 'attrition_count' from emp where Attrition="Yes") as 'attrition_count',
        (select count(*) as 'attrition_count' from emp where Attrition="Yes")*100/ count(*) as 'attrition_percentage' 
        from emp;
        
        
select * from emp;

-- How many employees are there in each job role?
select
		JobRole,
        count(*) as 'Job_Role_Count'
        from emp 
		group by JobRole;
    
    
ALTER TABLE emp RENAME COLUMN ï»¿Age TO Age;


-- What is the average employee age?
select avg(Age) from emp;
select * from emp;


-- What is the average monthly income?
select avg(MonthlyIncome) from emp;


-- How many male and female employees are there?
select 
Gender,
count(*)
from emp 
group by Gender;


select * from emp;

-- How many employees work overtime?

select 
	count(*) as 'over_time_count'
    from emp 
    where OverTime="Yes";
    
    
-- What is the average years at the company?
select avg(YearsAtCompany)  as 'avg_company_year' from emp;


select * from emp;

-- Level 2 – Intermediate SQL (15 Question
-- Which department has the highest attrition?
select 
		Department,
        count(*) as 'attrition_rate'
        from emp
        where Attrition="Yes"
        group by Department
        order by count(*) desc
        limit 1;

select * from emp;
-- . Calculate the attrition rate for each department.
select 
		department,
        count(*) as 'total_employee_count',
		sum(case when Attrition="Yes" then 1 else 0 end ) as 'Attrition_count',
        sum(case when Attrition="Yes" then 1 else 0 end )*100/count(*) as 'Attritiion_rate'
        from emp
        group by department;
		
        
        


-- Which job role has the highest employee attrition?

select * from emp;

select JobRole,
	count(*) as 'emp_count',
    sum(case when Attrition="Yes" then 1 else 0 end) as 'Attrition_count',
    sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*) as 'Attrition_pecentage'
    from emp
    group by JobRole
    order by sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*)  desc
    limit 1;
    
-- Which education field has the highest attrition?
select * from emp;
select EducationField,
		count(*) as 'emp_count',
        sum(case when Attrition="Yes" then 1 else 0 end) as 'attrition_count',
        sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*) as 'Attrition_percentage'
        from emp 
        group by EducationField;
        
		
-- What is the average salary of employees who left the company?
select * from emp;
select avg(MonthlyIncome) from emp where Attrition="yes";


-- Compare the average salary of employees who stayed versus those who left.
select 
	Attrition,
	avg(MonthlyIncome)
    from emp
    group by Attrition;
    

-- Does overtime increase employee attrition?
select * from emp;

select 
	OverTime,
    count(*)as 'total_emp_count',
    sum(case when Attrition="Yes" then 1 else 0 end) as 'employee_left',
    sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*) as 'Attrition_rate'
    from emp
    group by OverTime;
    
    
-- What is the attrition rate by gender?
select 
	gender,
    count(*) as 'emp_count',
    sum(case when Attrition="Yes" then 1 else 0 end) as 'Attrition_count',
    sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*) as 'Attrition_percnt'
    from emp 
    group by gender;
    
    
-- What is the attrition rate by marital status?
select * from emp;
select 
	maritalStatus,
    count(*) as 'maritalStatus_count',
    sum(case when Attrition="Yes" then 1 else 0 end) as 'Attrition_count',
    sum(case when Attrition="Yes" then 1 else 0 end)*100/count(*) as 'Attrition_percentage'
    from emp
    group by maritalStatus
    order by Attrition_percentage desc;
    
-- Which business travel category has the highest attrition?
select * from emp;
select 
	BusinessTravel,
    count(*) as 'BusinessTravel_count',
    sum(case when attrition="Yes" then 1 else 0 end) as 'Attrition_count',
   round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2)  as 'Business_Travel_attrition_percentage'
    from emp
    group by BusinessTravel
    order by Business_Travel_attrition_percentage desc
    limit 1; 
	
   select * from emp; 
   
    -- Which age group has the highest attrition?
    select min(age) from emp;
    select max(age) from emp;
    
ALTER TABLE emp
ADD COLUMN AgeGroup VARCHAR(20);

SET SQL_SAFE_UPDATES = 0;

 UPDATE emp
SET AgeGroup =
CASE
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN Age BETWEEN 36 AND 45 THEN '36-45'
    WHEN Age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END;
select * from emp;
select 
	agegroup,
    count(*) as 'emp_count',
    sum(case when attrition="Yes" then 1 else 0 end ) as 'Attrition_count',
   round(sum(case when attrition="Yes" then 1 else 0 end )*100/count(*),2) as'percentage_count'
    from emp
    group by agegroup
    order by percentage_count desc
    limit 1;

-- Which employees live farthest from the office?
select * from emp;

select * from emp where DistanceFromHome=(select max(DistanceFromHome) from emp) order by DistanceFromHome desc;


-- Does work-life balance influence attrition?
	SELECT
    WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM emp
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;




-- . Does job satisfaction influence attrition?
select * from emp;

select
	jobSatisfaction,
    count(*) as 'emp_count',
    sum(case when attrition="Yes" then 1 else 0 end) as 'Attrition_count',
    round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2)as 'job_satification_percentage_attrition'
    from emp
    group by jobSatisfaction
    order by job_satification_percentage_attrition desc;
    
-- Compare performance ratings of employees who stayed and those who left.
select * from emp;

select 
	PerformanceRating,
    count(*) as 'emp_count',
    sum(case when attrition="Yes" then 1 else 0 end ) as 'Attrition_count',
    sum(case when attrition="No" then 1 else 0 end ) as 'non_attrittion_count',
    round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2) as 'percentage',
    round(sum(case when attrition="No" then 1 else 0 end)*100/count(*),2) as 'non_attrition_percentage'
    from emp
    group by PerformanceRating;
    
    
    
-- Level 3 – Advanced SQL (15 Questions)
-- Rank employees by salary within each department.
select * from emp;
select
	department,
	EmployeeNumber,
    monthlyIncome,
    dense_rank() over(partition by department order by monthlyIncome desc) as 'rnk'
    from emp;
    



-- Find the top 5 highest-paid employees in every department.

select * from 
(
select 
	department,
    employeenumber,
    monthlyIncome,
    dense_rank() over(partition by department order by monthlyIncome desc) as 'rnk'
    from emp
    ) as t where t.rnk in (1,2,3,4,5);
    
    
    
-- Calculate the average salary for each department using window functions.

select 
	department,
    avg(monthlyIncome) over(partition by department) as 'department_avg_salary'
    from emp;
    
    
    
    
-- Find employees earning more than their department's average salary.
select * 
from 
(
select 
	
	department,
    employeenumber,
    monthlyIncome,
    avg(monthlyIncome) over(partition by department) as 'department_avg_salary'
    from emp
    ) as t where t.monthlyIncome>t.department_avg_salary;
    
    
    
-- Divide employees into salary quartiles using NTILE().

select 
employeenumber,
monthlyincome,
ntile(4) over(order by monthlyincome desc) as 'group'
from emp;


select * from emp;
-- Rank employees based on total working experience.
select 
	employeenumber,
    Totalworkingyears,
    dense_rank() over(order by Totalworkingyears desc) as 'rnk'
    from emp;
    
    
    
    
-- . Find employees who have worked longer than the company average.
select * from emp;

select * from 
(
select 
	employeenumber,
    YearsAtCompany,
    round(avg(YearsAtCompany) over(),2) as 'company_average'
    from emp
    ) as t where t.YearsAtCompany>t.company_average;
    
    
    
    
    
    
    
    
    -- Identify employees who have not received a promotion for more than five years.
    select * from emp;
    
    select 
		employeenumber,
        YearsSinceLastPromotion
        from emp where YearsSinceLastPromotion>5;
        
        
        
        
        select * from emp;
        
-- Find employees whose salary is below the company average but whose performance rating is above average.

select employeenumber,
monthlyincome,
PerformanceRating,
(select avg(monthlyincome) from emp) as 'company_monthly_average_salary',
(select avg(PerformanceRating) from emp) as 'company_avg_perforamnce_rating'
 from emp 
 where monthlyincome<(select avg(monthlyincome) from emp) and PerformanceRating>(select avg(PerformanceRating) from emp);
        



-- Find the top three job roles with the highest average salary.

select * from emp;



select 
	jobrole,
    avg(monthlyincome) as 'avg_sal_job_role'
    from emp 
    group by jobrole
    order by avg_sal_job_role desc
    limit 3;
    
    

-- Calculate the cumulative average salary ordered by employee number.

select 
	employeenumber,
    monthlyincome,
    avg(monthlyincome) over(order by employeenumber asc rows between unbounded preceding and current row) as 'cumulative_average'
    from emp;
    
   -- Find departments where the attrition rate is higher than the company average.
   
select * from emp;
   select 
	department,
    count(*) as 'employee_count',
    sum(case when attrition="Yes" then 1 else 0 end) as 'employee_left',
    round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2) as'dept_attrition_rate',
    (select round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2) from emp) as 'company_wide_attrition_rate'
    from emp
    group by department
    having dept_attrition_rate>(select round(sum(case when attrition="Yes" then 1 else 0 end)*100/count(*),2) from emp);
    
    
    
    -- Identify employees who are potential retention risks based on:
    
    select employeenumber from emp where Overtime ="Yes" and JobSatisfaction <= 2 and  WorkLifeBalance<=2 and monthlyincome<(select avg(monthlyincome) from emp);
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    SELECT
    EmployeeNumber,
    JobSatisfaction,
    WorkLifeBalance,
    OverTime,
    YearsAtCompany,

    (
        CASE
            WHEN JobSatisfaction = 4 THEN 3
            WHEN JobSatisfaction = 3 THEN 2
            WHEN JobSatisfaction = 2 THEN 1
            ELSE 0
        END
        +
        CASE
            WHEN WorkLifeBalance = 4 THEN 3
            WHEN WorkLifeBalance = 3 THEN 2
            WHEN WorkLifeBalance = 2 THEN 1
            ELSE 0
        END
        +
        CASE
            WHEN OverTime = 'No' THEN 2
            ELSE 0
        END
        +
        CASE
            WHEN YearsAtCompany >= 5 THEN 2
            WHEN YearsAtCompany BETWEEN 2 AND 4 THEN 1
            ELSE 0
        END
    ) AS retention_score

FROM emp
ORDER BY retention_score ASC;





SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate,
    ROUND(AVG(MonthlyIncome), 2) AS average_salary,
    ROUND(AVG(JobSatisfaction), 2) AS average_job_satisfaction,
    ROUND(AVG(WorkLifeBalance), 2) AS average_work_life_balance,
    ROUND(AVG(YearsAtCompany), 2) AS average_years_at_company
FROM emp
GROUP BY Department
ORDER BY attrition_rate DESC;