-- 1. CLEANUP (Optional: Runs fresh every time)
DROP TABLE IF EXISTS user_devices_junction;
DROP TABLE IF EXISTS devices;
DROP TABLE IF EXISTS users;

-- 2. USERS TABLE
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- 3. DEVICES TABLE
CREATE TABLE devices (
    id SERIAL PRIMARY KEY,
    device_name VARCHAR(100) NOT NULL
);

-- 4. JUNCTION TABLE (The "Bridge" linking Users to Devices)
CREATE TABLE user_devices_junction (
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    device_id INTEGER REFERENCES devices(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, device_id)
);

-- 5. INSERT DATA (The "Seed" data)
-- Add the User
INSERT INTO users (username, password) VALUES ('larry.huynh', 'hashed_pass_123');

-- Add the Devices
INSERT INTO devices (device_name) VALUES ('Laptop');
INSERT INTO devices (device_name) VALUES ('iPad');
INSERT INTO devices (device_name) VALUES ('iPhone');

-- 6. LINK THEM IN THE JUNCTION (Larry owns all three)
-- Larry (User 1) + Laptop (Device 1)
INSERT INTO user_devices_junction (user_id, device_id) VALUES (1, 1);
-- Larry (User 1) + iPad (Device 2)
INSERT INTO user_devices_junction (user_id, device_id) VALUES (1, 2);
-- Larry (User 1) + iPhone (Device 3)
INSERT INTO user_devices_junction (user_id, device_id) VALUES (1, 3);
