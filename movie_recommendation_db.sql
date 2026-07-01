CREATE DATABASE movie_recommendation_db;
USE movie_recommendation_db;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT
);

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200),
    genre VARCHAR(100)
);

CREATE TABLE Ratings (
    user_id INT,
    movie_id INT,
    rating DECIMAL(2,1),
    PRIMARY KEY (user_id, movie_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

CREATE TABLE Watch_History (
    user_id INT,
    movie_id INT,
    watch_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

INSERT INTO Users (name, age) VALUES
('Rahul', 22),
('Sneha', 21),
('Amit', 23),
('Priya', 20),
('Karan', 24);

INSERT INTO Movies (title, genre) VALUES
('Inception', 'Sci-Fi'),
('Interstellar', 'Sci-Fi'),
('Avengers', 'Action'),
('Titanic', 'Romance'),
('Joker', 'Drama'),
('3 Idiots', 'Comedy'),
('Bahubali', 'Action');

INSERT INTO Ratings (user_id, movie_id, rating) VALUES
(1,1,4.5),
(1,2,5.0),
(1,3,4.0),
(2,1,4.0),
(2,4,3.5),
(2,5,4.5),
(3,2,4.5),
(3,3,5.0),
(3,6,4.0),
(4,4,5.0),
(4,5,4.0),
(4,7,4.5),
(5,1,3.5),
(5,6,4.5),
(5,7,5.0);

INSERT INTO Watch_History (user_id, movie_id, watch_date) VALUES
(1,1,'2025-01-01'),
(1,2,'2025-01-05'),
(2,4,'2025-02-10'),
(3,3,'2025-03-15'),
(4,5,'2025-04-01'),
(5,7,'2025-04-10');

INSERT INTO Users (name, age) VALUES
('Arjun', 22),
('Meena', 21),
('Ravi', 25),
('Anjali', 23),
('Vikram', 24),
('Pooja', 22),
('Suresh', 26),
('Neha', 20),
('Manoj', 27),
('Divya', 21);

INSERT INTO Movies (title, genre) VALUES
('Pushpa', 'Action'),
('RRR', 'Action'),
('KGF', 'Action'),
('Dangal', 'Drama'),
('PK', 'Comedy'),
('Zindagi Na Milegi Dobara', 'Drama'),
('Kabir Singh', 'Romance'),
('Drishyam', 'Thriller'),
('War', 'Action'),
('Pathaan', 'Action');

INSERT INTO Ratings (user_id, movie_id, rating) VALUES
(6,8,4.5),(6,9,4.0),(6,10,5.0),
(7,11,4.5),(7,12,5.0),(7,1,4.0),
(8,13,4.5),(8,2,4.0),(8,3,4.5),
(9,4,5.0),(9,5,4.5),(9,6,4.0),
(10,7,4.5),(10,8,4.0),(10,9,5.0),
(11,10,4.5),(11,11,5.0),(11,2,4.0),
(12,3,5.0),(12,4,4.5),(12,5,4.0),
(13,6,4.5),(13,7,4.0),(13,8,5.0),
(14,9,4.5),(14,10,4.0),(14,11,5.0),
(15,12,4.5),(15,13,5.0),(15,1,4.0);

INSERT INTO Watch_History (user_id, movie_id, watch_date) VALUES
(6,8,'2025-02-01'),
(7,11,'2025-02-05'),
(8,13,'2025-02-10'),
(9,4,'2025-02-15'),
(10,7,'2025-03-01'),
(11,10,'2025-03-05'),
(12,3,'2025-03-10'),
(13,6,'2025-03-15'),
(14,9,'2025-03-20'),
(15,12,'2025-03-25');

INSERT INTO Watch_History (user_id, movie_id, watch_date) VALUES
(1,3,'2025-02-01'),
(1,4,'2025-02-05'),
(1,5,'2025-02-10'),

(2,1,'2025-02-03'),
(2,2,'2025-02-07'),

(3,1,'2025-02-08'),
(3,7,'2025-02-12'),

(4,2,'2025-02-15'),
(4,6,'2025-02-18'),

(5,3,'2025-02-20'),
(5,4,'2025-02-25'),

(6,1,'2025-03-01'),
(6,2,'2025-03-03'),
(6,3,'2025-03-05'),

(7,4,'2025-03-06'),
(7,5,'2025-03-08'),

(8,6,'2025-03-10'),
(8,7,'2025-03-12'),

(9,8,'2025-03-14'),
(9,9,'2025-03-16'),

(10,10,'2025-03-18'),
(10,11,'2025-03-20');


SELECT * FROM Users;
SELECT * FROM Movies;
SELECT * FROM Ratings;
SELECT * FROM Watch_History;

-- top rated movies
SELECT m.title, AVG(r.rating) AS avg_rating
FROM Movies m
JOIN Ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id
ORDER BY avg_rating DESC;

-- most popular genres
SELECT genre, COUNT(*) AS total_movies
FROM Movies
GROUP BY genre
ORDER BY total_movies DESC;

-- Recommend movies liked by users with similar taste
SELECT DISTINCT m.title
FROM Ratings r1
JOIN Ratings r2 ON r1.movie_id = r2.movie_id
JOIN Movies m ON r2.movie_id = m.movie_id
WHERE r1.user_id = 1
AND r2.user_id != 1
AND r2.rating >= 4;

-- find most active users
SELECT user_id, COUNT(movie_id) AS movies_watched
FROM Watch_History
GROUP BY user_id
ORDER BY movies_watched DESC;

-- trending movies
SELECT m.title, COUNT(w.movie_id) AS watch_count
FROM Watch_History w
JOIN Movies m ON w.movie_id = m.movie_id
GROUP BY m.movie_id
ORDER BY watch_count DESC;
