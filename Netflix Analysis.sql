create database Netflix;
use Netflix;


create table netflix
(
	show_id varchar(6),
	type varchar(10),
	title varchar(150),
	director varchar(208),
	cast varchar(1000),
	country varchar(150),
	date_added varchar(50),
	release_year int,
	rating varchar(10),
	duration varchar(15),
	listed_in varchar(100),
	description varchar(250)
);    
    

drop table netflix;

select * from netflix;

select 
	count(*) as total_content
from netflix;
    
select 
	distinct type
from netflix;

-- 15 Business Problems
-- 1. Count the number of Movies vs TV Shows

select 
	type,
	count(*) as total_content
from netflix
group by type;

-- 2. Find the most common rating for movies and TV shows

SELECT rating, COUNT(*) AS freq
FROM netflix
GROUP BY rating
ORDER BY freq DESC
LIMIT 1;

select
	type,
    rating, count(*)
from netflix
group by 1, 2
order by 1, 3 desc;

-- 3. List all movies released in a specific year (e.g., 2020)
select * from netflix
where type = 'Movie'
	and
	release_year = 2020;
    
-- 4. Find the top 5 countries with the most content on Netflix
select
	country,
    count(show_id) as total_content
from netflix
group by 1
order by 2 desc
limit 5;

-- 5. Identify the longest movie
select * from netflix
where
	type = 'Movie'
    and
    duration = (select max(duration) from netflix);

-- 6. Find content added in the last 5 years
SELECT *
FROM netflix
WHERE date_added = CURRENT_DATE() - INTERVAL 5 YEAR;

-- 7. Find all the movies/TV shows by director 'Rajiv Chilaka', 'Haile Gerima'!
select * from netflix
where director = 'Haile Gerima';

select * from netflix
where director like '%Rajiv Chilaka%';

-- 8. List all TV shows with more than 5 seasons
SELECT *
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;

-- 9. Count the number of content items in each genre
select 
	listed_in,
	show_id,
    unnest(string_to_array(listed_in, ','))
from netflix;

-- 10.Find each year and the average numbers of content release in India on netflix. 

SELECT 
    release_year,
    COUNT(*) AS total_content
FROM netflix
WHERE country LIKE '%India%'
GROUP BY release_year
ORDER BY release_year;


SELECT 
    AVG(cnt) AS avg_content_per_year
FROM (
    SELECT release_year, COUNT(*) AS cnt
    FROM netflix
    WHERE country LIKE '%India%'
    GROUP BY release_year
) AS yearly;

-- 11. List all movies that are documentaries
select * from netflix
where type = 'documentaries';

-- 12. Find all content without a director
select * from netflix
where
	director is null;
    
-- 13. Find how many movies actor 'Salman Khan' appeared in last 10 years!
select * from netflix
where
	cast like '%Salman Khan';
    
SELECT COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
  AND cast LIKE '%Salman Khan%'
  AND release_year >= YEAR(CURDATE()) - 10;

-- 14. Find the top 10 actors who have appeared in the highest number of movies produced in India.    
select * from netflix
where type = 'Movie'
AND country LIKE '%India%';

-- 