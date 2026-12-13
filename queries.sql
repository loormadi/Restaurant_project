use restaurant_db;

-- display all employees ordered by last name 
select * from employee
order by last_name asc;

-- display emps hired on or after 1/1
select *
from employee
where hire_date >= '2024-01-01';

-- display 
select * 
from position
where hourly_rate > 8.00
order by hourly_rate desc;

-- display all shifts on 8/12
select * from shift 
where date = '2026-12-08';

-- emps whose first name starts w s
select *
from employee
where first_name like 's%'; #like/start with

-- emps w their location name
select
employee.first_name,
employee.last_name,
location.name as location_name
from employee inner join location
on employee.location_id = location.id;

-- emps w all positions theyre qualified for
select
employee.first_name,
employee.last_name,
position.name as position_name
from employee 
inner join employee_position
on employee.id = employee_position.employee_id
inner join `position`
on employee_position.position_id = `position`.id;


ALTER TABLE `position`
ADD CONSTRAINT unique_position_name UNIQUE (name);

-- every shift w full name, position and location name, ordered by date and start time
select
shift.id as shift_id,
shift.date,
shift.start_time,
shift.end_time,
concat(employee.first_name, ' ', employee.last_name) as employee_name,
position.name as position_name,
location.name as location_name
from shift
join employee_position
on shift.employee_position_id = employee_position.id
join employee
on employee_position.employee_id = employee.id
join position
on employee_position.position_id = position.id
join location
on employee.location_id = location.id
order by shift.date asc,
shift.start_time asc;

-- every location w its emp count, including locations w no emps
select location.name, 
count(employee.id) as employee_count
from location
left join employee
on location.id = employee.location_id
group by location.id, location.name
order by location.id;

-- emps who have no assigned shifts
select 
employee.id,
concat(employee.first_name, ' ', employee.last_name) as employee_name
from employee
where not exists(
select *
from employee_position
join shift
on employee_position.id = shift.employee_position_id
where employee_position.employee_id = employee.id
);

-- num of qualified emps per position
select 
`position`.name, 
count(employee_position.employee_id) as qualified_employees
from `position`
left join employee_position
on `position`.id = employee_position.position_id
group by position.id, position.name
order by position.id;

-- total scheduled working hours per emp
select
concat(employee.first_name, ' ', employee.last_name) as employee_name,
coalesce(sum(timestampdiff(hour, shift.start_time, shift.end_time)), 0) as total_hours
from employee
left join employee_position
on employee.id = employee_position.employee_id
left join shift
on employee_position.id = shift.employee_position_id
group by employee.id, employee.first_name, employee.last_name
order by total_hours desc;

-- location w more than two emps
select
location.name,
count(employee.id) as employee_count
from location
left join employee
on location.id = employee.location_id
group by location.id, location.name
having count(employee.id) > 2;

-- calc total labor cost per location
select 
location.name as location_name,
coalesce(sum(timestampdiff(hour, shift.start_time, shift.end_time)
* `position`.hourly_rate
),
0) as total_labor_cost
from location
left join employee
on location.id = employee.location_id
left join employee_position
on employee.id = employee_position.employee_id
left join shift
on employee_position.id = shift.employee_position_id
left join `position`
on employee_position.position_id = position.id
group by location.id, location.name
order by location.id;

-- emp w the highest total scheduled hours
select
concat(employee.first_name, ' ', employee.last_name) as employee_name,
coalesce(sum(timestampdiff(hour, shift.start_time, shift.end_time)), 0) as total_hours
from employee
left join employee_position
on employee.id = employee_position.employee_id
left join shift
on employee_position.id = shift.employee_position_id
group by employee.id, employee.first_name, employee.last_name
order by total_hours desc
limit 1;
