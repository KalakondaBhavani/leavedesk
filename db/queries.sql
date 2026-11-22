--Lesson 1:List title and director of every movie
select title ,director from movies;

--Lesson 2:find the movies year in 2000 and 2010
select *from movies where year between 2000 and 2010;

--Lesson 3:find the movies not  directed by  john wallson
select *from movies where not director="John Wallson";

--Lesson 3:find the movies the length in between the 81 to 103
select *from movies where length between 81 and 103;

--Lesson 3:find the movie starts with toy 
select *from movie where title like "toy%";

--Lesson 4:find the first five movies sort alphabetically
select *from movies order by title limit 5;

--Lesson 4:find the next five movies sort alphabetically
select *from movies order by title limit 5 off_set 5;

--Lesson 4:list out the director whose rating in top 5 to 10 
select director,rating from movie order by rating desc limit 5 off_set 5;


--Lesson 5:list out the third and fourth largest  cities in United States by their population
SELECT city,population FROM north_american_cities where country="United States" order by population desc limit 2 offset 2 ;  

--Lesson 5:Order all the cities in the United States by their latitude from north to south
select city,latitude from north_american_cities where country="United States" order by latitude desc;

--Lesson 5:list out the all mexico cities and their population in order
select city,population  from north_american_cities where country="Mexico" order by population;

--Lesson 6:show the sales numbers for each movie that did better internationally rather than the domestic sales
select m.title,b.international_sales,b.domestic_sales from movie m inner join boxoffice b on m.id=b.movie_id where international_sales>domestic sales;

--Lesson 6:list out the international and domestic sales for each movie order by title
select m.title,b.international_sales,b.domestic_sales from movie m inner join boxoffice b on m.id=b.movie_id order by title;

--Lesson 6:find the movie with highest domestic sales
select m.title ,b.domestic_sales from movie m inner join boxoffice b on  m.id=b.movie_id order by domestic_sales desc limit 1;

--Lesson 6:find the movies whose rating is greather than the avg rating of all movies
select m.title,b.rating from movie m inner join boxoffice b on m.id=b.movie_id where rating > (select avg(rating) as avg_rating from boxoffice );

