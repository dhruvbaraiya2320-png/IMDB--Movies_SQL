use project_movie_database;
select * from movies;		-- a)

select * from directors; 		-- b) 
select count(*) from movies;		-- c)		
select * from directors where name in ('James Cameron','Luc Besson','John Woo');		-- d)
select * from directors where name like 'S%';		-- e)
select count(gender) as total_female from directors where gender= 1 ;		-- f)
select name,gender from directors where gender = 1;		-- f)
select * from directors where gender=1 order by id ASC limit 1 offset 9;		-- g)				
select * from movies order by popularity DESC limit 3;		-- h)
select * from movies order by revenue desc limit 3;		-- i)
select * from movies where release_date>=2000-01-01 order by vote_average desc limit 10;		-- j)
select directors.id , directors.name , movies.title from directors inner join movies on directors.id = movies.director_id where directors.name='Brenda Chapman' ;		-- k)
select directors.id , directors.name , movies.title from directors inner join movies on directors.id = movies.director_id where directors.name='Gore Verbinski' ;		-- ex-k)
select movies.count(movies.director_id) as total_movies, directors.name , movies.title from directors inner join movies on directors.id = movies.directors_id group by movies.director_id order by total_movies desc;

SELECT 
  directors.name AS director_name,
  movies.title AS movie_title,
  movie_count.total_movies
FROM directors
JOIN movies 
  ON directors.id = movies.director_id
JOIN (
    SELECT director_id, COUNT(*) AS total_movies
    FROM movies
    GROUP BY director_id
) AS movie_count
  ON movies.director_id = movie_count.director_id
ORDER BY movie_count.total_movies DESC;						-- l)

select directors.name , movies.revenue  from directors join movies on directors.id=movies.director_id order by movies.revenue asc;		-- m)




 






















