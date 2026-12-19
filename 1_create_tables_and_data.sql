DROP TABLE IF EXISTS bus_pass, bus, stop, student, driver, route CASCADE;

CREATE TABLE route (
    route_no    INT           PRIMARY KEY,
    route_name  VARCHAR(50)   NOT NULL UNIQUE,
    fee         NUMERIC(8,2)  NOT NULL CHECK (fee > 0)
);

CREATE TABLE stop (
    route_no    INT          NOT NULL REFERENCES route(route_no) ON DELETE CASCADE,
    stop_no     INT          NOT NULL CHECK (stop_no > 0),
    stop_name   VARCHAR(50)  NOT NULL,
    PRIMARY KEY (route_no, stop_no),
    UNIQUE (route_no, stop_name)
);

CREATE TABLE driver (
    driver_id    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_name  VARCHAR(50)  NOT NULL,
    license_no   VARCHAR(20)  NOT NULL UNIQUE,
    phone        CHAR(10)     NOT NULL UNIQUE CHECK (phone ~ '^[0-9]{10}$')
);

CREATE TABLE bus (
    bus_no     VARCHAR(10)  PRIMARY KEY,
    capacity   INT          NOT NULL CHECK (capacity > 0),
    route_no   INT          NOT NULL REFERENCES route(route_no),
    driver_id  INT          NOT NULL UNIQUE REFERENCES driver(driver_id)
);

CREATE TABLE student (
    student_id    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name  VARCHAR(50)  NOT NULL,
    course        VARCHAR(30)  NOT NULL,
    email         VARCHAR(60)  NOT NULL UNIQUE CHECK (email LIKE '%@%')
);

CREATE TABLE bus_pass (
    pass_id     INT GENERATED ALWAYS AS IDENTITY (START WITH 101) PRIMARY KEY,
    student_id  INT          NOT NULL REFERENCES student(student_id),
    route_no    INT          NOT NULL,
    stop_no     INT          NOT NULL,
    semester    VARCHAR(9)   NOT NULL CHECK (semester ~ '^[0-9]{4}-(ODD|EVEN)$'),
    issue_date  DATE         NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (student_id, semester),
    FOREIGN KEY (route_no, stop_no) REFERENCES stop(route_no, stop_no)
);

INSERT INTO route (route_no, route_name, fee) VALUES
(1, 'North Line',        6000),
(2, 'South Line',        7500),
(3, 'East Line',         7000),
(4, 'West Line',         6500),
(5, 'Lake View Express', 5000);

INSERT INTO stop (route_no, stop_no, stop_name) VALUES
(1, 1, 'Central Park'), (1, 2, 'Market Square'), (1, 3, 'Library Circle'),
(2, 1, 'Railway Station'), (2, 2, 'City Hospital'),
(3, 1, 'Old Bridge'), (3, 2, 'Green Colony'),
(4, 1, 'Bus Depot'), (4, 2, 'Temple Road'),
(5, 1, 'Lake View');

INSERT INTO driver (driver_name, license_no, phone) VALUES
('Ramesh Patil',  'DL-1001', '9000000001'),
('Suresh Yadav',  'DL-1002', '9000000002'),
('Imran Shaikh',  'DL-1003', '9000000003'),
('John Dsouza',   'DL-1004', '9000000004'),
('Vikas More',    'DL-1005', '9000000005'),
('Harpreet Singh','DL-1006', '9000000006'),
('Anil Kamble',   'DL-1007', '9000000007');

INSERT INTO bus (bus_no, capacity, route_no, driver_id) VALUES
('BUS-01', 3, 1, 1),
('BUS-02', 2, 2, 2),
('BUS-03', 2, 2, 3),
('BUS-04', 2, 3, 4),
('BUS-05', 3, 4, 5),
('BUS-06', 2, 5, 6);

INSERT INTO student (student_name, course, email) VALUES
('Aarav Sharma', 'BSc IT',   'aarav@college.edu'),
('Diya Nair',    'BCom',     'diya@college.edu'),
('Kabir Khan',   'BSc CS',   'kabir@college.edu'),
('Meera Joshi',  'BA',       'meera@college.edu'),
('Rohan Gupta',  'BSc IT',   'rohan@college.edu'),
('Sneha Rao',    'BMS',      'sneha@college.edu'),
('Aditya Verma', 'BCA',      'aditya@college.edu'),
('Priya Iyer',   'BCom',     'priya@college.edu'),
('Farhan Ali',   'BSc CS',   'farhan@college.edu'),
('Neha Kulkarni','BA',       'neha@college.edu');

INSERT INTO bus_pass (student_id, route_no, stop_no, semester, issue_date) VALUES
(1, 1, 1, '2026-EVEN', '2026-01-05'),
(2, 4, 1, '2026-EVEN', '2026-01-06'),
(1, 1, 1, '2026-ODD',  '2026-07-01'),
(2, 1, 2, '2026-ODD',  '2026-07-01'),
(3, 1, 2, '2026-ODD',  '2026-07-02'),
(4, 1, 3, '2026-ODD',  '2026-07-02'),
(5, 2, 1, '2026-ODD',  '2026-07-03'),
(6, 2, 1, '2026-ODD',  '2026-07-03'),
(7, 2, 2, '2026-ODD',  '2026-07-04'),
(8, 3, 1, '2026-ODD',  '2026-07-04');
