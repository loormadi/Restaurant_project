use restaurant_db;

insert into location (name, city)
values
('central branch', 'ramallah'),
('north branch', 'nablus'),
('south branch', 'hebron'),
('east branch', 'jericho');

select * from location;

insert into `position` (name, hourly_rate)
values
('server', 7.50),
('line cook', 11.00),
('host', 9.00),
('manager', 16.00);

select * from `position`;

SELECT id, name FROM location;


insert into employee (first_name, last_name, email, hire_date, location_id)
values
('loor', 'madi', 'loormadi1@gmail.com', '2023-11-23', 
(select id from location where name = 'central branch')),
('sary', 'hammad', 'saryhammad@gmail.com', '2024-06-14', 
(select id from location where name = 'central branch')),
('asma', 'azam', 'asmaazam@gmail.com', '2022-09-28', 
(select id from location where name = 'central branch')),
('ali', 'bani jaber', 'alibanijaber@gmail.com', '2023-08-20', 
(select id from location where name = 'central branch')),
('sally', 'issa', 'sallyissa@gmail.com', '2025-02-09', 
(select id from location where name = 'north branch')),
('anas', 'hamdan', 'anashamdan@gmail.com', '2022-04-18', 
(select id from location where name = 'north branch')),
('yasmine', 'abu el rob', 'yasmineabuelrob@gmail.com', '2025-10-25', 
(select id from location where name = 'north branch')),
('nasser', 'awwad', 'nasserawwad@gmail.com', '2026-01-12', 
(select id from location where name = 'south branch'));

SELECT * FROM employee;

SELECT id, first_name, last_name
FROM employee;

SELECT id, name
FROM `position`;



INSERT INTO employee_position (employee_id, position_id)
VALUES
(
    (SELECT id FROM employee WHERE email = 'loormadi1@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'manager')
),
(
    (SELECT id FROM employee WHERE email = 'saryhammad@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'server')
),
(
    (SELECT id FROM employee WHERE email = 'saryhammad@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'host')
),
(
    (SELECT id FROM employee WHERE email = 'asmaazam@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'line cook')
),
(
    (SELECT id FROM employee WHERE email = 'alibanijaber@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'server')
),
(
    (SELECT id FROM employee WHERE email = 'alibanijaber@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'host')
),
(
    (SELECT id FROM employee WHERE email = 'sallyissa@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'line cook')
),
(
    (SELECT id FROM employee WHERE email = 'anashamdan@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'server')
),
(
    (SELECT id FROM employee WHERE email = 'yasmineabuelrob@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'host')
),
(
    (SELECT id FROM employee WHERE email = 'nasserawwad@gmail.com'),
    (SELECT id FROM `position` WHERE name = 'server')
);


SELECT
    CONCAT(employee.first_name, ' ', employee.last_name) AS employee_name,
    GROUP_CONCAT(`position`.name SEPARATOR ', ') AS positions
FROM employee
JOIN employee_position
    ON employee.id = employee_position.employee_id
JOIN `position`
    ON employee_position.position_id = `position`.id
GROUP BY employee.id, employee.first_name, employee.last_name;


INSERT INTO shift
    (date, start_time, end_time, employee_position_id)
VALUES
(
    '2026-12-08', '09:00:00', '17:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'loormadi1@gmail.com'
       AND `position`.name = 'manager')
),
(
    '2026-12-08', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'saryhammad@gmail.com'
       AND `position`.name = 'server')
),
(
    '2026-12-08', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'asmaazam@gmail.com'
       AND `position`.name = 'line cook')
),
(
    '2026-12-08', '11:00:00', '15:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'alibanijaber@gmail.com'
       AND `position`.name = 'host')
),
(
    '2026-12-09', '09:00:00', '17:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'loormadi1@gmail.com'
       AND `position`.name = 'manager')
),
(
    '2026-12-09', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'nasserawwad@gmail.com'
       AND `position`.name = 'server')
),
(
    '2026-12-09', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'sallyissa@gmail.com'
       AND `position`.name = 'line cook')
),
(
    '2026-12-09', '12:00:00', '18:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'alibanijaber@gmail.com'
       AND `position`.name = 'server')
),
(
    '2026-12-10', '09:00:00', '17:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'loormadi1@gmail.com'
       AND `position`.name = 'manager')
),
(
    '2026-12-10', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'saryhammad@gmail.com'
       AND `position`.name = 'server')
),
(
    '2026-12-10', '10:00:00', '16:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'asmaazam@gmail.com'
       AND `position`.name = 'line cook')
),
(
    '2026-12-10', '12:00:00', '18:00:00',
    (SELECT employee_position.id
     FROM employee_position
     JOIN employee
        ON employee_position.employee_id = employee.id
     JOIN `position`
        ON employee_position.position_id = `position`.id
     WHERE employee.email = 'anashamdan@gmail.com'
       AND `position`.name = 'server')
);

    
SELECT * FROM shift;

SELECT
    shift.id,
    shift.date,
    shift.start_time,
    shift.end_time,
    CONCAT(employee.first_name, ' ', employee.last_name) AS employee_name,
    `position`.name AS position
FROM shift
JOIN employee_position
    ON shift.employee_position_id = employee_position.id
JOIN employee
    ON employee_position.employee_id = employee.id
JOIN `position`
    ON employee_position.position_id = `position`.id
ORDER BY shift.date, shift.start_time;