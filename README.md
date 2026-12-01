# HR Analytics & Workforce Performance Analysis

## Project Overview

The **HR Analytics & Workforce Performance Analysis** project focuses on analyzing employee data to understand workforce distribution, employee attrition, compensation, job satisfaction, overtime, and career progression.

The objective is to transform raw HR data into meaningful business insights that can help HR teams identify workforce challenges, improve employee retention strategies, and make data-driven decisions.

This project follows an end-to-end data analytics workflow using Python, PostgreSQL, SQL, and Power BI.

## Business Problem

Organizations often face challenges in understanding why employees leave, which departments experience higher attrition, how compensation varies across departments, and whether factors such as overtime and job satisfaction are associated with employee turnover.

Without proper analysis, HR teams may struggle to identify workforce issues and develop effective employee retention strategies.

This project addresses these challenges through data cleaning, exploratory analysis, SQL-based business analysis, and an interactive Power BI dashboard.

## Project Objectives

- Analyze overall employee attrition and retention.
- Identify departments with higher employee turnover.
- Understand attrition patterns across different job roles.
- Analyze the relationship between overtime and employee attrition.
- Evaluate job satisfaction and employee turnover patterns.
- Compare average monthly salaries across departments.
- Understand workforce distribution and employee demographics.
- Present meaningful insights through an interactive dashboard.

## Dataset Description

**Dataset:** IBM HR Analytics Employee Attrition & Performance

- Total Records: 1,470 employees
- Original Columns: 35
- Data Type: Structured employee HR data
- Source: IBM HR Analytics sample dataset

The dataset contains information about employee demographics, departments, job roles, salary, satisfaction, performance, overtime, and attrition.

*Note: This is a sample dataset used for analytical purposes. It does not represent live employee records from IBM.*

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Exploratory data visualization |
| Jupyter Notebook | Development environment |
| PostgreSQL | Data storage |
| SQL | Business analysis and querying |
| Power BI | Interactive dashboard |
| GitHub | Project documentation and version control |

## Project Workflow

### 1. Data Collection
- Collected the IBM HR Analytics sample dataset.
- Examined the structure, columns, and data types.

### 2. Data Cleaning Using Python
- Checked for missing values and duplicate records.
- Standardized column names.
- Removed unnecessary constant columns.
- Handled missing values.
- Created additional analytical columns, including:
  - Attrition Flag
  - Overtime Flag
  - Age Group
- Exported the cleaned dataset as a CSV file.

### 3. Database Management Using PostgreSQL
- Created the `hr_analytics` database.
- Created the `hr_employees` table.
- Imported the cleaned CSV file into PostgreSQL.
- Verified the successful import of 1,470 employee records.

### 4. SQL Business Analysis

Performed 15 SQL analyses covering:

1. Total employee count.
2. Department-wise employee distribution.
3. Gender distribution.
4. Overall attrition rate.
5. Department-wise attrition.
6. Job role-wise attrition.
7. Age group-wise attrition.
8. Average salary by department.
9. Salary comparison by attrition.
10. Overtime vs attrition.
11. Job satisfaction analysis.
12. Performance rating analysis.
13. Employee experience analysis.
14. Promotion analysis.
15. Department-wise salary and attrition summary.

### 5. Power BI Dashboard

Developed a single-page HR Analytics dashboard with a navy-blue theme to present important workforce metrics and business insights.

**Key Performance Indicators (KPIs):**
- Total Employees
- Active Employees
- Employees Left
- Attrition Rate

**Visualizations:**
- Department-wise Employee Attrition
- Job Role-wise Employee Attrition
- Overtime vs Attrition
- Job Satisfaction vs Attrition
- Average Salary by Department
- Gender-wise Employee Attrition
- Workforce Distribution by Department

The dashboard helps users explore workforce patterns and understand important HR metrics.

## Key Business Findings

### 1. Department-wise Attrition

| Department | Employees | Employees Left | Attrition Rate |
|---|---:|---:|---:|
| Sales | 446 | 92 | 20.63% |
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 961 | 133 | 13.84% |

**Insight:** Sales has the highest attrition rate, while Research & Development has the largest workforce and the lowest attrition rate among the three departments.

**Recommendation:** HR teams should investigate employee retention challenges within the Sales department.

### 2. Overtime vs Attrition

| Overtime | Employees | Employees Left | Attrition Rate |
|---|---:|---:|---:|
| No | 1,054 | 110 | 10.44% |
| Yes | 416 | 127 | 30.53% |

**Insight:** Employees working overtime have a considerably higher attrition rate than employees who do not work overtime.

**Recommendation:** Review overtime policies, workload distribution, and employee work-life balance.

### 3. Job Satisfaction vs Attrition

| Satisfaction Level | Employees | Employees Left | Attrition Rate |
|---|---:|---:|---:|
| 1 | 289 | 66 | 22.84% |
| 2 | 280 | 46 | 16.43% |
| 3 | 442 | 73 | 16.52% |
| 4 | 459 | 52 | 11.33% |

**Insight:** Employees with the lowest job satisfaction level have the highest attrition rate.

**Recommendation:** Improve employee engagement, collect feedback, and investigate workplace satisfaction concerns.

### 4. Job Role-wise Attrition

| Job Role | Employees Left | Attrition Rate |
|---|---:|---:|
| Sales Representative | 33 | 39.76% |
| Laboratory Technician | 62 | 23.94% |
| Human Resources | 12 | 23.08% |
| Sales Executive | 57 | 17.48% |
| Research Scientist | 47 | 16.10% |
| Manufacturing Director | 10 | 6.90% |
| Healthcare Representative | 9 | 6.87% |
| Manager | 5 | 4.90% |
| Research Director | 2 | 2.50% |

**Insight:** Sales Representatives have the highest attrition rate, while Research Directors have the lowest.

**Recommendation:** Review job-specific workload, career opportunities, employee expectations, and retention practices.

## Overall Business Recommendations

Based on the analysis:

- Develop targeted employee retention strategies for high-attrition departments and job roles.
- Review overtime practices and workload distribution.
- Improve employee engagement and satisfaction.
- Monitor compensation and career development opportunities.
- Conduct regular workforce analysis to identify potential retention challenges.

These recommendations are based on observed patterns and associations. They do not establish that any single factor directly causes employee attrition.

## Project Outcome

This project demonstrates how raw employee data can be transformed into useful business insights through an end-to-end analytics process.

It provides:
- A cleaned and structured employee dataset.
- A PostgreSQL database containing employee records.
- SQL queries for HR business analysis.
- Exploratory data analysis and visualizations.
- A consolidated Power BI dashboard.
- Business findings and actionable recommendations.

## Limitations

- The analysis uses a static sample dataset.
- Findings may not represent actual workforce conditions in a real organization.
- The analysis is descriptive and exploratory, not a predictive attrition model.
- Observed relationships do not establish causation.

## Future Enhancements

- Develop an employee attrition prediction model using Machine Learning.
- Explore advanced workforce segmentation.
- Integrate updated HR datasets for periodic monitoring.
- Introduce automated reporting and refresh workflows.

## Conclusion

The HR Analytics & Workforce Performance project demonstrates the practical application of Python, PostgreSQL, SQL, and Power BI in solving business-oriented HR analytics problems.

By identifying workforce patterns, analyzing employee attrition, and presenting insights through an interactive dashboard, the project supports more informed and data-driven HR decision-making.

---

**Project Category:** HR Analytics | Data Analytics | Business Intelligence

**Technologies:** Python | Pandas | NumPy | PostgreSQL | SQL | Power BI

**Author:** Your Name
