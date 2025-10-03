CREATE TABLE airlines (
    airline_id TEXT PRIMARY KEY,
    airline_name VARCHAR NOT NULL
);

INSERT INTO airlines (airline_id, airline_name)
VALUES
('AI','Air India'),
('IG','IndiGo'),
('SJ','SpiceJet');

select * from airlines

drop table airlines


CREATE TABLE flights (
    flight_id SERIAL PRIMARY KEY,
    flight_no VARCHAR NOT NULL,
    destination VARCHAR NOT NULL,
    airline_id TEXT REFERENCES airlines(airline_id)
);

INSERT INTO flights (flight_no, destination, airline_id)
VALUES
('AI101','New York','AI'),
('IG202','Dubai','IG'),
('SJ303','Singapore','SJ'),
('AI104','London','AI'),
('IG205','Bangkok','IG');

select table flights

drop table flights



SELECT f.flight_no, f.destination, a.airline_name
FROM flights f
JOIN airlines a ON f.airline_id = a.airline_id;



