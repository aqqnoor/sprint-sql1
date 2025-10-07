SELECT first_name, last_name, salary, department_id
FROM employees
ORDER BY department_id ASC, salary DESC, last_name ASC;

-- Query 2: Retrieve department details with the number of employees
SELECT departments.name, departments.budget, COUNT(DISTINCT employees.employee_id) AS number_of_employees
FROM departments
LEFT JOIN employees ON departments.department_id = employees.department_id
GROUP BY departments.department_id, departments.name
ORDER BY number_of_employees DESC, departments.name ASC;

-- Query 3: Retrieve product details ordered by rating, price, and quantity
SELECT name, price, rating, quantity
FROM products
ORDER BY rating DESC, price ASC, quantity DESC;

-- Query 4: Retrieve employees with less than 5 years of service
SELECT first_name, last_name, hire_date,
       round((JULIANDAY(DATETIME('now')) - JULIANDAY(hire_date)) / 365.25) AS years_of_service
FROM employees
WHERE (JULIANDAY(DATETIME('now')) - JULIANDAY(hire_date)) / 365.25 < 5
ORDER BY years_of_service DESC, hire_date ASC;