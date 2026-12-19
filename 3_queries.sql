-- Run ONE query at a time: select it, then press F5

-- Q1. List all stops of a route in order
SELECT stop_no, stop_name FROM stop WHERE route_no = 1 ORDER BY stop_no;

-- Q2. Number of passes issued per route
SELECT r.route_no, r.route_name, COUNT(p.pass_id) AS total_passes
FROM route r
LEFT JOIN bus_pass p ON p.route_no = r.route_no
GROUP BY r.route_no, r.route_name
ORDER BY r.route_no;

-- Q3. Routes with more passes than bus capacity
SELECT r.route_no, r.route_name, p.semester,
       COUNT(p.pass_id) AS passes_issued,
       COALESCE(c.total_capacity, 0) AS total_capacity
FROM route r
JOIN bus_pass p ON p.route_no = r.route_no
LEFT JOIN (SELECT route_no, SUM(capacity) AS total_capacity
           FROM bus GROUP BY route_no) c ON c.route_no = r.route_no
GROUP BY r.route_no, r.route_name, p.semester, c.total_capacity
HAVING COUNT(p.pass_id) > COALESCE(c.total_capacity, 0);

-- Q4. Total pass fee collected per semester
SELECT p.semester, COUNT(*) AS passes, SUM(r.fee) AS total_fee
FROM bus_pass p
JOIN route r ON r.route_no = p.route_no
GROUP BY p.semester
ORDER BY p.semester;

-- Extra 1. Students on routes costing more than average
SELECT DISTINCT s.student_name, r.route_name, r.fee
FROM student s
JOIN bus_pass p ON p.student_id = s.student_id
JOIN route r ON r.route_no = p.route_no
WHERE r.fee > (SELECT AVG(fee) FROM route)
ORDER BY s.student_name;

-- Extra 2. Students without a pass in 2026-ODD
SELECT student_name, course FROM student s
WHERE NOT EXISTS (SELECT 1 FROM bus_pass p WHERE p.student_id = s.student_id AND p.semester = '2026-ODD')
ORDER BY student_name;

