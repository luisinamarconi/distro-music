CREATE DATABASE IF NOT EXISTS music_dist;
USE music_dist;

CREATE TABLE tracks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    artist_name VARCHAR(255),
    label_name VARCHAR(255)
);

CREATE TABLE stores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE track_distributions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    track_id INT,
    store_id INT,
    revenue DECIMAL(10, 2)
);

INSERT INTO stores (name) VALUES
    ('Beatport'),
    ('Spotify'),
    ('Apple Music');

INSERT INTO tracks (title, artist_name, label_name) VALUES
    ('Acid Rain',    'DJ Kaos',   'Voltage Records'),
    ('Deep Signal',  'Maara',     'Voltage Records'),
    ('Neon Pulse',   'DJ Kaos',   'Dark Matter'),
    ('Solar Wind',   'Reeve',     'Dark Matter'),
    ('Phase Shift',  'Maara',     'Circuit Label');

INSERT INTO track_distributions (track_id, store_id, revenue) VALUES
    (1, 1, 120.50),
    (1, 2,  45.00),
    (1, 3,  30.75),
    (2, 1,  98.20),
    (2, 2,  60.10),
    (3, 1, 210.00),
    (3, 3,  55.30),
    (4, 2,  33.00),
    (4, 3,  18.90),
    (5, 1, 175.60),
    (5, 2,  88.00),
    (5, 3,  42.15);
