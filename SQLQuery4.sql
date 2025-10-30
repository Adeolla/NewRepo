DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
employee_id INT,
first_name VARCHAR(50),
last_name VARCHAR(50),
department VARCHAR(50)
);


INSERT INTO employees (employee_id, first_name, last_name, department)
VALUES (1, 'PERCOSO','TECH','DA'),
 (2, 'JOHN', 'DOE', 'CYS'),
 (3, 'FASHY', 'OLORI', 'VA')

UPDATE employees
SET employee_id = 1
WHERE first_name = 'PERCOSO';



SELECT * 
FROM employees