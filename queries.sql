-- Ans 1 --

SELECT type, COUNT(*) AS total_titles
FROM netflix
GROUP BY type;

-- Ans 2 --

SELECT country, COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- Ans 3 --

SELECT release_year, COUNT(*) AS titles_released
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- Ans 4 --

SELECT rating, COUNT(*) AS total_titles
FROM netflix
GROUP BY rating
ORDER BY total_titles DESC;


-- Ans 5 --

SELECT director, COUNT(*) AS total_titles
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;


-- Ans 6 --

SELECT
  ROUND(
    100.0 * COUNT(*) FILTER (WHERE rating IN ('TV-MA', 'R', 'NC-17'))
    / COUNT(*),
    2
  ) AS mature_content_percentage
FROM netflix;


-- Ans 7 --

SELECT genre, COUNT(*) AS total_titles
FROM (
  SELECT UNNEST(STRING_TO_ARRAY(listed_in, ', ')) AS genre
  FROM netflix
) g
GROUP BY genre
ORDER BY total_titles DESC
LIMIT 10;


-- Ans 8 --

SELECT actor, COUNT(*) AS appearances
FROM (
  SELECT UNNEST(STRING_TO_ARRAY(casts, ', ')) AS actor
  FROM netflix
  WHERE casts IS NOT NULL
) a
GROUP BY actor
ORDER BY appearances DESC
LIMIT 10;

-- Ans 9 --

SELECT
  EXTRACT(YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')) AS year_added,
  COUNT(*) AS titles_added
FROM netflix
WHERE date_added IS NOT NULL
GROUP BY year_added
ORDER BY year_added;

-- Ans 10 --

SELECT country, type, COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country, type
ORDER BY total_titles DESC
LIMIT 15;

-- Ans 11 --

SELECT
  ROUND(AVG(CAST(REPLACE(duration, ' min', '') AS INT)), 2) AS avg_movie_duration_minutes
FROM netflix
WHERE type = 'Movie';

-- Ans 12 --

SELECT release_year, COUNT(*) AS total_titles
FROM netflix
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT 1;

-- Ans 13 --

SELECT title, listed_in
FROM netflix
WHERE ARRAY_LENGTH(STRING_TO_ARRAY(listed_in, ', '), 1) >= 3;

-- Ans 14 --

SELECT director, total_movies,
       RANK() OVER (ORDER BY total_movies DESC) AS rank
FROM (
  SELECT director, COUNT(*) AS total_movies
  FROM netflix
  WHERE type = 'Movie' AND director IS NOT NULL
  GROUP BY director
) d
LIMIT 5;

-- Ans 15 --

SELECT title, release_year, date_added
FROM netflix
WHERE date_added IS NOT NULL
  AND EXTRACT(YEAR FROM TO_DATE(date_added, 'Month DD, YYYY')) - release_year >= 5;