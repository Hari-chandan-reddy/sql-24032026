-- Database selection
USE cdg_hyd_jfs_050;

-- =========================
-- TABLE CREATION
-- =========================

CREATE TABLE employee(
    employee_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    CONSTRAINT pk_employee_employee_id PRIMARY KEY (employee_id)
);

CREATE TABLE staff(
    staff_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    staff_type VARCHAR(50) NOT NULL,
    CONSTRAINT pk_staff_staff_id PRIMARY KEY (staff_id)
);

CREATE TABLE parking_space(
    parking_space_id INT,
    parking_lot_number VARCHAR(50) NOT NULL,
    employee_id INT,
    staff_id INT,
    CONSTRAINT pk_parking_space_parking_space_id PRIMARY KEY (parking_space_id),
    CONSTRAINT fk_parking_space_employee_id 
        FOREIGN KEY (employee_id) REFERENCES employee (employee_id),
    CONSTRAINT fk_parking_space_staff_id 
        FOREIGN KEY (staff_id) REFERENCES staff (staff_id)
);

-- =========================
-- DATA INSERTION
-- =========================

INSERT INTO employee VALUES
(1, 'Rahul', 'Sharma'),
(2, 'Anjali', 'Verma'),
(3, 'Kiran', 'Reddy'),
(4, 'Meera', 'Patel'),
(5, 'Arjun', 'Singh');

INSERT INTO staff VALUES
(101, 'Suresh', 'Naidu', 'Security'),
(102, 'Lakshmi', 'Iyer', 'Maintenance'),
(103, 'Ravi', 'Kumar', 'Admin'),
(104, 'Pooja', 'Das', 'HR'),
(105, 'Manoj', 'Yadav', 'Cleaner');

INSERT INTO parking_space VALUES
(1, 'A1', 1, NULL),
(2, 'A2', 2, NULL),
(3, 'B1', NULL, 101),
(4, 'B2', NULL, 102);

-- =========================
-- JOIN QUERIES
-- =========================

-- INNER JOIN
SELECT e.employee_id, e.first_name, e.last_name, ps.parking_lot_number
FROM employee e
INNER JOIN parking_space ps
ON e.employee_id = ps.employee_id;

-- LEFT JOIN
SELECT e.employee_id, e.first_name, e.last_name, ps.parking_lot_number
FROM employee e
LEFT JOIN parking_space ps
ON e.employee_id = ps.employee_id;

-- RIGHT JOIN
SELECT e.employee_id, e.first_name, e.last_name, ps.parking_lot_number
FROM employee e
RIGHT JOIN parking_space ps
ON e.employee_id = ps.employee_id;

-- FULL OUTER JOIN (simulated using UNION)
SELECT e.employee_id, e.first_name, e.last_name, ps.parking_lot_number
FROM employee e
LEFT JOIN parking_space ps
ON e.employee_id = ps.employee_id
UNION
SELECT e.employee_id, e.first_name, e.last_name, ps.parking_lot_number
FROM employee e
RIGHT JOIN parking_space ps
ON e.employee_id = ps.employee_id;

-- CASE expression
SELECT parking_space_id,
       parking_lot_number,
       CASE
           WHEN employee_id IS NOT NULL THEN employee_id
           ELSE staff_id
       END AS owner_id
FROM parking_space;