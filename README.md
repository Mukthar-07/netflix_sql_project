# Netflix Movies and Tv shows Analysis Using Sql

![netflix](https://github.com/Mukthar-07/netflix_sql_project/blob/main/netlix%20logo.png)

Overview
This project involves a comprehensive analysis of Netflix's movies and TV shows data using SQL. The goal is to extract valuable insights and answer various business questions based on the dataset. The following README provides a detailed account of the project's objectives, business problems, solutions, findings, and conclusions.

Objectives
Analyze the distribution of content types (movies vs TV shows).
Identify the most common ratings for movies and TV shows.
List and analyze content based on release years, countries, and durations.
Explore and categorize content based on specific criteria and keywords.

Schema
```sql
DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);
```
--Basic EDA
```
select * from netflix

select count(*) as total_shows from netflix
```
--Self Business Problem Solutions:

--1: Count the number of movies and TV shows
```
select type,count(*) as total_shows
from netflix
group by type
```
--2: Select the common Ratings given to Movie and TV shows
```
Select
 type,
 rating
 from
(
select type,
rating,
count(*),
Rank()over(partition By type order by count(*)desc) as Ranking
from netflix
group by 1,2
)as t1
where
ranking=1
```
--3:List All the Movies Released in the year 2020
```
select * from netflix
where type='Movie'  
and 
release_year='2020'
```
--4:Find Top 5 Countries with netflix content
```
select 
 unnest(string_to_array(country,','))as new_country,
 count(Show_id) as Total_content
 from netflix
 group by 1
 order by total_content desc
 limit 10
```
--5:Find the Max Duration of Movies
```
select * from netflix
where type='Movie'
and 
Duration=(select max(duration) from netflix)
```

--6:Find All the Shows Directed By 'Rajiv Chilaka'
```
select * from netflix
where director like '%Rajiv Chilaka%'
```
--7: tell the Tv shows with more than 5 season
```
select * from netflix
where type='TV Show'
and duration >='5 Seasons'
order by duration desc
```
--8:tell the total number of content present in genre wise
```
select
unnest(string_to_array(listed_in,','))as genre,
count (show_id) as total_shows
from netflix
group by 1
order by 2 desc
```
--9: select how many movie acted by'aaron paul' by last 10 years 
```
select * from netflix
where casts like '%Aaron Paul%'
and 
release_year>extract(year from current_date)-10
```
--10:tell the numbers of indian actor who appeared more in netflix
```
select 
unnest(string_to_array(casts,',')) as actors,
count(*) as total_content
from netflix
where country ilike'%india'
group by 1
order by 2 desc
```

