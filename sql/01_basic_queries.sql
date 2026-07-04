USE HR_Analytics;
GO

/* =========================================================
   HR ANALYTICS + TURNOVER PREDICTION
   Projeto 02 — Basic SQL Analytics
========================================================= */

-- KPI 1 — Total de funcionários
SELECT
    COUNT(*) AS total_employees
FROM employees;


-- KPI 2 — Turnover geral
SELECT
    Attrition,
    COUNT(*) AS total
FROM employees
GROUP BY Attrition;


-- KPI 3 — Turnover por departamento
SELECT
    Department,
    Attrition,
    COUNT(*) AS total
FROM employees
GROUP BY
    Department,
    Attrition
ORDER BY Department;


-- KPI 4 — Salário médio por departamento
SELECT
    Department,
    AVG(MonthlyIncome) AS avg_salary
FROM employees
GROUP BY Department
ORDER BY avg_salary DESC;


-- KPI 5 — Taxa percentual de turnover
SELECT
    CAST(
        100.0 *
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*)
    AS DECIMAL(5,2)) AS turnover_rate_pct
FROM employees;


-- KPI 6 — Turnover por OverTime
SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    CAST(
        100.0 *
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*)
    AS DECIMAL(5,2)) AS turnover_pct
FROM employees
GROUP BY OverTime;


-- KPI 7 — Turnover por Job Role
SELECT
    JobRole,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    CAST(
        100.0 *
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*)
    AS DECIMAL(5,2)) AS turnover_pct
FROM employees
GROUP BY JobRole
ORDER BY turnover_pct DESC;


-- KPI 8 — Primeira CTE
WITH department_stats AS (
    SELECT
        Department,
        AVG(MonthlyIncome) AS avg_salary,
        COUNT(*) AS total_employees
    FROM employees
    GROUP BY Department
)
SELECT *
FROM department_stats
ORDER BY avg_salary DESC;


-- KPI 9 — Primeira Window Function
SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    RANK() OVER(
        PARTITION BY Department
        ORDER BY MonthlyIncome DESC
    ) AS salary_rank
FROM employees;

-- KPI 10 — Turnover por OverTime

SELECT
    OverTime,
    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN Attrition='Yes'
            THEN 1
            ELSE 0
        END
    ) AS attrition_count,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition='Yes'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*)
    AS DECIMAL(5,2))

    AS turnover_pct

FROM employees

GROUP BY OverTime;



-- KPI 11 — Turnover por Job Role

SELECT
    JobRole,

    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN Attrition='Yes'
            THEN 1
            ELSE 0
        END
    ) AS attrition_count,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition='Yes'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*)
    AS DECIMAL(5,2))

    AS turnover_pct

FROM employees

GROUP BY JobRole

ORDER BY turnover_pct DESC;