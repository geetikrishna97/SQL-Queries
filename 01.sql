use sql_proj_01;
-- create table mployees
create table employees (
employee_id serial primary key,
name varchar(100),
department varchar(50),
salary decimal(10,2)
);
select * from employees;

-- Insert records for three departments
insert into employees (name,department,salary) values
 ('John Doe', 'Engineering' , '63000'),
 ('Jane Smith','Engineering','55000'),
 ('Michael Johnson','Engineering','64000'),
 ('Emily Davis','Marketing','50000'),
 ('Chris Brown','Marketing','55000'),
 ('Emma Wilson','Marketing','50000'),
 ('Alex lee','Sales','50000'),
 ('Sarah Adams','Sales','58000'),
 ('Ryan Clark','Sales','61000');

/*

Write a SQL query to find the second highest salary

*/

select * from employees
order by salary desc
limit 1 offset 1;


-- window function dense_rank

select * 
from
( select *,
dense_rank() over (order by salary desc) drn
from employees ) as subquery
where drn = 2;

-- Added a new record
insert into employees (name,department,salary) values ('Zara Xiao','Sales',63000);
-- Get the details of the employee with the second highest salary from each department
select * from
( select *,
dense_rank() over (partition by department order by salary desc) drn
from employees ) as subquery
where drn = 2;