-- IMDb Movies SQL Project
-- Assignment Code: PRSQL-01
-- Database: project_movie_database
-- Tool: MySQL / MySQL Workbench
-- IMPORTANT: Do not add database passwords or private credentials to this file.

USE project_movie_database;

-- ============================================================
-- (a) Retrieve all data about movies
-- ============================================================
SELECT *
FROM movies;

-- ============================================================
-- (b) Retrieve all data about directors
-- ============================================================
SELECT *
FROM directors;

-- ============================================================
-- (c) Count the total number of movies
-- Reported result during project work: 47
-- ============================================================
SELECT COUNT(*) AS total_movies
FROM movies;

-- ============================================================
-- (d) Find James Cameron, Luc Besson, and John Woo
-- ============================================================
SELECT *
FROM directors
WHERE Name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- ============================================================
-- (e) Find directors whose names start with S
-- Reported result during project work: 173 rows
-- ============================================================
SELECT *
FROM directors
WHERE Name LIKE 'S%';

-- ============================================================
-- (f) Count female directors (Gender = 1 per project brief)
-- Reported result during project work: 150
-- ============================================================
SELECT COUNT(*) AS total_female_directors
FROM directors
WHERE Gender = 1;

-- ============================================================
-- (g) Find the first 10 female directors, ordered by ID
-- ============================================================
SELECT Name
FROM directors
WHERE Gender = 1
ORDER BY ID ASC
LIMIT 10;

-- ============================================================
-- (h) Find the 3 most popular movies
-- Reported results: Jurassic World (418),
-- Captain America: Civil War (198), Avatar (150)
-- ============================================================
SELECT
    title,
    popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- ============================================================
-- (i) Find the 3 highest-revenue (most bankable) movies
-- Reported results: Avatar, Titanic, The Avengers
-- ============================================================
SELECT
    title,
    revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;

-- ============================================================
-- (j) Find the movie with the highest vote count since 2000-01-01
-- Confirmed interpretation: rank qualifying movies by vote_count.
-- The supplied schema has no awards column; vote_average is shown
-- as supporting context and used as a secondary tie-breaker.
-- release_date is TEXT and is converted to DATE for filtering.
-- Reported result: Avatar, 2009-12-10, rating 7.2, 11,800 votes.
-- ============================================================
SELECT
    title,
    release_date,
    vote_average,
    vote_count
FROM movies
WHERE STR_TO_DATE(release_date, '%Y-%m-%d') >= '2000-01-01'
ORDER BY
    vote_count DESC,
    vote_average DESC
LIMIT 1;

-- ============================================================
-- (k) Find movie(s) directed by Brenda Chapman
-- Reported check: Brenda Chapman has ID 4801 and no rows
-- in movies where director_id = 4801. The result was empty.
-- ============================================================
SELECT
    m.title,
    d.Name AS director_name
FROM movies AS m
INNER JOIN directors AS d
    ON m.director_id = d.ID
WHERE d.Name = 'Brenda Chapman';

-- ============================================================
-- (l) Find the director(s) with the most movies
-- IMPORTANT: This query returns all directors tied for the maximum.
-- Reported tie: Peter Jackson, Sam Raimi, Gore Verbinski (3 each).
-- ============================================================
SELECT
    d.Name AS director_name,
    COUNT(m.id) AS total_movies
FROM directors AS d
INNER JOIN movies AS m
    ON d.ID = m.director_id
GROUP BY d.ID, d.Name
HAVING COUNT(m.id) = (
    SELECT MAX(movie_count)
    FROM (
        SELECT COUNT(*) AS movie_count
        FROM movies
        GROUP BY director_id
    ) AS director_movie_counts
)
ORDER BY d.Name;

-- Optional: display the top 5 directors by movie count for comparison
SELECT
    d.Name AS director_name,
    COUNT(m.id) AS total_movies
FROM directors AS d
INNER JOIN movies AS m
    ON d.ID = m.director_id
GROUP BY d.ID, d.Name
ORDER BY total_movies DESC, d.Name ASC
LIMIT 5;

-- ============================================================
-- (m) Find the most bankable director (highest total revenue)
-- Reported result: James Cameron, 4,632,999,275 revenue, 2 movies.
-- ============================================================
SELECT
    d.Name AS director_name,
    SUM(m.revenue) AS total_revenue,
    COUNT(m.id) AS total_movies
FROM directors AS d
INNER JOIN movies AS m
    ON d.ID = m.director_id
GROUP BY d.ID, d.Name
ORDER BY total_revenue DESC
LIMIT 1;

-- Optional: display the top 5 directors by total revenue
SELECT
    d.Name AS director_name,
    SUM(m.revenue) AS total_revenue,
    COUNT(m.id) AS total_movies
FROM directors AS d
INNER JOIN movies AS m
    ON d.ID = m.director_id
GROUP BY d.ID, d.Name
ORDER BY total_revenue DESC, d.Name ASC
LIMIT 5;
