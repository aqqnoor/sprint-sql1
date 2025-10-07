SELECT CASE WHEN budget > 1000000 THEN upper(name) || ' ' || '- LARGE BUDGET' 
WHEN budget BETWEEN 700000 AND 1000000 THEN upper(substr(name, 1, 1)) || substr(lower(name), 2) || ' - Medium Budget'
WHEN budget < 700000 THEN lower(name) || ' - small budget' END AS 'department_display'
FROM departments
ORDER BY department_display DESC;

SELECT upper(last_name) || ', ' || upper(first_name) || ' - '|| lower(position) AS employee_info FROM employees
WHERE (first_name LIKE '_a%' OR first_name LIKE '_e%') AND (position LIKE '%Manager' OR position LIKE  '%Analyst')
ORDER BY employee_info ASC;

SELECT 'Product: '|| name || ' | Price: '|| price || ' | Rating: '|| rating AS product_summary FROM products
WHERE length(name) - length(replace(name, ' ', '')) + 1 = 2 AND rating > (
    SELECT avg(rating) FROM products
)
ORDER BY product_summary DESC;