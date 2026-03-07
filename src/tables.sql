DROP TABLE IF EXISTS user_devices_junction;
DROP TABLE IF EXISTS devices;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    user_name VARCHAR(50) NOT NULL
);

CREATE TABLE devices (
    id CHAR(1) PRIMARY KEY,
    device_name VARCHAR(100) NOT NULL
);

CREATE TABLE user_devices_junction (
    user_id INT REFERENCES users(id),
    device_id CHAR(1) REFERENCES devices(id),
    PRIMARY KEY (user_id, device_id)
);

INSERT INTO users (user_name) VALUES
('Larry'),
('Huynh');

INSERT INTO devices (id, device_name) VALUES
('a','iPad'),
('b','iPhone');

INSERT INTO user_devices_junction (user_id, device_id) VALUES
(1,'a'),
(2,'b'),
(2,'a'),
(1,'b');