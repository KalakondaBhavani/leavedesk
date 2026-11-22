--Lesson 1:List title and director of every movie
select title ,director from movies;


--Lesson 2:find the movies year in 2000 and 2010
select *from movies where year between 2000 and 2010;

--Lesson 3:find the movies not  directed by  john wallson
select *from movies where not director="John Wallson";

--Lesson 4:find the first five movies sort alphabetically
select *from movies order by title limit 5;


--Lesson 5:list out the third and fourth largest  cities in United States by their population
SELECT city,population FROM north_american_cities where country="United States" order by population desc limit 2 offset 2 ;  

--Lesson 6:show the sales numbers for each movie that did better internationally rather than the demostic sales
select m.title,b.international_sales,b.demostic_sales from movie m inner join boxoffice b on m.id=b.movie_id;