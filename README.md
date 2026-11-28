# HR & Employee Data Analysis Using MySQL

An end-to-end SQL analytics project focused on exploring workforce data, analyzing employee salaries, evaluating departmental performance, and generating meaningful HR business insights using MySQL.

## Project Overview

This project demonstrates how relational database management and SQL analysis can be used to solve practical Human Resources (HR) business problems.

A fictional company's employee database was designed and populated with structured HR records. The data was then explored, analyzed, and validated using SQL queries to identify workforce patterns, salary trends, employee performance, and departmental insights.

The project also includes an Excel-ready dataset for creating an HR analytics dashboard.

## Project Objectives

- Analyze employee distribution across different departments.
- Examine workforce composition by employment status and gender.
- Identify salary patterns across departments and job positions.
- Evaluate employee performance ratings.
- Analyze salary revisions and historical salary changes.
- Identify data quality issues and validate database records.
- Generate actionable insights to support HR decision-making.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management and SQL analysis |
| MySQL Workbench | Database design, query execution, and data export |
| Microsoft Excel | Data visualization and HR dashboard development |
| GitHub | Project documentation and version control |

## Database Design

The project uses a relational database named `hr_employee_analysis`, consisting of five interconnected tables.

| Table | Description |
|---|---|
| `departments` | Stores department names and locations |
| `job_titles` | Stores available job positions |
| `employees` | Contains employee information and employment details |
| `salary_history` | Maintains employee salary records and revisions |
| `performance_reviews` | Stores employee performance ratings and review information |

### Database Relationships

- One department can have multiple employees.
- One job title can be assigned to multiple employees.
- One employee can have multiple salary records.
- One employee can have multiple performance reviews.

## Dataset Overview

The database contains fictional employee information created for educational and portfolio purposes.

| Table | Initial Records | Final Records |
|---|---:|---:|
| Departments | 8 | 8 |
| Job Titles | 15 | 15 |
| Employees | 30 | 30 |
| Salary History | 30 | 35 |
| Performance Reviews | 30 | 30 |

Five additional historical salary records were introduced to demonstrate salary progression and revision analysis.

## SQL Skills Demonstrated

This project covers fundamental and intermediate SQL concepts, including:

- Database and table creation
- Primary Keys and Foreign Keys
- SELECT, WHERE, DISTINCT, ORDER BY, and LIMIT
- Filtering with IN, BETWEEN, LIKE, and IS NULL
- Aggregate Functions: COUNT, SUM, AVG, MIN, and MAX
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN, and RIGHT JOIN
- Multiple-table JOIN operations
- Subqueries and correlated subqueries
- EXISTS and NOT EXISTS
- Data validation and quality checks
- Date functions and salary history analysis

## Key Business Analysis Areas

### 1. Workforce Analysis
- Total employee headcount
- Active and terminated employee distribution
- Department-wise employee distribution
- Gender distribution across departments
- Employee hiring trends

### 2. Salary Analysis
- Average, minimum, and maximum salaries
- Department-wise salary comparison
- Highest-paid employees
- Salary expenditure analysis
- Salary revisions and percentage increases

### 3. Performance Analysis
- Average performance ratings
- Department-wise performance comparison
- Identification of high-performing employees
- Performance and salary comparisons

### 4. Data Quality Analysis
- Missing value checks
- Duplicate record identification
- Employee and department relationship validation
- Employment status and termination date validation
- Salary record consistency checks
- Performance rating validation



## How to Run This Project

Follow these steps to reproduce the project using MySQL Workbench.

1. Clone or download this GitHub repository.
2. Open MySQL Workbench and connect to your MySQL server.
3. Open and execute the database creation and table creation scripts in the `sql/` folder.
4. Execute the data insertion script to populate the tables.
5. Run the analysis scripts in numerical order to explore the database and reproduce the business analysis.
6. Alternatively, import the complete database using the SQL dump available in the `database/` folder.
7. Open the Excel workbook in the `dashboard/` folder to explore the exported analysis datasets.

**Note:** The SQL dump already contains the database structure and data. If you import that dump, you do not need to execute the database creation, table creation, and data insertion scripts again.

## Key Findings

This section will document the actual findings obtained from the completed SQL analysis and dashboard.

Examples of findings to include:
- Department with the highest employee count.
- Department with the highest average salary.
- Distribution of active and terminated employees.
- Department with the highest average performance rating.
- Employees with recorded salary increases.

*All findings should be supported by actual query results.*

## Project Highlights

- Designed a relational database with five interconnected tables.
- Created and analyzed a fictional HR dataset.
- Applied SQL JOINs, aggregate functions, and subqueries to solve business questions.
- Performed data quality checks and improved salary history records.
- Prepared analysis datasets for Excel-based HR reporting.

## Disclaimer

This project uses fictional employee data for educational and portfolio demonstration purposes. It does not contain real employee or company information.

## Author

**Md. Asikur Rahaman**

- LinkedIn: [linkedin.com/in/shanto-asikur007](https://linkedin.com/in/shanto-asikur007)
- GitHub: [github.com/shantoasikur](https://github.com/shantoasikur)

---

If you find this project useful, feel free to explore the SQL scripts and share feedback.
