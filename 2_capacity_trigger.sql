CREATE OR REPLACE FUNCTION check_route_capacity() RETURNS TRIGGER AS $$
DECLARE
    total_seats  INT;
    issued       INT;
BEGIN
    -- lock the route so two clerks cannot take the last seat together
    PERFORM 1 FROM route WHERE route_no = NEW.route_no FOR UPDATE;

    SELECT COALESCE(SUM(capacity), 0) INTO total_seats
    FROM bus WHERE route_no = NEW.route_no;

    SELECT COUNT(*) INTO issued
    FROM bus_pass
    WHERE route_no = NEW.route_no
      AND semester = NEW.semester
      AND pass_id <> NEW.pass_id;

    IF issued >= total_seats THEN
        RAISE EXCEPTION 'Route % is full for semester %', NEW.route_no, NEW.semester;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_route_capacity
BEFORE INSERT OR UPDATE ON bus_pass
FOR EACH ROW EXECUTE FUNCTION check_route_capacity();
