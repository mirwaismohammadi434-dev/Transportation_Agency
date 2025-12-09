-- ============================
--  TABLE: agency
-- ============================
CREATE TABLE agency (
    agency_id        NUMBER PRIMARY KEY,
    address          VARCHAR2(200),
    travel_services  VARCHAR2(200)
);

-- ============================
--  TABLE: employees
-- ============================
CREATE TABLE employees (
    employee_id   NUMBER PRIMARY KEY,
    first_name    VARCHAR2(100),
    last_name     VARCHAR2(100),
    ssn           VARCHAR2(20) unique,
    agency_id     NUMBER,
    Emp_role          VARCHAR2(50),
    salary        NUMBER,

    CONSTRAINT fk_emp_agency
        FOREIGN KEY (agency_id)
        REFERENCES agency(agency_id)
);
select * from bus;
drop table bus cascade constraints;

-- ============================
--  TABLE: bus
-- ============================
CREATE TABLE bus (
    bus_id      NUMBER PRIMARY KEY,
    bus_capacity    NUMBER default null,
    driver      VARCHAR2(100),
    cleaner     VARCHAR2(100) default null,
    bus_type        VARCHAR2(50),
    plate_no    VARCHAR2(50) unique
);

-- ============================
--  TABLE: passenger
-- ============================
CREATE TABLE passenger (
    passenger_id  NUMBER PRIMARY KEY,
    ssn           VARCHAR2(20) unique,
    luggage       VARCHAR2(200) default null,
    passenger_name          VARCHAR2(100),
    father_name   VARCHAR2(100),
    phone_number  VARCHAR2(20) unique
);

-- ============================
--  TABLE: ticket
-- ============================
CREATE TABLE ticket (
    ticket_id     NUMBER PRIMARY KEY,
    destination   VARCHAR2(100),
    source        VARCHAR2(100),
    price         NUMBER,
    seat_no       NUMBER unique,
    passenger_id  NUMBER,
    bus_id        NUMBER,
    agency_id     NUMBER,
    travel_time   VARCHAR2(20),
    travel_date   DATE,

    CONSTRAINT fk_ticket_passenger
        FOREIGN KEY (passenger_id)
        REFERENCES passenger(passenger_id),

    CONSTRAINT fk_ticket_bus
        FOREIGN KEY (bus_id)
        REFERENCES bus(bus_id),

    CONSTRAINT fk_ticket_agency
        FOREIGN KEY (agency_id)
        REFERENCES agency(agency_id)
);

-- ============================
--  TABLE: turn
-- ============================
CREATE TABLE turn (
    turn_no      NUMBER PRIMARY KEY,
    bus_id       NUMBER,
    source       VARCHAR2(100),
    destination  VARCHAR2(100),

    CONSTRAINT fk_turn_bus
        FOREIGN KEY (bus_id)
        REFERENCES bus(bus_id)
);
--trigers--------------------------------------


CREATE SEQUENCE seq_agency START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_agency_ai
BEFORE INSERT ON agency
FOR EACH ROW
BEGIN
    IF :NEW.agency_id IS NULL THEN
        :NEW.agency_id := seq_agency.NEXTVAL;
    END IF;
END;
