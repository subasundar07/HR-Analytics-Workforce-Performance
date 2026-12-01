TRUNCATE TABLE hr_employees;

COPY hr_employees (
    age,
    attrition,
    business_travel,
    daily_rate,
    department,
    distance_from_home,
    education,
    education_field,
    employee_id,
    environment_satisfaction,
    gender,
    hourly_rate,
    job_involvement,
    job_level,
    job_role,
    job_satisfaction,
    marital_status,
    monthly_income,
    monthly_rate,
    num_companies_worked,
    over_time,
    percent_salary_hike,
    performance_rating,
    relationship_satisfaction,
    stock_option_level,
    total_working_years,
    training_times_last_year,
    work_life_balance,
    years_at_company,
    years_in_current_role,
    years_since_last_promotion,
    years_with_curr_manager,
    attrition_flag,
    overtime_flag,
    age_group
)
FROM 'E:/Projects/6.HR Analytics & Workforce Performance/02_Notebook/hr_employee_cleaned.csv'
WITH (FORMAT CSV, HEADER TRUE);

SELECT COUNT(*) FROM hr_employees;
SELECT * FROM hr_employees LIMIT 10;

--1. Total employee count
SELECT COUNT(*) AS total_employees
FROM hr_employees;

--2. Department-wise employee count
SELECT
    department,
    COUNT(*) AS employee_count
FROM hr_employees
GROUP BY department
ORDER BY employee_count DESC;

--3. Gender distribution
SELECT
    gender,
    COUNT(*) AS employee_count
FROM hr_employees
GROUP BY gender;

--4. Overall attrition rate
SELECT
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left,
    COUNT(*) - SUM(attrition_flag) AS active_employees,
    ROUND(
        SUM(attrition_flag) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employees;

--5. Department-wise attrition
SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left,
    ROUND(
        SUM(attrition_flag) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employees
GROUP BY department
ORDER BY attrition_rate DESC;

--6. Attrition by job role
SELECT
    job_role,
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left
FROM hr_employees
GROUP BY job_role
ORDER BY employees_left DESC;

--7. Attrition by age group
SELECT
    age_group,
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left
FROM hr_employees
GROUP BY age_group
ORDER BY age_group;

--8. Average salary by department
SELECT
    department,
    ROUND(AVG(monthly_income), 2) AS average_salary
FROM hr_employees
GROUP BY department
ORDER BY average_salary DESC;

--9. Salary comparison by attrition
SELECT
    attrition,
    COUNT(*) AS employee_count,
    ROUND(AVG(monthly_income), 2) AS average_salary
FROM hr_employees
GROUP BY attrition;

--10. Overtime vs attrition
SELECT
    over_time,
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left,
    ROUND(
        SUM(attrition_flag) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employees
GROUP BY over_time;

--11. Job satisfaction analysis
SELECT
    job_satisfaction,
    COUNT(*) AS total_employees,
    SUM(attrition_flag) AS employees_left
FROM hr_employees
GROUP BY job_satisfaction
ORDER BY job_satisfaction;

--12. Performance rating analysis
SELECT
    performance_rating,
    COUNT(*) AS employee_count,
    SUM(attrition_flag) AS employees_left
FROM hr_employees
GROUP BY performance_rating
ORDER BY performance_rating;

--13. Employee experience analysis
SELECT
    department,
    ROUND(AVG(total_working_years), 2) AS average_experience,
    ROUND(AVG(years_at_company), 2) AS average_company_tenure
FROM hr_employees
GROUP BY department;

--14. Promotion analysis
SELECT
    department,
    ROUND(
        AVG(years_since_last_promotion), 2
    ) AS average_years_since_promotion
FROM hr_employees
GROUP BY department
ORDER BY average_years_since_promotion DESC;

--15. Department-wise salary and attrition summary
SELECT
    department,
    COUNT(*) AS total_employees,
    ROUND(AVG(monthly_income), 2) AS average_salary,
    SUM(attrition_flag) AS employees_left,
    ROUND(
        SUM(attrition_flag) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employees
GROUP BY department
ORDER BY attrition_rate DESC;