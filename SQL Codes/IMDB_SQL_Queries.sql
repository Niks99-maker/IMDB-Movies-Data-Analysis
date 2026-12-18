USE project_movie_database;

SHOW TABLES;

-- Question A: Get all data about movies

SELECT * FROM movies;

-- Question B: Get all data about directors

SELECT * FROM directors;

-- Question C: Count total movies

SELECT COUNT(*) AS total_movies
FROM movies;

-- Question D: Find three specific directors

SELECT * FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- Question E: Find directors whose names start with S

SELECT * FROM directors
WHERE name LIKE 'S%';

-- Question F: Count female directors

SELECT COUNT(*) AS total_female_directors
FROM directors
WHERE gender = 1;

-- Question G: Find the first 10 female directors

SELECT name
FROM directors
WHERE gender = 1
ORDER BY id ASC
LIMIT 10;

-- Question H: Find the 3 most popular movies

SELECT title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- Question I: Find the 3 most bankable movies

SELECT title, revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;

-- Question J: Find the highest average vote since 2000

SELECT title, vote_average, release_date
FROM movies
WHERE release_date >= '2000-01-01'
AND vote_average = (
    SELECT MAX(vote_average)
    FROM movies
    WHERE release_date >= '2000-01-01'
);

-- Question K: Find movies directed by Brenda Chapman

SELECT d.name, m.title
FROM directors AS d
LEFT JOIN movies AS m
ON d.id = m.director_id
WHERE d.name = 'Brenda Chapman';

-- Question L: Which director made the most movies?

SELECT d.name, COUNT(m.id) AS total_movies
FROM directors AS d
JOIN movies AS m
ON d.id = m.director_id
GROUP BY d.id, d.name
HAVING COUNT(m.id) = (
    SELECT COUNT(*)
    FROM movies
    GROUP BY director_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
)
ORDER BY d.name;

-- Question M: Which director is the most bankable?

SELECT d.name, SUM(m.revenue) AS total_revenue
FROM directors AS d
JOIN movies AS m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;

