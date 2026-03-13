CREATE DATABASE ticket_db;

\c ticket_db;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    birthdate DATE,
    phone VARCHAR(20) UNIQUE
);

CREATE TABLE concerts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    time TIMESTAMP,
    size INT,
    address VARCHAR(200)
);

CREATE TABLE tariffs (
    id SERIAL PRIMARY KEY,
    price INT NOT NULL,
    position VARCHAR(50),
    date DATE,
    concert_id INT,
    FOREIGN KEY (concert_id) REFERENCES concerts(id)
);

CREATE TABLE tickets (
    user_id INT,
    tariff_id INT,
    payment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (user_id, tariff_id),

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (tariff_id) REFERENCES tariffs(id)
);

INSERT INTO users (name, age, birthdate, phone) VALUES
('Ali',22,'2003-05-10','998901111111'),
('Vali',25,'2000-04-15','998902222222'),
('Sardor',20,'2005-09-01','998903333333');

INSERT INTO concerts (title, time, size, address) VALUES
('Rock Festival','2026-05-10 19:00',5000,'Tashkent Arena'),
('Jazz Night','2026-06-01 20:00',1500,'Art Hall');

INSERT INTO tariffs (price, position, date, concert_id) VALUES
(100000,'VIP','2026-05-10',1),
(60000,'Standard','2026-05-10',1),
(80000,'Premium','2026-06-01',2);

INSERT INTO tickets (user_id, tariff_id) VALUES
(1,1),
(2,2),
(3,3);

SELECT * FROM users;
SELECT * FROM concerts;
SELECT * FROM tariffs;
SELECT * FROM tickets;

SELECT * FROM users
WHERE age > 21;

SELECT * FROM concerts
ORDER BY time DESC;

SELECT * FROM users
LIMIT 2;

SELECT name AS user_name, age
FROM users;

SELECT COUNT(*) AS total_users FROM users;
SELECT MAX(price) FROM tariffs;

SELECT name FROM users
UNION
SELECT title FROM concerts;

UPDATE users
SET phone = '998909999999'
WHERE id = 1;

DELETE FROM tickets
WHERE user_id = 2;

ALTER TABLE users
ADD COLUMN email VARCHAR(100);
