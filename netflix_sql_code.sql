create table netflix(
show_id	varchar(10),
type varchar(50),
title varchar(150),	
director varchar(210),
casts     varchar(1000),
country	varchar(150),
date_added	varchar(50),
release_year int,	
rating	varchar(50),
duration varchar(50) ,	
listed_in	varchar(100),
description varchar(300)
);

--Basic EDA
select * from netflix

select count(*) as total_shows from netflix

--Self Business Problem Solutions:

--1: Count the number of movies and TV shows
select type,count(*) as total_shows
from netflix
group by type

--2: Select the common Ratings given to Movie and TV shows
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

--3:List All the Movies Released in the year 2020
select * from netflix
where type='Movie'  
and 
release_year='2020'

--4:Find Top 5 Countries with netflix content
select 
 unnest(string_to_array(country,','))as new_country,
 count(Show_id) as Total_content
 from netflix
 group by 1
 order by total_content desc
 limit 10

--5:Find the Max Duration of Movies
select * from netflix
where type='Movie'
and 
Duration=(select max(duration) from netflix)


--6:Find All the Shows Directed By 'Rajiv Chilaka'
select * from netflix
where director like '%Rajiv Chilaka%'

--7: tell the Tv shows with more than 5 season
select * from netflix
where type='TV Show'
and duration >='5 Seasons'
order by duration desc

--8:tell the total number of content present in genre wise
select
unnest(string_to_array(listed_in,','))as genre,
count (show_id) as total_shows
from netflix
group by 1
order by 2 desc

--9: select how many movie acted by'aaron paul' by last 10 years 
select * from netflix
where casts like '%Aaron Paul%'
and 
release_year>extract(year from current_date)-10

--10:tell the numbers of indian actor who appeared more in netflix
select 
unnest(string_to_array(casts,',')) as actors,
count(*) as total_content
from netflix
where country ilike'%india'
group by 1
order by 2 desc

