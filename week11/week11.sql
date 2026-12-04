select * from denormalized;

LOAD DATA LOCAL INFILE '/home/student/dblab2026/week11/denormalized.csv'
INTO TABLE denormalized
FIELDS TERMINATED BY ';';

show variables like 'secure_file_priv';
select * from denormalized;
select distinct movie_id, title, ranking,
rating, year, votes, duration, oscars budget
from denormalized;


insert into movies

select * from denormalized;
select distinct movie_id, title, ranking,
rating, year, votes, duration, oscars budget
from denormalized;
select * from movies;




