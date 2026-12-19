-- Each statement SHOULD FAIL. Run ONE at a time.

-- Test 1. Route is full (trigger)
INSERT INTO bus_pass (student_id, route_no, stop_no, semester) VALUES (9, 1, 1, '2026-ODD');

-- Test 2. Second pass in same semester (UNIQUE)
INSERT INTO bus_pass (student_id, route_no, stop_no, semester) VALUES (1, 2, 1, '2026-ODD');

-- Test 3. Stop not on this route (FOREIGN KEY)
INSERT INTO bus_pass (student_id, route_no, stop_no, semester) VALUES (10, 3, 3, '2026-ODD');

