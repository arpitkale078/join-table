CREATE TABLE cities (
    city_id TEXT PRIMARY KEY,
    city_name VARCHAR NOT NULL
);

INSERT INTO cities (city_id, city_name)
VALUES
('C1','Amravati'),
('C2','Nagpur'),
('C3','Ratnagiri');


select * from cities

drop table cities


CREATE TABLE citizens (
    citizen_id SERIAL PRIMARY KEY,
    citizen_name VARCHAR NOT NULL,
    age INT,
    city_id TEXT REFERENCES cities(city_id)
);

INSERT INTO citizens (citizen_name, age, city_id)
VALUES
('Ananya Deshmukh', 28, 'C1'),
('Rohit Kapoor', 32, 'C2'),
('Meera Iyer', 25, 'C3'),
('Vikas Verma', 40, 'C1'),
('Tanya Malhotra', 30, 'C2');

select * from citizens 

drop table citizens

SELECT ct.citizen_name, ct.age, c.city_name
FROM citizens ct
JOIN cities c ON ct.city_id = c.city_id;



