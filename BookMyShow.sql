CREATE DATABASE BookMyShow;
USE BookMyShow;
DROP DATABASE BookMyShow;

#P1
CREATE TABLE users(
	user_id INTEGER PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phoneNumber VARCHAR(15)
);

CREATE TABLE movies(
	movie_id INTEGER PRIMARY KEY,
    movie_name VARCHAR(100),
    movie_duration INTEGER
);

INSERT INTO movies(movie_id, movie_name, movie_duration) VALUES (101, "movie 1", 106);
INSERT INTO movies(movie_id, movie_name, movie_duration) VALUES (102, "movie 2", 90);

CREATE TABLE theatres(
	theatre_id INTEGER PRIMARY KEY,
    theatre_name VARCHAR(50) NOT NULL,
    theatre_location VARCHAR(100)
);

INSERT INTO theatres(theatre_id, theatre_name, theatre_location) VALUES (101, "theatre 1", "theatre 1 location");
INSERT INTO theatres(theatre_id, theatre_name, theatre_location) VALUES (102, "theatre 2", "theatre 2 location");

CREATE TABLE show_details(
	showId INTEGER PRIMARY KEY,
	theatre_id INTEGER,
    movie_id INTEGER,
    show_date DATE,
    show_start_time TIME,
    show_end_time TIME,
    FOREIGN KEY (theatre_id) REFERENCES theatres(theatre_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

INSERT INTO show_details(showId, theatre_id, movie_id, show_date, show_start_time, show_end_time) VALUES (101, 101, 101, '2025-09-25', '18:00:00', '20:30:00');
INSERT INTO show_details(showId, theatre_id, movie_id, show_date, show_start_time, show_end_time) VALUES (102, 102, 102, '2025-09-28', '18:00:00', '20:30:00');

#P2
SELECT 
	s.theatre_id, t.theatre_id, s.movie_id, m.movie_name, m.movie_duration 
FROM 
	show_details s
JOIN 
	theatres t on s.theatre_id = t.theatre_id
JOIN 
	movies m on s.movie_id = m.movie_id
WHERE 
	s.theatre_id = 101 AND s.show_date = '2025-09-25';
