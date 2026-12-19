create database MovieStreamingDB;
use MovieStreamingDB;


create table users(
user_id int primary key not null,
user_name varchar(50) not null,
city varchar(30) not null,
subscription varchar(20) not null,
join_date date not null);
select * from users;
drop table users;
#alter 
alter table users modify column city varchar(25);
alter table users add creation_date date;
alter table users drop column creation_date;
#update 
update users set creation_date = "2026-08-01" where user_id = 101;
insert into users values
(101,'Ayaan','Mumbai','Premium','2024-01-10'),
(102,'Sara','Delhi','Basic','2024-02-15'),
(103,'Rohan','Pune','Standard','2024-03-01'),
(104,'Fatima','Hyderabad','Premium','2024-03-20'),
(105,'Kabir','Mumbai','Basic','2024-04-05'),
(106,'Ananya','Chennai','Standard','2024-04-18'),
(107,'Arjun','Bangalore','Premium','2024-05-02'),
(108,'Meera','Jaipur','Basic','2024-05-22'),
(109,'Zaid','Lucknow','Premium','2024-06-10'),
(110,'Neha','Kolkata','Standard','2024-06-30');

create table movies(
movie_id int primary key,
title varchar(50),
genre varchar(30),
release_year int,
rating decimal(3,1));
select * from movies;
insert into movies values
(201,'Sky Force','Action',2024,8.7),
(202,'Lost City','Adventure',2023,7.5),
(203,'Silent Night','Thriller',2024,8.2),
(204,'Ocean Love','Romance',2022,7.8),
(205,'Dark Code','Sci-Fi',2024,9.1),
(206,'Laugh Out','Comedy',2023,7.2),
(207,'The Crown','Drama',2022,8.8),
(208,'Mission Mars','Sci-Fi',2023,8.5),
(209,'Haunted House','Horror',2024,7.9),
(210,'Dream World','Fantasy',2022,8.0);

SELECT title,
rating,
RANK() OVER(ORDER BY rating DESC) AS MovieRank
FROM Movies;

CREATE TABLE WatchHistory(
watch_id INT PRIMARY KEY,
user_id INT,
movie_id INT,
watch_date DATE,
watch_time INT,
FOREIGN KEY(user_id) REFERENCES Users(user_id),
FOREIGN KEY(movie_id) REFERENCES Movies(movie_id));
select * from watchhistory;
INSERT INTO WatchHistory VALUES
(301,101,201,'2024-07-01',120),
(302,102,202,'2024-07-02',110),
(303,103,203,'2024-07-02',130),
(304,104,205,'2024-07-03',150),
(305,105,206,'2024-07-03',95),
(306,106,208,'2024-07-04',140),
(307,107,201,'2024-07-04',120),
(308,108,209,'2024-07-05',125),
(309,109,205,'2024-07-05',150),
(310,110,207,'2024-07-06',135);

CREATE TABLE Payments(
payment_id INT PRIMARY KEY,
user_id INT,
amount DECIMAL(8,2),
payment_date DATE,
payment_mode VARCHAR(20),
FOREIGN KEY(user_id) REFERENCES Users(user_id));
select * from payments;
INSERT INTO Payments VALUES
(401,101,799,'2024-07-01','UPI'),
(402,102,199,'2024-07-01','Card'),
(403,103,499,'2024-07-02','UPI'),
(404,104,799,'2024-07-02','Net Banking'),
(405,105,199,'2024-07-03','Card'),
(406,106,499,'2024-07-03','UPI'),
(407,107,799,'2024-07-04','Card'),
(408,108,199,'2024-07-04','UPI'),
(409,109,799,'2024-07-05','Net Banking'),
(410,110,499,'2024-07-05','Card');

CREATE TABLE Reviews(
review_id INT PRIMARY KEY,
user_id INT,
movie_id INT,
review_rating INT,
review_text VARCHAR(100),
FOREIGN KEY(user_id) REFERENCES Users(user_id),
FOREIGN KEY(movie_id) REFERENCES Movies(movie_id));
select * from reviews;
INSERT INTO Reviews VALUES
(501,101,201,5,'Excellent'),
(502,102,202,4,'Good'),
(503,103,203,5,'Amazing'),
(504,104,205,5,'Fantastic'),
(505,105,206,3,'Average'),
(506,106,208,4,'Nice'),
(507,107,201,5,'Loved it'),
(508,108,209,4,'Scary'),
(509,109,205,5,'Best Movie'),
(510,110,207,4,'Very Good');

SELECT DISTINCT genre
FROM Movies;

SELECT * FROM Users
WHERE user_name LIKE 'A%';

SELECT * FROM Movies
ORDER BY rating DESC;

SELECT * FROM Movies
WHERE genre IN('Action','Sci-Fi');

SELECT * FROM Movies
WHERE rating>(SELECT AVG(rating)
FROM Movies);

SELECT u.user_name,m.title,w.watch_date 
FROM Users u 
JOIN WatchHistory w 
ON u.user_id=w.user_id 
JOIN Movies m 
ON w.movie_id=m.movie_id;








