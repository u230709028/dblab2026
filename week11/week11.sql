select * from denormalized;

load data 
infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\denormalized.csv"
into table denormalized
columns terminated by ';';

show variables like "secure_file_priv";

SELECT * FROM denormalized;

SELECT DISTINCT movie_id, title, ranking, rating, year, votes, duration, oscars, budget
FROM denormalized ;

INSERT INTO movies
SELECT DISTINCT movie_id, title, ranking, rating, year, votes, duration, oscars, budget
FROM denormalized ;

SELECT * FROM movies;