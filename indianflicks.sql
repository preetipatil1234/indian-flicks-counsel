CREATE DATABASE movie_app;
USE movie_app;

CREATE TABLE users (
id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100),
    username VARCHAR(100),
    gmail VARCHAR(100),
    password VARCHAR(100),
    profile_pic VARCHAR(200),
    subscription VARCHAR(50),
    favorites TEXT,
    watchlist TEXT,
    role VARCHAR(50)
);

SELECT * FROM users;



SELECT profile_pic FROM users;
CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie VARCHAR(100),
    name VARCHAR(100),
    language VARCHAR(50),
    role_type VARCHAR(50),
    year VARCHAR(10),
    hero_image VARCHAR(255),
    mood varchar(50)
);
SELECT * FROM movies;

CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);

INSERT INTO admin (email, password)
VALUES ('admin@gmail.com', 'Admin@20');

SELECT * FROM admin;

CREATE TABLE chats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    from_user VARCHAR(100),
    to_user VARCHAR(100),
    message TEXT,
    timestamp VARCHAR(100),
    seen VARCHAR(10)
);


CREATE TABLE search_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    query VARCHAR(255),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM search_history;




CREATE TABLE watch_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    movie VARCHAR(255),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM watch_history;
DELETE FROM watch_history WHERE username IS NULL;
SELECT id, username, movie FROM watch_history WHERE username IS NULL;

DELETE FROM watch_history WHERE id = 1;
SELECT * FROM watch_history;

CREATE TABLE friend_activity (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    activity VARCHAR(255),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ott_series (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) UNIQUE,
    language VARCHAR(20),
    genre VARCHAR(30),
    release_year INT
);
SELECT * FROM ott_series;


SET SQL_SAFE_UPDATES = 0;


UPDATE ott_series
SET genre = 'Romantic'
WHERE genre IN ('Romance', 'Romantic', 'Drama');

SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE ott_series
SET genre = 'Romantic'
WHERE genre IN ('Romance','Drama');

-- Horror
UPDATE ott_series
SET genre = 'Horror'
WHERE genre IN ('Horror','Scary');

-- Comedy
UPDATE ott_series
SET genre = 'Comedy'
WHERE genre IN ('Comedy','Musical');

-- Action
UPDATE ott_series
SET genre = 'Action'
WHERE genre IN ('Crime','Thriller','War','Political','Sci-Fi','Sports');

-- Family
UPDATE ott_series
SET genre = 'Family'
WHERE genre = 'Family';

SET SQL_SAFE_UPDATES = 1;

SELECT DISTINCT genre FROM ott_series;

SELECT genre, COUNT(*) 
FROM ott_series
GROUP BY genre;

ALTER TABLE users ADD COLUMN is_premium BOOLEAN DEFAULT 0;

SELECT mood, COUNT(*) AS total_movies
FROM movies
GROUP BY mood;

SELECT COUNT(*) AS funny_movies
FROM movies
WHERE mood = 'funny';


TRUNCATE TABLE ott_series;
SELECT title FROM ott_series;
INSERT INTO ott_series (title, language, genre, release_year) VALUES
('Mirzapur','Hindi','Crime',2018),
('The Family Man','Hindi','Action',2019),
('Sacred Games','Hindi','Crime',2018),
('Paatal Lok','Hindi','Thriller',2020),
('Asur','Hindi','Thriller',2020),
('Delhi Crime','Hindi','Crime',2019),
('Scam 1992','Hindi','Drama',2020),
('Kota Factory','Hindi','Drama',2019),
('Aspirants','Hindi','Drama',2021),

('Little Things','Hindi','Romantic',2016),
('Broken But Beautiful','Hindi','Romantic',2018),
('Permanent Roommates','Hindi','Romantic',2014),
('Ek Duje Ke Vaaste','Hindi','Romantic',2016),
('College Romance','Hindi','Romantic',2018),

('Made in Heaven','Hindi','Drama',2019),
('Farzi','Hindi','Crime',2023),
('Special OPS','Hindi','Action',2020),
('Criminal Justice','Hindi','Thriller',2019),
('TVF Pitchers','Hindi','Drama',2015),
('Breathe','Hindi','Thriller',2018),
('Aarya','Hindi','Crime',2020),

('Rocket Boys','Hindi','Drama',2022),
('Campus Diaries','Hindi','Drama',2022),
('Undekhi','Hindi','Crime',2020),
('Human','Hindi','Thriller',2022),
('Jubilee','Hindi','Drama',2023),
('Mumbai Diaries','Hindi','Drama',2021),
('Rudra','Hindi','Thriller',2022),
('Hostages','Hindi','Thriller',2019),
('Illegal','Hindi','Drama',2020),
('Bhaukaal','Hindi','Crime',2020),

('Aranyak','Hindi','Crime',2021),
('She','Hindi','Crime',2020),
('Rangbaaz','Hindi','Crime',2018),
('Abhay','Hindi','Crime',2019),
('Grahan','Hindi','Thriller',2021),
('Inside Edge','Hindi','Drama',2017),
('Bard of Blood','Hindi','Action',2019),
('Betaal','Hindi','Horror',2020),
('Typewriter','Hindi','Horror',2019),
('Tandav','Hindi','Political',2021),

('JL50','Hindi','Sci-Fi',2020),
('Code M','Hindi','Thriller',2020),
('Avrodh','Hindi','War',2020),
('Cartel','Hindi','Crime',2021),
('The Test Case','Hindi','Drama',2017),
('Broken News','Hindi','Drama',2022),
('Masoom','Hindi','Thriller',2022),
('Aashram','Hindi','Crime',2020),

('Selection Day','Hindi','Sports',2018),
('Kaafir','Hindi','Drama',2019),
('Bandish Bandits','Hindi','Musical',2020),
('City of Dreams','Hindi','Political',2019),
('The Last Hour','Hindi','Thriller',2021),
('Hush Hush','Hindi','Thriller',2022),
('Garmi','Hindi','Drama',2023),
('Inspector Avinash','Hindi','Crime',2023),
('Black Widows','Hindi','Crime',2020),

('Crime Beat','Hindi','Crime',2023),
('High','Hindi','Thriller',2020),
('Lakhon Mein Ek','Hindi','Drama',2017),
('Midnight Tales','Hindi','Horror',2022),
('Dark Truth','Hindi','Thriller',2023),
('Hidden Truths','Hindi','Crime',2023),
('Lost Stories','Hindi','Drama',2021),
('Digital Duniya','Hindi','Drama',2022),
('Silent Screams','Hindi','Horror',2023),
('Reality Check','Hindi','Drama',2024);



-- Romantic stays Romantic
UPDATE ott_series SET genre = 'Romantic'
WHERE genre IN ('Romance', 'Romantic');

-- Horror stays Horror
UPDATE ott_series SET genre = 'Horror'
WHERE genre = 'Horror';
INSERT IGNORE INTO ott_series (title, language, genre, release_year) VALUES

('Feels Like Ishq','Hindi','Romantic',2021),
('Ishq Express','Hindi','Romantic',2022),
('Half CA','Hindi','Romantic',2023),
('Broken','Hindi','Romantic',2022),
('Pyaar Testing','Hindi','Romantic',2023),

('Panchayat','Hindi','Comedy',2020),
('Very Parivarik','Hindi','Comedy',2020),
('Cubicles','Hindi','Comedy',2019),
('Hostel Daze','Hindi','Comedy',2019),
('Humorously Yours','Hindi','Comedy',2016),
('Tripling','Hindi','Comedy',2016),
('What The Folks','Hindi','Comedy',2017),
('Please Find Attached','Hindi','Comedy',2019),

('Yeh Meri Family','Hindi','Family',2018),
('Home Shanti','Hindi','Family',2022),
('Happy Family Conditions Apply','Hindi','Family',2023),

('Ghoul','Hindi','Horror',2018),
('Kaun Banegi Shikaarwati','Hindi','Horror',2022),
('Bhoot Police Files','Hindi','Horror',2021),
('Adhura','Hindi','Horror',2023),

('Khakee The Bihar Chapter','Hindi','Action',2022),
('Mumbai Diaries 26/11','Hindi','Action',2021),
('Mai','Hindi','Action',2022),
('Shoorveer','Hindi','Action',2022),
('Taj Divided by Blood','Hindi','Action',2023),
('Bambai Meri Jaan','Hindi','Action',2023),
('The Freelancer','Hindi','Action',2023),
('Saas Bahu Achaar Pvt Ltd','Hindi','Action',2022),

('Delhi Crime Season 2','Hindi','Drama',2022),
('Decoupled','Hindi','Drama',2021),
('Trial By Fire','Hindi','Drama',2023),
('Mai A Mothers Rage','Hindi','Drama',2022),
('Rafuchakkar','Hindi','Drama',2023),
('Ghar Waapsi','Hindi','Drama',2023),

('Jamtara Season 2','Hindi','Crime',2022),
('Breathe Into The Shadows','Hindi','Crime',2020),
('Apharan','Hindi','Crime',2018),
('Aranyak Season 2','Hindi','Crime',2023),

('Crushed','Hindi','Romantic',2022),
('Engineering Girls','Hindi','Romantic',2018),
('Girls Hostel','Hindi','Comedy',2018),
('Campus Beats','Hindi','Comedy',2023),

('Kohraa','Hindi','Crime',2023),
('Dus June Ki Raat','Hindi','Drama',2024),
('Showtime','Hindi','Drama',2024),
('Heeramandi','Hindi','Drama',2024);

INSERT IGNORE INTO ott_series (title, language, genre, release_year) VALUES

-- 🔥 ACTION
('Khakee','Hindi','Action',2022),
('Raktanchal','Hindi','Action',2020),
('Bhaukaal Season 2','Hindi','Action',2022),
('Taj: Divided by Blood','Hindi','Action',2023),
('Bambai Meri Jaan','Hindi','Action',2023),
('The Freelancer','Hindi','Action',2023),
('Mai','Hindi','Action',2022),
('Mumbai Diaries 26/11','Hindi','Action',2021),
('Apharan Season 2','Hindi','Action',2022),

-- 💖 ROMANTIC
('Feels Like Ishq','Hindi','Romantic',2021),
('Ishq Express','Hindi','Romantic',2022),
('Half CA','Hindi','Romantic',2023),
('Broken','Hindi','Romantic',2022),
('Pyaar Testing','Hindi','Romantic',2023),
('Crushed','Hindi','Romantic',2022),
('Engineering Girls','Hindi','Romantic',2018),
('Little Things Season 4','Hindi','Romantic',2021),
('College Romance Season 3','Hindi','Romantic',2022),
('Mismatch India','Hindi','Romantic',2020),

-- 😂 COMEDY
('Panchayat','Hindi','Comedy',2020),
('Very Parivarik','Hindi','Comedy',2020),
('Cubicles','Hindi','Comedy',2019),
('Hostel Daze','Hindi','Comedy',2019),
('Humorously Yours','Hindi','Comedy',2016),
('Tripling','Hindi','Comedy',2016),
('What The Folks','Hindi','Comedy',2017),
('Please Find Attached','Hindi','Comedy',2019),
('Campus Beats','Hindi','Comedy',2023),
('Girls Hostel','Hindi','Comedy',2018),

-- 👨‍👩‍👧 FAMILY
('Yeh Meri Family','Hindi','Family',2018),
('Gullak Season 2','Hindi','Family',2021),
('Home Shanti','Hindi','Family',2022),
('Happy Family Conditions Apply','Hindi','Family',2023),
('Aam Aadmi Family','Hindi','Family',2016),
('Hum Paanch Phir Se','Hindi','Family',2017),
('Family Man Junior','Hindi','Family',2022),
('Middle Class Love','Hindi','Family',2023),

-- 👻 HORROR
('Ghoul','Hindi','Horror',2018),
('Betaal','Hindi','Horror',2020),
('Typewriter','Hindi','Horror',2019),
('Adhura','Hindi','Horror',2023),
('Kaun Banegi Shikaarwati','Hindi','Horror',2022),
('Bhoot Police Files','Hindi','Horror',2021),
('Midnight Horror Tales','Hindi','Horror',2022),
('Haunted Nights','Hindi','Horror',2023);

INSERT IGNORE INTO ott_series (title, language, genre, release_year) VALUES

-- 🔥 ACTION
('Guns & Gulaabs','Hindi','Action',2023),
('Sultan of Delhi','Hindi','Action',2023),
('Commander Karan Saxena','Hindi','Action',2024),
('IB 71 Files','Hindi','Action',2023),
('Operation Mayfair','Hindi','Action',2024),

-- 💖 ROMANTIC
('Love J Action','Hindi','Romantic',2021),
('Romance Anonymous India','Hindi','Romantic',2023),
('Heartbeats Season 2','Hindi','Romantic',2022),
('Love Notes','Hindi','Romantic',2024),
('Pyaar Ka Junction','Hindi','Romantic',2023),

-- 😂 COMEDY
('Minus One','Hindi','Comedy',2019),
('Potluck','Hindi','Comedy',2021),
('Uncle Chips','Hindi','Comedy',2020),
('Life Sahi Hai','Hindi','Comedy',2016),
('Chacha Vidhayak Hain Humare','Hindi','Comedy',2018),

-- 👨‍👩‍👧 FAMILY
('Papa By Chance','Hindi','Family',2018),
('Bachelors','Hindi','Family',2017),
('Ghar Set Hai','Hindi','Family',2023),
('Family Aaj Kal','Hindi','Family',2024),

-- 👻 HORROR
('Dahan','Hindi','Horror',2022),
('Naxalbari Night','Hindi','Horror',2023),
('Pari Lok','Hindi','Horror',2024),
('Dark Room','Hindi','Horror',2021);



SELECT genre, COUNT(*) 
FROM ott_series 
GROUP BY genre;


-- Comedy (convert light dramas)
UPDATE ott_series SET genre = 'Comedy'
WHERE title IN (
  'Gullak',
  'Permanent Roommates',
  'College Romance',
  'Little Things'
);

-- Family
UPDATE ott_series SET genre = 'Family'
WHERE genre = 'Family';

-- Action (merge action + crime + thriller)
UPDATE ott_series SET genre = 'Action'
WHERE genre IN ('Crime','Thriller','War');

SELECT id, title, release_year FROM ott_series;


INSERT INTO movies (language, role_type, name, movie, year, hero_image)
VALUES ("Hindi", "hero", "Salman Khan", "Biwi Ho To Aisi", "1988", "images/salman.jpg");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Salman Khan","Biwi Ho To Aisi","1988","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Maine Pyar Kiya","1989","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Baaghi","1990","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Saajan","1991","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Love","1991","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Patiala House","1991","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Ek Ladka Ek Ladki","1992","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Jeena Sirf Merre Liye","1993","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Hum Aapke Hain Koun..!","1994","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Andaz Apna Apna","1994","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Karan","1995","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Veergati","1995","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Khamoshi: The Musical","1996","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Majhdhaar","1996","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Chhote Sarkar","1996","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Jeet","1996","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Punnam Ki Rat","1997","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Judwaa","1997","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Deewana Mastana","1997","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Kya Kehna","1997","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Jab Pyaar Kisise Hota Hai","1998","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Jodi No.1","1998","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Bandhan","1998","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Pyaar Kiya To Darna Kya","1998","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Biwi No.1","1999","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Sirf Tum","1999","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Hum Saath-Saath Hain","1999","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Hello","1999","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Chal Mere Bhai","2000","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Har Dil Jo Pyar Karega","2000","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Kahin Pyaar Na Ho Jaaye","2000","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Chori Chori Chupke Chupke","2001","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Aks","2001","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Aankhen","2002","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Tumko Na Bhool Paayenge","2002","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Humraaz","2002","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Yeh Hai Jalwa","2002","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Baghban","2003","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Tere Naam","2003","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Mujhse Shaadi Karogi","2004","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Garv","2004","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Dil Ne Jise Apna Kahaa","2004","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Phir Milenge","2004","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","No Entry","2005","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Maine Pyaar Kyun Kiya?","2005","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Kyon Ki","2005","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Jaan-E-Mann","2006","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Baabul","2006","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Saawan","2006","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Salaam-E-Ishq","2007","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Partner","2007","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Marigold","2007","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","God Tussi Great Ho","2008","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Heroes","2008","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Yuvvraaj","2008","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Hello","2008","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Wanted","2009","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Main Aurr Mrs Khanna","2009","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Ajab Prem Ki Ghazab Kahani","2009","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Veer","2010","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Tees Maar Khan","2010","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Isi Life Mein","2010","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Dabangg","2010","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Ready","2011","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Bodyguard","2011","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Tell Me O Kkhuda","2011","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Ek Tha Tiger","2012","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Son of Sardaar","2012","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Dabangg 2","2012","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Ishkq in Paris","2013","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Phata Poster Nikhla Hero","2013","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Jai Ho","2013","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","O Teri","2014","images/salman.jpg","funny"),
("Hindi","hero","Salman Khan","Holiday","2014","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Kick","2014","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Prem Ratan Dhan Payo","2015","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Bajrangi Bhaijaan","2015","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Hero","2015","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Sultan","2016","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Tubelight","2017","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Tiger Zinda Hai","2017","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Race 3","2018","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Zero","2018","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Bharat","2019","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Dabangg 3","2019","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Love Aaj Kal","2020","images/salman.jpg","romantic"),
("Hindi","hero","Salman Khan","Radhe","2021","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Antim: The Final Truth","2021","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Godfather","2022","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Kisi Ka Bhai Kisi Ki Jaan","2022","images/salman.jpg","family"),
("Hindi","hero","Salman Khan","Bhuj: The Pride of India","2022","images/salman.jpg","emotional"),
("Hindi","hero","Salman Khan","Pathaan","2023","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Tiger 3","2023","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Yodha","2024","images/salman.jpg","energetic"),
("Hindi","hero","Salman Khan","Sikandar Ka Muqaddar","2024","images/salman.jpg","energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Shah Rukh Khan","Deewana","1992","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Chamatkar","1992","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Raju Ban Gaya Gentleman","1992","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Maya Memsaab","1993","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","King Uncle","1993","images/shahrukh.jpg","family"),
("Hindi","hero","Shah Rukh Khan","Baazigar","1993","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Darr","1993","images/shahrukh.jpg","scary"),
("Hindi","hero","Shah Rukh Khan","Kabhi Haan Kabhi Naa","1994","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Anjaam","1994","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Karan Arjun","1995","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Zamaana Deewana","1995","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Guddu","1995","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Oh Darling! Yeh Hai India!","1995","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Dilwale Dulhania Le Jayenge","1995","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","English Babu Desi Mem","1996","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Chaahat","1996","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Army","1996","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Dushman Duniya Ka","1996","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Koyla","1997","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Yes Boss","1997","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Pardes","1997","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Dil To Pagal Hai","1997","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Duplication","1998","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Dil Se","1998","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Kuch Kuch Hota Hai","1998","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Baadshah","1999","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Phir Bhi Dil Hai Hindustani","2000","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Hey Ram","2000","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Josh","2000","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Har Dil Jo Pyar Karega","2000","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","One 2 Ka 4","2001","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Asoka","2001","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Kabhi Khushi Kabhie Gham","2001","images/shahrukh.jpg","family"),
("Hindi","hero","Shah Rukh Khan","Hum Tumhare Hain Sanam","2002","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Devdas","2002","images/shahrukh.jpg","emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Shah Rukh Khan","Deewana","1992","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Chamatkar","1992","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Raju Ban Gaya Gentleman","1992","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Maya Memsaab","1993","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","King Uncle","1993","images/shahrukh.jpg","family"),
("Hindi","hero","Shah Rukh Khan","Baazigar","1993","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Darr","1993","images/shahrukh.jpg","scary"),
("Hindi","hero","Shah Rukh Khan","Kabhi Haan Kabhi Naa","1994","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Anjaam","1994","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Karan Arjun","1995","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Zamaana Deewana","1995","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Guddu","1995","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Oh Darling! Yeh Hai India!","1995","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Dilwale Dulhania Le Jayenge","1995","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","English Babu Desi Mem","1996","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Chaahat","1996","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Army","1996","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Dushman Duniya Ka","1996","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Koyla","1997","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Yes Boss","1997","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Pardes","1997","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Dil To Pagal Hai","1997","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Duplicate","1998","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Dil Se","1998","images/shahrukh.jpg","emotional"),
("Hindi","hero","Shah Rukh Khan","Kuch Kuch Hota Hai","1998","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Baadshah","1999","images/shahrukh.jpg","funny"),
("Hindi","hero","Shah Rukh Khan","Phir Bhi Dil Hai Hindustani","2000","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Hey Ram","2000","images/shahrukh.jpg","thriller"),
("Hindi","hero","Shah Rukh Khan","Josh","2000","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","One 2 Ka 4","2001","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Asoka","2001","images/shahrukh.jpg","energetic"),
("Hindi","hero","Shah Rukh Khan","Kabhi Khushi Kabhie Gham","2001","images/shahrukh.jpg","family"),
("Hindi","hero","Shah Rukh Khan","Hum Tumhare Hain Sanam","2002","images/shahrukh.jpg","romantic"),
("Hindi","hero","Shah Rukh Khan","Devdas","2002","images/shahrukh.jpg","emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Akshay Kumar","Saugandh","1991","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Khiladi","1992","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Mr. Bond","1992","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Ashwini","1993","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Dil Ki Baazi","1993","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Yeh Dillagi","1994","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Mohra","1994","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Main Khiladi Tu Anari","1994","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Iqbal","1994","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Amaanat","1994","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Paandav","1995","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Maidan-E-Jung","1995","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Sabse Bada Khiladi","1995","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Raja Hindustani","1996","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Lahoo Ke Do Rang","1997","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Daava","1997","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Dil Se..","1998","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Angaaray","1998","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Barood","1998","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Keemat","1998","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Jodi No.1","1998","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Sangharsh","1999","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Aarzoo","1999","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","International Khiladi","1999","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Hera Pheri","2000","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Dhadkan","2000","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Khiladi 420","2000","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Jodi No.1","2001","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Ajnabee","2001","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Ek Rishtaa: The Bond of Love","2001","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Aankhen","2002","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Aashiq","2002","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Ajit","2002","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Haan Maine Bhi Pyaar Kiya","2002","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Na Tum Jaano Na Hum","2002","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Awaara Paagal Deewana","2002","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Talaash","2003","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Andaaz","2003","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Mujhse Shaadi Karogi","2004","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Aitraaz","2004","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Meri Biwi Ka Jawab Nahin","2004","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Garv","2004","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Hate Story","2005","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Insan","2005","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Deewane Huye Paagal","2005","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Phir Hera Pheri","2006","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Mere Jeevan Saathi","2006","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Heyy Babyy","2007","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Bhool Bhulaiyaa","2007","images/akshay.jpg","scary"),
("Hindi","hero","Akshay Kumar","Welcome","2007","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Singh Saab the Great","2008","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Jumbo","2008","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Chandni Chowk to China","2009","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","8 x 10 Tasveer","2009","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Kambakkht Ishq","2009","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","De Dana Dan","2009","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Housefull","2010","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Tees Maar Khan","2010","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Action Replayy","2010","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Patiala House","2011","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Thank You","2011","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Desi Boyz","2011","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Housefull 2","2012","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Rowdy Rathore","2012","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Oh My Dog","2012","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Khiladi 786","2012","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Bombay Talkies","2013","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Special 26","2013","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Boss","2013","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Holiday","2014","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","The Zoya Factor","2014","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Entertainment","2014","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Singh Saab the Great","2015","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Gabbar Is Back","2015","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Brothers","2015","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Housefull 3","2016","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Airlift","2016","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","Rustom","2016","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Jolly LLB 2","2017","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Naam Shabana","2017","images/akshay.jpg","thriller"),
("Hindi","hero","Akshay Kumar","Toilet: Ek Prem Katha","2017","images/akshay.jpg","social"),
("Hindi","hero","Akshay Kumar","Pad Man","2018","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","2.0","2018","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Gold","2018","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","Sachin: A Billion Dreams","2018","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","Housefull 4","2019","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Good Newwz","2019","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Mission Mangal","2019","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","Balakot","2019","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Prithviraj","2020","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Laxmii","2020","images/akshay.jpg","scary"),
("Hindi","hero","Akshay Kumar","Shabaash Mithu","2020","images/akshay.jpg","inspirational"),
("Hindi","hero","Akshay Kumar","Atrangi Re","2021","images/akshay.jpg","romantic"),
("Hindi","hero","Akshay Kumar","Sooryavanshi","2021","images/akshay.jpg","energetic"),
("Hindi","hero","Akshay Kumar","Raksha Bandhan","2022","images/akshay.jpg","family"),
("Hindi","hero","Akshay Kumar","Ram Setu","2022","images/akshay.jpg","adventure"),
("Hindi","hero","Akshay Kumar","Udanpirappe","2022","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","OMG 2","2023","images/akshay.jpg","social"),
("Hindi","hero","Akshay Kumar","Selfiee","2023","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Dunki","2023","images/akshay.jpg","funny"),
("Hindi","hero","Akshay Kumar","Woh Teacher","2024","images/akshay.jpg","emotional"),
("Hindi","hero","Akshay Kumar","Yodha","2024","images/akshay.jpg","energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Aamir Khan","Qayamat Se Qayamat Tak","1988","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Raakh","1989","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Dil","1990","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Afsana Pyar Ka","1991","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Dil Hai Ki Manta Nahin","1991","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Jo Jeeta Wohi Sikandar","1992","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Daulat Ki Jung","1992","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Isi Ka Naam Zindagi","1992","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Hum Hain Rahi Pyar Ke","1993","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Parampara","1993","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Andaz Apna Apna","1994","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Karan Arjun","1995","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Akele Hum Akele Tum","1995","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Dilwale Dulhania Le Jayenge","1995","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Raja Hindustani","1996","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Ishq","1997","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Dil Se..","1998","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Ghulam","1998","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Kuch Kuch Hota Hai","1998","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Sarfarosh","1999","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Mann","1999","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Lagaan","2001","images/aamir.jpg","inspirational"),
("Hindi","hero","Aamir Khan","Dil Chahta Hai","2001","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","Aks","2001","images/aamir.jpg","scary"),
("Hindi","hero","Aamir Khan","Haan Maine Bhi Pyaar Kiya","2002","images/aamir.jpg","romantic"),
("Hindi","hero","Aamir Khan","The Zoya Factor","2008","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Ghajini","2008","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","3 Idiots","2009","images/aamir.jpg","inspirational"),
("Hindi","hero","Aamir Khan","Peepli Live","2010","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Dhobi Ghat","2010","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Aashayein","2010","images/aamir.jpg","inspirational"),
("Hindi","hero","Aamir Khan","Delhi Belly","2011","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Talaash","2012","images/aamir.jpg","scary"),
("Hindi","hero","Aamir Khan","Bombay Talkies","2013","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Dhoom 3","2013","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","PK","2014","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Dil Dhadakne Do","2015","images/aamir.jpg","funny"),
("Hindi","hero","Aamir Khan","Dangal","2016","images/aamir.jpg","inspirational"),
("Hindi","hero","Aamir Khan","Azhar","2016","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Secret Superstar","2017","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Thugs of Hindostan","2018","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Andhadhun","2018","images/aamir.jpg","thriller"),
("Hindi","hero","Aamir Khan","Gully Boy","2019","images/aamir.jpg","energetic"),
("Hindi","hero","Aamir Khan","Angrezi Medium","2020","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Laal Singh Chaddha","2021","images/aamir.jpg","emotional"),
("Hindi","hero","Aamir Khan","Sardar Udham","2021","images/aamir.jpg","inspirational");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Ajay Devgn","Phool Aur Kaante","1991","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Jigar","1992","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Dil Hai Betaab","1993","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Sangram","1993","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Dilwale","1994","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Naajayaz","1995","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Hai","1995","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Gundaraj","1995","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Jaan","1996","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Diljale","1996","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Itihaas","1997","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Iqbal","1998","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Major Saab","1998","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Pyaar To Hona Hi Tha","1998","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Zakhm","1998","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Hate Story","1999","images/ajay.jpg","scary"),
("Hindi","hero","Ajay Devgn","Kachche Dhaage","1999","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Thakshak","1999","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Dil Kya Kare","1999","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Hungry","1999","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Gair","1999","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Deewane","2000","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Yeh Raaste Hain Pyaar Ke","2001","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Tera Mera Saath Rahen","2001","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Aashiq","2001","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Lajja","2001","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Akasa Veedhilo","2001","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Company","2002","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Aankhen","2002","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","The Legend of Bhagat Singh","2002","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Gangaajal","2003","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Parwana","2003","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Zameen","2003","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","LOC Kargil","2003","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Chori Chori","2003","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Khakee","2004","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Yuva","2004","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Sheesha","2005","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Apaharan","2005","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Tango Charlie","2005","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Blackmail","2005","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Main Aisa Hi Hoon","2005","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Dharti Kahe Pukar Ke","2006","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Janasheen","2006","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Shabaash Mithu","2006","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Omkara","2006","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Golmaal: Fun Unlimited","2006","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Cash","2007","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Hate Story","2007","images/ajay.jpg","scary"),
("Hindi","hero","Ajay Devgn","Jolly LLB","2007","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Halla Bol","2008","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","U Me Aur Hum","2008","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Golmaal Returns","2008","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Singh Saab the Great","2008","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","All the Best: Fun Begins","2009","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","London Dreams","2009","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Teen Patti","2010","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Atithi Tum Kab Jaoge?","2010","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Once Upon a Time in Mumbaai","2010","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Toonpur Ka Super Hero","2010","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Patiala House","2011","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Ready","2011","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Rascals","2011","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Murder","2011","images/ajay.jpg","scary"),
("Hindi","hero","Ajay Devgn","Son of Sardaar","2012","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Bol Bachchan","2012","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Gangster","2012","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Himmatwala","2013","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Satyagraha","2013","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Action Jackson","2014","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Drishyam","2015","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Bajirao Mastani","2015","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Azhar","2016","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Fitoor","2016","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Baadshaho","2017","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Secret Superstar","2017","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Raid","2018","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Helicopter Eela","2018","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Zero","2018","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Total Dhamaal","2019","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","De De Pyaar De","2019","images/ajay.jpg","romantic"),
("Hindi","hero","Ajay Devgn","Panipat","2019","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Good Newwz","2020","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Tanhaji","2020","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Dybbuk","2021","images/ajay.jpg","scary"),
("Hindi","hero","Ajay Devgn","Thank God","2022","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Cirkus","2022","images/ajay.jpg","funny"),
("Hindi","hero","Ajay Devgn","Drishyam 2","2022","images/ajay.jpg","thriller"),
("Hindi","hero","Ajay Devgn","Bholaa","2023","images/ajay.jpg","energetic"),
("Hindi","hero","Ajay Devgn","Gandhi Godse Ek Yudh","2023","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","OMG 2","2023","images/ajay.jpg","emotional"),
("Hindi","hero","Ajay Devgn","Maidaan","2024","images/ajay.jpg","inspirational"),
("Hindi","hero","Ajay Devgn","Vedaa","2024","images/ajay.jpg","energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Hrithik Roshan","Kaho Naa... Pyaar Hai","2000","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Fiza","2000","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Aashiq","2001","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Kabhi Khushi Kabhie Gham","2001","images/hrithik.jpg","family"),
("Hindi","hero","Hrithik Roshan","Mujhe Kucch Kehna Hai","2001","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Na Tum Jaano Na Hum","2002","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Mujhse Dosti Karoge!","2002","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Aap Mujhe Achche Lagne Lage","2002","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Mujhse Shaadi Karogi","2004","images/hrithik.jpg","funny"),
("Hindi","hero","Hrithik Roshan","Fida","2004","images/hrithik.jpg","thriller"),
("Hindi","hero","Hrithik Roshan","Girlfriend","2004","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Hum Tum","2004","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Aashiq Banaya Aapne","2005","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Krrish","2006","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","I See You","2006","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Fanaa","2006","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Jodhaa Akbar","2008","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Krazzy 4","2008","images/hrithik.jpg","funny"),
("Hindi","hero","Hrithik Roshan","Kites","2010","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Guzaarish","2010","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Zindagi Na Milegi Dobara","2011","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Agneepath","2012","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","The Zoya Factor","2012","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Krrish 3","2013","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","Bang Bang!","2014","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","Mohenjo Daro","2016","images/hrithik.jpg","historic"),
("Hindi","hero","Hrithik Roshan","Kaabil","2017","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","The Zoya Factor","2017","images/hrithik.jpg","romantic"),
("Hindi","hero","Hrithik Roshan","Super 30","2019","images/hrithik.jpg","inspirational"),
("Hindi","hero","Hrithik Roshan","War","2019","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","Angrezi Medium","2020","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","Shikara","2020","images/hrithik.jpg","emotional"),
("Hindi","hero","Hrithik Roshan","F9","2021","images/hrithik.jpg","energetic"),
("Hindi","hero","Hrithik Roshan","Vikram Vedha","2022","images/hrithik.jpg","thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Ranbir Kapoor","Saawariya","2007","images/ranbir.jpg","romantic"),
("Hindi","hero","Ranbir Kapoor","Bachna Ae Haseeno","2008","images/ranbir.jpg","romantic"),
("Hindi","hero","Ranbir Kapoor","Wake Up Sid","2009","images/ranbir.jpg","emotional"),
("Hindi","hero","Ranbir Kapoor","Ajab Prem Ki Ghazab Kahani","2009","images/ranbir.jpg","funny"),
("Hindi","hero","Ranbir Kapoor","Rocket Singh: Salesman of the Year","2009","images/ranbir.jpg","motivational"),
("Hindi","hero","Ranbir Kapoor","Raajneeti","2010","images/ranbir.jpg","serious"),
("Hindi","hero","Ranbir Kapoor","Anjaana Anjaani","2010","images/ranbir.jpg","romantic"),
("Hindi","hero","Ranbir Kapoor","Rockstar","2011","images/ranbir.jpg","emotional"),
("Hindi","hero","Ranbir Kapoor","The Dirty Picture","2011","images/ranbir.jpg","serious"),
("Hindi","hero","Ranbir Kapoor","Barfi!","2012","images/ranbir.jpg","emotional"),
("Hindi","hero","Ranbir Kapoor","Besharam","2013","images/ranbir.jpg","funny"),
("Hindi","hero","Ranbir Kapoor","Yeh Jawaani Hai Deewani","2013","images/ranbir.jpg","romantic"),
("Hindi","hero","Ranbir Kapoor","Gunday","2014","images/ranbir.jpg","action"),
("Hindi","hero","Ranbir Kapoor","PK","2014","images/ranbir.jpg","funny"),
("Hindi","hero","Ranbir Kapoor","Bombay Velvet","2015","images/ranbir.jpg","serious"),
("Hindi","hero","Ranbir Kapoor","Tamasha","2015","images/ranbir.jpg","emotional"),
("Hindi","hero","Ranbir Kapoor","Ae Dil Hai Mushkil","2016","images/ranbir.jpg","romantic"),
("Hindi","hero","Ranbir Kapoor","Kapoor & Sons","2016","images/ranbir.jpg","family"),
("Hindi","hero","Ranbir Kapoor","Jagga Jasoos","2017","images/ranbir.jpg","funny"),
("Hindi","hero","Ranbir Kapoor","Bareilly Ki Barfi","2017","images/ranbir.jpg","funny"),
("Hindi","hero","Ranbir Kapoor","Sanju","2018","images/ranbir.jpg","biography"),
("Hindi","hero","Ranbir Kapoor","Brahmāstra: Part One – Shiva","2022","images/ranbir.jpg","energetic"),
("Hindi","hero","Ranbir Kapoor","Shabaash Mithu","2022","images/ranbir.jpg","inspirational"),
("Hindi","hero","Ranbir Kapoor","Animal","2023","images/ranbir.jpg","intense");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Tiger Shroff","Heropanti","2014","images/tiger.jpg","energetic"),
("Hindi","hero","Tiger Shroff","Baaghi","2016","images/tiger.jpg","action"),
("Hindi","hero","Tiger Shroff","A Flying Jatt","2016","images/tiger.jpg","funny"),
("Hindi","hero","Tiger Shroff","Munna Michael","2017","images/tiger.jpg","dance"),
("Hindi","hero","Tiger Shroff","Baaghi 2","2018","images/tiger.jpg","action"),
("Hindi","hero","Tiger Shroff","Student of the Year 2","2019","images/tiger.jpg","youth"),
("Hindi","hero","Tiger Shroff","War","2019","images/tiger.jpg","energetic"),
("Hindi","hero","Tiger Shroff","Baaghi 3","2020","images/tiger.jpg","action"),
("Hindi","hero","Tiger Shroff","Heropanti 2","2022","images/tiger.jpg","action"),
("Hindi","hero","Tiger Shroff","Ganapath","2023","images/tiger.jpg","futuristic"),
("Hindi","hero","Tiger Shroff","Bade Miyan Chote Miyan","2024","images/tiger.jpg","action"),
("Hindi","hero","Tiger Shroff","Singham Again","2024","images/tiger.jpg","energetic"),
("Hindi","hero","Tiger Shroff","Baaghi 4","2025","images/tiger.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Varun Dhawan","Student of the Year","2012","images/varun.jpg","youth"),
("Hindi","hero","Varun Dhawan","Humpty Sharma Ki Dulhania","2014","images/varun.jpg","romantic"),
("Hindi","hero","Varun Dhawan","Badlapur","2015","images/varun.jpg","serious"),
("Hindi","hero","Varun Dhawan","Dishoom","2016","images/varun.jpg","action"),
("Hindi","hero","Varun Dhawan","Badrinath Ki Dulhania","2017","images/varun.jpg","romantic"),
("Hindi","hero","Varun Dhawan","October","2018","images/varun.jpg","emotional"),
("Hindi","hero","Varun Dhawan","Sui Dhaaga","2018","images/varun.jpg","inspirational"),
("Hindi","hero","Varun Dhawan","Kalank","2019","images/varun.jpg","serious"),
("Hindi","hero","Varun Dhawan","Coolie No. 1","2020","images/varun.jpg","funny"),
("Hindi","hero","Varun Dhawan","Street Dancer 3D","2020","images/varun.jpg","dance"),
("Hindi","hero","Varun Dhawan","Judwaa 2","2021","images/varun.jpg","funny"),
("Hindi","hero","Varun Dhawan","Dhamaka","2021","images/varun.jpg","thriller"),
("Hindi","hero","Varun Dhawan","Bhediya","2022","images/varun.jpg","scary"),
("Hindi","hero","Varun Dhawan","JugJugg Jeeyo","2022","images/varun.jpg","family"),
("Hindi","hero","Varun Dhawan","Rocky Aur Rani Kii Prem Kahaani","2023","images/varun.jpg","romantic"),
("Hindi","hero","Varun Dhawan","Murder","2024","images/varun.jpg","thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Sidharth Malhotra","Student of the Year","2012","images/sidharth.jpg","youth"),
("Hindi","hero","Sidharth Malhotra","Hasee Toh Phasee","2014","images/sidharth.jpg","funny"),
("Hindi","hero","Sidharth Malhotra","Ek Villain","2014","images/sidharth.jpg","emotional"),
("Hindi","hero","Sidharth Malhotra","Kapoor & Sons","2016","images/sidharth.jpg","family"),
("Hindi","hero","Sidharth Malhotra","Baar Baar Dekho","2016","images/sidharth.jpg","romantic"),
("Hindi","hero","Sidharth Malhotra","A Gentleman","2017","images/sidharth.jpg","action"),
("Hindi","hero","Sidharth Malhotra","Ittefaq","2017","images/sidharth.jpg","thriller"),
("Hindi","hero","Sidharth Malhotra","Aiyaary","2018","images/sidharth.jpg","serious"),
("Hindi","hero","Sidharth Malhotra","Jabariya Jodi","2019","images/sidharth.jpg","funny"),
("Hindi","hero","Sidharth Malhotra","Marjaavaan","2019","images/sidharth.jpg","romantic"),
("Hindi","hero","Sidharth Malhotra","Shershaah","2021","images/sidharth.jpg","inspirational"),
("Hindi","hero","Sidharth Malhotra","Thank God","2022","images/sidharth.jpg","funny"),
("Hindi","hero","Sidharth Malhotra","Mission Majnu","2023","images/sidharth.jpg","patriotic"),
("Hindi","hero","Sidharth Malhotra","Yodha","2024","images/sidharth.jpg","action"),
("Hindi","hero","Sidharth Malhotra","Param Sundari","2025","images/sidharth.jpg","romantic"),
("Hindi","hero","Sidharth Malhotra","VVAN: Force of the Forest","2025","images/sidharth.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Kartik Aaryan","Pyaar Ka Punchnama","2011","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Akaash Vani","2013","images/kartik.jpg","romantic"),
("Hindi","hero","Kartik Aaryan","Kaanchi","2014","images/kartik.jpg","serious"),
("Hindi","hero","Kartik Aaryan","Pyaar Ka Punchnama 2","2015","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Guest iin London","2017","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Sonu Ke Titu Ki Sweety","2018","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Luka Chuppi","2019","images/kartik.jpg","romantic"),
("Hindi","hero","Kartik Aaryan","Pati Patni Aur Woh","2019","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Love Aaj Kal","2020","images/kartik.jpg","romantic"),
("Hindi","hero","Kartik Aaryan","Dostana 2","2023","images/kartik.jpg","funny"),
("Hindi","hero","Kartik Aaryan","Shehzada","2023","images/kartik.jpg","action"),
("Hindi","hero","Kartik Aaryan","Satyaprem Ki Katha","2023","images/kartik.jpg","romantic"),
("Hindi","hero","Kartik Aaryan","Bhool Bhulaiyaa 2","2022","images/kartik.jpg","scary"),
("Hindi","hero","Kartik Aaryan","Freddy","2022","images/kartik.jpg","thriller"),
("Hindi","hero","Kartik Aaryan","Captain India","2022","images/kartik.jpg","patriotic"),
("Hindi","hero","Kartik Aaryan","Dhamaka","2021","images/kartik.jpg","thriller"),
("Hindi","hero","Kartik Aaryan","Bhool Bhulaiyaa 3","2024","images/kartik.jpg","scary"),
("Hindi","hero","Kartik Aaryan","Chandu Champion","2024","images/kartik.jpg","inspirational"),
("Hindi","hero","Kartik Aaryan","Naagzilla","2026","images/kartik.jpg","scary"),
("Hindi","hero","Kartik Aaryan","Tu Meri Main Tera Main Tera Tu Meri","2026","images/kartik.jpg","romantic"),
("Hindi","hero","Kartik Aaryan","Tu Meri Zindagi Hai","2026","images/kartik.jpg","romantic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Ayushmann Khurrana","Vicky Donor","2012","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Nautanki Saala!","2013","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Bewakoofiyaan","2014","images/ayushmann.jpg","romantic"),
("Hindi","hero","Ayushmann Khurrana","Hawaizaada","2015","images/ayushmann.jpg","inspirational"),
("Hindi","hero","Ayushmann Khurrana","Dum Laga Ke Haisha","2015","images/ayushmann.jpg","emotional"),
("Hindi","hero","Ayushmann Khurrana","Meri Pyaari Bindu","2017","images/ayushmann.jpg","romantic"),
("Hindi","hero","Ayushmann Khurrana","Bareilly Ki Barfi","2017","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Shubh Mangal Saavdhan","2017","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Andhadhun","2018","images/ayushmann.jpg","thriller"),
("Hindi","hero","Ayushmann Khurrana","Badhaai Ho","2018","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Dream Girl","2019","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Bala","2019","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Shubh Mangal Zyada Saavdhan","2020","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Chandigarh Kare Aashiqui","2021","images/ayushmann.jpg","romantic"),
("Hindi","hero","Ayushmann Khurrana","Doctor G","2022","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","An Action Hero","2022","images/ayushmann.jpg","action"),
("Hindi","hero","Ayushmann Khurrana","Dream Girl 2","2023","images/ayushmann.jpg","funny"),
("Hindi","hero","Ayushmann Khurrana","Googly","2023","images/ayushmann.jpg","romantic"),
("Hindi","hero","Ayushmann Khurrana","Thamma","2025","images/ayushmann.jpg","family"),
("Hindi","hero","Ayushmann Khurrana","Pati Patni Aur Woh Do","2025","images/ayushmann.jpg","funny");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Vicky Kaushal","Luv Shuv Tey Chicken Khurana","2012","images/vicky.jpg","funny"),
("Hindi","hero","Vicky Kaushal","Bombay Velvet","2015","images/vicky.jpg","serious"),
("Hindi","hero","Vicky Kaushal","Masaan","2015","images/vicky.jpg","emotional"),
("Hindi","hero","Vicky Kaushal","Zubaan","2016","images/vicky.jpg","inspirational"),
("Hindi","hero","Vicky Kaushal","Raman Raghav 2.0","2016","images/vicky.jpg","thriller"),
("Hindi","hero","Vicky Kaushal","Raazi","2018","images/vicky.jpg","serious"),
("Hindi","hero","Vicky Kaushal","Sanju","2018","images/vicky.jpg","emotional"),
("Hindi","hero","Vicky Kaushal","Manmarziyaan","2018","images/vicky.jpg","romantic"),
("Hindi","hero","Vicky Kaushal","Uri: The Surgical Strike","2019","images/vicky.jpg","energetic"),
("Hindi","hero","Vicky Kaushal","Bhoot – Part One: The Haunted Ship","2020","images/vicky.jpg","scary"),
("Hindi","hero","Vicky Kaushal","Love Per Square Foot","2020","images/vicky.jpg","romantic"),
("Hindi","hero","Vicky Kaushal","Govinda Naam Mera","2022","images/vicky.jpg","funny"),
("Hindi","hero","Vicky Kaushal","Zara Hatke Zara Bachke","2023","images/vicky.jpg","romantic"),
("Hindi","hero","Vicky Kaushal","The Great Indian Family","2023","images/vicky.jpg","family"),
("Hindi","hero","Vicky Kaushal","Dunki","2023","images/vicky.jpg","funny"),
("Hindi","hero","Vicky Kaushal","Sam Bahadur","2023","images/vicky.jpg","patriotic"),
("Hindi","hero","Vicky Kaushal","Chhaava","2025","images/vicky.jpg","emotional"),
("Hindi","hero","Vicky Kaushal","Bad Newz","2024","images/vicky.jpg","funny"),
("Hindi","hero","Vicky Kaushal","Love & War","2026","images/vicky.jpg","romantic"),
("Hindi","hero","Vicky Kaushal","Mr. Lele","2026","images/vicky.jpg","funny"),
("Hindi","hero","Vicky Kaushal","Saare Jahaan Se Achcha","2025","images/vicky.jpg","patriotic"),
("Hindi","hero","Vicky Kaushal","Ek Jaadugar","2025","images/vicky.jpg","fantasy");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","John Abraham","Jism","2003","images/john.jpg","romantic"),
("Hindi","hero","John Abraham","Dhoom","2004","images/john.jpg","energetic"),
("Hindi","hero","John Abraham","Garam Masala","2005","images/john.jpg","funny"),
("Hindi","hero","John Abraham","Taxi No. 9211","2006","images/john.jpg","serious"),
("Hindi","hero","John Abraham","Dostana","2008","images/john.jpg","funny"),
("Hindi","hero","John Abraham","New York","2009","images/john.jpg","emotional"),
("Hindi","hero","John Abraham","7 Khoon Maaf","2011","images/john.jpg","thriller"),
("Hindi","hero","John Abraham","Force","2011","images/john.jpg","action"),
("Hindi","hero","John Abraham","Housefull 2","2012","images/john.jpg","funny"),
("Hindi","hero","John Abraham","Race 2","2013","images/john.jpg","thriller"),
("Hindi","hero","John Abraham","Welcome Back","2015","images/john.jpg","funny"),
("Hindi","hero","John Abraham","Rocky Handsome","2016","images/john.jpg","action"),
("Hindi","hero","John Abraham","Force 2","2016","images/john.jpg","action"),
("Hindi","hero","John Abraham","Satyameva Jayate","2018","images/john.jpg","patriotic"),
("Hindi","hero","John Abraham","Parmanu: The Story of Pokhran","2018","images/john.jpg","patriotic"),
("Hindi","hero","John Abraham","RAW: Romeo Akbar Walter","2019","images/john.jpg","thriller"),
("Hindi","hero","John Abraham","Pagalpanti","2019","images/john.jpg","funny"),
("Hindi","hero","John Abraham","Mumbai Saga","2021","images/john.jpg","action"),
("Hindi","hero","John Abraham","Attack – Part 1","2022","images/john.jpg","action"),
("Hindi","hero","John Abraham","Ek Villain Returns","2022","images/john.jpg","thriller"),
("Hindi","hero","John Abraham","Pathaan","2023","images/john.jpg","energetic"),
("Hindi","hero","John Abraham","Vedaa","2024","images/john.jpg","action"),
("Hindi","hero","John Abraham","Tehran","2025","images/john.jpg","thriller"),
("Hindi","hero","John Abraham","The Diplomat","2025","images/john.jpg","serious"),
("Hindi","hero","John Abraham","Force 3","2026","images/john.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Sunny Deol","Betaab","1983","images/sunny.jpg","romantic"),
("Hindi","hero","Sunny Deol","Sohni Mahiwal","1984","images/sunny.jpg","romantic"),
("Hindi","hero","Sunny Deol","Arjun","1985","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Paap Ki Duniya","1988","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Tridev","1989","images/sunny.jpg","energetic"),
("Hindi","hero","Sunny Deol","Vardi","1989","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Ghayal","1990","images/sunny.jpg","energetic"),
("Hindi","hero","Sunny Deol","Yodha","1991","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Jeet","1996","images/sunny.jpg","romantic"),
("Hindi","hero","Sunny Deol","Ghatak","1996","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Ziddi","1997","images/sunny.jpg","energetic"),
("Hindi","hero","Sunny Deol","Border","1997","images/sunny.jpg","patriotic"),
("Hindi","hero","Sunny Deol","Arjun Pandit","1999","images/sunny.jpg","thriller"),
("Hindi","hero","Sunny Deol","Gadar: Ek Prem Katha","2001","images/sunny.jpg","romantic"),
("Hindi","hero","Sunny Deol","Indian","2001","images/sunny.jpg","patriotic"),
("Hindi","hero","Sunny Deol","Jo Bole So Nihaal","2005","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Apne","2007","images/sunny.jpg","family"),
("Hindi","hero","Sunny Deol","Ghayal Once Again","2016","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Poster Boys","2017","images/sunny.jpg","funny"),
("Hindi","hero","Sunny Deol","Yamla Pagla Deewana Phir Se","2018","images/sunny.jpg","funny"),
("Hindi","hero","Sunny Deol","Mohalla Assi","2018","images/sunny.jpg","serious"),
("Hindi","hero","Sunny Deol","Bhaiaji Superhit","2018","images/sunny.jpg","funny"),
("Hindi","hero","Sunny Deol","Blank","2019","images/sunny.jpg","thriller"),
("Hindi","hero","Sunny Deol","Pal Pal Dil Ke Paas","2019","images/sunny.jpg","romantic"),
("Hindi","hero","Sunny Deol","Jaat","2025","images/sunny.jpg","action"),
("Hindi","hero","Sunny Deol","Gadar 3","2025","images/sunny.jpg","energetic"),
("Hindi","hero","Sunny Deol","Border 2","2026","images/sunny.jpg","patriotic"),
("Hindi","hero","Sunny Deol","Apne 2","2026","images/sunny.jpg","family"),
("Hindi","hero","Sunny Deol","Maa Tujhhe Salaam 2","2026","images/sunny.jpg","patriotic"),
("Hindi","hero","Sunny Deol","Lahore 1947","2026","images/sunny.jpg","serious"),
("Hindi","hero","Sunny Deol","Safar","2026","images/sunny.jpg","emotional"),
("Hindi","hero","Sunny Deol","Gabru","2026","images/sunny.jpg","energetic"),
("Hindi","hero","Sunny Deol","Jaat 2","2026","images/sunny.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Arjun Kapoor","Ishaqzaade","2012","images/arjun.jpg","romantic"),
("Hindi","hero","Arjun Kapoor","Aurangzeb","2013","images/arjun.jpg","serious"),
("Hindi","hero","Arjun Kapoor","Gunday","2014","images/arjun.jpg","energetic"),
("Hindi","hero","Arjun Kapoor","2 States","2014","images/arjun.jpg","romantic"),
("Hindi","hero","Arjun Kapoor","Finding Fanny","2014","images/arjun.jpg","funny"),
("Hindi","hero","Arjun Kapoor","Tevar","2015","images/arjun.jpg","action"),
("Hindi","hero","Arjun Kapoor","Ki & Ka","2016","images/arjun.jpg","romantic"),
("Hindi","hero","Arjun Kapoor","Half Girlfriend","2017","images/arjun.jpg","romantic"),
("Hindi","hero","Arjun Kapoor","Mubarakan","2017","images/arjun.jpg","funny"),
("Hindi","hero","Arjun Kapoor","Namaste England","2018","images/arjun.jpg","romantic"),
("Hindi","hero","Arjun Kapoor","Panipat","2019","images/arjun.jpg","historical"),
("Hindi","hero","Arjun Kapoor","India's Most Wanted","2019","images/arjun.jpg","thriller"),
("Hindi","hero","Arjun Kapoor","Sandeep Aur Pinky Faraar","2021","images/arjun.jpg","thriller"),
("Hindi","hero","Arjun Kapoor","Bhoot Police","2021","images/arjun.jpg","scary"),
("Hindi","hero","Arjun Kapoor","Sardar Ka Grandson","2021","images/arjun.jpg","family"),
("Hindi","hero","Arjun Kapoor","Ek Villain Returns","2022","images/arjun.jpg","thriller"),
("Hindi","hero","Arjun Kapoor","Kuttey","2023","images/arjun.jpg","action"),
("Hindi","hero","Arjun Kapoor","The Lady Killer","2023","images/arjun.jpg","thriller"),
("Hindi","hero","Arjun Kapoor","Singham Again","2024","images/arjun.jpg","action"),
("Hindi","hero","Arjun Kapoor","Mere Husband Ki Biwi","2025","images/arjun.jpg","funny"),
("Hindi","hero","Arjun Kapoor","No Entry 2","2026","images/arjun.jpg","funny");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","hero","Saif Ali Khan","Parampara","1993","images/saif.jpg","serious"),
("Hindi","hero","Saif Ali Khan","Yeh Dillagi","1994","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Main Khiladi Tu Anari","1994","images/saif.jpg","action"),
("Hindi","hero","Saif Ali Khan","Kachche Dhaage","1999","images/saif.jpg","action"),
("Hindi","hero","Saif Ali Khan","Aarzoo","1999","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Biwi No.1","1999","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Hum Saath-Saath Hain","1999","images/saif.jpg","family"),
("Hindi","hero","Saif Ali Khan","Love Ke Liye Kuch Bhi Karega","2001","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Dil Chahta Hai","2001","images/saif.jpg","friendship"),
("Hindi","hero","Saif Ali Khan","Rehnaa Hai Tere Dil Mein","2001","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Na Tum Jaano Na Hum","2002","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Darna Mana Hai","2003","images/saif.jpg","scary"),
("Hindi","hero","Saif Ali Khan","Kal Ho Naa Ho","2003","images/saif.jpg","emotional"),
("Hindi","hero","Saif Ali Khan","LOC Kargil","2003","images/saif.jpg","patriotic"),
("Hindi","hero","Saif Ali Khan","Hum Tum","2004","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Parineeta","2005","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Omkara","2006","images/saif.jpg","serious"),
("Hindi","hero","Saif Ali Khan","Ta Ra Rum Pum","2007","images/saif.jpg","family"),
("Hindi","hero","Saif Ali Khan","Race","2008","images/saif.jpg","thriller"),
("Hindi","hero","Saif Ali Khan","Love Aaj Kal","2009","images/saif.jpg","romantic"),
("Hindi","hero","Saif Ali Khan","Agent Vinod","2012","images/saif.jpg","action"),
("Hindi","hero","Saif Ali Khan","Go Goa Gone","2013","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Race 2","2013","images/saif.jpg","thriller"),
("Hindi","hero","Saif Ali Khan","Happy Ending","2014","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Phantom","2015","images/saif.jpg","action"),
("Hindi","hero","Saif Ali Khan","Chef","2017","images/saif.jpg","family"),
("Hindi","hero","Saif Ali Khan","Kaalakaandi","2018","images/saif.jpg","dark comedy"),
("Hindi","hero","Saif Ali Khan","Laal Kaptaan","2019","images/saif.jpg","serious"),
("Hindi","hero","Saif Ali Khan","Dil Bechara","2020","images/saif.jpg","emotional"),
("Hindi","hero","Saif Ali Khan","Jawaani Jaaneman","2020","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Tanhaji","2020","images/saif.jpg","historical"),
("Hindi","hero","Saif Ali Khan","Bunty Aur Babli 2","2021","images/saif.jpg","funny"),
("Hindi","hero","Saif Ali Khan","Bhoot Police","2021","images/saif.jpg","scary"),
("Hindi","hero","Saif Ali Khan","Vikram Vedha","2022","images/saif.jpg","action"),
("Hindi","hero","Saif Ali Khan","Adipurush","2023","images/saif.jpg","mythological"),
("Hindi","hero","Saif Ali Khan","Jewel Thief","2025","images/saif.jpg","thriller"),
("Hindi","hero","Saif Ali Khan","Haiwaan","2026","images/saif.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Deepika Padukone","Om Shanti Om","2007","images/deepika.jpg","romantic"),
("Hindi","heroine","Deepika Padukone","Bachna Ae Haseeno","2008","images/deepika.jpg","romantic"),
("Hindi","heroine","Deepika Padukone","Love Aaj Kal","2009","images/deepika.jpg","romantic"),
("Hindi","heroine","Deepika Padukone","Chandni Chowk to China","2009","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Housefull","2010","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Karthik Calling Karthik","2010","images/deepika.jpg","emotional"),
("Hindi","heroine","Deepika Padukone","Break Ke Baad","2010","images/deepika.jpg","romantic"),
("Hindi","heroine","Deepika Padukone","Lafangey Parindey","2010","images/deepika.jpg","serious"),
("Hindi","heroine","Deepika Padukone","Desi Boyz","2011","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Housefull 2","2012","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Race 2","2013","images/deepika.jpg","thriller"),
("Hindi","heroine","Deepika Padukone","Chennai Express","2013","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Yeh Jawaani Hai Deewani","2013","images/deepika.jpg","romantic"),
("Hindi","heroine","Deepika Padukone","Finding Fanny","2014","images/deepika.jpg","funny"),
("Hindi","heroine","Deepika Padukone","Happy New Year","2014","images/deepika.jpg","energetic"),
("Hindi","heroine","Deepika Padukone","Piku","2015","images/deepika.jpg","emotional"),
("Hindi","heroine","Deepika Padukone","Bajirao Mastani","2015","images/deepika.jpg","historical"),
("Hindi","heroine","Deepika Padukone","Padmaavat","2018","images/deepika.jpg","serious"),
("Hindi","heroine","Deepika Padukone","Chhapaak","2020","images/deepika.jpg","emotional"),
("Hindi","heroine","Deepika Padukone","83","2021","images/deepika.jpg","motivational"),
("Hindi","heroine","Deepika Padukone","Pathaan","2023","images/deepika.jpg","action"),
("Hindi","heroine","Deepika Padukone","Jawan","2023","images/deepika.jpg","action"),
("Hindi","heroine","Deepika Padukone","King","2025","images/deepika.jpg","action"),
("Hindi","heroine","Deepika Padukone","AA22xA6","2025","images/deepika.jpg","thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Katrina Kaif","Boom","2003","images/katrina.jpg","serious"),
("Hindi","heroine","Katrina Kaif","Malliswari","2004","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Allari Pidugu","2005","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Sarkar","2005","images/katrina.jpg","serious"),
("Hindi","heroine","Katrina Kaif","Maine Pyaar Kyun Kiya","2005","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Humko Deewana Kar Gaye","2006","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Partner","2007","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Namastey London","2007","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Apne","2007","images/katrina.jpg","family"),
("Hindi","heroine","Katrina Kaif","Welcome","2007","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Singh Is Kinng","2008","images/katrina.jpg","energetic"),
("Hindi","heroine","Katrina Kaif","Race","2008","images/katrina.jpg","thriller"),
("Hindi","heroine","Katrina Kaif","Yuvvraaj","2008","images/katrina.jpg","musical"),
("Hindi","heroine","Katrina Kaif","Ajab Prem Ki Ghazab Kahani","2009","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","New York","2009","images/katrina.jpg","serious"),
("Hindi","heroine","Katrina Kaif","De Dana Dan","2009","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Tees Maar Khan","2010","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Zindagi Na Milegi Dobara","2011","images/katrina.jpg","emotional"),
("Hindi","heroine","Katrina Kaif","Mere Brother Ki Dulhan","2011","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Jab Tak Hai Jaan","2012","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Dhoom 3","2013","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Bang Bang","2014","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Phantom","2015","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Fitoor","2016","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Baar Baar Dekho","2016","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Jagga Jasoos","2017","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Zero","2018","images/katrina.jpg","romantic"),
("Hindi","heroine","Katrina Kaif","Thugs of Hindostan","2018","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Bharat","2019","images/katrina.jpg","emotional"),
("Hindi","heroine","Katrina Kaif","Sooryavanshi","2021","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Phone Bhoot","2022","images/katrina.jpg","funny"),
("Hindi","heroine","Katrina Kaif","Tiger 3","2023","images/katrina.jpg","action"),
("Hindi","heroine","Katrina Kaif","Merry Christmas","2024","images/katrina.jpg","thriller"),
("Hindi","heroine","Katrina Kaif","Jee Le Zaraa","2025","images/katrina.jpg","romantic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Priyanka Chopra","Dil Se..","1998","images/priyanka.jpg","romantic"),
("Hindi","heroine","Priyanka Chopra","Aankhen","2002","images/priyanka.jpg","thriller"),
("Hindi","heroine","Priyanka Chopra","The Hero: Love Story of a Spy","2003","images/priyanka.jpg","action"),
("Hindi","heroine","Priyanka Chopra","Andaaz","2003","images/priyanka.jpg","romantic"),
("Hindi","heroine","Priyanka Chopra","Mujhse Shaadi Karogi","2004","images/priyanka.jpg","funny"),
("Hindi","heroine","Priyanka Chopra","Aitraaz","2004","images/priyanka.jpg","thriller"),
("Hindi","heroine","Priyanka Chopra","Waqt","2005","images/priyanka.jpg","emotional"),
("Hindi","heroine","Priyanka Chopra","Barsaat","2005","images/priyanka.jpg","romantic"),
("Hindi","heroine","Priyanka Chopra","Bluffmaster","2005","images/priyanka.jpg","funny"),
("Hindi","heroine","Priyanka Chopra","Don","2006","images/priyanka.jpg","action"),
("Hindi","heroine","Priyanka Chopra","Salaam-e-Ishq","2007","images/priyanka.jpg","romantic"),
("Hindi","heroine","Priyanka Chopra","Love Story 2050","2008","images/priyanka.jpg","romantic"),
("Hindi","heroine","Priyanka Chopra","Fashion","2008","images/priyanka.jpg","emotional"),
("Hindi","heroine","Priyanka Chopra","Dostana","2008","images/priyanka.jpg","funny"),
("Hindi","heroine","Priyanka Chopra","Kaminey","2009","images/priyanka.jpg","thriller"),
("Hindi","heroine","Priyanka Chopra","What's Your Raashee?","2009","images/priyanka.jpg","funny"),
("Hindi","heroine","Priyanka Chopra","7 Khoon Maaf","2011","images/priyanka.jpg","thriller"),
("Hindi","heroine","Priyanka Chopra","Don 2","2011","images/priyanka.jpg","action"),
("Hindi","heroine","Priyanka Chopra","Agneepath","2012","images/priyanka.jpg","emotional"),
("Hindi","heroine","Priyanka Chopra","Barfi!","2012","images/priyanka.jpg","emotional"),
("Hindi","heroine","Priyanka Chopra","Krrish 3","2013","images/priyanka.jpg","action"),
("Hindi","heroine","Priyanka Chopra","Gunday","2014","images/priyanka.jpg","action"),
("Hindi","heroine","Priyanka Chopra","Mary Kom","2014","images/priyanka.jpg","motivational"),
("Hindi","heroine","Priyanka Chopra","Dil Dhadakne Do","2015","images/priyanka.jpg","family"),
("Hindi","heroine","Priyanka Chopra","Bajirao Mastani","2015","images/priyanka.jpg","historical"),
("Hindi","heroine","Priyanka Chopra","Jai Gangaajal","2016","images/priyanka.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Alia Bhatt","Student of the Year","2012","images/alia.jpg","romantic"),
("Hindi","heroine","Alia Bhatt","Highway","2014","images/alia.jpg","emotional"),
("Hindi","heroine","Alia Bhatt","2 States","2014","images/alia.jpg","romantic"),
("Hindi","heroine","Alia Bhatt","Humpty Sharma Ki Dulhania","2014","images/alia.jpg","funny"),
("Hindi","heroine","Alia Bhatt","Kapoor & Sons","2016","images/alia.jpg","family"),
("Hindi","heroine","Alia Bhatt","Udta Punjab","2016","images/alia.jpg","serious"),
("Hindi","heroine","Alia Bhatt","Dear Zindagi","2016","images/alia.jpg","emotional"),
("Hindi","heroine","Alia Bhatt","Badrinath Ki Dulhania","2017","images/alia.jpg","romantic"),
("Hindi","heroine","Alia Bhatt","Raazi","2018","images/alia.jpg","thriller"),
("Hindi","heroine","Alia Bhatt","Gully Boy","2019","images/alia.jpg","motivational"),
("Hindi","heroine","Alia Bhatt","Kalank","2019","images/alia.jpg","romantic"),
("Hindi","heroine","Alia Bhatt","Sadak 2","2020","images/alia.jpg","serious"),
("Hindi","heroine","Alia Bhatt","Gangubai Kathiawadi","2022","images/alia.jpg","serious"),
("Hindi","heroine","Alia Bhatt","RRR","2022","images/alia.jpg","action"),
("Hindi","heroine","Alia Bhatt","Brahmāstra","2022","images/alia.jpg","action"),
("Hindi","heroine","Alia Bhatt","Rocky Aur Rani Kii Prem Kahaani","2023","images/alia.jpg","romantic"),
("Hindi","heroine","Alia Bhatt","Heart of Stone","2023","images/alia.jpg","action"),
("Hindi","heroine","Alia Bhatt","Jigra","2024","images/alia.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Kiara Advani","Fugly","2014","images/kiara.jpg","serious"),
("Hindi","heroine","Kiara Advani","M.S. Dhoni: The Untold Story","2016","images/kiara.jpg","emotional"),
("Hindi","heroine","Kiara Advani","Machine","2017","images/kiara.jpg","romantic"),
("Hindi","heroine","Kiara Advani","Lust Stories","2018","images/kiara.jpg","serious"),
("Hindi","heroine","Kiara Advani","Kalank","2019","images/kiara.jpg","emotional"),
("Hindi","heroine","Kiara Advani","Kabir Singh","2019","images/kiara.jpg","romantic"),
("Hindi","heroine","Kiara Advani","Good Newwz","2019","images/kiara.jpg","funny"),
("Hindi","heroine","Kiara Advani","Guilty","2020","images/kiara.jpg","serious"),
("Hindi","heroine","Kiara Advani","Indoo Ki Jawani","2020","images/kiara.jpg","funny"),
("Hindi","heroine","Kiara Advani","Shershaah","2021","images/kiara.jpg","emotional"),
("Hindi","heroine","Kiara Advani","Bhool Bhulaiyaa 2","2022","images/kiara.jpg","scary"),
("Hindi","heroine","Kiara Advani","JugJugg Jeeyo","2022","images/kiara.jpg","family"),
("Hindi","heroine","Kiara Advani","Satyaprem Ki Katha","2023","images/kiara.jpg","romantic"),
("Hindi","heroine","Kiara Advani","Game Changer","2024","images/kiara.jpg","action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Anushka Sharma","Rab Ne Bana Di Jodi","2008","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Badmaash Company","2010","images/anushka.jpg","funny"),
("Hindi","heroine","Anushka Sharma","Band Baaja Baaraat","2010","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Patiala House","2011","images/anushka.jpg","emotional"),
("Hindi","heroine","Anushka Sharma","Ladies vs Ricky Bahl","2011","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Jab Tak Hai Jaan","2012","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Matru Ki Bijlee Ka Mandola","2013","images/anushka.jpg","funny"),
("Hindi","heroine","Anushka Sharma","PK","2014","images/anushka.jpg","funny"),
("Hindi","heroine","Anushka Sharma","NH10","2015","images/anushka.jpg","thriller"),
("Hindi","heroine","Anushka Sharma","Bombay Velvet","2015","images/anushka.jpg","serious"),
("Hindi","heroine","Anushka Sharma","Dil Dhadakne Do","2015","images/anushka.jpg","family"),
("Hindi","heroine","Anushka Sharma","Sultan","2016","images/anushka.jpg","motivational"),
("Hindi","heroine","Anushka Sharma","Ae Dil Hai Mushkil","2016","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Phillauri","2017","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Jab Harry Met Sejal","2017","images/anushka.jpg","romantic"),
("Hindi","heroine","Anushka Sharma","Pari","2018","images/anushka.jpg","scary"),
("Hindi","heroine","Anushka Sharma","Sanju","2018","images/anushka.jpg","biography"),
("Hindi","heroine","Anushka Sharma","Zero","2018","images/anushka.jpg","emotional"),
("Hindi","heroine","Anushka Sharma","Chakda 'Xpress","2024","images/anushka.jpg","motivational");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Kareena Kapoor","Refugee","2000","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Mujhe Kucch Kehna Hai","2001","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Ajnabee","2001","images/kareena.jpg","thriller"),
("Hindi","heroine","Kareena Kapoor","Kabhi Khushi Kabhie Gham","2001","images/kareena.jpg","family"),
("Hindi","heroine","Kareena Kapoor","Mujhse Dosti Karoge!","2002","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Jeena Sirf Merre Liye","2002","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Talaash","2003","images/kareena.jpg","thriller"),
("Hindi","heroine","Kareena Kapoor","LOC Kargil","2003","images/kareena.jpg","patriotic"),
("Hindi","heroine","Kareena Kapoor","Khakee","2004","images/kareena.jpg","action"),
("Hindi","heroine","Kareena Kapoor","Aitraaz","2004","images/kareena.jpg","thriller"),
("Hindi","heroine","Kareena Kapoor","Hulchul","2004","images/kareena.jpg","funny"),
("Hindi","heroine","Kareena Kapoor","Kyon Ki","2005","images/kareena.jpg","emotional"),
("Hindi","heroine","Kareena Kapoor","Omkara","2006","images/kareena.jpg","serious"),
("Hindi","heroine","Kareena Kapoor","Jab We Met","2007","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Golmaal Returns","2008","images/kareena.jpg","funny"),
("Hindi","heroine","Kareena Kapoor","3 Idiots","2009","images/kareena.jpg","motivational"),
("Hindi","heroine","Kareena Kapoor","Bodyguard","2011","images/kareena.jpg","action"),
("Hindi","heroine","Kareena Kapoor","Ra.One","2011","images/kareena.jpg","action"),
("Hindi","heroine","Kareena Kapoor","Heroine","2012","images/kareena.jpg","serious"),
("Hindi","heroine","Kareena Kapoor","Satyagraha","2013","images/kareena.jpg","serious"),
("Hindi","heroine","Kareena Kapoor","Singham Returns","2014","images/kareena.jpg","action"),
("Hindi","heroine","Kareena Kapoor","Ki & Ka","2016","images/kareena.jpg","romantic"),
("Hindi","heroine","Kareena Kapoor","Udta Punjab","2016","images/kareena.jpg","serious"),
("Hindi","heroine","Kareena Kapoor","Veere Di Wedding","2018","images/kareena.jpg","funny"),
("Hindi","heroine","Kareena Kapoor","Good Newwz","2019","images/kareena.jpg","funny"),
("Hindi","heroine","Kareena Kapoor","Laal Singh Chaddha","2022","images/kareena.jpg","emotional"),
("Hindi","heroine","Kareena Kapoor","Crew","2024","images/kareena.jpg","funny");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Madhuri Dixit","Tezaab","1988","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Ram Lakhan","1989","images/madhuri.jpg","family"),
("Hindi","heroine","Madhuri Dixit","Dil","1990","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Saajan","1991","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Beta","1992","images/madhuri.jpg","emotional"),
("Hindi","heroine","Madhuri Dixit","Khal Nayak","1993","images/madhuri.jpg","action"),
("Hindi","heroine","Madhuri Dixit","Hum Aapke Hain Koun..!","1994","images/madhuri.jpg","family"),
("Hindi","heroine","Madhuri Dixit","Raja","1995","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Dil To Pagal Hai","1997","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Wajood","1998","images/madhuri.jpg","thriller"),
("Hindi","heroine","Madhuri Dixit","Pukar","2000","images/madhuri.jpg","patriotic"),
("Hindi","heroine","Madhuri Dixit","Lajja","2001","images/madhuri.jpg","serious"),
("Hindi","heroine","Madhuri Dixit","Devdas","2002","images/madhuri.jpg","emotional"),
("Hindi","heroine","Madhuri Dixit","Aaja Nachle","2007","images/madhuri.jpg","dance"),
("Hindi","heroine","Madhuri Dixit","Dedh Ishqiya","2014","images/madhuri.jpg","thriller"),
("Hindi","heroine","Madhuri Dixit","Gulaab Gang","2014","images/madhuri.jpg","action"),
("Hindi","heroine","Madhuri Dixit","Kalank","2019","images/madhuri.jpg","romantic"),
("Hindi","heroine","Madhuri Dixit","Maja Ma","2022","images/madhuri.jpg","family");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Aishwarya Rai","Aur Pyaar Ho Gaya","1997","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Jeans","1998","images/aishwarya.jpg","family"),
("Hindi","heroine","Aishwarya Rai","Hum Dil De Chuke Sanam","1999","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Taal","1999","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Josh","2000","images/aishwarya.jpg","energetic"),
("Hindi","heroine","Aishwarya Rai","Hamara Dil Aapke Paas Hai","2000","images/aishwarya.jpg","emotional"),
("Hindi","heroine","Aishwarya Rai","Mohabbatein","2000","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Devdas","2002","images/aishwarya.jpg","emotional"),
("Hindi","heroine","Aishwarya Rai","Dil Ka Rishta","2003","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Kuch Naa Kaho","2003","images/aishwarya.jpg","romantic"),
("Hindi","heroine","Aishwarya Rai","Khakee","2004","images/aishwarya.jpg","thriller"),
("Hindi","heroine","Aishwarya Rai","Raincoat","2004","images/aishwarya.jpg","emotional"),
("Hindi","heroine","Aishwarya Rai","Umrao Jaan","2006","images/aishwarya.jpg","emotional"),
("Hindi","heroine","Aishwarya Rai","Guru","2007","images/aishwarya.jpg","biography"),
("Hindi","heroine","Aishwarya Rai","Jodhaa Akbar","2008","images/aishwarya.jpg","historical"),
("Hindi","heroine","Aishwarya Rai","Sarkar Raj","2008","images/aishwarya.jpg","serious"),
("Hindi","heroine","Aishwarya Rai","Raavan","2010","images/aishwarya.jpg","thriller"),
("Hindi","heroine","Aishwarya Rai","Guzaarish","2010","images/aishwarya.jpg","emotional"),
("Hindi","heroine","Aishwarya Rai","Jazbaa","2015","images/aishwarya.jpg","thriller"),
("Hindi","heroine","Aishwarya Rai","Fanney Khan","2018","images/aishwarya.jpg","family"),
("Hindi","heroine","Aishwarya Rai","Ponniyin Selvan: Part 1","2022","images/aishwarya.jpg","historical"),
("Hindi","heroine","Aishwarya Rai","Ponniyin Selvan: Part 2","2023","images/aishwarya.jpg","historical");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Sonam Kapoor","Saawariya","2007","images/sonam.jpg","romantic"),
("Hindi","heroine","Sonam Kapoor","Delhi-6","2009","images/sonam.jpg","emotional"),
("Hindi","heroine","Sonam Kapoor","I Hate Luv Storys","2010","images/sonam.jpg","romantic"),
("Hindi","heroine","Sonam Kapoor","Aisha","2010","images/sonam.jpg","funny"),
("Hindi","heroine","Sonam Kapoor","Thank You","2011","images/sonam.jpg","funny"),
("Hindi","heroine","Sonam Kapoor","Players","2012","images/sonam.jpg","action"),
("Hindi","heroine","Sonam Kapoor","Raanjhanaa","2013","images/sonam.jpg","emotional"),
("Hindi","heroine","Sonam Kapoor","Bhaag Milkha Bhaag","2013","images/sonam.jpg","motivational"),
("Hindi","heroine","Sonam Kapoor","Khoobsurat","2014","images/sonam.jpg","funny"),
("Hindi","heroine","Sonam Kapoor","Dolly Ki Doli","2015","images/sonam.jpg","funny"),
("Hindi","heroine","Sonam Kapoor","Prem Ratan Dhan Payo","2015","images/sonam.jpg","family"),
("Hindi","heroine","Sonam Kapoor","Neerja","2016","images/sonam.jpg","motivational"),
("Hindi","heroine","Sonam Kapoor","Pad Man","2018","images/sonam.jpg","social"),
("Hindi","heroine","Sonam Kapoor","Sanju","2018","images/sonam.jpg","biography"),
("Hindi","heroine","Sonam Kapoor","Ek Ladki Ko Dekha Toh Aisa Laga","2019","images/sonam.jpg","romantic"),
("Hindi","heroine","Sonam Kapoor","Blind","2023","images/sonam.jpg","thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Jacqueline Fernandez","Aladin","2009","images/jacqueline.jpg","fantasy"),
("Hindi","heroine","Jacqueline Fernandez","Jaane Kahan Se Aayi Hai","2010","images/jacqueline.jpg","romantic"),
("Hindi","heroine","Jacqueline Fernandez","Murder 2","2011","images/jacqueline.jpg","thriller"),
("Hindi","heroine","Jacqueline Fernandez","Housefull 2","2012","images/jacqueline.jpg","funny"),
("Hindi","heroine","Jacqueline Fernandez","Race 2","2013","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","Kick","2014","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","Bangistan","2015","images/jacqueline.jpg","funny"),
("Hindi","heroine","Jacqueline Fernandez","Brothers","2015","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","Dishoom","2016","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","A Flying Jatt","2016","images/jacqueline.jpg","fantasy"),
("Hindi","heroine","Jacqueline Fernandez","Judwaa 2","2017","images/jacqueline.jpg","funny"),
("Hindi","heroine","Jacqueline Fernandez","Race 3","2018","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","Drive","2019","images/jacqueline.jpg","thriller"),
("Hindi","heroine","Jacqueline Fernandez","Attack","2022","images/jacqueline.jpg","action"),
("Hindi","heroine","Jacqueline Fernandez","Bachchhan Paandey","2022","images/jacqueline.jpg","funny"),
("Hindi","heroine","Jacqueline Fernandez","Cirkus","2022","images/jacqueline.jpg","funny");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Juhi Chawla","Qayamat Se Qayamat Tak","1988","images/juhi.jpg","romantic"),
("Hindi","heroine","Juhi Chawla","Chandni","1989","images/juhi.jpg","family"),
("Hindi","heroine","Juhi Chawla","Pratibandh","1990","images/juhi.jpg","serious"),
("Hindi","heroine","Juhi Chawla","Bol Radha Bol","1992","images/juhi.jpg","funny"),
("Hindi","heroine","Juhi Chawla","Raju Ban Gaya Gentleman","1992","images/juhi.jpg","romantic"),
("Hindi","heroine","Juhi Chawla","Hum Hain Rahi Pyar Ke","1993","images/juhi.jpg","funny"),
("Hindi","heroine","Juhi Chawla","Darr","1993","images/juhi.jpg","thriller"),
("Hindi","heroine","Juhi Chawla","Ram Jaane","1995","images/juhi.jpg","action"),
("Hindi","heroine","Juhi Chawla","Loafer","1996","images/juhi.jpg","action"),
("Hindi","heroine","Juhi Chawla","Ishq","1997","images/juhi.jpg","funny"),
("Hindi","heroine","Juhi Chawla","Duplicate","1998","images/juhi.jpg","funny"),
("Hindi","heroine","Juhi Chawla","Armaan","2003","images/juhi.jpg","emotional"),
("Hindi","heroine","Juhi Chawla","Gulaab Gang","2014","images/juhi.jpg","serious"),
("Hindi","heroine","Juhi Chawla","Chalk n Duster","2016","images/juhi.jpg","social"),
("Hindi","heroine","Juhi Chawla","Zero","2018","images/juhi.jpg","drama");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Rani Mukerji","Kuch Kuch Hota Hai","1998","images/rani.jpg","romantic"),
("Hindi","heroine","Rani Mukerji","Hello Brother","1999","images/rani.jpg","funny"),
("Hindi","heroine","Rani Mukerji","Har Dil Jo Pyar Karega","2000","images/rani.jpg","romantic"),
("Hindi","heroine","Rani Mukerji","Chori Chori Chupke Chupke","2001","images/rani.jpg","drama"),
("Hindi","heroine","Rani Mukerji","Saathiya","2002","images/rani.jpg","romantic"),
("Hindi","heroine","Rani Mukerji","Chalte Chalte","2003","images/rani.jpg","romantic"),
("Hindi","heroine","Rani Mukerji","Hum Tum","2004","images/rani.jpg","funny"),
("Hindi","heroine","Rani Mukerji","Veer-Zaara","2004","images/rani.jpg","emotional"),
("Hindi","heroine","Rani Mukerji","Black","2005","images/rani.jpg","emotional"),
("Hindi","heroine","Rani Mukerji","Bunty Aur Babli","2005","images/rani.jpg","funny"),
("Hindi","heroine","Rani Mukerji","Kabhi Alvida Naa Kehna","2006","images/rani.jpg","emotional"),
("Hindi","heroine","Rani Mukerji","Ta Ra Rum Pum","2007","images/rani.jpg","family"),
("Hindi","heroine","Rani Mukerji","Laaga Chunari Mein Daag","2007","images/rani.jpg","serious"),
("Hindi","heroine","Rani Mukerji","Dil Bole Hadippa!","2009","images/rani.jpg","funny"),
("Hindi","heroine","Rani Mukerji","No One Killed Jessica","2011","images/rani.jpg","thriller"),
("Hindi","heroine","Rani Mukerji","Mardaani","2014","images/rani.jpg","action"),
("Hindi","heroine","Rani Mukerji","Hichki","2018","images/rani.jpg","motivational"),
("Hindi","heroine","Rani Mukerji","Mrs. Chatterjee vs Norway","2023","images/rani.jpg","emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Taapsee Pannu","Baby","2015","images/taapsee.jpg","action"),
("Hindi","heroine","Taapsee Pannu","Pink","2016","images/taapsee.jpg","serious"),
("Hindi","heroine","Taapsee Pannu","Naam Shabana","2017","images/taapsee.jpg","action"),
("Hindi","heroine","Taapsee Pannu","Judwaa 2","2017","images/taapsee.jpg","funny"),
("Hindi","heroine","Taapsee Pannu","Mulk","2018","images/taapsee.jpg","social"),
("Hindi","heroine","Taapsee Pannu","Manmarziyaan","2018","images/taapsee.jpg","romantic"),
("Hindi","heroine","Taapsee Pannu","Badla","2019","images/taapsee.jpg","thriller"),
("Hindi","heroine","Taapsee Pannu","Saand Ki Aankh","2019","images/taapsee.jpg","motivational"),
("Hindi","heroine","Taapsee Pannu","Thappad","2020","images/taapsee.jpg","serious"),
("Hindi","heroine","Taapsee Pannu","Haseen Dillruba","2021","images/taapsee.jpg","thriller"),
("Hindi","heroine","Taapsee Pannu","Rashmi Rocket","2021","images/taapsee.jpg","motivational"),
("Hindi","heroine","Taapsee Pannu","Blurr","2022","images/taapsee.jpg","horror"),
("Hindi","heroine","Taapsee Pannu","Dunki","2023","images/taapsee.jpg","emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Sonakshi Sinha","Dabangg","2010","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Rowdy Rathore","2012","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Joker","2012","images/sonakshi.jpg","funny"),
("Hindi","heroine","Sonakshi Sinha","Son of Sardaar","2012","images/sonakshi.jpg","funny"),
("Hindi","heroine","Sonakshi Sinha","Dabangg 2","2012","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Lootera","2013","images/sonakshi.jpg","romantic"),
("Hindi","heroine","Sonakshi Sinha","R... Rajkumar","2013","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Holiday","2014","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Action Jackson","2014","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Lingaa","2014","images/sonakshi.jpg","drama"),
("Hindi","heroine","Sonakshi Sinha","Tevar","2015","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Akira","2016","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Force 2","2016","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Noor","2017","images/sonakshi.jpg","emotional"),
("Hindi","heroine","Sonakshi Sinha","Ittefaq","2017","images/sonakshi.jpg","thriller"),
("Hindi","heroine","Sonakshi Sinha","Happy Phirr Bhag Jayegi","2018","images/sonakshi.jpg","funny"),
("Hindi","heroine","Sonakshi Sinha","Kalank","2019","images/sonakshi.jpg","drama"),
("Hindi","heroine","Sonakshi Sinha","Mission Mangal","2019","images/sonakshi.jpg","motivational"),
("Hindi","heroine","Sonakshi Sinha","Dabangg 3","2019","images/sonakshi.jpg","action"),
("Hindi","heroine","Sonakshi Sinha","Double XL","2022","images/sonakshi.jpg","social");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Hindi","heroine","Kriti Sanon","Heropanti","2014","images/kriti.jpg","action"),
("Hindi","heroine","Kriti Sanon","Dilwale","2015","images/kriti.jpg","romantic"),
("Hindi","heroine","Kriti Sanon","Raabta","2017","images/kriti.jpg","romantic"),
("Hindi","heroine","Kriti Sanon","Bareilly Ki Barfi","2017","images/kriti.jpg","funny"),
("Hindi","heroine","Kriti Sanon","Luka Chuppi","2019","images/kriti.jpg","funny"),
("Hindi","heroine","Kriti Sanon","Housefull 4","2019","images/kriti.jpg","funny"),
("Hindi","heroine","Kriti Sanon","Panipat","2019","images/kriti.jpg","serious"),
("Hindi","heroine","Kriti Sanon","Mimi","2021","images/kriti.jpg","emotional"),
("Hindi","heroine","Kriti Sanon","Bhediya","2022","images/kriti.jpg","funny"),
("Hindi","heroine","Kriti Sanon","Shehzada","2023","images/kriti.jpg","funny"),
("Hindi","heroine","Kriti Sanon","Adipurush","2023","images/kriti.jpg","epic"),
("Hindi","heroine","Kriti Sanon","Teri Baaton Mein Aisa Uljha Jiya","2024","images/kriti.jpg","romantic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Dr. Rajkumar","Bedara Kannappa",1954,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Manushya",1972,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Kasturi Nivasa",1971,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Babruvahana",1977,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Gandhada Gudi",1973,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Jeevana Chaitra",1992,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bhagyada Lakshmi Baramma",1983,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Mayura",1975,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Sampathige Savaal",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Haalu Jenu",1982,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Bangaaradha Hoovu",1967,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Trimurthi",1975,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Eradu Kanasu",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Operation Diamond Racket",1978,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bhakta Prahlada",1983,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Daari Tappida Maga",1975,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Hrudaya Sangama",1972,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Sri Krishnadevaraya",1970,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Giri Kanye",1977,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Akasmika",1993,"images/rajkumar.jpg","Scary"),

("Kannada","hero","Dr. Rajkumar","Shankar Guru",1978,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Devatha Manushya",1988,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Ondu Muttina Kathe",1987,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Hrudaya Haadithu",1991,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Bhagyavantharu",1977,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Ravi Chandra",1980,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Premada Kanike",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Naa Ninna Mareyalare",1976,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Sanaadi Appanna",1977,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Shravana Banthu",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Haavina Hede",1981,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Jeevana Jyothi",1976,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Jinke",1980,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Chalisuva Modagalu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bidugade",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Hosa Belaku",1982,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Gudi",1974,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Samayada Gombe",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Kaviratna Kalidasa",1983,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Gajendra",1982,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Dhoomakethu",1985,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Dr. Rajkumar","Bhakta Kumbara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sri Srinivasa Kalyana",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Mooruvare Vajragalu",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Giri Baale",1969,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Swayamvara",1973,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Bhale Raja",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Keralida Simha",1981,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bhakta Dhruva",1980,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Mantralaya Mahatme",1966,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Raja Nanna Raja",1976,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Sipayi Ramu",1972,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Mayor Muthanna",1969,"images/rajkumar.jpg","Funny"),
("Kannada","hero","Dr. Rajkumar","Bangarada Bombe",1984,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bhootayyana Maga Ayyu",1974,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Bidugade",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Sri Rama Pattabhishekam",1978,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Rajadurgada Rahasya",1967,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Sandhya Raga",1966,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Sakshatkara",1971,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Premada Kanike",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Hoovu",1967,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Naa Ninna Mareyalare",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Eradu Nakshatragalu",1983,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Ravi Chandra",1980,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Shabdavedi",2000,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Apoorva Sangama",1976,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Maduve Maduve Maduve",1969,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Kula Gowrava",1971,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Babruvahana",1977,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Manushya",1972,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Haalu Jenu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Chalisuva Modagalu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Shravana Banthu",1984,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Samayada Gombe",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Hosa Belaku",1982,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bhagyavantharu",1977,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Jeevana Chaitra",1992,"images/rajkumar.jpg","Emotional");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Dr. Rajkumar","Bhaktha Prahlada",1967,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sri Krishna Rukmini Satyabhama",1971,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Kasturi Nivasa",1971,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Daari Thappida Maga",1975,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Mooruvare Vajragalu",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Jaga Mechida Maga",1972,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Badavara Bandhu",1976,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Hoovu",1967,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Devara Gedda Manava",1967,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Sandhya Raaga",1966,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Premada Kanike",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sri Krishnadevaraya",1970,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Gandhada Gudi",1973,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Muthina Haara",1990,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Hosa Belaku",1982,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Babruvahana",1977,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Keralida Kesari",1991,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Parashuram",1989,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Shabdavedi",2000,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Operation Diamond Racket",1978,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Manushya",1972,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Apoorva Sangama",1976,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Sri Rama Pattabhishekam",1978,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bangarada Gudi",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Mayura",1975,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bhagyavantharu",1977,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Shravana Banthu",1984,"images/rajkumar.jpg","Emotional"),

("Kannada","hero","Dr. Rajkumar","Chalisuva Modagalu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Haalu Jenu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Jeevana Chaitra",1992,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Samayada Gombe",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Ravi Chandra",1980,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sakshatkara",1971,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Naa Ninna Mareyalare",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Eradu Nakshatragalu",1983,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Kasturi Nivasa",1971,"images/rajkumar.jpg","Emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Dr. Rajkumar","Bedara Kannappa",1954,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sampathige Savaal",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Hoovu",1967,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Veerakesari",1963,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Hoovu",1967,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Bhakta Kumbara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Mahishasura Mardini",1959,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Sri Srinivasa Kalyana",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sati Sakkubai",1956,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Chandavalliya Thota",1964,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Ranadheera Kanteerava",1960,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bhaagyada Baagilu",1962,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Mana Mecchida Madadi",1963,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Kalasha",1974,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Shankar Guru",1978,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Bhale Jodi",1970,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Swayamvara",1973,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Premada Kanike",1976,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Mayura",1975,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Bangarada Manushya",1972,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Babruvahana",1977,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Daari Thappida Maga",1975,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sri Krishnadevaraya",1970,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Gudi",1974,"images/rajkumar.jpg","Energetic"),

("Kannada","hero","Dr. Rajkumar","Bhakta Cheta",1961,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Sri Rama Pattabhishekam",1978,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Mooruvare Vajragalu",1973,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Bangarada Panjara",1974,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Haalu Jenu",1982,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Chalisuva Modagalu",1982,"images/rajkumar.jpg","Romantic"),
("Kannada","hero","Dr. Rajkumar","Jeevana Chaitra",1992,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Shravana Banthu",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Samayada Gombe",1984,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Ravi Chandra",1980,"images/rajkumar.jpg","Romantic"),

("Kannada","hero","Dr. Rajkumar","Shabdavedi",2000,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Parashuram",1989,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Keralida Kesari",1991,"images/rajkumar.jpg","Energetic"),
("Kannada","hero","Dr. Rajkumar","Muthina Haara",1990,"images/rajkumar.jpg","Emotional"),
("Kannada","hero","Dr. Rajkumar","Hosa Belaku",1982,"images/rajkumar.jpg","Emotional");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Puneeth Rajkumar","Appu",2002,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Abhi",2003,"images/puneeth.jpg","Romantic"),
("Kannada","hero","Puneeth Rajkumar","Veera Kannadiga",2004,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Maurya",2004,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Aakash",2005,"images/puneeth.jpg","Romantic"),

("Kannada","hero","Puneeth Rajkumar","Arasu",2007,"images/puneeth.jpg","Emotional"),
("Kannada","hero","Puneeth Rajkumar","Milana",2007,"images/puneeth.jpg","Romantic"),
("Kannada","hero","Puneeth Rajkumar","Vamshi",2008,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Raaj – The Showman",2009,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Jackie",2010,"images/puneeth.jpg","Energetic"),

("Kannada","hero","Puneeth Rajkumar","Hudugaru",2011,"images/puneeth.jpg","Emotional"),
("Kannada","hero","Puneeth Rajkumar","Paramathma",2011,"images/puneeth.jpg","Romantic"),
("Kannada","hero","Puneeth Rajkumar","Anna Bond",2012,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Yaare Koogadali",2012,"images/puneeth.jpg","Emotional"),
("Kannada","hero","Puneeth Rajkumar","Ninnindale",2014,"images/puneeth.jpg","Romantic"),

("Kannada","hero","Puneeth Rajkumar","Power",2014,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Mythri",2015,"images/puneeth.jpg","Emotional"),
("Kannada","hero","Puneeth Rajkumar","Rana Vikrama",2015,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Doddmane Hudga",2016,"images/puneeth.jpg","Emotional"),
("Kannada","hero","Puneeth Rajkumar","Raajakumara",2017,"images/puneeth.jpg","Emotional"),

("Kannada","hero","Puneeth Rajkumar","Anjani Putra",2017,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Chakravyuha",2016,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Natasaarvabhowma",2019,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","Yuvarathnaa",2021,"images/puneeth.jpg","Energetic"),
("Kannada","hero","Puneeth Rajkumar","James",2022,"images/puneeth.jpg","Energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Kannada","hero","Yash","Jambada Hudugi",2007,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","Moggina Manasu",2008,"images/yash.jpg","Emotional"),
("Kannada","hero","Yash","Rocky",2008,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","Kallara Santhe",2009,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","Gokula",2009,"images/yash.jpg","Funny"),

("Kannada","hero","Yash","Modalasala",2010,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","Rajadhani",2011,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","Kirataka",2011,"images/yash.jpg","Funny"),
("Kannada","hero","Yash","Lucky",2012,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","Drama",2012,"images/yash.jpg","Funny"),

("Kannada","hero","Yash","Googly",2013,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","Raja Huli",2013,"images/yash.jpg","Emotional"),
("Kannada","hero","Yash","Gajakesari",2014,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","Mr. and Mrs. Ramachari",2014,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","Masterpiece",2015,"images/yash.jpg","Energetic"),

("Kannada","hero","Yash","Santhu Straight Forward",2016,"images/yash.jpg","Romantic"),
("Kannada","hero","Yash","KGF: Chapter 1",2018,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","KGF: Chapter 2",2022,"images/yash.jpg","Energetic"),
("Kannada","hero","Yash","Toxic",2025,"images/yash.jpg","Scary");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- EARLY CAREER
("Kannada","hero","Darshan","Majestic",2002,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Ayya",2005,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Dattha",2005,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Jothe Jotheyali",2006,"images/darshan.jpg","Romantic"),
("Kannada","hero","Darshan","Kalasa",2006,"images/darshan.jpg","Energetic"),

-- MASS BUILD-UP
("Kannada","hero","Darshan","Gaja",2008,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Indra",2008,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Navagraha",2008,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Yajamana",2010,"images/darshan.jpg","Emotional"),
("Kannada","hero","Darshan","Boss",2011,"images/darshan.jpg","Energetic"),

-- GOLDEN PHASE
("Kannada","hero","Darshan","Prince",2011,"images/darshan.jpg","Romantic"),
("Kannada","hero","Darshan","Bulbul",2013,"images/darshan.jpg","Romantic"),
("Kannada","hero","Darshan","Brindavana",2013,"images/darshan.jpg","Romantic"),
("Kannada","hero","Darshan","Ambareesha",2014,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Mr. Airavata",2015,"images/darshan.jpg","Energetic"),

-- FAMILY + EMOTIONAL
("Kannada","hero","Darshan","Viraat",2016,"images/darshan.jpg","Romantic"),
("Kannada","hero","Darshan","Jaggu Dada",2016,"images/darshan.jpg","Emotional"),
("Kannada","hero","Darshan","Chakravarthy",2017,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Tarak",2017,"images/darshan.jpg","Emotional"),
("Kannada","hero","Darshan","Yajamana (2019)",2019,"images/darshan.jpg","Emotional"),

-- RECENT / STRONG ROLES
("Kannada","hero","Darshan","Kurukshetra",2019,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Roberrt",2021,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Katera",2023,"images/darshan.jpg","Emotional"),

-- VINTAGE MASS + ACTION
("Kannada","hero","Darshan","Saarathi",2011,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Krantiveera Sangolli Rayanna",2012,"images/darshan.jpg","Emotional"),
("Kannada","hero","Darshan","Shourya",2010,"images/darshan.jpg","Energetic"),
("Kannada","hero","Darshan","Anatharu",2007,"images/darshan.jpg","Emotional"),

-- DARK / INTENSE
("Kannada","hero","Darshan","Navagraha",2008,"images/darshan.jpg","Scary"),
("Kannada","hero","Darshan","Roberrt (Dark Shade)",2021,"images/darshan.jpg","Scary");



INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- HERO ROLES
("Kannada","hero","Sudeep","Huchcha",2001,"images/sudeep.jpg","Emotional"),
("Kannada","hero","Sudeep","Nandhi",2002,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Swathi Muthu",2003,"images/sudeep.jpg","Emotional"),
("Kannada","hero","Sudeep","Ranga SSLC",2004,"images/sudeep.jpg","Funny"),
("Kannada","hero","Sudeep","My Autograph",2006,"images/sudeep.jpg","Emotional"),
("Kannada","hero","Sudeep","No 73 Shanthi Nivasa",2007,"images/sudeep.jpg","Funny"),
("Kannada","hero","Sudeep","Veera Madakari",2009,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Just Maath Maathalli",2010,"images/sudeep.jpg","Romantic"),
("Kannada","hero","Sudeep","Kempe Gowda",2011,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Vishnuvardhana",2011,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Bachchan",2013,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Ranna",2015,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Kotigobba 2",2016,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Hebbuli",2017,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Pailwaan",2019,"images/sudeep.jpg","Energetic"),
("Kannada","hero","Sudeep","Vikrant Rona",2022,"images/sudeep.jpg","Scary"),

-- VILLAIN / ANTI-HERO (PAN-INDIA)
("Telugu","villain","Sudeep","Eega",2012,"images/sudeep.jpg","Scary"),
("Hindi","villain","Sudeep","Rakt Charitra",2010,"images/sudeep.jpg","Scary"),
("Hindi","villain","Sudeep","Dabangg 3",2019,"images/sudeep.jpg","Scary"),
("Tamil","villain","Sudeep","Puli",2015,"images/sudeep.jpg","Scary");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- EARLY CAREER
("Kannada","hero","Shivarajkumar","Anand",1986,"images/shivanna.jpg","Romantic"),
("Kannada","hero","Shivarajkumar","Ratha Sapthami",1986,"images/shivanna.jpg","Romantic"),
("Kannada","hero","Shivarajkumar","Manamecchida Hudugi",1987,"images/shivanna.jpg","Romantic"),
("Kannada","hero","Shivarajkumar","Samyuktha",1988,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Inspector Vikram",1989,"images/shivanna.jpg","Energetic"),

-- 90s GOLDEN PHASE
("Kannada","hero","Shivarajkumar","Jeevana Chaitra",1992,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Bangarada Kalasha",1995,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Om",1995,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Aasegobba Meesegobba",1990,"images/shivanna.jpg","Funny"),
("Kannada","hero","Shivarajkumar","Janumada Jodi",1996,"images/shivanna.jpg","Romantic"),
("Kannada","hero","Shivarajkumar","Nammoora Mandara Hoove",1997,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Kurubana Rani",1998,"images/shivanna.jpg","Romantic"),

-- 2000–2010 ERA
("Kannada","hero","Shivarajkumar","AK 47",2004,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Jogi",2005,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Thavarina Siri",2006,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Arasu",2007,"images/shivanna.jpg","Emotional"),
("Kannada","hero","Shivarajkumar","Lakshmi",2010,"images/shivanna.jpg","Emotional"),

-- MASS & ACTION TRANSITION
("Kannada","hero","Shivarajkumar","Kaddipudi",2013,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Bhajarangi",2013,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Vajrakaya",2015,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Killing Veerappan",2016,"images/shivanna.jpg","Scary"),

-- NEW-AGE SHIVANNA
("Kannada","hero","Shivarajkumar","Mufti",2017,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Tagaru",2018,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","The Villain",2018,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Ayogya",2018,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Rustam",2019,"images/shivanna.jpg","Energetic"),

-- LATEST MOVIES
("Kannada","hero","Shivarajkumar","Bhairathi Ranagal",2023,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Vedha",2022,"images/shivanna.jpg","Energetic"),
("Kannada","hero","Shivarajkumar","Ghost",2023,"images/shivanna.jpg","Scary"),
("Kannada","hero","Shivarajkumar","Jailer (Cameo)",2023,"images/shivanna.jpg","Energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- EARLY & EXPERIMENTAL
("Kannada","hero","Upendra","A",1998,"images/upendra.jpg","Scary"),
("Kannada","hero","Upendra","Upendra",1999,"images/upendra.jpg","Scary"),
("Kannada","hero","Upendra","H2O",2002,"images/upendra.jpg","Scary"),
("Kannada","hero","Upendra","Hollywood",2002,"images/upendra.jpg","Scary"),
("Kannada","hero","Upendra","Swastik",2004,"images/upendra.jpg","Scary"),

-- MASS + COMMERCIAL
("Kannada","hero","Upendra","Omkaram",2004,"images/upendra.jpg","Energetic"),
("Kannada","hero","Upendra","Raktha Kanneeru",2003,"images/upendra.jpg","Emotional"),
("Kannada","hero","Upendra","Aishwarya",2006,"images/upendra.jpg","Romantic"),
("Kannada","hero","Upendra","Mast Maja Maadi",2008,"images/upendra.jpg","Funny"),
("Kannada","hero","Upendra","Buddhivantha",2008,"images/upendra.jpg","Energetic"),

-- DIRECTOR + THINKING CINEMA
("Kannada","hero","Upendra","Super",2010,"images/upendra.jpg","Energetic"),
("Kannada","hero","Upendra","Katari Veera Surasundarangi",2012,"images/upendra.jpg","Funny"),
("Kannada","hero","Upendra","Kalpana 2",2016,"images/upendra.jpg","Scary"),

-- PHILOSOPHICAL / LATE CAREER
("Kannada","hero","Upendra","Uppi 2",2015,"images/upendra.jpg","Emotional"),
("Kannada","hero","Upendra","Kabzaa",2023,"images/upendra.jpg","Energetic"),

-- CAMEO / MULTI-STAR
("Kannada","hero","Upendra","Topiwala",2014,"images/upendra.jpg","Scary"),
("Kannada","hero","Upendra","Budhivantha 2",2022,"images/upendra.jpg","Energetic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES 
("Kannada","hero","Ramesh Aravind","Sundara Swapnagalu",1986,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Mouna Geethe",1986,"images/ramesh.jpg","Drama"),
("Kannada","hero","Ramesh Aravind","Sangrama",1987,"images/ramesh.jpg","Action"),
("Kannada","hero","Ramesh Aravind","Ganda Mane Makkalu",1988,"images/ramesh.jpg","Family"),
("Kannada","hero","Ramesh Aravind","Panchama Veda",1990,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Shanti Kranti",1991,"images/ramesh.jpg","Action"),
("Kannada","hero","Ramesh Aravind","CBI Shiva",1991,"images/ramesh.jpg","Thriller"),
("Kannada","hero","Ramesh Aravind","Belli Modagalu",1992,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Anuraga Sangama",1995,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Karpoorada Gombe",1996,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Nammoora Mandara Hoove",1996,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","America America",1997,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Amruthavarshini",1997,"images/ramesh.jpg","Serious"),
("Kannada","hero","Ramesh Aravind","O Mallige",1997,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Ulta Palta",1997,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Mungarina Minchu",1997,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Thutta Mutta",1998,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Hoomale",1998,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Sambhrama",1999,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Chandramukhi Pranasakhi",1999,"images/ramesh.jpg","Romantic"),
("Kannada","hero","Ramesh Aravind","Hrudaya Hrudaya",1999,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Kurigalu Saar Kurigalu",2001,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Kothigalu Saar Kothigalu",2001,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Apthamitra",2004,"images/ramesh.jpg","Thriller"),
("Kannada","hero","Ramesh Aravind","Rama Shama Bhama",2005,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Tenali Rama",2006,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Sathyavan Savithri",2007,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Accident",2008,"images/ramesh.jpg","Suspense"),
("Kannada","hero","Ramesh Aravind","Venkata in Sankata",2009,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Naanu Nanna Kanasu",2010,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Kalla Malla Sulla",2011,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Nammanna Don",2012,"images/ramesh.jpg","Funny"),
("Kannada","hero","Ramesh Aravind","Pushpaka Vimana",2017,"images/ramesh.jpg","Emotional"),
("Kannada","hero","Ramesh Aravind","Shivaji Surathkal",2020,"images/ramesh.jpg","Mystery"),
("Kannada","hero","Ramesh Aravind","100",2021,"images/ramesh.jpg","Thriller"),
("Kannada","hero","Ramesh Aravind","Shivaji Surathkal 2",2023,"images/ramesh.jpg","Mystery"),
("Kannada","hero","Ramesh Aravind","Bhairadevi",2024,"images/ramesh.jpg","Horror");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- ROMANTIC BLOCKBUSTERS
("Kannada","hero","Ganesh","Mungaru Male",2006,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Cheluvina Chittara",2007,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Sangama",2008,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Maleyali Jotheyali",2009,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Romeo",2012,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Geetha",2019,"images/ganesh.jpg","Romantic"),

-- EMOTIONAL / FAMILY
("Kannada","hero","Ganesh","Hudugaru",2011,"images/ganesh.jpg","Emotional"),
("Kannada","hero","Ganesh","Mugulu Nage",2017,"images/ganesh.jpg","Emotional"),
("Kannada","hero","Ganesh","Chamak",2017,"images/ganesh.jpg","Emotional"),
("Kannada","hero","Ganesh","Banana Sundae",2021,"images/ganesh.jpg","Emotional"),

-- FUNNY / LIGHT-HEARTED
("Kannada","hero","Ganesh","Krishna",2007,"images/ganesh.jpg","Funny"),
("Kannada","hero","Ganesh","Bombaat",2008,"images/ganesh.jpg","Funny"),
("Kannada","hero","Ganesh","Sakkath",2021,"images/ganesh.jpg","Funny"),
("Kannada","hero","Ganesh","Gaalipata 2",2022,"images/ganesh.jpg","Funny"),

-- ENERGETIC / COMMERCIAL
("Kannada","hero","Ganesh","Shankar Guru",2012,"images/ganesh.jpg","Energetic"),
("Kannada","hero","Ganesh","Auto Raja",2013,"images/ganesh.jpg","Energetic"),
("Kannada","hero","Ganesh","Buguri",2015,"images/ganesh.jpg","Energetic"),
("Kannada","hero","Ganesh","Tribble Riding",2023,"images/ganesh.jpg","Energetic"),

-- EXPERIMENTAL / DIFFERENT
("Kannada","hero","Ganesh","Kushi Kushiyagi",2011,"images/ganesh.jpg","Romantic"),
("Kannada","hero","Ganesh","Dil Rangeela",2014,"images/ganesh.jpg","Romantic");



INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES 
("Kannada","hero","Rakshit Shetty","Nam Areal Ond Dina",2010,"images/rakshit.jpg","Drama"),
("Kannada","hero","Rakshit Shetty","Tuglak",2012,"images/rakshit.jpg","Drama"),
("Kannada","hero","Rakshit Shetty","Simple Agi Ondh Love Story",2013,"images/rakshit.jpg","Romantic"),
("Kannada","hero","Rakshit Shetty","Ulidavaru Kandanthe",2014,"images/rakshit.jpg","Mystery"),
("Kannada","hero","Rakshit Shetty","Vaastu Prakaara",2015,"images/rakshit.jpg","Funny"),
("Kannada","hero","Rakshit Shetty","Godhi Banna Sadharana Mykattu",2016,"images/rakshit.jpg","Emotional"),
("Kannada","hero","Rakshit Shetty","Kirik Party",2016,"images/rakshit.jpg","Funny"),
("Kannada","hero","Rakshit Shetty","Avane Srimannarayana",2019,"images/rakshit.jpg","Adventure"),
("Kannada","hero","Rakshit Shetty","777 Charlie",2022,"images/rakshit.jpg","Emotional"),
("Kannada","hero","Rakshit Shetty","Sapta Sagaradaache Ello - Side A",2023,"images/rakshit.jpg","Romantic"),
("Kannada","hero","Rakshit Shetty","Sapta Sagaradaache Ello - Side B",2023,"images/rakshit.jpg","Emotional"),
("Kannada","hero","Rakshit Shetty","Richard Anthony",2025,"images/rakshit.jpg","Action");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES 
("Kannada","hero","Dhruva Sarja","Addhuri",2012,"images/dhruva.jpg","Romantic"),
("Kannada","hero","Dhruva Sarja","Bahaddur",2014,"images/dhruva.jpg","Action"),
("Kannada","hero","Dhruva Sarja","Bharajari",2017,"images/dhruva.jpg","Action"),
("Kannada","hero","Dhruva Sarja","Pogaru",2021,"images/dhruva.jpg","Action"),
("Kannada","hero","Dhruva Sarja","Martin",2024,"images/dhruva.jpg","Action"),
("Kannada","hero","Dhruva Sarja","KD - The Devil",2025,"images/dhruva.jpg","Action");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES 
("Kannada","hero","Abhishek Ambareesh","Amar",2019,"images/abhishek.jpg","Romantic"),
("Kannada","hero","Abhishek Ambareesh","Bad Manners",2023,"images/abhishek.jpg","Action"),
("Kannada","hero","Abhishek Ambareesh","Kaali",2025,"images/abhishek.jpg","Serious");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- EMOTIONAL / CLASSICS
("Kannada","hero","Anant Nag","Malgudi Days",1986,"images/anantnag.jpg","Emotional"),
("Kannada","hero","Anant Nag","Minchina Ota",1981,"images/anantnag.jpg","Emotional"),
("Kannada","hero","Anant Nag","Mysore Mallige",1991,"images/anantnag.jpg","Emotional"),
("Kannada","hero","Anant Nag","America America",1995,"images/anantnag.jpg","Emotional"),
("Kannada","hero","Anant Nag","Godhi Banna Sadharana Mykattu",2016,"images/anantnag.jpg","Emotional"),

-- FUNNY / SLICE OF LIFE
("Kannada","hero","Anant Nag","Ganeshana Maduve",1990,"images/anantnag.jpg","Funny"),
("Kannada","hero","Anant Nag","Gowri Ganesha",1991,"images/anantnag.jpg","Funny"),
("Kannada","hero","Anant Nag","Brahma",1991,"images/anantnag.jpg","Funny"),
("Kannada","hero","Anant Nag","Uyyale",1969,"images/anantnag.jpg","Funny"),

-- ROMANTIC
("Kannada","hero","Anant Nag","Nishkarsha",1993,"images/anantnag.jpg","Romantic"),
("Kannada","hero","Anant Nag","Bettada Hoovu",1985,"images/anantnag.jpg","Romantic"),

-- ENERGETIC / STRONG ROLES
("Kannada","hero","Anant Nag","Accident",1984,"images/anantnag.jpg","Energetic"),
("Kannada","hero","Anant Nag","Nishkarsha",1993,"images/anantnag.jpg","Energetic"),

-- SCARY / THRILLER
("Kannada","hero","Anant Nag","Aa Dinagalu",2007,"images/anantnag.jpg","Scary"),
("Kannada","hero","Anant Nag","Kavaludaari",2019,"images/anantnag.jpg","Scary");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- ROMANTIC KING
("Kannada","hero","Ravichandran","Premaloka",1987,"images/ravichandran.jpg","Romantic"),
("Kannada","hero","Ravichandran","Yuga Purusha",1989,"images/ravichandran.jpg","Romantic"),
("Kannada","hero","Ravichandran","Ranadheera",1988,"images/ravichandran.jpg","Romantic"),
("Kannada","hero","Ravichandran","Hallabol",1997,"images/ravichandran.jpg","Romantic"),
("Kannada","hero","Ravichandran","Drishya",2014,"images/ravichandran.jpg","Romantic"),

-- FUNNY / FAMILY
("Kannada","hero","Ravichandran","Shanti Kranti",1991,"images/ravichandran.jpg","Funny"),
("Kannada","hero","Ravichandran","Yuga Purusha",1989,"images/ravichandran.jpg","Funny"),
("Kannada","hero","Ravichandran","Kaliyuga Bheema",1990,"images/ravichandran.jpg","Funny"),

-- EMOTIONAL / STRONG CONTENT
("Kannada","hero","Ravichandran","Ekangi",2002,"images/ravichandran.jpg","Emotional"),
("Kannada","hero","Ravichandran","Drishya 2",2021,"images/ravichandran.jpg","Emotional"),
("Kannada","hero","Ravichandran","Kindari Jogi",1989,"images/ravichandran.jpg","Emotional"),

-- ENERGETIC / MASS
("Kannada","hero","Ravichandran","Prema Geema Jane Do",1991,"images/ravichandran.jpg","Energetic"),
("Kannada","hero","Ravichandran","Kalla Malla Sulla",2011,"images/ravichandran.jpg","Energetic"),

-- SCARY / THRILLER
("Kannada","hero","Ravichandran","Drishya",2014,"images/ravichandran.jpg","Scary"),
("Kannada","hero","Ravichandran","Drishya 2",2021,"images/ravichandran.jpg","Scary");



INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- Early Career
("Kannada","heroine","Ramya","Abhi","2003","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Excused Me","2003","images/ramya.jpg","romantic"),
("Tamil","heroine","Ramya","Kuththu","2004","images/ramya.jpg","action"),
("Kannada","heroine","Ramya","Ranga S.S.L.C","2004","images/ramya.jpg","drama"),
("Kannada","heroine","Ramya","Kanthi","2004","images/ramya.jpg","drama"),
("Kannada","heroine","Ramya","Aadi","2005","images/ramya.jpg","action"),
("Kannada","heroine","Ramya","Amrithadhare","2005","images/ramya.jpg","drama"),
("Kannada","heroine","Ramya","Gowramma","2005","images/ramya.jpg","romantic"),

-- Peak Success
("Kannada","heroine","Ramya","Aishwarya","2006","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Julie","2006","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Arasu","2007","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Meera Madhava Raghava","2007","images/ramya.jpg","musical"),
("Kannada","heroine","Ramya","Mussanjemaatu","2008","images/ramya.jpg","romantic"),
("Tamil","heroine","Ramya","Vaaranam Aayiram","2008","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Just Maath Maathalli","2010","images/ramya.jpg","romantic"),

-- Award Winning Period
("Kannada","heroine","Ramya","Sanju Weds Geetha","2011","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Johny Mera Naam Preethi Mera Kaam","2011","images/ramya.jpg","comedy"),
("Kannada","heroine","Ramya","Sidlingu","2012","images/ramya.jpg","drama"),
("Kannada","heroine","Ramya","Lucky","2012","images/ramya.jpg","romantic"),
("Kannada","heroine","Ramya","Katari Veera Surasundarangi","2012","images/ramya.jpg","fantasy"),

-- Later Works & Comeback
("Kannada","heroine","Ramya","Aryan","2014","images/ramya.jpg","sports"),
("Kannada","heroine","Ramya","Nagarahavu","2016","images/ramya.jpg","fantasy"),
("Kannada","heroine","Ramya","Hostel Hudugaru Bekagiddare","2023","images/ramya.jpg","comedy");



INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- Early Career & Awards
("Kannada","heroine","Radhika Pandit","Moggina Manasu","2008","images/radhika.jpg","emotional"),
("Kannada","heroine","Radhika Pandit","Love Guru","2009","images/radhika.jpg","romantic"),
("Kannada","heroine","Radhika Pandit","Olave Jeevana Lekkachaara","2009","images/radhika.jpg","drama"),
("Kannada","heroine","Radhika Pandit","Krishnan Love Story","2010","images/radhika.jpg","romantic"),
("Kannada","heroine","Radhika Pandit","Gaana Bajaana","2010","images/radhika.jpg","comedy"),

-- Established Era
("Kannada","heroine","Radhika Pandit","Hudugaru","2011","images/radhika.jpg","friendship"),
("Kannada","heroine","Radhika Pandit","Addhuri","2012","images/radhika.jpg","romantic"),
("Kannada","heroine","Radhika Pandit","Drama","2012","images/radhika.jpg","comedy"),
("Kannada","heroine","Radhika Pandit","Sagar","2012","images/radhika.jpg","action"),
("Kannada","heroine","Radhika Pandit","Kaddipudi","2013","images/radhika.jpg","crime"),
("Kannada","heroine","Radhika Pandit","Dilwala","2013","images/radhika.jpg","romantic"),

-- Blockbusters with Yash & Others
("Kannada","heroine","Radhika Pandit","Mr. and Mrs. Ramachari","2014","images/radhika.jpg","romantic"),
("Kannada","heroine","Radhika Pandit","Bahaddur","2014","images/radhika.jpg","romantic"),
("Kannada","heroine","Radhika Pandit","Endendigu","2015","images/radhika.jpg","emotional"),
("Kannada","heroine","Radhika Pandit","Zoom","2016","images/radhika.jpg","comedy"),
("Kannada","heroine","Radhika Pandit","Doddmane Hudga","2016","images/radhika.jpg","action"),
("Kannada","heroine","Radhika Pandit","Santhu Straight Forward","2016","images/radhika.jpg","action"),
("Kannada","heroine","Radhika Pandit","Aadi Lakshmi Puraana","2019","images/radhika.jpg","comedy");



INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- The Blockbuster Era
("Kannada","heroine","Pooja Gandhi","Mungaru Male","2006","images/pooja.jpg","romantic"),
("Kannada","heroine","Pooja Gandhi","Milana","2007","images/pooja.jpg","family"),
("Kannada","heroine","Pooja Gandhi","Krishna","2007","images/pooja.jpg","romantic"),
("Kannada","heroine","Pooja Gandhi","Manmatha","2007","images/pooja.jpg","comedy"),
("Kannada","heroine","Pooja Gandhi","Geleya","2007","images/pooja.jpg","action"),

-- Peak Career (2008-2010)
("Kannada","heroine","Pooja Gandhi","Taj Mahal","2008","images/pooja.jpg","romantic"),
("Kannada","heroine","Pooja Gandhi","Budhivanta","2008","images/pooja.jpg","thriller"),
("Kannada","heroine","Pooja Gandhi","Haage Summane","2008","images/pooja.jpg","romantic"),
("Kannada","heroine","Pooja Gandhi","Kodagana Koli Nungitha","2008","images/pooja.jpg","comedy"),
("Kannada","heroine","Pooja Gandhi","Anu","2009","images/pooja.jpg","action"),
("Kannada","heroine","Pooja Gandhi","Gokula","2009","images/pooja.jpg","family"),
("Kannada","heroine","Pooja Gandhi","Deepavali","2010","images/pooja.jpg","drama"),
("Kannada","heroine","Pooja Gandhi","Nee Illadhe","2011","images/pooja.jpg","emotional"),

-- Experimental & Lead Roles
("Kannada","heroine","Pooja Gandhi","Dandupalya","2012","images/pooja.jpg","crime"),
("Kannada","heroine","Pooja Gandhi","Budhivanta 2","2013","images/pooja.jpg","thriller"),
("Kannada","heroine","Pooja Gandhi","Abhinetri","2015","images/pooja.jpg","biographical"),
("Kannada","heroine","Pooja Gandhi","Dandupalya 2","2017","images/pooja.jpg","crime"),
("Kannada","heroine","Pooja Gandhi","Dandupalya 3","2018","images/pooja.jpg","crime"),
("Kannada","heroine","Pooja Gandhi","Samharam","2021","images/pooja.jpg","thriller");


INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- Early Career
("Kannada","heroine","Aindrita Ray","Meravanige","2008","images/aindrita.jpg","romantic"),
("Kannada","heroine","Aindrita Ray","Junglee","2009","images/aindrita.jpg","action"),
("Kannada","heroine","Aindrita Ray","Manasaare","2009","images/aindrita.jpg","romantic"),
("Kannada","heroine","Aindrita Ray","Vaayuputra","2009","images/aindrita.jpg","action"),

-- Rise to Fame
("Kannada","heroine","Aindrita Ray","Veera Parampare","2010","images/aindrita.jpg","drama"),
("Kannada","heroine","Aindrita Ray","Paramathma","2011","images/aindrita.jpg","romantic"),
("Kannada","heroine","Aindrita Ray","Dhool","2011","images/aindrita.jpg","action"),
("Kannada","heroine","Aindrita Ray","Parijatha","2012","images/aindrita.jpg","romantic"),

-- Commercial Success
("Kannada","heroine","Aindrita Ray","Bhajarangi","2013","images/aindrita.jpg","action"),
("Kannada","heroine","Aindrita Ray","Kaddipudi","2013","images/aindrita.jpg","crime"),
("Kannada","heroine","Aindrita Ray","Tony","2013","images/aindrita.jpg","thriller"),
("Kannada","heroine","Aindrita Ray","Bhajrangi 2","2021","images/aindrita.jpg","fantasy"),

-- Recent & Multilingual
("Bengali","heroine","Aindrita Ray","Bachchan","2014","images/aindrita.jpg","action"),
("Kannada","heroine","Aindrita Ray","Chowka","2017","images/aindrita.jpg","thriller"),
("Kannada","heroine","Aindrita Ray","Melobba Mayavi","2020","images/aindrita.jpg","thriller"),
("Hindi","heroine","Aindrita Ray","Bhavai","2021","images/aindrita.jpg","drama"),
("Kannada","heroine","Aindrita Ray","Garadi","2023","images/aindrita.jpg","sports");



INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- The Breakout
("Kannada","heroine","Samyuktha Hegde","Kirik Party","2016","images/samyuktha.jpg","college"),

-- Expansion to Other Languages
("Telugu","heroine","Samyuktha Hegde","Kirrak Party","2018","images/samyuktha.jpg","college"),
("Kannada","heroine","Samyuktha Hegde","College Kumar","2017","images/samyuktha.jpg","comedy"),
("Tamil","heroine","Samyuktha Hegde","Watchman","2019","images/samyuktha.jpg","thriller"),
("Tamil","heroine","Samyuktha Hegde","Comali","2019","images/samyuktha.jpg","comedy"),
("Tamil","heroine","Samyuktha Hegde","Puppy","2019","images/samyuktha.jpg","romance"),

-- Recent & Versatile Roles
("Kannada","heroine","Samyuktha Hegde","Thurthu Nirgamana","2022","images/samyuktha.jpg","fantasy"),
("Tamil","heroine","Samyuktha Hegde","Manmatha Leelai","2022","images/samyuktha.jpg","thriller"),
("Kannada","heroine","Samyuktha Hegde","Rana","2022","images/samyuktha.jpg","action"),
("Kannada","heroine","Samyuktha Hegde","Kreem","2023","images/samyuktha.jpg","thriller"),
("Multi","heroine","Samyuktha Hegde","Toby","2023","images/samyuktha.jpg","emotional");



INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
("Kannada","heroine","Ashika Ranganath","Crazy Boy","2016","images/ashika.jpg","college"),
("Kannada","heroine","Ashika Ranganath","Mugulu Nage","2017","images/ashika.jpg","romantic"),
("Kannada","heroine","Ashika Ranganath","Raambo 2","2018","images/ashika.jpg","romantic"),
("Kannada","heroine","Ashika Ranganath","Thayige Thakka Maga","2018","images/ashika.jpg","action"),
("Kannada","heroine","Ashika Ranganath","Madhagaja","2021","images/ashika.jpg","action"),
("Kannada","heroine","Ashika Ranganath","Avatara Purusha","2022","images/ashika.jpg","fantasy"),
("Kannada","heroine","Ashika Ranganath","Raymo","2022","images/ashika.jpg","musical"),
("Telugu","heroine","Ashika Ranganath","Amigos","2023","images/ashika.jpg","thriller"),
("Telugu","heroine","Ashika Ranganath","Naa Saami Ranga","2024","images/ashika.jpg","drama"),
("Kannada","heroine","Ashika Ranganath","O2","2024","images/ashika.jpg","medical thriller"),
("Kannada","heroine","Ashika Ranganath","Gatha Vaibhava","2025","images/ashika.jpg","fantasy");

INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
("Kannada","heroine","Meghana Raj","Punda","2010","images/meghana.jpg","action"),
("Malayalam","heroine","Meghana Raj","Beautiful","2011","images/meghana.jpg","drama"),
("Kannada","heroine","Meghana Raj","Raja Huli","2013","images/meghana.jpg","comedy"),
("Kannada","heroine","Meghana Raj","Bahuparak","2014","images/meghana.jpg","drama"),
("Kannada","heroine","Meghana Raj","Aatagara","2015","images/meghana.jpg","mystery"),
("Kannada","heroine","Meghana Raj","Allama","2017","images/meghana.jpg","historical"),
("Kannada","heroine","Meghana Raj","Iruvudellava Bittu","2018","images/meghana.jpg","emotional"),
("Kannada","heroine","Meghana Raj","Kurukshetra","2019","images/meghana.jpg","mythological"),
("Kannada","heroine","Meghana Raj","Selfie Mummy Googl Daddy","2022","images/meghana.jpg","comedy"),
("Kannada","heroine","Meghana Raj","Tatsama Tadbhava","2023","images/meghana.jpg","suspense");


INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
("Kannada","heroine","Haripriya","Kallara Santhe","2009","images/haripriya.jpg","political"),
("Kannada","heroine","Haripriya","Ugramm","2014","images/haripriya.jpg","action"),
("Kannada","heroine","Haripriya","Ranna","2015","images/haripriya.jpg","family"),
("Kannada","heroine","Haripriya","Ricky","2016","images/haripriya.jpg","romantic"),
("Kannada","heroine","Haripriya","Neer Dose","2016","images/haripriya.jpg","comedy"),
("Kannada","heroine","Haripriya","Bharjari","2017","images/haripriya.jpg","romantic"),
("Kannada","heroine","Haripriya","Tagaru","2018","images/haripriya.jpg","thriller"),
("Kannada","heroine","Haripriya","Bell Bottom","2019","images/haripriya.jpg","retro comedy"),
("Kannada","heroine","Haripriya","Daughter of Parvathamma","2019","images/haripriya.jpg","action"),
("Kannada","heroine","Haripriya","Bicchugatti","2020","images/haripriya.jpg","historical"),
("Kannada","heroine","Haripriya","Petromax","2022","images/haripriya.jpg","comedy"),
("Kannada","heroine","Haripriya","Yadha Yadha Hi","2023","images/haripriya.jpg","thriller"),
("Kannada","heroine","Haripriya","Amruthamathi","2025","images/haripriya.jpg","period drama");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Srinidhi Shetty","KGF Chapter 1","2018","images/srinidhi.jpg","action"),
("Kannada","heroine","Srinidhi Shetty","KGF Chapter 2","2022","images/srinidhi.jpg","action"),
("Tamil","heroine","Srinidhi Shetty","Cobra","2022","images/srinidhi.jpg","thriller"),
("Telugu","heroine","Srinidhi Shetty","HIT: The 3rd Case","2025","images/srinidhi.jpg","crime thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Ragini Dwivedi","Veera Madakari","2009","images/ragini.jpg","action"),
("Kannada","heroine","Ragini Dwivedi","Kempegowda","2011","images/ragini.jpg","mass"),
("Kannada","heroine","Ragini Dwivedi","Shiva","2012","images/ragini.jpg","action"),
("Kannada","heroine","Ragini Dwivedi","Ragini IPS","2014","images/ragini.jpg","action"),
("Kannada","heroine","Ragini Dwivedi","The Terrorist","2018","images/ragini.jpg","drama"),
("Kannada","heroine","Ragini Dwivedi","Sanju Weds Geetha 2","2025","images/ragini.jpg","romantic");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Nithya Menen","7 O' Clock","2006","images/nithya.jpg","romance"),
("Kannada","heroine","Nithya Menen","Josh","2009","images/nithya.jpg","youthful"),
("Kannada","heroine","Nithya Menen","Aidondla Aidu","2011","images/nithya.jpg","anthology"),
("Kannada","heroine","Nithya Menen","Myna","2013","images/nithya.jpg","emotional"),
("Kannada","heroine","Nithya Menen","Kotigobba 2","2016","images/nithya.jpg","action");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Shanvi Srivastava","Chandralekha","2014","images/shanvi.jpg","horror comedy"),
("Kannada","heroine","Shanvi Srivastava","Masterpiece","2015","images/shanvi.jpg","action"),
("Kannada","heroine","Shanvi Srivastava","Mufti","2017","images/shanvi.jpg","action crime"),
("Kannada","heroine","Shanvi Srivastava","Avane Srimannarayana","2019","images/shanvi.jpg","fantasy"),
("Kannada","heroine","Shanvi Srivastava","Baang","2023","images/shanvi.jpg","action thriller");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Amulya","Cheluvina Chittara","2007","images/amulya.jpg","romantic"),
("Kannada","heroine","Amulya","Naanu Nanna Kanasu","2010","images/amulya.jpg","emotional"),
("Kannada","heroine","Amulya","Shravani Subramanya","2014","images/amulya.jpg","family"),
("Kannada","heroine","Amulya","Gajakesari","2014","images/amulya.jpg","action"),
("Kannada","heroine","Amulya","Maduveya Mamatheya Kareyole","2016","images/amulya.jpg","comedy");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Rachita Ram","Bulbul","2013","images/rachita.jpg","romantic"),
("Kannada","heroine","Rachita Ram","Ranna","2015","images/rachita.jpg","family"),
("Kannada","heroine","Rachita Ram","Ayogya","2018","images/rachita.jpg","action"),
("Kannada","heroine","Rachita Ram","Natasaarvabhowma","2019","images/rachita.jpg","horror thriller"),
("Kannada","heroine","Rachita Ram","Kranti","2023","images/rachita.jpg","action"),
("Kannada","heroine","Rachita Ram","Sanju Weds Geetha 2","2025","images/rachita.jpg","romantic");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Mahesh Babu","Raja Kumarudu","1999","images/mahesh_babu.jpg","romantic"),
("Telugu","hero","Mahesh Babu","Yuvaraju","2000","images/mahesh_babu.jpg","drama"),
("Telugu","hero","Mahesh Babu","Vamsi","2000","images/mahesh_babu.jpg","action"),
("Telugu","hero","Mahesh Babu","Murari","2001","images/mahesh_babu.jpg","supernatural"),
("Telugu","hero","Mahesh Babu","Takkari Donga","2002","images/mahesh_babu.jpg","western action"),
("Telugu","hero","Mahesh Babu","Bobby","2002","images/mahesh_babu.jpg","romantic"),
("Telugu","hero","Mahesh Babu","Okkadu","2003","images/mahesh_babu.jpg","action"),
("Telugu","hero","Mahesh Babu","Nijam","2003","images/mahesh_babu.jpg","crime"),
("Telugu","hero","Mahesh Babu","Naani","2004","images/mahesh_babu.jpg","comedy"),
("Telugu","hero","Mahesh Babu","Arjun","2004","images/mahesh_babu.jpg","action drama"),
("Telugu","hero","Mahesh Babu","Athadu","2005","images/mahesh_babu.jpg","action thriller"),
("Telugu","hero","Mahesh Babu","Pokiri","2006","images/mahesh_babu.jpg","mass"),
("Telugu","hero","Mahesh Babu","Sainikudu","2006","images/mahesh_babu.jpg","social"),
("Telugu","hero","Mahesh Babu","Athidhi","2007","images/mahesh_babu.jpg","action thriller"),
("Telugu","hero","Mahesh Babu","Khaleja","2010","images/mahesh_babu.jpg","fantasy action"),
("Telugu","hero","Mahesh Babu","Dookudu","2011","images/mahesh_babu.jpg","action comedy"),
("Telugu","hero","Mahesh Babu","Businessman","2012","images/mahesh_babu.jpg","crime action"),
("Telugu","hero","Mahesh Babu","Seethamma Vakitlo Sirimalle Chettu","2013","images/mahesh_babu.jpg","family"),
("Telugu","hero","Mahesh Babu","1: Nenokkadine","2014","images/mahesh_babu.jpg","psychological thriller"),
("Telugu","hero","Mahesh Babu","Aagadu","2014","images/mahesh_babu.jpg","mass"),
("Telugu","hero","Mahesh Babu","Srimanthudu","2015","images/mahesh_babu.jpg","social drama"),
("Telugu","hero","Mahesh Babu","Brahmotsavam","2016","images/mahesh_babu.jpg","family drama"),
("Telugu","hero","Mahesh Babu","Spyder","2017","images/mahesh_babu.jpg","action thriller"),
("Telugu","hero","Mahesh Babu","Bharat Ane Nenu","2018","images/mahesh_babu.jpg","political"),
("Telugu","hero","Mahesh Babu","Maharshi","2019","images/mahesh_babu.jpg","social"),
("Telugu","hero","Mahesh Babu","Sarileru Neekevvaru","2020","images/mahesh_babu.jpg","action"),
("Telugu","hero","Mahesh Babu","Sarkaru Vaari Paata","2022","images/mahesh_babu.jpg","action"),
("Telugu","hero","Mahesh Babu","Guntur Kaaram","2024","images/mahesh_babu.jpg","mass"),
("Telugu","hero","Mahesh Babu","SSMB29","2025","images/mahesh_babu.jpg","adventure");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Prabhas","Eeswar","2002","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Raghavendra","2003","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Varsham","2004","images/prabhas.jpg","romantic action"),
("Telugu","hero","Prabhas","Adavi Ramudu","2004","images/prabhas.jpg","drama"),
("Telugu","hero","Prabhas","Chakram","2005","images/prabhas.jpg","emotional"),
("Telugu","hero","Prabhas","Chatrapathi","2005","images/prabhas.jpg","action drama"),
("Telugu","hero","Prabhas","Pournami","2006","images/prabhas.jpg","musical drama"),
("Telugu","hero","Prabhas","Yogi","2007","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Munna","2007","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Bujjigadu","2008","images/prabhas.jpg","action comedy"),
("Telugu","hero","Prabhas","Billa","2009","images/prabhas.jpg","stylish action"),
("Telugu","hero","Prabhas","Ek Niranjan","2009","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Darling","2010","images/prabhas.jpg","romantic"),
("Telugu","hero","Prabhas","Mr. Perfect","2011","images/prabhas.jpg","family drama"),
("Telugu","hero","Prabhas","Rebel","2012","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Mirchi","2013","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Baahubali: The Beginning","2015","images/prabhas.jpg","epic"),
("Telugu","hero","Prabhas","Baahubali 2: The Conclusion","2017","images/prabhas.jpg","epic"),
("Telugu","hero","Prabhas","Saaho","2019","images/prabhas.jpg","action thriller"),
("Telugu","hero","Prabhas","Radhe Shyam","2022","images/prabhas.jpg","period romance"),
("Hindi","hero","Prabhas","Adipurush","2023","images/prabhas.jpg","mythological"),
("Telugu","hero","Prabhas","Salaar: Ceasefire","2023","images/prabhas.jpg","action"),
("Telugu","hero","Prabhas","Kalki 2898 AD","2024","images/prabhas.jpg","sci-fi"),
("Telugu","hero","Prabhas","The Raja Saab","2025","images/prabhas.jpg","horror comedy"),
("Telugu","hero","Prabhas","Kannappa","2025","images/prabhas.jpg","mythological");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Allu Arjun","Gangotri","2003","images/allu_arjun.jpg","drama"),
("Telugu","hero","Allu Arjun","Arya","2004","images/allu_arjun.jpg","romantic action"),
("Telugu","hero","Allu Arjun","Bunny","2005","images/allu_arjun.jpg","action comedy"),
("Telugu","hero","Allu Arjun","Happy","2006","images/allu_arjun.jpg","romantic comedy"),
("Telugu","hero","Allu Arjun","Desamuduru","2007","images/allu_arjun.jpg","mass"),
("Telugu","hero","Allu Arjun","Parugu","2008","images/allu_arjun.jpg","drama"),
("Telugu","hero","Allu Arjun","Arya 2","2009","images/allu_arjun.jpg","romantic drama"),
("Telugu","hero","Allu Arjun","Varudu","2010","images/allu_arjun.jpg","action drama"),
("Telugu","hero","Allu Arjun","Vedam","2010","images/allu_arjun.jpg","anthology drama"),
("Telugu","hero","Allu Arjun","Badrinath","2011","images/allu_arjun.jpg","action fantasy"),
("Telugu","hero","Allu Arjun","Julayi","2012","images/allu_arjun.jpg","action comedy"),
("Telugu","hero","Allu Arjun","Iddarammayilatho","2013","images/allu_arjun.jpg","romantic thriller"),
("Telugu","hero","Allu Arjun","Race Gurram","2014","images/allu_arjun.jpg","mass comedy"),
("Telugu","hero","Allu Arjun","S/O Satyamurthy","2015","images/allu_arjun.jpg","family drama"),
("Telugu","hero","Allu Arjun","Rudhramadevi","2015","images/allu_arjun.jpg","historical"),
("Telugu","hero","Allu Arjun","Sarrainodu","2016","images/allu_arjun.jpg","mass"),
("Telugu","hero","Allu Arjun","DJ: Duvvada Jagannadham","2017","images/allu_arjun.jpg","action comedy"),
("Telugu","hero","Allu Arjun","Naa Peru Surya","2018","images/allu_arjun.jpg","patriotic action"),
("Telugu","hero","Allu Arjun","Ala Vaikunthapurramuloo","2020","images/allu_arjun.jpg","family"),
("Telugu","hero","Allu Arjun","Pushpa: The Rise","2021","images/allu_arjun.jpg","mass"),
("Telugu","hero","Allu Arjun","Pushpa 2: The Rule","2024","images/allu_arjun.jpg","mass action"),
("Telugu","hero","Allu Arjun","AA22","2025","images/allu_arjun.jpg","action"); 

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Nani","Ashta Chamma","2008","images/nani.jpg","comedy"),
("Telugu","hero","Nani","Ride","2009","images/nani.jpg","action"),
("Telugu","hero","Nani","Snehituda","2009","images/nani.jpg","romantic"),
("Telugu","hero","Nani","Bheemili Kabaddi Jattu","2010","images/nani.jpg","sports"),
("Telugu","hero","Nani","Ala Modalaindi","2011","images/nani.jpg","romantic"),
("Telugu","hero","Nani","Pilla Zamindar","2011","images/nani.jpg","comedy drama"),
("Telugu","hero","Nani","Eega","2012","images/nani.jpg","fantasy"),
("Telugu","hero","Nani","Yeto Vellipoyindhi Manasu","2012","images/nani.jpg","romantic"),
("Telugu","hero","Nani","Aaha Kalyanam","2014","images/nani.jpg","romantic"),
("Telugu","hero","Nani","Yevade Subramanyam","2015","images/nani.jpg","philosophical drama"),
("Telugu","hero","Nani","Bhale Bhale Magadivoy","2015","images/nani.jpg","comedy"),
("Telugu","hero","Nani","Gentleman","2016","images/nani.jpg","thriller"),
("Telugu","hero","Nani","Nenu Local","2017","images/nani.jpg","romantic action"),
("Telugu","hero","Nani","Ninnu Kori","2017","images/nani.jpg","emotional romance"),
("Telugu","hero","Nani","Jersey","2019","images/nani.jpg","sports drama"),
("Telugu","hero","Nani","Shyam Singha Roy","2021","images/nani.jpg","supernatural drama"),
("Telugu","hero","Nani","Dasara","2023","images/nani.jpg","raw drama"),
("Telugu","hero","Nani","Hi Nanna","2023","images/nani.jpg","emotional"),
("Telugu","hero","Nani","Saripodhaa Sanivaaram","2024","images/nani.jpg","vigilante action"),
("Telugu","hero","Nani","HIT: The Third Case","2025","images/nani.jpg","crime thriller");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Ram Charan","Chirutha","2007","images/ram_charan.jpg","action"),
("Telugu","hero","Ram Charan","Magadheera","2009","images/ram_charan.jpg","epic"),
("Telugu","hero","Ram Charan","Orange","2010","images/ram_charan.jpg","romantic"),
("Telugu","hero","Ram Charan","Racha","2012","images/ram_charan.jpg","mass"),
("Telugu","hero","Ram Charan","Naayak","2013","images/ram_charan.jpg","mass"),
("Telugu","hero","Ram Charan","Zanjeer / Thoofan","2013","images/ram_charan.jpg","action thriller"),
("Telugu","hero","Ram Charan","Yevadu","2014","images/ram_charan.jpg","action thriller"),
("Telugu","hero","Ram Charan","Govindudu Andarivadele","2014","images/ram_charan.jpg","family"),
("Telugu","hero","Ram Charan","Bruce Lee: The Fighter","2015","images/ram_charan.jpg","action"),
("Telugu","hero","Ram Charan","Dhruva","2016","images/ram_charan.jpg","thriller"),
("Telugu","hero","Ram Charan","Rangasthalam","2018","images/ram_charan.jpg","rural drama"),
("Telugu","hero","Ram Charan","Vinaya Vidheya Rama","2019","images/ram_charan.jpg","mass"),
("Telugu","hero","Ram Charan","RRR","2022","images/ram_charan.jpg","patriotic"),
("Telugu","hero","Ram Charan","Acharya","2022","images/ram_charan.jpg","action"),
("Telugu","hero","Ram Charan","Game Changer","2025","images/ram_charan.jpg","political thriller"),
("Telugu","hero","Ram Charan","Peddi (RC16)","2026","images/ram_charan.jpg","sports drama");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Pawan Kalyan","Akkada Ammayi Ikkada Abbayi","1996","images/pawan_kalyan.jpg","romantic"),
("Telugu","hero","Pawan Kalyan","Gokulamlo Seetha","1997","images/pawan_kalyan.jpg","drama"),
("Telugu","hero","Pawan Kalyan","Suswagatham","1998","images/pawan_kalyan.jpg","emotional romance"),
("Telugu","hero","Pawan Kalyan","Tholi Prema","1998","images/pawan_kalyan.jpg","romantic"),
("Telugu","hero","Pawan Kalyan","Thammudu","1999","images/pawan_kalyan.jpg","sports"),
("Telugu","hero","Pawan Kalyan","Badri","2000","images/pawan_kalyan.jpg","romantic drama"),
("Telugu","hero","Pawan Kalyan","Kushi","2001","images/pawan_kalyan.jpg","romantic comedy"),
("Telugu","hero","Pawan Kalyan","Johnny","2003","images/pawan_kalyan.jpg","action drama"),
("Telugu","hero","Pawan Kalyan","Gudumba Shankar","2004","images/pawan_kalyan.jpg","action comedy"),
("Telugu","hero","Pawan Kalyan","Balu: ABCDEFG","2005","images/pawan_kalyan.jpg","crime drama"),
("Telugu","hero","Pawan Kalyan","Bangaram","2006","images/pawan_kalyan.jpg","action crime"),
("Telugu","hero","Pawan Kalyan","Annavaram","2006","images/pawan_kalyan.jpg","family drama"),
("Telugu","hero","Pawan Kalyan","Jalsa","2008","images/pawan_kalyan.jpg","comedy"),
("Telugu","hero","Pawan Kalyan","Komaram Puli","2010","images/pawan_kalyan.jpg","action"),
("Telugu","hero","Pawan Kalyan","Teen Maar","2011","images/pawan_kalyan.jpg","romantic drama"),
("Telugu","hero","Pawan Kalyan","Panjaa","2011","images/pawan_kalyan.jpg","crime"),
("Telugu","hero","Pawan Kalyan","Gabbar Singh","2012","images/pawan_kalyan.jpg","mass"),
("Telugu","hero","Pawan Kalyan","Cameraman Gangatho Rambabu","2012","images/pawan_kalyan.jpg","political"),
("Telugu","hero","Pawan Kalyan","Attarintiki Daredi","2013","images/pawan_kalyan.jpg","family"),
("Telugu","hero","Pawan Kalyan","Gopala Gopala","2015","images/pawan_kalyan.jpg","social fantasy"),
("Telugu","hero","Pawan Kalyan","Sardaar Gabbar Singh","2016","images/pawan_kalyan.jpg","action comedy"),
("Telugu","hero","Pawan Kalyan","Katamarayudu","2017","images/pawan_kalyan.jpg","action drama"),
("Telugu","hero","Pawan Kalyan","Agnyaathavaasi","2018","images/pawan_kalyan.jpg","action drama"),
("Telugu","hero","Pawan Kalyan","Vakeel Saab","2021","images/pawan_kalyan.jpg","social thriller"),
("Telugu","hero","Pawan Kalyan","Bheemla Nayak","2022","images/pawan_kalyan.jpg","action thriller"),
("Telugu","hero","Pawan Kalyan","Bro","2023","images/pawan_kalyan.jpg","fantasy"),
("Telugu","hero","Pawan Kalyan","Hari Hara Veera Mallu","2025","images/pawan_kalyan.jpg","period action"),
("Telugu","hero","Pawan Kalyan","They Call Him OG","2025","images/pawan_kalyan.jpg","crime drama"),
("Telugu","hero","Pawan Kalyan","Ustaad Bhagat Singh","2026","images/pawan_kalyan.jpg","mass");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","hero","Vijay Deverakonda","Nuvvila","2011","images/vijay_devarakonda.jpg","romantic"),
("Telugu","hero","Vijay Deverakonda","Life Is Beautiful","2012","images/vijay_devarakonda.jpg","drama"),
("Telugu","hero","Vijay Deverakonda","Yevade Subramanyam","2015","images/vijay_devarakonda.jpg","philosophical"),
("Telugu","hero","Vijay Deverakonda","Pelli Choopulu","2016","images/vijay_devarakonda.jpg","romantic comedy"),
("Telugu","hero","Vijay Deverakonda","Dwaraka","2017","images/vijay_devarakonda.jpg","comedy"),
("Telugu","hero","Vijay Deverakonda","Arjun Reddy","2017","images/vijay_devarakonda.jpg","emotional"),
("Telugu","hero","Vijay Deverakonda","Ye Mantram Vesave","2018","images/vijay_devarakonda.jpg","thriller"),
("Telugu","hero","Vijay Deverakonda","Mahanati","2018","images/vijay_devarakonda.jpg","biographical"),
("Telugu","hero","Vijay Deverakonda","Geetha Govindam","2018","images/vijay_devarakonda.jpg","romantic comedy"),
("Telugu","hero","Vijay Deverakonda","NOTA","2018","images/vijay_devarakonda.jpg","political"),
("Telugu","hero","Vijay Deverakonda","Taxiwaala","2018","images/vijay_devarakonda.jpg","supernatural thriller"),
("Telugu","hero","Vijay Deverakonda","Dear Comrade","2019","images/vijay_devarakonda.jpg","emotional drama"),
("Telugu","hero","Vijay Deverakonda","World Famous Lover","2020","images/vijay_devarakonda.jpg","romantic drama"),
("Telugu","hero","Vijay Deverakonda","Liger","2022","images/vijay_devarakonda.jpg","sports action"),
("Telugu","hero","Vijay Deverakonda","Kushi","2023","images/vijay_devarakonda.jpg","romantic drama"),
("Telugu","hero","Vijay Deverakonda","The Family Star","2024","images/vijay_devarakonda.jpg","family drama"),
("Telugu","hero","Vijay Deverakonda","Kalki 2898 AD","2024","images/vijay_devarakonda.jpg","cameo"),
("Telugu","hero","Vijay Deverakonda","Kingdom","2025","images/vijay_devarakonda.jpg","action drama");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","heroine","Samantha","Ye Maaya Chesave","2010","images/samantha.jpg","romantic"),
("Telugu","heroine","Samantha","Brindavanam","2010","images/samantha.jpg","family"),
("Telugu","heroine","Samantha","Dookudu","2011","images/samantha.jpg","action"),
("Telugu","heroine","Samantha","Eega","2012","images/samantha.jpg","fantasy"),
("Tamil","heroine","Samantha","Neethaane En Ponvasantham","2012","images/samantha.jpg","romantic"),
("Telugu","heroine","Samantha","Yeto Vellipoyindhi Manasu","2012","images/samantha.jpg","romantic"),
("Telugu","heroine","Samantha","Attarintiki Daredi","2013","images/samantha.jpg","family"),
("Telugu","heroine","Samantha","Manam","2014","images/samantha.jpg","family"),
("Tamil","heroine","Samantha","Kaththi","2014","images/samantha.jpg","action"),
("Telugu","heroine","Samantha","S/O Satyamurthy","2015","images/samantha.jpg","family"),
("Tamil","heroine","Samantha","Theri","2016","images/samantha.jpg","action"),
("Telugu","heroine","Samantha","A Aa","2016","images/samantha.jpg","romantic"),
("Tamil","heroine","Samantha","Mersal","2017","images/samantha.jpg","action"),
("Telugu","heroine","Samantha","Rangasthalam","2018","images/samantha.jpg","rural drama"),
("Tamil","heroine","Samantha","Super Deluxe","2019","images/samantha.jpg","dark comedy"),
("Telugu","heroine","Samantha","Majili","2019","images/samantha.jpg","emotional"),
("Telugu","heroine","Samantha","Oh! Baby","2019","images/samantha.jpg","comedy"),
("Telugu","heroine","Samantha","Yashoda","2022","images/samantha.jpg","thriller"),
("Telugu","heroine","Samantha","Shaakuntalam","2023","images/samantha.jpg","mythological"),
("Telugu","heroine","Samantha","Kushi","2023","images/samantha.jpg","romantic"),
("Telugu","heroine","Samantha","Subham","2025","images/samantha.jpg","drama");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Kannada","heroine","Rashmika","Kirik Party","2016","images/rashmika.jpg","college"),
("Kannada","heroine","Rashmika","Anjani Putra","2017","images/rashmika.jpg","action"),
("Kannada","heroine","Rashmika","Chamak","2017","images/rashmika.jpg","romantic"),
("Telugu","heroine","Rashmika","Chalo","2018","images/rashmika.jpg","comedy"),
("Telugu","heroine","Rashmika","Geetha Govindam","2018","images/rashmika.jpg","romantic"),
("Telugu","heroine","Rashmika","Devadas","2018","images/rashmika.jpg","comedy"),
("Telugu","heroine","Rashmika","Dear Comrade","2019","images/rashmika.jpg","emotional"),
("Telugu","heroine","Rashmika","Sarileru Neekevvaru","2020","images/rashmika.jpg","action"),
("Telugu","heroine","Rashmika","Bheeshma","2020","images/rashmika.jpg","romantic"),
("Telugu","heroine","Rashmika","Pushpa: The Rise","2021","images/rashmika.jpg","mass"),
("Telugu","heroine","Rashmika","Sita Ramam","2022","images/rashmika.jpg","epic romance"),
("Tamil","heroine","Rashmika","Varisu","2023","images/rashmika.jpg","family action"),
("Hindi","heroine","Rashmika","Animal","2023","images/rashmika.jpg","crime drama"),
("Telugu","heroine","Rashmika","Pushpa 2: The Rule","2024","images/rashmika.jpg","mass"),
("Hindi","heroine","Rashmika","Chhaava","2025","images/rashmika.jpg","historical"),
("Telugu","heroine","Rashmika","The Girlfriend","2025","images/rashmika.jpg","thriller"),
("Telugu","heroine","Rashmika","Kuberaa","2025","images/rashmika.jpg","drama");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Malayalam","heroine","Keerthy Suresh","Geethaanjali","2013","images/keerthy.jpg","horror"),
("Tamil","heroine","Keerthy Suresh","Idhu Enna Maayam","2015","images/keerthy.jpg","romantic"),
("Telugu","heroine","Keerthy Suresh","Nenu Sailaja","2016","images/keerthy.jpg","romantic"),
("Tamil","heroine","Keerthy Suresh","Remo","2016","images/keerthy.jpg","romantic comedy"),
("Telugu","heroine","Keerthy Suresh","Nenu Local","2017","images/keerthy.jpg","comedy"),
("Tamil","heroine","Keerthy Suresh","Bairavaa","2017","images/keerthy.jpg","action"),
("Telugu","heroine","Keerthy Suresh","Mahanati","2018","images/keerthy.jpg","biographical"),
("Tamil","heroine","Keerthy Suresh","Sarkar","2018","images/keerthy.jpg","political"),
("Telugu","heroine","Keerthy Suresh","Miss India","2020","images/keerthy.jpg","drama"),
("Tamil","heroine","Keerthy Suresh","Annaatthe","2021","images/keerthy.jpg","family"),
("Telugu","heroine","Keerthy Suresh","Sarkaru Vaari Paata","2022","images/keerthy.jpg","action"),
("Tamil","heroine","Keerthy Suresh","Saani Kaayidham","2022","images/keerthy.jpg","crime"),
("Telugu","heroine","Keerthy Suresh","Dasara","2023","images/keerthy.jpg","raw drama"),
("Tamil","heroine","Keerthy Suresh","Maamannan","2023","images/keerthy.jpg","political"),
("Hindi","heroine","Keerthy Suresh","Baby John","2024","images/keerthy.jpg","action"),
("Tamil","heroine","Keerthy Suresh","Revolver Rita","2025","images/keerthy.jpg","action comedy"),
("Telugu","heroine","Keerthy Suresh","Uppu Kappurambu","2025","images/keerthy.jpg","comedy");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Malayalam","heroine","Sai Pallavi","Premam","2015","images/saipallavi.jpg","romantic"),
("Malayalam","heroine","Sai Pallavi","Kali","2016","images/saipallavi.jpg","action thriller"),
("Telugu","heroine","Sai Pallavi","Fidaa","2017","images/saipallavi.jpg","romantic"),
("Telugu","heroine","Sai Pallavi","Middle Class Abbayi","2017","images/saipallavi.jpg","family drama"),
("Tamil","heroine","Sai Pallavi","Maari 2","2018","images/saipallavi.jpg","comedy action"),
("Malayalam","heroine","Sai Pallavi","Athiran","2019","images/saipallavi.jpg","thriller"),
("Telugu","heroine","Sai Pallavi","Love Story","2021","images/saipallavi.jpg","musical drama"),
("Telugu","heroine","Sai Pallavi","Shyam Singha Roy","2021","images/saipallavi.jpg","supernatural"),
("Telugu","heroine","Sai Pallavi","Virata Parvam","2022","images/saipallavi.jpg","period drama"),
("Tamil","heroine","Sai Pallavi","Gargi","2022","images/saipallavi.jpg","legal drama"),
("Tamil","heroine","Sai Pallavi","Amaran","2024","images/saipallavi.jpg","patriotic"),
("Telugu","heroine","Sai Pallavi","Thandel","2025","images/saipallavi.jpg","action drama"),
("Hindi","heroine","Sai Pallavi","Ramayana: Part 1","2026","images/saipallavi.jpg","mythological");

-- Tamannaah Bhatia
INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","heroine","Tamannaah","Happy Days","2007","images/tamannaah.jpg","college"),
("Tamil","heroine","Tamannaah","Ayan","2009","images/tamannaah.jpg","action"),
("Telugu","heroine","Tamannaah","100% Love","2011","images/tamannaah.jpg","romantic"),
("Telugu","heroine","Tamannaah","Baahubali: The Beginning","2015","images/tamannaah.jpg","epic"),
("Telugu","heroine","Tamannaah","F2: Fun and Frustration","2019","images/tamannaah.jpg","comedy"),
("Tamil","heroine","Tamannaah","Jailer","2023","images/tamannaah.jpg","action"),
("Telugu","heroine","Tamannaah","Odela 2","2025","images/tamannaah.jpg","supernatural");

-- Kajal Aggarwal
INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Telugu","heroine","Kajal Aggarwal","Magadheera","2009","images/kajal.jpg","epic"),
("Telugu","heroine","Kajal Aggarwal","Darling","2010","images/kajal.jpg","romantic"),
("Telugu","heroine","Kajal Aggarwal","Mr. Perfect","2011","images/kajal.jpg","family"),
("Tamil","heroine","Kajal Aggarwal","Thuppakki","2012","images/kajal.jpg","action"),
("Telugu","heroine","Kajal Aggarwal","Satyabhama","2024","images/kajal.jpg","crime thriller"),
("Hindi","heroine","Kajal Aggarwal","Sikandar","2025","images/kajal.jpg","action");

INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES

-- 🔹 Johnny Lever
("Hindi","comedian","Johnny Lever","Baazigar","1993","images/johnny_lever.jpg","comedian"),
("Hindi","comedian","Johnny Lever","Coolie No.1","1995","images/johnny_lever.jpg","comedian"),
("Hindi","comedian","Johnny Lever","Dulhe Raja","1998","images/johnny_lever.jpg","comedian"),
("Hindi","comedian","Johnny Lever","Golmaal 3","2010","images/johnny_lever.jpg","comedian");


INSERT INTO movies 
(language, role_type, name, movie, year, hero_image, mood) 
VALUES
-- 👑 Rajinikanth (The Superstar)
("Tamil", "hero", "Rajinikanth", "Mullum Malarum", "1978", "images/rajinikanth.jpg", "drama"),
("Tamil", "hero", "Rajinikanth", "Thalapathi", "1991", "images/rajinikanth.jpg", "action"),
("Tamil", "hero", "Rajinikanth", "Annamalai", "1992", "images/rajinikanth.jpg", "mass"),
("Tamil", "hero", "Rajinikanth", "Enthiran", "2010", "images/rajinikanth.jpg", "sci-fi"),
("Tamil", "hero", "Rajinikanth", "Petta", "2019", "images/rajinikanth.jpg", "mass"),
("Tamil", "hero", "Rajinikanth", "Vettaiyan", "2024", "images/rajinikanth.jpg", "social-thriller"),

-- 🎭 Kamal Haasan (The Ulaganayagan)
("Tamil", "hero", "Kamal Haasan", "16 Vayathinile", "1977", "images/kamal_haasan.jpg", "rural"),
("Tamil", "hero", "Kamal Haasan", "Moondram Pirai", "1982", "images/kamal_haasan.jpg", "emotional"),
("Tamil", "hero", "Kamal Haasan", "Michael Madana Kama Rajan", "1990", "images/kamal_haasan.jpg", "comedy"),
("Tamil", "hero", "Kamal Haasan", "Hey Ram", "2000", "images/kamal_haasan.jpg", "historical"),
("Tamil", "hero", "Kamal Haasan", "Vishwaroopam", "2013", "images/kamal_haasan.jpg", "spy-thriller"),
("Tamil", "hero", "Kamal Haasan", "Indian 2", "2024", "images/kamal_haasan.jpg", "vigilante"),

-- 🔥 Vijay (Thalapathy)
("Tamil", "hero", "Vijay", "Kadhalukku Mariyadhai", "1997", "images/vijay.jpg", "romantic"),
("Tamil", "hero", "Vijay", "Pokkiri", "2007", "images/vijay.jpg", "mass"),
("Tamil", "hero", "Vijay", "Kaththi", "2014", "images/vijay.jpg", "social-action"),
("Tamil", "hero", "Vijay", "Master", "2021", "images/vijay.jpg", "action"),
("Tamil", "hero", "Vijay", "Varisu", "2023", "images/vijay.jpg", "family"),
("Tamil", "hero", "Vijay", "The Greatest of All Time", "2024", "images/vijay.jpg", "sci-fi-action"),

-- 🦅 Ajith Kumar (Thala)
("Tamil", "hero", "Ajith Kumar", "Aasai", "1995", "images/ajith.jpg", "thriller"),
("Tamil", "hero", "Ajith Kumar", "Vaalee", "1999", "images/ajith.jpg", "psychological"),
("Tamil", "hero", "Ajith Kumar", "Billa", "2007", "images/ajith.jpg", "stylish-action"),
("Tamil", "hero", "Ajith Kumar", "Vedalam", "2015", "images/ajith.jpg", "mass"),
("Tamil", "hero", "Ajith Kumar", "Nerkonda Paarvai", "2019", "images/ajith.jpg", "legal-drama"),
("Tamil", "hero", "Ajith Kumar", "Good Bad Ugly", "2025", "images/ajith.jpg", "action"),

-- ☀️ Suriya
("Tamil", "hero", "Suriya", "Nanda", "2001", "images/suriya.jpg", "intense"),
("Tamil", "hero", "Suriya", "Kaakha Kaakha", "2003", "images/suriya.jpg", "crime-action"),
("Tamil", "hero", "Suriya", "Vaaranam Aayiram", "2008", "images/suriya.jpg", "musical-drama"),
("Tamil", "hero", "Suriya", "24", "2016", "images/suriya.jpg", "sci-fi"),
("Tamil", "hero", "Suriya", "Etharkkum Thunindhavan", "2022", "images/suriya.jpg", "social"),
("Tamil", "hero", "Suriya", "Kanguva", "2024", "images/suriya.jpg", "fantasy"),

-- 🎸 Dhanush
("Tamil", "hero", "Dhanush", "Kadhal Kondein", "2003", "images/dhanush.jpg", "thriller"),
("Tamil", "hero", "Dhanush", "Pudhupettai", "2006", "images/dhanush.jpg", "gangster"),
("Tamil", "hero", "Dhanush", "Velaiilla Pattadhari", "2014", "images/dhanush.jpg", "commercial"),
("Tamil", "hero", "Dhanush", "Vada Chennai", "2018", "images/dhanush.jpg", "cult-classic"),
("Tamil", "hero", "Dhanush", "Captain Miller", "2024", "images/dhanush.jpg", "period-action"),
("Tamil", "hero", "Dhanush", "Raayan", "2024", "images/dhanush.jpg", "action-drama"),

-- 🌟 Sivakarthikeyan
("Tamil", "hero", "Sivakarthikeyan", "Ethir Neechal", "2013", "images/sk.jpg", "comedy"),
("Tamil", "hero", "Sivakarthikeyan", "Varuthapadatha Valibar Sangam", "2013", "images/sk.jpg", "rural-comedy"),
("Tamil", "hero", "Sivakarthikeyan", "Doctor", "2021", "images/sk.jpg", "dark-comedy"),
("Tamil", "hero", "Sivakarthikeyan", "Maaveeran", "2023", "images/sk.jpg", "fantasy-action"),
("Tamil", "hero", "Sivakarthikeyan", "Amaran", "2024", "images/sk.jpg", "biographical"),

-- 🎭 Vijay Sethupathi (Makkal Selvan)
("Tamil", "hero", "Vijay Sethupathi", "Pizza", "2012", "images/vjs.jpg", "horror"),
("Tamil", "hero", "Vijay Sethupathi", "Soodhu Kavvum", "2013", "images/vjs.jpg", "dark-comedy"),
("Tamil", "hero", "Vijay Sethupathi", "96", "2018", "images/vjs.jpg", "romantic"),
("Tamil", "hero", "Vijay Sethupathi", "Super Deluxe", "2019", "images/vjs.jpg", "experimental"),
("Tamil", "hero", "Vijay Sethupathi", "Maharaja", "2024", "images/vjs.jpg", "thriller"),

-- 🏛️ Legends: MGR & Sivaji Ganesan
("Tamil", "hero", "M. G. Ramachandran", "Aayirathil Oruvan", "1965", "images/mgr.jpg", "adventure"),
("Tamil", "hero", "M. G. Ramachandran", "Ulagam Sutrum Valiban", "1973", "images/mgr.jpg", "action"),
("Tamil", "hero", "Sivaji Ganesan", "Parasakthi", "1952", "images/sivaji.jpg", "social"),
("Tamil", "hero", "Sivaji Ganesan", "Karnan", "1964", "images/sivaji.jpg", "mythological");


INSERT INTO movies
(language, role_type, name, movie, year, hero_image, mood)
VALUES

-- 🔹 Vadivelu
("Tamil","comedian","Vadivelu","Friends","2001","images/vadivelu.jpg","comedy"),
("Tamil","comedian","Vadivelu","Winner","2003","images/vadivelu.jpg","comedy"),
("Tamil","comedian","Vadivelu","Giri","2004","images/vadivelu.jpg","comedy"),
("Tamil","comedian","Vadivelu","Chandramukhi","2005","images/vadivelu.jpg","comedy");

SELECT DISTINCT role_type FROM movies;
SELECT * FROM movies WHERE role_type='comedian';

INSERT INTO movies
(language, role_type, name, movie, year, hero_image, mood)
VALUES
-- 🔹 Vivek
("Tamil","comedian","Vivek","Run","2002","images/vivek.jpg","comedy"),
("Tamil","comedian","Vivek","Anniyan","2005","images/vivek.jpg","comedy"),
("Tamil","comedian","Vivek","Sivaji","2007","images/vivek.jpg","comedy"),
("Tamil","comedian","Vivek","Singam","2010","images/vivek.jpg","comedy"),

-- 🔹 Santhanam
("Tamil","comedian","Santhanam","Boss Engira Bhaskaran","2010","images/santhanam.jpg","comedy"),
("Tamil","comedian","Santhanam","OK OK","2012","images/santhanam.jpg","comedy"),
("Tamil","comedian","Santhanam","Aambala","2015","images/santhanam.jpg","comedy"),
("Tamil","comedian","Santhanam","Doctor","2021","images/santhanam.jpg","comedy"),

-- 🔹 Soori
("Tamil","comedian","Soori","Varuthapadatha Valibar Sangam","2013","images/soori.jpg","comedy"),
("Tamil","comedian","Soori","Rajinimurugan","2016","images/soori.jpg","comedy"),
("Tamil","comedian","Soori","Namma Veettu Pillai","2019","images/soori.jpg","comedy"),

-- 🔹 Yogi Babu
("Tamil","comedian","Yogi Babu","Kolamavu Kokila","2018","images/yogi_babu.jpg","comedy"),
("Tamil","comedian","Yogi Babu","Pariyerum Perumal","2018","images/yogi_babu.jpg","comedy"),
("Tamil","comedian","Yogi Babu","Doctor","2021","images/yogi_babu.jpg","comedy"),

-- 🔹 Goundamani
("Tamil","comedian","Goundamani","Gentleman","1993","images/goundamani.jpg","comedy"),
("Tamil","comedian","Goundamani","Indian","1996","images/goundamani.jpg","comedy"),
("Tamil","comedian","Goundamani","Arunachalam","1997","images/goundamani.jpg","comedy"),

-- 🔹 Senthil
("Tamil","comedian","Senthil","Chinna Gounder","1992","images/senthil.jpg","comedy"),
("Tamil","comedian","Senthil","Nattamai","1994","images/senthil.jpg","comedy"),
("Tamil","comedian","Senthil","Arunachalam","1997","images/senthil.jpg","comedy");


INSERT INTO movies
(language, role_type, name, movie, year, hero_image, mood)
VALUES

-- 🔹 Jaggesh (Navarasa Nayaka)
("Kannada","hero","Jaggesh","Bhanda Nanna Ganda","1992","images/jaggesh.jpg","comedy"),
("Kannada","hero","Jaggesh","Tarle Nan Maga","1992","images/jaggesh.jpg","comedy"),
("Kannada","hero","Jaggesh","Mata","2006","images/jaggesh.jpg","black-comedy"),
("Kannada","hero","Jaggesh","Eddelu Manjunatha","2009","images/jaggesh.jpg","comedy"),
("Kannada","hero","Jaggesh","Neer Dose","2016","images/jaggesh.jpg","comedy"),
("Kannada","hero","Jaggesh","Premier Padmini","2019","images/jaggesh.jpg","drama"),
("Kannada","hero","Jaggesh","Raghavendra Stores","2023","images/jaggesh.jpg","family-comedy"),
("Kannada","hero","Jaggesh","Ranganayaka","2024","images/jaggesh.jpg","satire"),

-- 🔹 Sadhu Kokila
("Kannada","comedian","Sadhu Kokila","Huchcha","2001","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Rakshasa","2005","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Mylari","2010","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Victory","2013","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Mr and Mrs Ramachari","2014","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Upadhyaksha","2024","images/sadhu_kokila.jpg","comedy"),
("Kannada","comedian","Sadhu Kokila","Sanju Weds Geetha 2","2025","images/sadhu_kokila.jpg","comedy-drama"),

-- 🔹 Sharan
("Kannada","hero","Sharan","Rambo","2012","images/sharan.jpg","comedy"),
("Kannada","hero","Sharan","Victory","2013","images/sharan.jpg","comedy"),
("Kannada","hero","Sharan","Adyaksha","2014","images/sharan.jpg","comedy"),
("Kannada","hero","Sharan","Jai Maruti 800","2016","images/sharan.jpg","comedy"),
("Kannada","hero","Sharan","Raambo 2","2018","images/sharan.jpg","comedy-thriller"),
("Kannada","hero","Sharan","Avatara Purusha","2022","images/sharan.jpg","fantasy-comedy"),
("Kannada","hero","Sharan","Choo Mantar","2025","images/sharan.jpg","horror-comedy"),

-- 🔹 Rangayana Raghu
("Kannada","comedian","Rangayana Raghu","Duniya","2007","images/rangayana_raghu.jpg","intense"),
("Kannada","comedian","Rangayana Raghu","Jackie","2010","images/rangayana_raghu.jpg","comedy"),
("Kannada","comedian","Rangayana Raghu","Romeo","2012","images/rangayana_raghu.jpg","comedy"),
("Kannada","comedian","Rangayana Raghu","Raajakumara","2017","images/rangayana_raghu.jpg","emotional"),
("Kannada","comedian","Rangayana Raghu","Kantara","2022","images/rangayana_raghu.jpg","drama"),
("Kannada","comedian","Rangayana Raghu","Moorane Krishnappa","2024","images/rangayana_raghu.jpg","comedy"),
("Kannada","comedian","Rangayana Raghu","Agnyathavasi","2025","images/rangayana_raghu.jpg","thriller"),

-- 🔹 Chikkanna
("Kannada","comedian","Chikkanna","Raja Huli","2013","images/chikkanna.jpg","comedy"),
("Kannada","comedian","Chikkanna","Adyaksha","2014","images/chikkanna.jpg","comedy"),
("Kannada","comedian","Chikkanna","Masterpiece","2015","images/chikkanna.jpg","comedy"),
("Kannada","comedian","Chikkanna","Kirik Party","2016","images/chikkanna.jpg","comedy"),
("Kannada","comedian","Chikkanna","Natasaarvabhowma","2019","images/chikkanna.jpg","comedy"),
("Kannada","hero","Chikkanna","Upadhyaksha","2024","images/chikkanna.jpg","comedy"),
("Kannada","comedian","Chikkanna","Forest","2025","images/chikkanna.jpg","adventure-comedy"),

-- 🔹 Komal Kumar
("Kannada","hero","Komal Kumar","Neenandre Ishta","2003","images/komal_kumar.jpg","comedy"),
("Kannada","hero","Komal Kumar","Maryade Ramanna","2011","images/komal_kumar.jpg","comedy"),
("Kannada","hero","Komal Kumar","Govindaya Namaha","2012","images/komal_kumar.jpg","comedy"),
("Kannada","hero","Komal Kumar","Namo Bhootatma","2014","images/komal_kumar.jpg","horror-comedy"),
("Kannada","hero","Komal Kumar","Yala Kunni","2024","images/komal_kumar.jpg","comedy"),
("Kannada","hero","Komal Kumar","Kona","2025","images/komal_kumar.jpg","comedy"),

-- 🔹 Tabla Nani
("Kannada","comedian","Tabla Nani","Eddelu Manjunatha","2009","images/tabla_nani.jpg","comedy"),
("Kannada","comedian","Tabla Nani","Rambo","2012","images/tabla_nani.jpg","comedy"),
("Kannada","comedian","Tabla Nani","Victory","2013","images/tabla_nani.jpg","comedy"),
("Kannada","comedian","Tabla Nani","Tagaru","2018","images/tabla_nani.jpg","crime-drama"),
("Kannada","comedian","Tabla Nani","Raghavendra Stores","2023","images/tabla_nani.jpg","comedy"),
("Kannada","comedian","Tabla Nani","Suthradaari","2025","images/tabla_nani.jpg","drama"),

-- 🔹 Dwarakish (Legend)
("Kannada","comedian","Dwarakish","Mayor Muthanna","1969","images/dwarakish.jpg","comedy"),
("Kannada","comedian","Dwarakish","Kalla Kulla","1975","images/dwarakish.jpg","comedy"),
("Kannada","comedian","Dwarakish","Guru Shishyaru","1981","images/dwarakish.jpg","comedy"),
("Kannada","comedian","Dwarakish","Aptharakshaka","2010","images/dwarakish.jpg","horror-comedy"),

-- 🔹 Bullet Prakash
("Kannada","comedian","Bullet Prakash","Mast Maja Maadi","2008","images/bullet_prakash.jpg","comedy"),
("Kannada","comedian","Bullet Prakash","Aithalakkadi","2010","images/bullet_prakash.jpg","comedy"),
("Kannada","comedian","Bullet Prakash","Saheba","2017","images/bullet_prakash.jpg","comedy");


INSERT INTO movies
(language, role_type, name, movie, year, hero_image, mood)
VALUES

-- 🔹 Puttanna Kanagal (The Legend)
("Kannada","director","Puttanna Kanagal","Belli Moda","1967","images/puttanna_kanagal.jpg","drama"),
("Kannada","director","Puttanna Kanagal","Gejje Pooje","1969","images/puttanna_kanagal.jpg","social"),
("Kannada","director","Puttanna Kanagal","Sharapanjara","1971","images/puttanna_kanagal.jpg","drama"),
("Kannada","director","Puttanna Kanagal","Naagarahaavu","1972","images/puttanna_kanagal.jpg","romantic-action"),
("Kannada","director","Puttanna Kanagal","Ranganayaki","1981","images/puttanna_kanagal.jpg","musical-drama"),

-- 🔹 Upendra (The Real Star)
("Kannada","director","Upendra","Tharle Nan Maga","1992","images/upendra.jpg","comedy"),
("Kannada","director","Upendra","Shhh!","1993","images/upendra.jpg","horror-thriller"),
("Kannada","director","Upendra","Om","1995","images/upendra.jpg","cult-action"),
("Kannada","director","Upendra","A","1998","images/upendra.jpg","psychological"),
("Kannada","director","Upendra","Upendra","1999","images/upendra.jpg","philosophical"),
("Kannada","director","Upendra","Super","2010","images/upendra.jpg","political-satire"),
("Kannada","director","Upendra","Uppi 2","2015","images/upendra.jpg","philosophical"),
("Kannada","director","Upendra","UI","2025","images/upendra.jpg","surreal-action"),

-- 🔹 Prashanth Neel
("Kannada","director","Prashanth Neel","Ugramm","2014","images/prashanth_neel.jpg","action"),
("Kannada","director","Prashanth Neel","KGF Chapter 1","2018","images/prashanth_neel.jpg","period-action"),
("Kannada","director","Prashanth Neel","KGF Chapter 2","2022","images/prashanth_neel.jpg","period-action"),
("Kannada","director","Prashanth Neel","Salaar: Part 1","2023","images/prashanth_neel.jpg","action"),

-- 🔹 Rishab Shetty
("Kannada","director","Rishab Shetty","Ricky","2016","images/rishab_shetty.jpg","romantic-thriller"),
("Kannada","director","Rishab Shetty","Kirik Party","2016","images/rishab_shetty.jpg","campus-comedy"),
("Kannada","director","Rishab Shetty","Sarkari Hi. Pra. Shaale","2018","images/rishab_shetty.jpg","social-comedy"),
("Kannada","director","Rishab Shetty","Kantara","2022","images/rishab_shetty.jpg","mythological-drama"),
("Kannada","director","Rishab Shetty","Kantara: A Legend Chapter 1","2025","images/rishab_shetty.jpg","mythological-action"),

-- 🔹 Yogaraj Bhat
("Kannada","director","Yogaraj Bhat","Mungaru Male","2006","images/yogaraj_bhat.jpg","romantic"),
("Kannada","director","Yogaraj Bhat","Gaalipata","2008","images/yogaraj_bhat.jpg","emotional-comedy"),
("Kannada","director","Yogaraj Bhat","Pancharangi","2010","images/yogaraj_bhat.jpg","satirical-comedy"),
("Kannada","director","Yogaraj Bhat","Drama","2012","images/yogaraj_bhat.jpg","comedy"),
("Kannada","director","Yogaraj Bhat","Gaalipata 2","2022","images/yogaraj_bhat.jpg","drama"),
("Kannada","director","Yogaraj Bhat","Karataka Damanaka","2024","images/yogaraj_bhat.jpg","social-comedy"),

-- 🔹 Suri (Duniya Suri)
("Kannada","director","Suri","Duniya","2007","images/suri.jpg","raw-action"),
("Kannada","director","Suri","Junglee","2009","images/suri.jpg","action"),
("Kannada","director","Suri","Jackie","2010","images/suri.jpg","commercial-action"),
("Kannada","director","Suri","Kaddipudi","2013","images/suri.jpg","crime-drama"),
("Kannada","director","Suri","Tagaru","2018","images/suri.jpg","gangster-drama"),
("Kannada","director","Suri","Popcorn Monkey Tiger","2020","images/suri.jpg","experimental-crime"),
("Kannada","director","Suri","Bad Manners","2023","images/suri.jpg","action"),

-- 🔹 Rakshit Shetty
("Kannada","director","Rakshit Shetty","Ulidavaru Kandanthe","2014","images/rakshit_shetty.jpg","neo-noir"),
("Kannada","director","Rakshit Shetty","777 Charlie","2022","images/rakshit_shetty.jpg","adventure-drama"),
("Kannada","director","Rakshit Shetty","Richard Anthony","2025","images/rakshit_shetty.jpg","crime-thriller"),

-- 🔹 Hemanth M. Rao
("Kannada","director","Hemanth Rao","Godhi Banna Sadharana Mykattu","2016","images/hemanth_rao.jpg","emotional-drama"),
("Kannada","director","Hemanth Rao","Kavaludaari","2019","images/hemanth_rao.jpg","mystery-thriller"),
("Kannada","director","Hemanth Rao","Sapta Saagaradaache Ello Side A","2023","images/hemanth_rao.jpg","romantic-drama"),
("Kannada","director","Hemanth Rao","Sapta Saagaradaache Ello Side B","2023","images/hemanth_rao.jpg","revenge-drama"),

-- 🔹 Pawan Kumar
("Kannada","director","Pawan Kumar","Lifeu Ishtene","2011","images/pawan_kumar.jpg","comedy-drama"),
("Kannada","director","Pawan Kumar","Lucia","2013","images/pawan_kumar.jpg","psychological-thriller"),
("Kannada","director","Pawan Kumar","U Turn","2016","images/pawan_kumar.jpg","supernatural-thriller"),
("Kannada","director","Pawan Kumar","Dhoomam","2023","images/pawan_kumar.jpg","suspense-thriller"),

-- 🔹 Simple Suni
("Kannada","director","Simple Suni","Simple Agi Ondh Love Story","2013","images/simple_suni.jpg","romantic-comedy"),
("Kannada","director","Simple Suni","Operation Alamelamma","2017","images/simple_suni.jpg","crime-comedy"),
("Kannada","director","Simple Suni","Chamak","2017","images/simple_suni.jpg","romantic-drama"),
("Kannada","director","Simple Suni","Sakath","2021","images/simple_suni.jpg","legal-comedy"),
("Kannada","director","Simple Suni","Avatara Purusha","2022","images/simple_suni.jpg","fantasy-comedy"),

-- 🔹 Narthan
("Kannada","director","Narthan","Mufti","2017","images/narthan.jpg","action-crime"),
("Kannada","director","Narthan","Bhairathi Ranagal","2024","images/narthan.jpg","action-drama"),

-- 🔹 Tharun Sudhir
("Kannada","director","Tharun Sudhir","Chowka","2017","images/tharun.jpg","action-drama"),
("Kannada","director","Tharun Sudhir","Roberrt","2021","images/tharun.jpg","mass-action"),
("Kannada","director","Tharun Sudhir","Kaatera","2023","images/tharun.jpg","period-drama");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early Career
("Punjabi","hero","Diljit Dosanjh","The Lion of Punjab","2011","images/diljit.jpg","action"),

-- 🔹 Breakthrough & Popular Films
("Punjabi","hero","Diljit Dosanjh","Jatt & Juliet","2012","images/diljit.jpg","romantic"),
("Punjabi","hero","Diljit Dosanjh","Jatt & Juliet 2","2013","images/diljit.jpg","romantic"),
("Punjabi","hero","Diljit Dosanjh","Punjab 1984","2014","images/diljit.jpg","emotional"),
("Punjabi","hero","Diljit Dosanjh","Disco Singh","2014","images/diljit.jpg","comedy"),
("Punjabi","hero","Diljit Dosanjh","Sardaar Ji","2015","images/diljit.jpg","fantasy"),
("Punjabi","hero","Diljit Dosanjh","Mukhtiar Chadha","2015","images/diljit.jpg","comedy"),
("Punjabi","hero","Diljit Dosanjh","Ambarsariya","2016","images/diljit.jpg","romantic"),
("Punjabi","hero","Diljit Dosanjh","Sardaar Ji 2","2016","images/diljit.jpg","fantasy"),

-- 🔹 Critically Acclaimed
("Punjabi","hero","Diljit Dosanjh","Super Singh","2017","images/diljit.jpg","inspirational"),
("Punjabi","hero","Diljit Dosanjh","Sajjan Singh Rangroot","2018","images/diljit.jpg","patriotic"),
("Punjabi","hero","Diljit Dosanjh","Shadaa","2019","images/diljit.jpg","comedy"),
("Punjabi","hero","Diljit Dosanjh","Honsla Rakh","2021","images/diljit.jpg","family"),

-- 🔹 Recent Punjabi Films
("Punjabi","hero","Diljit Dosanjh","Babe Bhangra Paunde Ne","2022","images/diljit.jpg","comedy"),
("Punjabi","hero","Diljit Dosanjh","Jodi","2023","images/diljit.jpg","romantic");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","hero","Gippy Grewal","Mel Karade Rabba","2010","images/gippy.jpg","romantic"),
("Punjabi","hero","Gippy Grewal","Jihne Mera Dil Luteya","2011","images/gippy.jpg","romantic"),

-- 🔹 Popular Comedy Series
("Punjabi","hero","Gippy Grewal","Carry On Jatta","2012","images/gippy.jpg","comedy"),
("Punjabi","hero","Gippy Grewal","Carry On Jatta 2","2018","images/gippy.jpg","comedy"),
("Punjabi","hero","Gippy Grewal","Carry On Jatta 3","2023","images/gippy.jpg","comedy"),

-- 🔹 Action & Mass Films
("Punjabi","hero","Gippy Grewal","Lucky Di Unlucky Story","2013","images/gippy.jpg","comedy"),
("Punjabi","hero","Gippy Grewal","Bhaji in Problem","2013","images/gippy.jpg","comedy"),
("Punjabi","hero","Gippy Grewal","Jatt James Bond","2014","images/gippy.jpg","action"),
("Punjabi","hero","Gippy Grewal","Double Di Trouble","2014","images/gippy.jpg","comedy"),

-- 🔹 Romantic & Family
("Punjabi","hero","Gippy Grewal","Ardaas","2016","images/gippy.jpg","emotional"),
("Punjabi","hero","Gippy Grewal","Ardaas Karaan","2019","images/gippy.jpg","emotional"),

-- 🔹 Recent & Big Banner
("Punjabi","hero","Gippy Grewal","Subedar Joginder Singh","2018","images/gippy.jpg","patriotic"),
("Punjabi","hero","Gippy Grewal","Paani Ch Madhaani","2021","images/gippy.jpg","comedy"),
("Punjabi","hero","Gippy Grewal","Yaar Mera Titliaan Warga","2022","images/gippy.jpg","romantic"),
("Punjabi","hero","Gippy Grewal","Maa","2022","images/gippy.jpg","emotional");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","hero","Ammy Virk","Angrej","2015","images/ammy.jpg","romantic"),
("Punjabi","hero","Ammy Virk","Ardaas","2016","images/ammy.jpg","emotional"),

-- 🔹 Popular Romantic & Family Films
("Punjabi","hero","Ammy Virk","Bambukat","2016","images/ammy.jpg","family"),
("Punjabi","hero","Ammy Virk","Nikka Zaildar","2016","images/ammy.jpg","romantic"),
("Punjabi","hero","Ammy Virk","Nikka Zaildar 2","2017","images/ammy.jpg","romantic"),
("Punjabi","hero","Ammy Virk","Nikka Zaildar 3","2019","images/ammy.jpg","romantic"),

-- 🔹 Comedy & Entertainment
("Punjabi","hero","Ammy Virk","Laung Laachi","2018","images/ammy.jpg","romantic"),
("Punjabi","hero","Ammy Virk","Muklawa","2019","images/ammy.jpg","family"),
("Punjabi","hero","Ammy Virk","Qismat","2018","images/ammy.jpg","emotional"),
("Punjabi","hero","Ammy Virk","Qismat 2","2021","images/ammy.jpg","emotional"),

-- 🔹 Social & Emotional Roles
("Punjabi","hero","Ammy Virk","Harjeeta","2018","images/ammy.jpg","inspirational"),
("Punjabi","hero","Ammy Virk","Sufna","2020","images/ammy.jpg","romantic"),
("Punjabi","hero","Ammy Virk","Aaja Mexico Challiye","2022","images/ammy.jpg","emotional"),

-- 🔹 Recent Punjabi Movies
("Punjabi","hero","Ammy Virk","Gaddi Jaandi Ae Chalaangaan Maardi","2023","images/ammy.jpg","comedy"),
("Punjabi","hero","Ammy Virk","Oye Makhna","2023","images/ammy.jpg","romantic");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Supporting to Lead Roles
("Punjabi","hero","Binnu Dhillon","Carry On Jatta","2012","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Mr & Mrs 420","2014","images/binnu.jpg","comedy"),

-- 🔹 Popular Comedy Franchise
("Punjabi","hero","Binnu Dhillon","Carry On Jatta 2","2018","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Carry On Jatta 3","2023","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Mr & Mrs 420 Returns","2018","images/binnu.jpg","comedy"),

-- 🔹 Comedy & Family Entertainers
("Punjabi","hero","Binnu Dhillon","Vekh Baraatan Challiyan","2017","images/binnu.jpg","family"),
("Punjabi","hero","Binnu Dhillon","Naukar Vahuti Da","2019","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Goreyan Naal Lagdi Zameen Jatt Di","2020","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Jhalle","2019","images/binnu.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early Punjabi & Breakthrough
("Punjabi","hero","Jimmy Shergill","Yaaran Naal Baharan","2005","images/jimmy.jpg","romantic"),
("Punjabi","hero","Jimmy Shergill","Mel Karade Rabba","2010","images/jimmy.jpg","romantic"),

-- 🔹 Popular Romantic & Drama Films
("Punjabi","hero","Jimmy Shergill","Dharti","2011","images/jimmy.jpg","action"),
("Punjabi","hero","Jimmy Shergill","Shareek","2015","images/jimmy.jpg","action"),
("Punjabi","hero","Jimmy Shergill","Shareek 2","2023","images/jimmy.jpg","action"),

-- 🔹 Family & Emotional Films
("Punjabi","hero","Jimmy Shergill","Daana Paani","2018","images/jimmy.jpg","emotional"),
("Punjabi","hero","Jimmy Shergill","Tera Mera Ki Rishta","2009","images/jimmy.jpg","family"),
("Punjabi","hero","Jimmy Shergill","Munde U.K. De","2009","images/jimmy.jpg","romantic"),

-- 🔹 Comedy & Light-hearted
("Punjabi","hero","Jimmy Shergill","Rabb Da Radio","2017","images/jimmy.jpg","family"),
("Punjabi","hero","Jimmy Shergill","Rabb Da Radio 2","2019","images/jimmy.jpg","family"),

-- 🔹 Recent Punjabi Movies
("Punjabi","hero","Jimmy Shergill","Jinde Meriye","2020","images/jimmy.jpg","romantic"),
("Punjabi","hero","Jimmy Shergill","Sikandar","2024","images/jimmy.jpg","action");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Lead & Popular Films
("Punjabi","hero","Parmish Verma","Rocky Mental","2017","images/parmish.jpg","action"),
("Punjabi","hero","Parmish Verma","Dil Diyan Gallan","2019","images/parmish.jpg","romantic"),
("Punjabi","hero","Parmish Verma","Jinde Meriye","2020","images/parmish.jpg","romantic"),

-- 🔹 Action & Mass Entertainers
("Punjabi","hero","Parmish Verma","Singham","2019","images/parmish.jpg","action"),
("Punjabi","hero","Parmish Verma","DSP Dev","2019","images/parmish.jpg","action"),
("Punjabi","hero","Parmish Verma","Tabaah","2024","images/parmish.jpg","action"),

-- 🔹 Comedy / Family Roles
("Punjabi","hero","Parmish Verma","Sab Fade Jange","2023","images/parmish.jpg","comedy"),
("Punjabi","hero","Parmish Verma","Rabbia","2024","images/parmish.jpg","emotional");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","hero","Dev Kharoud","Dakuan Da Munda","2018","images/dev.jpg","action"),

-- 🔹 Action Franchise
("Punjabi","hero","Dev Kharoud","Dakuan Da Munda 2","2022","images/dev.jpg","action"),

-- 🔹 Popular Action & Mass Films
("Punjabi","hero","Dev Kharoud","Blackia","2019","images/dev.jpg","action"),
("Punjabi","hero","Dev Kharoud","Rupinder Gandhi The Gangster","2015","images/dev.jpg","action"),
("Punjabi","hero","Dev Kharoud","Rupinder Gandhi 2","2017","images/dev.jpg","action"),

-- 🔹 Intense & Crime Based
("Punjabi","hero","Dev Kharoud","DSP Dev","2019","images/dev.jpg","action"),
("Punjabi","hero","Dev Kharoud","Singham","2019","images/dev.jpg","action"),

-- 🔹 Recent Movies
("Punjabi","hero","Dev Kharoud","Bai Ji Kuttange","2023","images/dev.jpg","action"),
("Punjabi","hero","Dev Kharoud","Maurh","2023","images/dev.jpg","action");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Breakthrough & Early Films
("Punjabi","hero","Tarsem Jassar","Sardar Mohammad","2017","images/tarsem.jpg","patriotic"),

-- 🔹 Action & Social Films
("Punjabi","hero","Tarsem Jassar","Rabb Da Radio","2017","images/tarsem.jpg","family"),
("Punjabi","hero","Tarsem Jassar","Rabb Da Radio 2","2019","images/tarsem.jpg","family"),
("Punjabi","hero","Tarsem Jassar","Uda Aida","2019","images/tarsem.jpg","inspirational"),

-- 🔹 Strong Character Roles
("Punjabi","hero","Tarsem Jassar","Afsar","2018","images/tarsem.jpg","romantic"),
("Punjabi","hero","Tarsem Jassar","Galwakdi","2022","images/tarsem.jpg","family"),

-- 🔹 Recent & Mass Movies
("Punjabi","hero","Tarsem Jassar","Mastaney","2023","images/tarsem.jpg","action"),
("Punjabi","hero","Tarsem Jassar","Mastaney 2","2024","images/tarsem.jpg","action"),
("Punjabi","hero","Binnu Dhillon","Paani Ch Madhaani","2021","images/binnu.jpg","comedy"),
("Punjabi","hero","Binnu Dhillon","Babbar","2022","images/binnu.jpg","action"),
("Punjabi","hero","Binnu Dhillon","Rabia","2024","images/binnu.jpg","emotional");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Debut & Early Films
("Punjabi","hero","Ninja","Channa Mereya","2017","images/ninja.jpg","emotional"),

-- 🔹 Romantic & Family Movies
("Punjabi","hero","Ninja","Sardara and Sons","2018","images/ninja.jpg","family"),
("Punjabi","hero","Ninja","Fer Mamla Gadbad Gadbad","2013","images/ninja.jpg","comedy"),

-- 🔹 Popular Films
("Punjabi","hero","Ninja","Ardaas Karaan","2019","images/ninja.jpg","emotional"),
("Punjabi","hero","Ninja","Ik Sandhu Hunda Si","2020","images/ninja.jpg","action"),
("Punjabi","hero","Ninja","Jatt Nal Yaarane","2023","images/ninja.jpg","romantic"),

-- 🔹 Recent & Social Roles
("Punjabi","hero","Ninja","Buhe Bariyan","2023","images/ninja.jpg","family"),
("Punjabi","hero","Ninja","Shooter","2020","images/ninja.jpg","action");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","hero","Babbu Maan","Hawayein","2003","images/babbu.jpg","emotional"),
("Punjabi","hero","Babbu Maan","Hashar","2008","images/babbu.jpg","romantic"),

-- 🔹 Popular & Social Films
("Punjabi","hero","Babbu Maan","Ekam – Son of Soil","2010","images/babbu.jpg","patriotic"),
("Punjabi","hero","Babbu Maan","Hero Hitler in Love","2011","images/babbu.jpg","romantic"),
("Punjabi","hero","Babbu Maan","Baaz","2014","images/babbu.jpg","action"),

-- 🔹 Musical / Emotional Roles
("Punjabi","hero","Babbu Maan","Rab Ne Banaiyan Jodiean","2006","images/babbu.jpg","family"),
("Punjabi","hero","Babbu Maan","Desi Romeos","2012","images/babbu.jpg","romantic"),

-- 🔹 Recent & Independent Projects
("Punjabi","hero","Babbu Maan","Ikko Mikke","2020","images/babbu.jpg","romantic"),
("Punjabi","hero","Babbu Maan","Shaheed Udham Singh","2021","images/babbu.jpg","patriotic");











INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Sonam Bajwa","Punjab 1984","2014","images/sonam.jpg","emotional"),
("Punjabi","heroine","Sonam Bajwa","Mukhtiar Chadha","2015","images/sonam.jpg","comedy"),

-- 🔹 Popular Romantic Films
("Punjabi","heroine","Sonam Bajwa","Carry On Jatta 2","2018","images/sonam.jpg","comedy"),
("Punjabi","heroine","Sonam Bajwa","Ardaas Karaan","2019","images/sonam.jpg","emotional"),
("Punjabi","heroine","Sonam Bajwa","Guddiyan Patole","2019","images/sonam.jpg","family"),
("Punjabi","heroine","Sonam Bajwa","Shadaa","2019","images/sonam.jpg","romantic"),

-- 🔹 Comedy & Family Entertainers
("Punjabi","heroine","Sonam Bajwa","Nikka Zaildar 3","2019","images/sonam.jpg","romantic"),
("Punjabi","heroine","Sonam Bajwa","Puaada","2021","images/sonam.jpg","comedy"),
("Punjabi","heroine","Sonam Bajwa","Honsla Rakh","2021","images/sonam.jpg","family"),

-- 🔹 Recent Punjabi Movies
("Punjabi","heroine","Sonam Bajwa","Jinde Meriye","2020","images/sonam.jpg","romantic"),
("Punjabi","heroine","Sonam Bajwa","Godday Godday Chaa","2023","images/sonam.jpg","family"),
("Punjabi","heroine","Sonam Bajwa","Carry On Jatta 3","2023","images/sonam.jpg","comedy");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Sargun Mehta","Angrej","2015","images/sargun.jpg","romantic"),
("Punjabi","heroine","Sargun Mehta","Love Punjab","2016","images/sargun.jpg","family"),

-- 🔹 Popular Romantic & Comedy Films
("Punjabi","heroine","Sargun Mehta","Lahoriye","2017","images/sargun.jpg","romantic"),
("Punjabi","heroine","Sargun Mehta","Qismat","2018","images/sargun.jpg","emotional"),
("Punjabi","heroine","Sargun Mehta","Kala Shah Kala","2019","images/sargun.jpg","comedy"),

-- 🔹 Family & Emotional Roles
("Punjabi","heroine","Sargun Mehta","Ardaas Karaan","2019","images/sargun.jpg","emotional"),
("Punjabi","heroine","Sargun Mehta","Surkhi Bindi","2019","images/sargun.jpg","romantic"),
("Punjabi","heroine","Sargun Mehta","Jhalle","2019","images/sargun.jpg","romantic"),

-- 🔹 Recent & Big Hits
("Punjabi","heroine","Sargun Mehta","Saunkan Saunkne","2022","images/sargun.jpg","comedy"),
("Punjabi","heroine","Sargun Mehta","Qismat 2","2021","images/sargun.jpg","emotional"),
("Punjabi","heroine","Sargun Mehta","Chandramukhi 2","2023","images/sargun.jpg","horror"),
("Punjabi","heroine","Sargun Mehta","Jodi","2023","images/sargun.jpg","romantic");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Neeru Bajwa","Asa Nu Maan Watna Da","2004","images/neeru.jpg","family"),
("Punjabi","heroine","Neeru Bajwa","Jee Aayan Nu","2002","images/neeru.jpg","romantic"),

-- 🔹 Popular Romantic & Comedy Films
("Punjabi","heroine","Neeru Bajwa","Mel Karade Rabba","2010","images/neeru.jpg","romantic"),
("Punjabi","heroine","Neeru Bajwa","Jatt & Juliet","2012","images/neeru.jpg","romantic"),
("Punjabi","heroine","Neeru Bajwa","Jatt & Juliet 2","2013","images/neeru.jpg","romantic"),
("Punjabi","heroine","Neeru Bajwa","Proper Patola","2014","images/neeru.jpg","comedy"),
("Punjabi","heroine","Neeru Bajwa","Laung Laachi","2018","images/neeru.jpg","romantic"),

-- 🔹 Family & Emotional Roles
("Punjabi","heroine","Neeru Bajwa","Aa Gaye Munde U.K. De","2014","images/neeru.jpg","family"),
("Punjabi","heroine","Neeru Bajwa","Sargi","2017","images/neeru.jpg","romantic"),
("Punjabi","heroine","Neeru Bajwa","Kali Jotta","2023","images/neeru.jpg","emotional"),

-- 🔹 Recent Punjabi Movies
("Punjabi","heroine","Neeru Bajwa","Buhe Bariyan","2023","images/neeru.jpg","family"),
("Punjabi","heroine","Neeru Bajwa","Jodi","2023","images/neeru.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Nimrat Khaira","Lahoriye","2017","images/nimrat.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Punjabi","heroine","Nimrat Khaira","Afsar","2018","images/nimrat.jpg","romantic"),
("Punjabi","heroine","Nimrat Khaira","Teeja Punjab","2021","images/nimrat.jpg","emotional"),
("Punjabi","heroine","Nimrat Khaira","Saunkan Saunkne","2022","images/nimrat.jpg","comedy"),

-- 🔹 Strong Female-Centric Roles
("Punjabi","heroine","Nimrat Khaira","Chal Mera Putt","2019","images/nimrat.jpg","family"),
("Punjabi","heroine","Nimrat Khaira","Chal Mera Putt 2","2020","images/nimrat.jpg","family"),
("Punjabi","heroine","Nimrat Khaira","Chal Mera Putt 3","2021","images/nimrat.jpg","family"),

-- 🔹 Recent Movies
("Punjabi","heroine","Nimrat Khaira","Jodi","2023","images/nimrat.jpg","romantic"),
("Punjabi","heroine","Nimrat Khaira","Shayar","2024","images/nimrat.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Mandy Takhar","Ekam – Son of Soil","2010","images/mandy.jpg","patriotic"),

-- 🔹 Popular Romantic & Comedy Films
("Punjabi","heroine","Mandy Takhar","Mirza – The Untold Story","2012","images/mandy.jpg","romantic"),
("Punjabi","heroine","Mandy Takhar","Biriyani","2019","images/mandy.jpg","romantic"),
("Punjabi","heroine","Mandy Takhar","Band Vaaje","2019","images/mandy.jpg","romantic"),

-- 🔹 Family & Comedy Roles
("Punjabi","heroine","Mandy Takhar","Saunkan Saunkne","2022","images/mandy.jpg","comedy"),
("Punjabi","heroine","Mandy Takhar","Maa Da Ladla","2022","images/mandy.jpg","family"),

-- 🔹 Recent Punjabi Movies
("Punjabi","heroine","Mandy Takhar","Kikli","2023","images/mandy.jpg","family"),
("Punjabi","heroine","Mandy Takhar","Chandramukhi 2","2023","images/mandy.jpg","horror");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Wamiqa Gabbi","Tu Mera 22 Main Tera 22","2013","images/wamiqa.jpg","romantic"),

-- 🔹 Popular Punjabi Films
("Punjabi","heroine","Wamiqa Gabbi","Nikka Zaildar","2016","images/wamiqa.jpg","romantic"),
("Punjabi","heroine","Wamiqa Gabbi","Ishq Brandy","2014","images/wamiqa.jpg","romantic"),
("Punjabi","heroine","Wamiqa Gabbi","Dil Diyan Gallan","2019","images/wamiqa.jpg","romantic"),

-- 🔹 Comedy & Family Entertainers
("Punjabi","heroine","Wamiqa Gabbi","Bhale Padharya","2019","images/wamiqa.jpg","comedy"),
("Punjabi","heroine","Wamiqa Gabbi","Tabaah","2024","images/wamiqa.jpg","action"),

-- 🔹 Critically Appreciated Roles
("Punjabi","heroine","Wamiqa Gabbi","Godday Godday Chaa","2023","images/wamiqa.jpg","family"),
("Punjabi","heroine","Wamiqa Gabbi","Kali Jotta","2023","images/wamiqa.jpg","emotional");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Himanshi Khurana","Sadda Haq","2013","images/himanshi.jpg","patriotic"),

-- 🔹 Popular Punjabi Films
("Punjabi","heroine","Himanshi Khurana","Leather Life","2015","images/himanshi.jpg","action"),
("Punjabi","heroine","Himanshi Khurana","2 Bol","2015","images/himanshi.jpg","romantic"),

-- 🔹 Romantic & Social Roles
("Punjabi","heroine","Himanshi Khurana","Jeet Jangg Jeona Morh","2018","images/himanshi.jpg","action"),
("Punjabi","heroine","Himanshi Khurana","Shadaa","2019","images/himanshi.jpg","romantic"),

-- 🔹 Recent Movies
("Punjabi","heroine","Himanshi Khurana","Dushman","2021","images/himanshi.jpg","action"),
("Punjabi","heroine","Himanshi Khurana","Gandhi Fer Aa Gea","2020","images/himanshi.jpg","action");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Sara Gurpal","Manje Bistre","2017","images/sara.jpg","family"),

-- 🔹 Popular Romantic & Comedy Films
("Punjabi","heroine","Sara Gurpal","Dangar Doctor Jelly","2017","images/sara.jpg","comedy"),
("Punjabi","heroine","Sara Gurpal","Kala Shah Kala","2019","images/sara.jpg","comedy"),
("Punjabi","heroine","Sara Gurpal","Surkhi Bindi","2019","images/sara.jpg","romantic"),

-- 🔹 Action & Thriller Roles
("Punjabi","heroine","Sara Gurpal","Munda Hi Chahida","2019","images/sara.jpg","family"),
("Punjabi","heroine","Sara Gurpal","Jatt Nuu Chudail Takri","2019","images/sara.jpg","comedy"),

-- 🔹 Recent Punjabi Movies
("Punjabi","heroine","Sara Gurpal","Saunkan Saunkne","2022","images/sara.jpg","comedy"),
("Punjabi","heroine","Sara Gurpal","Gandhi Fer Aa Gea","2020","images/sara.jpg","action"),
("Punjabi","heroine","Sara Gurpal","Yaaran Da Rutbaa","2023","images/sara.jpg","action");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Punjabi","heroine","Tania","Son of Manjeet Singh","2018","images/tania.jpg","emotional"),

-- 🔹 Popular Romantic & Family Films
("Punjabi","heroine","Tania","Qismat","2018","images/tania.jpg","emotional"),
("Punjabi","heroine","Tania","Guddiyan Patole","2019","images/tania.jpg","family"),
("Punjabi","heroine","Tania","Sufna","2020","images/tania.jpg","romantic"),

-- 🔹 Comedy & Youth Entertainers
("Punjabi","heroine","Tania","Rabb Da Radio 2","2019","images/tania.jpg","family"),
("Punjabi","heroine","Tania","Bajre Da Sitta","2022","images/tania.jpg","romantic"),
("Punjabi","heroine","Tania","Oye Makhna","2023","images/tania.jpg","romantic"),

-- 🔹 Recent Punjabi Movies
("Punjabi","heroine","Tania","Kali Jotta","2023","images/tania.jpg","emotional"),
("Punjabi","heroine","Tania","Lekhan","2023","images/tania.jpg","romantic");











INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early Punjabi Films
("Punjabi","heroine","Shehnaaz Gill","Sat Shri Akaal England","2017","images/shehnaaz.jpg","romantic"),
("Punjabi","heroine","Shehnaaz Gill","Kala Shah Kala","2019","images/shehnaaz.jpg","comedy"),

-- 🔹 Popular Romantic & Comedy Films
("Punjabi","heroine","Shehnaaz Gill","Daaka","2019","images/shehnaaz.jpg","action"),
("Punjabi","heroine","Shehnaaz Gill","Honsla Rakh","2021","images/shehnaaz.jpg","family"),

-- 🔹 Recent Punjabi Projects
("Punjabi","heroine","Shehnaaz Gill","Thank You For Coming","2023","images/shehnaaz.jpg","comedy");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema (Directed by Navaniat Singh)
("Punjabi","director","Navaniat Singh","Shareek","2015","images/navaniat.jpg","action"),
("Punjabi","director","Navaniat Singh","Shareek 2","2023","images/navaniat.jpg","action"),
("Punjabi","director","Navaniat Singh","Yaar Anmulle","2011","images/navaniat.jpg","friendship"),
("Punjabi","director","Navaniat Singh","Yaar Anmulle Returns","2018","images/navaniat.jpg","friendship"),
("Punjabi","director","Navaniat Singh","Rangeelay","2013","images/navaniat.jpg","romantic"),

-- 🔹 Action, Drama & Youth Films
("Punjabi","director","Navaniat Singh","Dharti","2011","images/navaniat.jpg","patriotic"),
("Punjabi","director","Navaniat Singh","Dakuan Da Munda","2018","images/navaniat.jpg","action"),
("Punjabi","director","Navaniat Singh","Dakuan Da Munda 2","2022","images/navaniat.jpg","action"),

-- 🔹 Recent Punjabi Movies
("Punjabi","director","Navaniat Singh","Warning","2021","images/navaniat.jpg","thriller"),
("Punjabi","director","Navaniat Singh","Shadaa","2019","images/navaniat.jpg","comedy");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema (Directed by Amarjit Singh Saron)
("Punjabi","director","Amarjit Singh Saron","Muklawa","2019","images/amarjit.jpg","romantic"),
("Punjabi","director","Amarjit Singh Saron","Qismat","2018","images/amarjit.jpg","romantic"),
("Punjabi","director","Amarjit Singh Saron","Shadaa","2019","images/amarjit.jpg","comedy"),
("Punjabi","director","Amarjit Singh Saron","Sufna","2020","images/amarjit.jpg","romantic"),
("Punjabi","director","Amarjit Singh Saron","Honsla Rakh","2021","images/amarjit.jpg","family"),

-- 🔹 Comedy & Family Entertainers
("Punjabi","director","Amarjit Singh Saron","Saunkan Saunkne","2022","images/amarjit.jpg","comedy"),
("Punjabi","director","Amarjit Singh Saron","Chal Mera Putt","2019","images/amarjit.jpg","comedy"),
("Punjabi","director","Amarjit Singh Saron","Chal Mera Putt 2","2020","images/amarjit.jpg","comedy"),

-- 🔹 Recent Punjabi Movies
("Punjabi","director","Amarjit Singh Saron","Jodi","2023","images/amarjit.jpg","romantic"),
("Punjabi","director","Amarjit Singh Saron","Carry On Jatta 3","2023","images/amarjit.jpg","comedy");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema (Directed by Baljit Singh Deo)
("Punjabi","director","Baljit Singh Deo","Sajjan Singh Rangroot","2018","images/baljit.jpg","patriotic"),
("Punjabi","director","Baljit Singh Deo","Qismat","2018","images/baljit.jpg","romantic"),
("Punjabi","director","Baljit Singh Deo","Qismat 2","2021","images/baljit.jpg","romantic"),
("Punjabi","director","Baljit Singh Deo","Super Singh","2017","images/baljit.jpg","action"),
("Punjabi","director","Baljit Singh Deo","Shadaa","2019","images/baljit.jpg","comedy"),

-- 🔹 Family, Action & Drama Films
("Punjabi","director","Baljit Singh Deo","Warning","2021","images/baljit.jpg","thriller"),
("Punjabi","director","Baljit Singh Deo","Jodi","2023","images/baljit.jpg","romantic"),
("Punjabi","director","Baljit Singh Deo","Maa Da Ladla","2022","images/baljit.jpg","family"),
("Punjabi","director","Baljit Singh Deo","Parinda Paar Geya","2024","images/baljit.jpg","comedy"),
("Punjabi","director","Baljit Singh Deo","Punjab 1984","2014","images/baljit.jpg","patriotic");











INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema (Directed by Pankaj Batra)
("Punjabi","director","Pankaj Batra","Lucky Di Unlucky Story","2013","images/pankaj.jpg","comedy"),
("Punjabi","director","Pankaj Batra","Goreyan Nu Daffa Karo","2014","images/pankaj.jpg","comedy"),
("Punjabi","director","Pankaj Batra","Dharam Yudh Morcha","2018","images/pankaj.jpg","historical"),
("Punjabi","director","Pankaj Batra","Binnu Ka Sapna","2019","images/pankaj.jpg","comedy"),
("Punjabi","director","Pankaj Batra","Kade Dade Diyan Kade Pote Diyan","2023","images/pankaj.jpg","family"),

-- 🔹 Comedy & Family Entertainers
("Punjabi","director","Pankaj Batra","Mr & Mrs 420 Returns","2018","images/pankaj.jpg","comedy"),
("Punjabi","director","Pankaj Batra","Yaar Anmulle Returns","2018","images/pankaj.jpg","friendship"),

-- 🔹 Recent Punjabi Films
("Punjabi","director","Pankaj Batra","Warning","2021","images/pankaj.jpg","thriller"),
("Punjabi","director","Pankaj Batra","Maa Da Ladla","2022","images/pankaj.jpg","family"),
("Punjabi","director","Pankaj Batra","Parinda Paar Geya","2024","images/pankaj.jpg","comedy");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Comedy & Family Cinema (Directed by Smeep Kang)
("Punjabi","director","Smeep Kang","Carry On Jatta","2012","images/smeep.jpg","comedy"),
("Punjabi","director","Smeep Kang","Lucky Di Unlucky Story","2013","images/smeep.jpg","comedy"),
("Punjabi","director","Smeep Kang","Carry On Jatta 2","2018","images/smeep.jpg","comedy"),
("Punjabi","director","Smeep Kang","Vadhayiyaan Ji Vadhayiyaan","2018","images/smeep.jpg","family"),
("Punjabi","director","Smeep Kang","Bhajjo Veero Ve","2018","images/smeep.jpg","comedy"),

-- 🔹 Romantic & Youth Films
("Punjabi","director","Smeep Kang","Tu Mera 22 Main Tera 22","2013","images/smeep.jpg","comedy"),
("Punjabi","director","Smeep Kang","Mr & Mrs 420","2014","images/smeep.jpg","comedy"),
("Punjabi","director","Smeep Kang","Mr & Mrs 420 Returns","2018","images/smeep.jpg","comedy"),

-- 🔹 Social & Recent Projects
("Punjabi","director","Smeep Kang","Saadi Love Story","2013","images/smeep.jpg","romantic"),
("Punjabi","director","Smeep Kang","Babe Bhangra Paunde Ne","2022","images/smeep.jpg","comedy");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema (Directed by Jagdeep Sidhu)
("Punjabi","director","Jagdeep Sidhu","Qismat","2018","images/jagdeep.jpg","romantic"),
("Punjabi","director","Jagdeep Sidhu","Qismat 2","2021","images/jagdeep.jpg","romantic"),
("Punjabi","director","Jagdeep Sidhu","Sufna","2020","images/jagdeep.jpg","romantic"),
("Punjabi","director","Jagdeep Sidhu","Moh","2022","images/jagdeep.jpg","emotional"),
("Punjabi","director","Jagdeep Sidhu","Saunkan Saunkne","2022","images/jagdeep.jpg","comedy"),
("Punjabi","director","Jagdeep Sidhu","Chal Mera Putt","2019","images/jagdeep.jpg","comedy"),
("Punjabi","director","Jagdeep Sidhu","Chal Mera Putt 2","2020","images/jagdeep.jpg","comedy"),
("Punjabi","director","Jagdeep Sidhu","Chal Mera Putt 3","2021","images/jagdeep.jpg","comedy"),
("Punjabi","director","Jagdeep Sidhu","Honsla Rakh","2021","images/jagdeep.jpg","family"),
("Punjabi","director","Jagdeep Sidhu","Jodi","2023","images/jagdeep.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Punjabi Cinema
("Punjabi","director","Anurag Singh","Jatt & Juliet","2012","images/anurag.jpg","comedy"),
("Punjabi","director","Anurag Singh","Jatt & Juliet 2","2013","images/anurag.jpg","comedy"),
("Punjabi","director","Anurag Singh","Punjab 1984","2014","images/anurag.jpg","patriotic"),
("Punjabi","director","Anurag Singh","Super Singh","2017","images/anurag.jpg","action"),
("Punjabi","director","Anurag Singh","Kesari","2019","images/anurag.jpg","patriotic"),

-- 🔹 Hindi / Bollywood (Directed by same director)
("Hindi","director","Anurag Singh","Kesari","2019","images/anurag.jpg","patriotic"),
("Hindi","director","Anurag Singh","The Punjab Files","2024","images/anurag.jpg","historical");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Mandeep Benipal","Jatt James Bond","2014","images/mandeep_benipal.jpg","action"),
("Punjabi","director","Mandeep Benipal","Dakuan Da Munda","2018","images/mandeep_benipal.jpg","biography"),
("Punjabi","director","Mandeep Benipal","DSP Dev","2019","images/mandeep_benipal.jpg","action"),
("Punjabi","director","Mandeep Benipal","DSP Dev 2","2021","images/mandeep_benipal.jpg","action");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Parmish Verma","Rocky Mental","2017","images/parmish_verma.jpg","action"),
("Punjabi","director","Parmish Verma","Singh vs Kaur 2","2019","images/parmish_verma.jpg","romantic");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Simerjit Singh","Ikko-Mikke (The Soulmates)","2020","images/simerjit_singh.jpg","romantic"),
("Punjabi","director","Simerjit Singh","Tara Mira","2023","images/simerjit_singh.jpg","romantic"),
("Punjabi","director","Simerjit Singh","Jatt & Juliet 3","2024","images/simerjit_singh.jpg","comedy");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Ksshitij Chaudhary","Carry On Jatta","2012","images/ksshitij_chaudhary.jpg","comedy"),
("Punjabi","director","Ksshitij Chaudhary","Carry On Jatta 2","2018","images/ksshitij_chaudhary.jpg","comedy"),
("Punjabi","director","Ksshitij Chaudhary","Laung Laachi","2018","images/ksshitij_chaudhary.jpg","romantic"),
("Punjabi","director","Ksshitij Chaudhary","Lucky Di Unlucky Story","2013","images/ksshitij_chaudhary.jpg","comedy"),
("Punjabi","director","Ksshitij Chaudhary","Puaada","2021","images/ksshitij_chaudhary.jpg","romantic_comedy"),
("Punjabi","director","Ksshitij Chaudhary","Sardaarji","2015","images/ksshitij_chaudhary.jpg","fantasy_comedy");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Manmord Sidhu","Saunkan Saunkne","2022","images/manmord_sidhu.jpg","comedy"),
("Punjabi","director","Manmord Sidhu","Babe Bhangra Paunde Ne","2022","images/manmord_sidhu.jpg","comedy");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Jeevan Sandhu","Chal Mera Putt","2019","images/jeevan_sandhu.jpg","comedy"),
("Punjabi","director","Jeevan Sandhu","Chal Mera Putt 2","2020","images/jeevan_sandhu.jpg","comedy"),
("Punjabi","director","Jeevan Sandhu","Chal Mera Putt 3","2021","images/jeevan_sandhu.jpg","comedy"),
("Punjabi","director","Jeevan Sandhu","Jatt Nuu Chudail Takri","2024","images/jeevan_sandhu.jpg","comedy_fantasy");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Rakesh Mehta","Mitti Wajaan Mardi","2007","images/rakesh_mehta.jpg","social"),
("Punjabi","director","Rakesh Mehta","Mera Pind","2008","images/rakesh_mehta.jpg","family"),
("Punjabi","director","Rakesh Mehta","Ik Kudi Punjab Di","2010","images/rakesh_mehta.jpg","social"),
("Punjabi","director","Rakesh Mehta","Ajj De Ranjhe","2012","images/rakesh_mehta.jpg","romantic_drama");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Surinder Singh","Angrej","2015","images/surinder_singh.jpg","romantic"),
("Punjabi","director","Surinder Singh","Angrej 
2","2017","images/surinder_singh.jpg","romantic_comedy");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","producer","Mithu Bawa","Mar Gaye Oye Loko","2018","images/mithu_bawa.jpg","comedy"),
("Punjabi","producer","Mithu Bawa","Aaja Mexico Challiye","2022","images/mithu_bawa.jpg","drama");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","director","Dheeraj Rattan","Sikander 2","2019","images/dheeraj_rattan.jpg","action_drama"),
("Punjabi","director","Dheeraj Rattan","Kade Dade Diyan Kade Pote Diyan","2023","images/dheeraj_rattan.jpg","comedy_drama");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","producer","Vikram Grover","Jatt & Juliet","2012","images/vikram_grover.jpg","romantic_comedy"),
("Punjabi","producer","Vikram Grover","Jatt & Juliet 2","2013","images/vikram_grover.jpg","romantic_comedy"),
("Punjabi","producer","Vikram Grover","Punjab 1984","2014","images/vikram_grover.jpg","drama"),
("Punjabi","producer","Vikram Grover","Qismat","2018","images/vikram_grover.jpg","romantic");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","producer","Gurinder Singh","Angrej","2015","images/gurinder_singh.jpg","romantic"),
("Punjabi","producer","Gurinder Singh","Love Punjab","2016","images/gurinder_singh.jpg","family_drama");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Punjabi","producer","Sharan Art","Angrej","2015","images/sharan_art.jpg","romantic"),
("Punjabi","producer","Sharan Art","Angrej 2","2017","images/sharan_art.jpg","romantic_comedy"),
("Punjabi","producer","Sharan Art","Lahoriye","2017","images/sharan_art.jpg","romantic_drama"),
("Punjabi","producer","Sharan Art","Love Punjab","2016","images/sharan_art.jpg","family_drama");

INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Anubhav Mohanty","I Love You","2004","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Sathire","2004","images/anubhav.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","hero","Anubhav Mohanty","Balunga Toka","2011","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Something Something","2012","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Something Something 2","2014","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Mo Duniya Tu Hi Tu","2013","images/anubhav.jpg","romantic"),

-- 🔹 Action & Mass Entertainers
("Odia","hero","Anubhav Mohanty","Abhimanyu","2016","images/anubhav.jpg","action"),
("Odia","hero","Anubhav Mohanty","Prem Kumar","2016","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Sister Sridevi","2017","images/anubhav.jpg","family"),

-- 🔹 Emotional & Social Films
("Odia","hero","Anubhav Mohanty","Baby","2016","images/anubhav.jpg","emotional"),
("Odia","hero","Anubhav Mohanty","Happy Lucky","2018","images/anubhav.jpg","comedy"),

-- 🔹 Recent Odia Movies
("Odia","hero","Anubhav Mohanty","Kemiti Kahibi Tate","2023","images/anubhav.jpg","romantic"),
("Odia","hero","Anubhav Mohanty","Daman","2022","images/anubhav.jpg","inspirational");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Babushan Mohanty","Romeo – The Lover Boy","2014","images/babushan.jpg","romantic"),
("Odia","hero","Babushan Mohanty","Something Something","2012","images/babushan.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","hero","Babushan Mohanty","Something Something 2","2014","images/babushan.jpg","romantic"),
("Odia","hero","Babushan Mohanty","Ishq Tu Hi Tu","2015","images/babushan.jpg","romantic"),
("Odia","hero","Babushan Mohanty","Chal Tike Dusta Heba","2016","images/babushan.jpg","family"),

-- 🔹 Action & Mass Entertainers
("Odia","hero","Babushan Mohanty","Abhimanyu","2016","images/babushan.jpg","action"),
("Odia","hero","Babushan Mohanty","Bhai Tanka Bhala Pae","2013","images/babushan.jpg","action"),

-- 🔹 Emotional & Social Films
("Odia","hero","Babushan Mohanty","Daman","2022","images/babushan.jpg","inspirational"),
("Odia","hero","Babushan Mohanty","Love in London","2011","images/babushan.jpg","romantic"),

-- 🔹 Recent Odia Movies
("Odia","hero","Babushan Mohanty","Prateekshya","2023","images/babushan.jpg","emotional"),
("Odia","hero","Babushan Mohanty","Local Toka Love Chokha","2023","images/babushan.jpg","romantic");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Sabyasachi Mishra","Pagala Premi","2007","images/sabyasachi.jpg","romantic"),
("Odia","hero","Sabyasachi Mishra","Mu Eka Tumara","2013","images/sabyasachi.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","hero","Sabyasachi Mishra","Pilata Bigidigala","2015","images/sabyasachi.jpg","family"),
("Odia","hero","Sabyasachi Mishra","Bye Bye Dubai","2018","images/sabyasachi.jpg","family"),
("Odia","hero","Sabyasachi Mishra","This is Maya Re Baya","2020","images/sabyasachi.jpg","romantic"),

-- 🔹 Action & Social Films
("Odia","hero","Sabyasachi Mishra","Daha Balunga","2010","images/sabyasachi.jpg","action"),
("Odia","hero","Sabyasachi Mishra","Biju Babu","2018","images/sabyasachi.jpg","patriotic"),

-- 🔹 Emotional & Biographical Roles
("Odia","hero","Sabyasachi Mishra","Sathi Sabu Sathi","2017","images/sabyasachi.jpg","emotional"),
("Odia","hero","Sabyasachi Mishra","Damayanthi","2019","images/sabyasachi.jpg","emotional"),

-- 🔹 Recent Odia Movies
("Odia","hero","Sabyasachi Mishra","Pushkara","2023","images/sabyasachi.jpg","family"),
("Odia","hero","Sabyasachi Mishra","Local Toka Love Chokha","2023","images/sabyasachi.jpg","romantic");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Arindam Roy","Prema Rutu Asila Re","2009","images/arindam.jpg","romantic"),
("Odia","hero","Arindam Roy","Mu Eka Tumara","2013","images/arindam.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","hero","Arindam Roy","Ishq Tu Hi Tu","2015","images/arindam.jpg","romantic"),
("Odia","hero","Arindam Roy","Shapath","2015","images/arindam.jpg","action"),
("Odia","hero","Arindam Roy","Premare Premare","2016","images/arindam.jpg","romantic"),

-- 🔹 Action & Mass Entertainers
("Odia","hero","Arindam Roy","Abhimanyu","2016","images/arindam.jpg","action"),
("Odia","hero","Arindam Roy","Tiger","2017","images/arindam.jpg","action"),

-- 🔹 Emotional & Social Films
("Odia","hero","Arindam Roy","Biju Babu","2018","images/arindam.jpg","patriotic"),
("Odia","hero","Arindam Roy","Tike Tike Achinha Tu","2018","images/arindam.jpg","romantic"),

-- 🔹 Recent Odia Movies
("Odia","hero","Arindam Roy","Prateekshya","2023","images/arindam.jpg","emotional"),
("Odia","hero","Arindam Roy","Local Toka Love Chokha","2023","images/arindam.jpg","romantic");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Amlan Das","Target","2010","images/amlan.jpg","action"),
("Odia","hero","Amlan Das","Ishq Tu Hi Tu","2015","images/amlan.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Odia","hero","Amlan Das","Golapi Golapi","2017","images/amlan.jpg","romantic"),
("Odia","hero","Amlan Das","Hey Prabhu Dekha De","2016","images/amlan.jpg","romantic"),
("Odia","hero","Amlan Das","I Love You","2019","images/amlan.jpg","romantic"),

-- 🔹 Action & Thriller Roles
("Odia","hero","Amlan Das","Daman","2022","images/amlan.jpg","inspirational"),
("Odia","hero","Amlan Das","Agent Vinod","2023","images/amlan.jpg","action"),

-- 🔹 Recent Odia Movies
("Odia","hero","Amlan Das","Pushkara","2023","images/amlan.jpg","family"),
("Odia","hero","Amlan Das","Local Toka Love Chokha","2023","images/amlan.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Classic Films
("Odia","hero","Siddhanta Mahapatra","Suna Panjuri","1995","images/siddhanta.jpg","family"),
("Odia","hero","Siddhanta Mahapatra","Sahara Jaluchi","1998","images/siddhanta.jpg","emotional"),

-- 🔹 Popular Romantic & Family Films
("Odia","hero","Siddhanta Mahapatra","Samaya Kheluchi Chaka Bhaunri","2002","images/siddhanta.jpg","romantic"),
("Odia","hero","Siddhanta Mahapatra","To Akhire Mun","2006","images/siddhanta.jpg","romantic"),
("Odia","hero","Siddhanta Mahapatra","Dhauli Express","2007","images/siddhanta.jpg","romantic"),

-- 🔹 Action & Mass Entertainers
("Odia","hero","Siddhanta Mahapatra","Rakhi Bhijigala Akhire Luha","2009","images/siddhanta.jpg","action"),
("Odia","hero","Siddhanta Mahapatra","Babu I Love You","2010","images/siddhanta.jpg","romantic"),
("Odia","hero","Siddhanta Mahapatra","Pagala Karichi Paunji Tora","2014","images/siddhanta.jpg","romantic"),

-- 🔹 Social & Emotional Roles
("Odia","hero","Siddhanta Mahapatra","Puja Phula","2008","images/siddhanta.jpg","family"),
("Odia","hero","Siddhanta Mahapatra","Chandini I Miss You","2011","images/siddhanta.jpg","emotional"),

-- 🔹 Recent Odia Movies
("Odia","hero","Siddhanta Mahapatra","Tora Dine Ku Mora Dine","2016","images/siddhanta.jpg","family"),
("Odia","hero","Siddhanta Mahapatra","Prateekshya","2023","images/siddhanta.jpg","emotional");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Notable Roles
("Odia","hero","Manoj Mishra","Tu Eka Aama Saha Bharasa","2007","images/manoj.jpg","emotional"),
("Odia","hero","Manoj Mishra","Mate Bohu Kari Nei Ja","2011","images/manoj.jpg","family"),

-- 🔹 Popular Social & Family Films
("Odia","hero","Manoj Mishra","Biju Babu","2018","images/manoj.jpg","patriotic"),
("Odia","hero","Manoj Mishra","Daman","2022","images/manoj.jpg","inspirational"),
("Odia","hero","Manoj Mishra","Prateekshya","2023","images/manoj.jpg","emotional"),

-- 🔹 Villain-to-Lead / Strong Character Roles
("Odia","hero","Manoj Mishra","Mu Eka Tumara","2013","images/manoj.jpg","romantic"),
("Odia","hero","Manoj Mishra","Shapath","2015","images/manoj.jpg","action"),
("Odia","hero","Manoj Mishra","Abhimanyu","2016","images/manoj.jpg","action"),

-- 🔹 Recent Odia Movies
("Odia","hero","Manoj Mishra","Local Toka Love Chokha","2023","images/manoj.jpg","romantic"),
("Odia","hero","Manoj Mishra","Pushkara","2023","images/manoj.jpg","family");












INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Akash Das Nayak","Target","2010","images/akash.jpg","action"),
("Odia","hero","Akash Das Nayak","Aashiq Toka","2014","images/akash.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Odia","hero","Akash Das Nayak","Golapi Golapi","2017","images/akash.jpg","romantic"),
("Odia","hero","Akash Das Nayak","Hey Prabhu Dekha De","2016","images/akash.jpg","romantic"),
("Odia","hero","Akash Das Nayak","I Love You","2019","images/akash.jpg","romantic"),

-- 🔹 Action & Mass Entertainers
("Odia","hero","Akash Das Nayak","Abhimanyu","2016","images/akash.jpg","action"),
("Odia","hero","Akash Das Nayak","Shapath","2015","images/akash.jpg","action"),

-- 🔹 Emotional & Social Films
("Odia","hero","Akash Das Nayak","Biju Babu","2018","images/akash.jpg","patriotic"),
("Odia","hero","Akash Das Nayak","Prateekshya","2023","images/akash.jpg","emotional"),

-- 🔹 Recent Odia Movies
("Odia","hero","Akash Das Nayak","Pushkara","2023","images/akash.jpg","family"),
("Odia","hero","Akash Das Nayak","Local Toka Love Chokha","2023","images/akash.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Sambit Acharya","Mu Eka Tumara","2013","images/sambit.jpg","romantic"),
("Odia","hero","Sambit Acharya","Jabardast Premika","2017","images/sambit.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Odia","hero","Sambit Acharya","Golapi Golapi","2017","images/sambit.jpg","romantic"),
("Odia","hero","Sambit Acharya","This Is Maya Re Baya","2020","images/sambit.jpg","romantic"),

-- 🔹 Comedy & Family Entertainers
("Odia","hero","Sambit Acharya","Bye Bye Dubai","2018","images/sambit.jpg","family"),
("Odia","hero","Sambit Acharya","Tu Mo Love Story","2017","images/sambit.jpg","romantic"),

-- 🔹 Action & Social Roles
("Odia","hero","Sambit Acharya","Shapath","2015","images/sambit.jpg","action"),
("Odia","hero","Sambit Acharya","Biju Babu","2018","images/sambit.jpg","patriotic"),

-- 🔹 Recent Odia Movies
("Odia","hero","Sambit Acharya","Pushkara","2023","images/sambit.jpg","family"),
("Odia","hero","Sambit Acharya","Prateekshya","2023","images/sambit.jpg","emotional");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","hero","Shailendra Samantaray","Tu Mo Love Story","2015","images/shailendra.jpg","romantic"),
("Odia","hero","Shailendra Samantaray","Golapi Golapi","2017","images/shailendra.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Odia","hero","Shailendra Samantaray","I Love You","2019","images/shailendra.jpg","romantic"),
("Odia","hero","Shailendra Samantaray","This Is Maya Re Baya","2020","images/shailendra.jpg","romantic"),

-- 🔹 Action & Social Roles
("Odia","hero","Shailendra Samantaray","Abhimanyu","2016","images/shailendra.jpg","action"),
("Odia","hero","Shailendra Samantaray","Shapath","2015","images/shailendra.jpg","action"),

-- 🔹 Family & Emotional Films
("Odia","hero","Shailendra Samantaray","Bye Bye Dubai","2018","images/shailendra.jpg","family"),
("Odia","hero","Shailendra Samantaray","Biju Babu","2018","images/shailendra.jpg","patriotic"),

-- 🔹 Recent Odia Movies
("Odia","hero","Shailendra Samantaray","Prateekshya","2023","images/shailendra.jpg","emotional"),
("Odia","hero","Shailendra Samantaray","Pushkara","2023","images/shailendra.jpg","family");











INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Barsha Priyadarshini","Baazi","2005","images/barsha.jpg","romantic"),
("Odia","heroine","Barsha Priyadarshini","Mu Tate Love Karuchi","2007","images/barsha.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Barsha Priyadarshini","Mate Ta Love Helare","2008","images/barsha.jpg","romantic"),
("Odia","heroine","Barsha Priyadarshini","To Akhire Mun","2006","images/barsha.jpg","romantic"),
("Odia","heroine","Barsha Priyadarshini","Bande Utkala Janani","2008","images/barsha.jpg","patriotic"),

-- 🔹 Action & Mass Entertainers
("Odia","heroine","Barsha Priyadarshini","Balunga Toka","2011","images/barsha.jpg","romantic"),
("Odia","heroine","Barsha Priyadarshini","Chocolate","2013","images/barsha.jpg","action"),
("Odia","heroine","Barsha Priyadarshini","Hero","2015","images/barsha.jpg","action"),

-- 🔹 Emotional & Social Films
("Odia","heroine","Barsha Priyadarshini","Prem Rogi","2009","images/barsha.jpg","emotional"),
("Odia","heroine","Barsha Priyadarshini","Sister Sridevi","2017","images/barsha.jpg","family"),

-- 🔹 Recent Odia Movies
("Odia","heroine","Barsha Priyadarshini","Daman","2022","images/barsha.jpg","inspirational"),
("Odia","heroine","Barsha Priyadarshini","Prateekshya","2023","images/barsha.jpg","emotional");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Archita Sahu","Mun Ekala Tu","2013","images/archita.jpg","romantic"),
("Odia","heroine","Archita Sahu","ACP Sagarika","2013","images/archita.jpg","action"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Archita Sahu","Chocolate","2013","images/archita.jpg","romantic"),
("Odia","heroine","Archita Sahu","Daha Balunga","2010","images/archita.jpg","action"),
("Odia","heroine","Archita Sahu","Mo Duniya Tu Hi Tu","2013","images/archita.jpg","romantic"),

-- 🔹 Strong & Female-Centric Roles
("Odia","heroine","Archita Sahu","Durgamati","2016","images/archita.jpg","thriller"),
("Odia","heroine","Archita Sahu","Tike Tike Achinha Tu","2018","images/archita.jpg","romantic"),

-- 🔹 Emotional & Social Films
("Odia","heroine","Archita Sahu","Champion of the World","2019","images/archita.jpg","inspirational"),
("Odia","heroine","Archita Sahu","Pabitra Papi","2021","images/archita.jpg","emotional"),

-- 🔹 Recent Odia Movies
("Odia","heroine","Archita Sahu","Daman","2022","images/archita.jpg","inspirational"),
("Odia","heroine","Archita Sahu","Prateekshya","2023","images/archita.jpg","emotional");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Elina Samantray","Ishq Tu Hi Tu","2015","images/elina.jpg","romantic"),
("Odia","heroine","Elina Samantray","Jouthi Tu Seithi Mu","2018","images/elina.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Elina Samantray","Abhimanyu","2016","images/elina.jpg","action"),
("Odia","heroine","Elina Samantray","Tokata Fasigala","2018","images/elina.jpg","romantic"),
("Odia","heroine","Elina Samantray","Golapi Golapi","2017","images/elina.jpg","romantic"),

-- 🔹 Comedy & Entertainment
("Odia","heroine","Elina Samantray","Happy Lucky","2018","images/elina.jpg","comedy"),
("Odia","heroine","Elina Samantray","Chal Tike Dusta Heba","2016","images/elina.jpg","family"),

-- 🔹 Emotional & Social Roles
("Odia","heroine","Elina Samantray","Local Toka Love Chokha","2023","images/elina.jpg","romantic"),
("Odia","heroine","Elina Samantray","Prateekshya","2023","images/elina.jpg","emotional"),
("Odia","heroine","Elina Samantray","Daman","2022","images/elina.jpg","inspirational");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Riya Dey","Ishq Tu Hi Tu","2015","images/riya.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Odia","heroine","Riya Dey","Golapi Golapi","2017","images/riya.jpg","romantic"),
("Odia","heroine","Riya Dey","Tokata Fasigala","2018","images/riya.jpg","romantic"),
("Odia","heroine","Riya Dey","Jouthi Tu Seithi Mu","2018","images/riya.jpg","romantic"),

-- 🔹 Family & Comedy Entertainers
("Odia","heroine","Riya Dey","Happy Lucky","2018","images/riya.jpg","comedy"),
("Odia","heroine","Riya Dey","Bye Bye Dubai","2018","images/riya.jpg","family"),

-- 🔹 Action & Social Roles
("Odia","heroine","Riya Dey","Abhimanyu","2016","images/riya.jpg","action"),
("Odia","heroine","Riya Dey","Biju Babu","2018","images/riya.jpg","patriotic"),

-- 🔹 Recent Odia Movies
("Odia","heroine","Riya Dey","Local Toka Love Chokha","2023","images/riya.jpg","romantic"),
("Odia","heroine","Riya Dey","Prateekshya","2023","images/riya.jpg","emotional");











INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Lipsa Mishra","Mu Eka Tumara","2013","images/lipsa.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Lipsa Mishra","Golapi Golapi","2017","images/lipsa.jpg","romantic"),
("Odia","heroine","Lipsa Mishra","Bye Bye Dubai","2018","images/lipsa.jpg","family"),
("Odia","heroine","Lipsa Mishra","Tokata Fasigala","2018","images/lipsa.jpg","romantic"),

-- 🔹 Comedy & Youth Roles
("Odia","heroine","Lipsa Mishra","Happy Lucky","2018","images/lipsa.jpg","comedy"),
("Odia","heroine","Lipsa Mishra","This Is Maya Re Baya","2020","images/lipsa.jpg","romantic"),

-- 🔹 Emotional & Social Films
("Odia","heroine","Lipsa Mishra","Biju Babu","2018","images/lipsa.jpg","patriotic"),
("Odia","heroine","Lipsa Mishra","Prateekshya","2023","images/lipsa.jpg","emotional"),
("Odia","heroine","Lipsa Mishra","Local Toka Love Chokha","2023","images/lipsa.jpg","romantic");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Jhilik Bhattacharjee","Mu Eka Tumara","2013","images/jhilik.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Jhilik Bhattacharjee","Golapi Golapi","2017","images/jhilik.jpg","romantic"),
("Odia","heroine","Jhilik Bhattacharjee","Bye Bye Dubai","2018","images/jhilik.jpg","family"),
("Odia","heroine","Jhilik Bhattacharjee","Tokata Fasigala","2018","images/jhilik.jpg","romantic"),

-- 🔹 Comedy & Youth Roles
("Odia","heroine","Jhilik Bhattacharjee","Happy Lucky","2018","images/jhilik.jpg","comedy"),
("Odia","heroine","Jhilik Bhattacharjee","This Is Maya Re Baya","2020","images/jhilik.jpg","romantic"),

-- 🔹 Emotional & Social Films
("Odia","heroine","Jhilik Bhattacharjee","Biju Babu","2018","images/jhilik.jpg","patriotic"),
("Odia","heroine","Jhilik Bhattacharjee","Prateekshya","2023","images/jhilik.jpg","emotional"),
("Odia","heroine","Jhilik Bhattacharjee","Local Toka Love Chokha","2023","images/jhilik.jpg","romantic");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Notable Roles
("Odia","heroine","Pinky Priyadarshini","Balunga Toka","2011","images/pinky.jpg","romantic"),
("Odia","heroine","Pinky Priyadarshini","Mu Eka Tumara","2013","images/pinky.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Pinky Priyadarshini","Golapi Golapi","2017","images/pinky.jpg","romantic"),
("Odia","heroine","Pinky Priyadarshini","Bye Bye Dubai","2018","images/pinky.jpg","family"),
("Odia","heroine","Pinky Priyadarshini","Tokata Fasigala","2018","images/pinky.jpg","romantic"),

-- 🔹 Comedy & Youth Entertainers
("Odia","heroine","Pinky Priyadarshini","Happy Lucky","2018","images/pinky.jpg","comedy"),
("Odia","heroine","Pinky Priyadarshini","This Is Maya Re Baya","2020","images/pinky.jpg","romantic"),

-- 🔹 Emotional & Social Films
("Odia","heroine","Pinky Priyadarshini","Biju Babu","2018","images/pinky.jpg","patriotic"),
("Odia","heroine","Pinky Priyadarshini","Prateekshya","2023","images/pinky.jpg","emotional"),
("Odia","heroine","Pinky Priyadarshini","Local Toka Love Chokha","2023","images/pinky.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Suryamayee Mohapatra","Biju Babu","2018","images/suryamayee.jpg","patriotic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Suryamayee Mohapatra","Local Toka Love Chokha","2023","images/suryamayee.jpg","romantic"),
("Odia","heroine","Suryamayee Mohapatra","Prateekshya","2023","images/suryamayee.jpg","emotional"),

-- 🔹 Strong & Social Roles
("Odia","heroine","Suryamayee Mohapatra","Daman","2022","images/suryamayee.jpg","inspirational"),
("Odia","heroine","Suryamayee Mohapatra","Pushkara","2023","images/suryamayee.jpg","family"),

-- 🔹 Recent & Notable Appearances
("Odia","heroine","Suryamayee Mohapatra","Mu Eka Tumara","2013","images/suryamayee.jpg","romantic"),
("Odia","heroine","Suryamayee Mohapatra","Golapi Golapi","2017","images/suryamayee.jpg","romantic");  






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Anu Choudhury","Manini","1999","images/anu.jpg","emotional"),
("Odia","heroine","Anu Choudhury","Paradeshi Chadhei","2000","images/anu.jpg","romantic"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Anu Choudhury","Sagar Ganga","2002","images/anu.jpg","family"),
("Odia","heroine","Anu Choudhury","Dharma Sahile Hela","2005","images/anu.jpg","romantic"),
("Odia","heroine","Anu Choudhury","Priya Mo Priya","2006","images/anu.jpg","romantic"),

-- 🔹 Emotional & Social Roles
("Odia","heroine","Anu Choudhury","Bhagya Chakra","2008","images/anu.jpg","emotional"),
("Odia","heroine","Anu Choudhury","Pabitra Bandhan","2011","images/anu.jpg","family"),

-- 🔹 Comeback & Recent Films
("Odia","heroine","Anu Choudhury","Kuhudi","2023","images/anu.jpg","thriller"),
("Odia","heroine","Anu Choudhury","Prateekshya","2023","images/anu.jpg","emotional");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Odia","heroine","Tamanna Vyas","Super Michhua","2015","images/tamanna.jpg","romantic"),
("Odia","heroine","Tamanna Vyas","Abhimanyu","2016","images/tamanna.jpg","action"),

-- 🔹 Popular Romantic & Family Films
("Odia","heroine","Tamanna Vyas","Shapath","2015","images/tamanna.jpg","action"),
("Odia","heroine","Tamanna Vyas","Ishq Tu Hi Tu","2015","images/tamanna.jpg","romantic"),
("Odia","heroine","Tamanna Vyas","Sister Sridevi","2017","images/tamanna.jpg","family"),

-- 🔹 Comedy & Entertainment
("Odia","heroine","Tamanna Vyas","Happy Lucky","2018","images/tamanna.jpg","comedy"),
("Odia","heroine","Tamanna Vyas","Bye Bye Dubai","2018","images/tamanna.jpg","family"),

-- 🔹 Emotional & Social Roles
("Odia","heroine","Tamanna Vyas","Biju Babu","2018","images/tamanna.jpg","patriotic"),
("Odia","heroine","Tamanna Vyas","Prateekshya","2023","images/tamanna.jpg","emotional"),

-- 🔹 Recent Odia Movies
("Odia","heroine","Tamanna Vyas","Local Toka Love Chokha","2023","images/tamanna.jpg","romantic");



INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu / Pakistan)
("Urdu","hero","Ali Zafar","Khuda Kay Liye","2007","images/alizafar.jpg","social"),

-- 🔹 Popular Urdu Films
("Urdu","hero","Ali Zafar","Teefa in Trouble","2018","images/alizafar.jpg","action"),

-- 🔹 Romantic & Comedy Roles
("Urdu","hero","Ali Zafar","London, Paris, New York","2012","images/alizafar.jpg","romantic"),
("Urdu","hero","Ali Zafar","Mere Brother Ki Dulhan","2011","images/alizafar.jpg","romantic"),
("Urdu","hero","Ali Zafar","Chashme Baddoor","2013","images/alizafar.jpg","comedy"),

-- 🔹 Social & Family Films
("Urdu","hero","Ali Zafar","Dear Zindagi","2016","images/alizafar.jpg","family"),
("Urdu","hero","Ali Zafar","Total Siyapaa","2014","images/alizafar.jpg","romantic"),

-- 🔹 Recent / International
("Urdu","hero","Ali Zafar","Teefa in Trouble 2","2024","images/alizafar.jpg","action");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","hero","Faisal Qureshi","Boota from Toba Tek Singh","2005","images/faisal.jpg","romantic"),
("Urdu","hero","Faisal Qureshi","Bashar Momin","2014","images/faisal.jpg","thriller"),

-- 🔹 Popular Social & Family Projects
("Urdu","hero","Faisal Qureshi","Main Abdul Qadir Hoon","2012","images/faisal.jpg","social"),
("Urdu","hero","Faisal Qureshi","Meri Zaat Zarra-e-Benishan","2009","images/faisal.jpg","emotional"),
("Urdu","hero","Faisal Qureshi","Qaid-e-Tanhai","2010","images/faisal.jpg","family"),

-- 🔹 Thriller & Dark Roles
("Urdu","hero","Faisal Qureshi","Muqaddar","2020","images/faisal.jpg","thriller"),
("Urdu","hero","Faisal Qureshi","Fitoor","2021","images/faisal.jpg","psychological"),

-- 🔹 Recent Urdu Projects
("Urdu","hero","Faisal Qureshi","Khaie","2024","images/faisal.jpg","thriller"),
("Urdu","hero","Faisal Qureshi","Jafaa","2023","images/faisal.jpg","social");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","hero","Danish Taimoor","Rehaai","2013","images/danish.jpg","romantic"),
("Urdu","hero","Danish Taimoor","Ab Dekh Khuda Kya Karta Hai","2018","images/danish.jpg","thriller"),

-- 🔹 Popular Romantic & Family Projects
("Urdu","hero","Danish Taimoor","Ibn-e-Habib","2022","images/danish.jpg","social"),
("Urdu","hero","Danish Taimoor","Kaisi Teri Khudgarzi","2022","images/danish.jpg","romantic"),
("Urdu","hero","Danish Taimoor","Mann Mast Malang","2022","images/danish.jpg","romantic"),

-- 🔹 Action & Crime Based Roles
("Urdu","hero","Danish Taimoor","Deewangi","2019","images/danish.jpg","psychological"),
("Urdu","hero","Danish Taimoor","Ishq Hai","2021","images/danish.jpg","romantic"),

-- 🔹 Recent Urdu Projects
("Urdu","hero","Danish Taimoor","Jafaa","2023","images/danish.jpg","social"),
("Urdu","hero","Danish Taimoor","Rah-e-Junoon","2024","images/danish.jpg","romantic");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu)
("Urdu","hero","Imran Abbas","Khuda Aur Mohabbat","2011","images/imran.jpg","romantic"),
("Urdu","hero","Imran Abbas","Dil-e-Muztar","2013","images/imran.jpg","romantic"),

-- 🔹 Popular Romantic & Social Projects
("Urdu","hero","Imran Abbas","Shehr-e-Ajnabi","2014","images/imran.jpg","romantic"),
("Urdu","hero","Imran Abbas","Tum Kon Piya","2016","images/imran.jpg","romantic"),
("Urdu","hero","Imran Abbas","Alvida","2015","images/imran.jpg","emotional"),

-- 🔹 Thriller & Dark Roles
("Urdu","hero","Imran Abbas","Mohabbat Tumse Nafrat Hai","2017","images/imran.jpg","psychological"),
("Urdu","hero","Imran Abbas","Koi Chand Rakh","2018","images/imran.jpg","romantic"),

-- 🔹 Recent & Strong Performances
("Urdu","hero","Imran Abbas","Pehchan","2022","images/imran.jpg","social"),
("Urdu","hero","Imran Abbas","Ghair","2023","images/imran.jpg","thriller"),
("Urdu","hero","Imran Abbas","Zulm","2024","images/imran.jpg","social");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu Dramas / Films)
("Urdu","hero","Ahad Raza Mir","Yaqeen Ka Safar","2017","images/ahad.jpg","romantic"),
("Urdu","hero","Ahad Raza Mir","Aangan","2018","images/ahad.jpg","family"),

-- 🔹 Popular Romantic & Social Projects
("Urdu","hero","Ahad Raza Mir","Ehd-e-Wafa","2019","images/ahad.jpg","patriotic"),
("Urdu","hero","Ahad Raza Mir","Yeh Dil Mera","2019","images/ahad.jpg","thriller"),

-- 🔹 Critically Acclaimed Roles
("Urdu","hero","Ahad Raza Mir","Hum Tum","2022","images/ahad.jpg","romantic"),
("Urdu","hero","Ahad Raza Mir","Aik Hai Nigar","2023","images/ahad.jpg","biographical"),

-- 🔹 International / Recent Projects
("Urdu","hero","Ahad Raza Mir","Resident Evil: Welcome to Raccoon City","2021","images/ahad.jpg","horror"),
("Urdu","hero","Ahad Raza Mir","Jo Bachay Hain Sang Samait Lo","2024","images/ahad.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu Dramas / Films)
("Urdu","hero","Bilal Abbas Khan","O Rangreza","2017","images/bilal.jpg","romantic"),
("Urdu","hero","Bilal Abbas Khan","Balaa","2018","images/bilal.jpg","psychological"),

-- 🔹 Popular Romantic & Social Projects
("Urdu","hero","Bilal Abbas Khan","Cheekh","2019","images/bilal.jpg","thriller"),
("Urdu","hero","Bilal Abbas Khan","Pyar Ke Sadqay","2020","images/bilal.jpg","romantic"),
("Urdu","hero","Bilal Abbas Khan","Ibn-e-Habib","2022","images/bilal.jpg","social"),

-- 🔹 Action & Crime Based Roles
("Urdu","hero","Bilal Abbas Khan","Jalaibee","2015","images/bilal.jpg","crime"),
("Urdu","hero","Bilal Abbas Khan","Dunk","2020","images/bilal.jpg","social"),

-- 🔹 Critically Acclaimed
("Urdu","hero","Bilal Abbas Khan","Ishq Murshid","2023","images/bilal.jpg","romantic"),
("Urdu","hero","Bilal Abbas Khan","Khaie","2024","images/bilal.jpg","thriller");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu / Pakistan)
("Urdu","heroine","Mahira Khan","Bol","2011","images/mahira.jpg","social"),
("Urdu","heroine","Mahira Khan","Humsafar","2011","images/mahira.jpg","romantic"),
("Urdu","heroine","Mahira Khan","Zindagi Gulzar Hai","2012","images/mahira.jpg","romantic"),

-- 🔹 Popular Urdu Films
("Urdu","heroine","Mahira Khan","Bin Roye","2015","images/mahira.jpg","emotional"),
("Urdu","heroine","Mahira Khan","Ho Mann Jahaan","2016","images/mahira.jpg","romantic"),
("Urdu","heroine","Mahira Khan","7 Din Mohabbat In","2018","images/mahira.jpg","romantic"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Mahira Khan","Superstar","2019","images/mahira.jpg","emotional"),
("Urdu","heroine","Mahira Khan","Quaid-e-Azam Zindabad","2022","images/mahira.jpg","patriotic"),

-- 🔹 Recent / International
("Urdu","heroine","Mahira Khan","Aik Hai Nigar","2023","images/mahira.jpg","biographical"),
("Urdu","heroine","Mahira Khan","The Legend of Maula Jatt","2022","images/mahira.jpg","action");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","hero","Shaan Shahid","Bulandi","1990","images/shaan.jpg","action"),
("Urdu","hero","Shaan Shahid","Dupatta Jal Raha Hai","1998","images/shaan.jpg","romantic"),

-- 🔹 Popular Action & Romantic Films
("Urdu","hero","Shaan Shahid","Khuda Kay Liye","2007","images/shaan.jpg","social"),
("Urdu","hero","Shaan Shahid","Waar","2013","images/shaan.jpg","action"),
("Urdu","hero","Shaan Shahid","Yalghaar","2017","images/shaan.jpg","patriotic"),

-- 🔹 Romantic & Drama Films
("Urdu","hero","Shaan Shahid","Zarrar","2022","images/shaan.jpg","action"),
("Urdu","hero","Shaan Shahid","Arth – The Destination","2021","images/shaan.jpg","romantic"),

-- 🔹 Classic & Social Roles
("Urdu","hero","Shaan Shahid","Ishq Khuda","2013","images/shaan.jpg","romantic"),
("Urdu","hero","Shaan Shahid","Moor","2015","images/shaan.jpg","emotional"),

-- 🔹 Recent Urdu Movies
("Urdu","hero","Shaan Shahid","Ghabrana Nahi Hai","2022","images/shaan.jpg","comedy"),
("Urdu","hero","Shaan Shahid","The Legend of Maula Jatt","2022","images/shaan.jpg","action");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","hero","Humayun Saeed","Inteha","1999","images/humayun.jpg","romantic"),
("Urdu","hero","Humayun Saeed","Mehndi","2003","images/humayun.jpg","family"),

-- 🔹 Popular Urdu Films
("Urdu","hero","Humayun Saeed","Khamosh Raho","2004","images/humayun.jpg","thriller"),
("Urdu","hero","Humayun Saeed","Ishq Khuda","2013","images/humayun.jpg","romantic"),
("Urdu","hero","Humayun Saeed","Jawani Phir Nahi Ani","2015","images/humayun.jpg","comedy"),
("Urdu","hero","Humayun Saeed","Jawani Phir Nahi Ani 2","2018","images/humayun.jpg","comedy"),

-- 🔹 Action & Social Films
("Urdu","hero","Humayun Saeed","Punjab Nahi Jaungi","2017","images/humayun.jpg","romantic"),
("Urdu","hero","Humayun Saeed","London Nahi Jaunga","2022","images/humayun.jpg","romantic"),

-- 🔹 Recent & Critically Noted
("Urdu","hero","Humayun Saeed","Bin Roye","2015","images/humayun.jpg","emotional"),
("Urdu","hero","Humayun Saeed","The Crown","2024","images/humayun.jpg","drama");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Pakistan / Urdu)
("Urdu","hero","Fawad Khan","Khuda Kay Liye","2007","images/fawad.jpg","emotional"),
("Urdu","hero","Fawad Khan","Bol","2011","images/fawad.jpg","social"),

-- 🔹 Popular Urdu Films
("Urdu","hero","Fawad Khan","Zindagi Gulzar Hai","2012","images/fawad.jpg","romantic"),
("Urdu","hero","Fawad Khan","Humsafar","2011","images/fawad.jpg","romantic"),

-- 🔹 Big Screen Success
("Urdu","hero","Fawad Khan","Khoobsurat","2014","images/fawad.jpg","romantic"),
("Urdu","hero","Fawad Khan","Kapoor & Sons","2016","images/fawad.jpg","family"),
("Urdu","hero","Fawad Khan","Ae Dil Hai Mushkil","2016","images/fawad.jpg","romantic"),

-- 🔹 Recent & Web Projects
("Urdu","hero","Fawad Khan","The Legend of Maula Jatt","2022","images/fawad.jpg","action"),
("Urdu","hero","Fawad Khan","Barzakh","2024","images/fawad.jpg","drama");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Urdu / Pakistan)
("Urdu","heroine","Mahira Khan","Bol","2011","images/mahira.jpg","social"),
("Urdu","heroine","Mahira Khan","Humsafar","2011","images/mahira.jpg","romantic"),
("Urdu","heroine","Mahira Khan","Zindagi Gulzar Hai","2012","images/mahira.jpg","romantic"),

-- 🔹 Popular Urdu Films
("Urdu","heroine","Mahira Khan","Bin Roye","2015","images/mahira.jpg","emotional"),
("Urdu","heroine","Mahira Khan","Ho Mann Jahaan","2016","images/mahira.jpg","romantic"),
("Urdu","heroine","Mahira Khan","7 Din Mohabbat In","2018","images/mahira.jpg","romantic"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Mahira Khan","Superstar","2019","images/mahira.jpg","emotional"),
("Urdu","heroine","Mahira Khan","Quaid-e-Azam Zindabad","2022","images/mahira.jpg","patriotic"),

-- 🔹 Recent & Big Projects
("Urdu","heroine","Mahira Khan","The Legend of Maula Jatt","2022","images/mahira.jpg","action"),
("Urdu","heroine","Mahira Khan","Aik Hai Nigar","2023","images/mahira.jpg","biographical");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Sajal Aly","Mehmoodabad Ki Malkain","2011","images/sajal.jpg","family"),
("Urdu","heroine","Sajal Aly","Yakeen Ka Safar","2017","images/sajal.jpg","romantic"),

-- 🔹 Popular Romantic & Emotional Projects
("Urdu","heroine","Sajal Aly","Zindagi Kitni Haseen Hay","2016","images/sajal.jpg","romantic"),
("Urdu","heroine","Sajal Aly","Mom","2017","images/sajal.jpg","thriller"),
("Urdu","heroine","Sajal Aly","Alif","2019","images/sajal.jpg","spiritual"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Sajal Aly","O Rangreza","2017","images/sajal.jpg","emotional"),
("Urdu","heroine","Sajal Aly","Sinf-e-Aahan","2021","images/sajal.jpg","patriotic"),

-- 🔹 Recent & Critically Acclaimed
("Urdu","heroine","Sajal Aly","Khel Khel Mein","2021","images/sajal.jpg","patriotic"),
("Urdu","heroine","Sajal Aly","Ibn-e-Habib","2022","images/sajal.jpg","social"),
("Urdu","heroine","Sajal Aly","The Pink Shirt","2024","images/sajal.jpg","romantic");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Hania Aamir","Janaan","2016","images/hania.jpg","romantic"),
("Urdu","heroine","Hania Aamir","Titli","2017","images/hania.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Projects
("Urdu","heroine","Hania Aamir","Ishqiya","2020","images/hania.jpg","romantic"),
("Urdu","heroine","Hania Aamir","Anaa","2019","images/hania.jpg","romantic"),
("Urdu","heroine","Hania Aamir","Dil Ruba","2020","images/hania.jpg","romantic"),

-- 🔹 Comedy & Family Entertainers
("Urdu","heroine","Hania Aamir","Parde Mein Rehne Do","2022","images/hania.jpg","family"),
("Urdu","heroine","Hania Aamir","Mere Humsafar","2022","images/hania.jpg","romantic"),

-- 🔹 Emotional & Social Roles
("Urdu","heroine","Hania Aamir","Sinf-e-Aahan","2021","images/hania.jpg","patriotic"),
("Urdu","heroine","Hania Aamir","Mujhe Pyaar Hua Tha","2023","images/hania.jpg","emotional"),

-- 🔹 Recent Projects
("Urdu","heroine","Hania Aamir","Kabhi Main Kabhi Tum","2024","images/hania.jpg","romantic");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),

-- 🔹 Popular & Critically Acclaimed
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),

-- 🔹 Strong Female-Centric Roles
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),

-- 🔹 Recent & Blockbusters
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Ayeza Khan","Tum Kon Piya","2016","images/ayeza.jpg","romantic"),
("Urdu","heroine","Ayeza Khan","Gul-e-Rana","2015","images/ayeza.jpg","romantic"),

-- 🔹 Popular Romantic & Family Projects
("Urdu","heroine","Ayeza Khan","Mere Paas Tum Ho","2019","images/ayeza.jpg","emotional"),
("Urdu","heroine","Ayeza Khan","Chaand Tara","2013","images/ayeza.jpg","family"),
("Urdu","heroine","Ayeza Khan","Mohabbat Tumse Nafrat Hai","2017","images/ayeza.jpg","romantic"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Ayeza Khan","Thora Sa Haq","2019","images/ayeza.jpg","emotional"),
("Urdu","heroine","Ayeza Khan","Laapata","2021","images/ayeza.jpg","social"),

-- 🔹 Recent Projects
("Urdu","heroine","Ayeza Khan","Mein","2023","images/ayeza.jpg","psychological"),
("Urdu","heroine","Ayeza Khan","Jafaa","2023","images/ayeza.jpg","social"),
("Urdu","heroine","Ayeza Khan","Humraaz","2024","images/ayeza.jpg","romantic");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),

-- 🔹 Critically Acclaimed
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),

-- 🔹 Strong Female-Centric Roles
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),

-- 🔹 Blockbusters & Recent
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Maya Ali","Aik Nai Cinderella","2014","images/maya.jpg","romantic"),
("Urdu","heroine","Maya Ali","Diyar-e-Dil","2015","images/maya.jpg","family"),

-- 🔹 Popular Romantic & Emotional Projects
("Urdu","heroine","Maya Ali","Mann Mayal","2016","images/maya.jpg","romantic"),
("Urdu","heroine","Maya Ali","Sanam","2016","images/maya.jpg","romantic"),
("Urdu","heroine","Maya Ali","Pehli Si Muhabbat","2021","images/maya.jpg","emotional"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Maya Ali","Teefa in Trouble","2018","images/maya.jpg","comedy"),
("Urdu","heroine","Maya Ali","Yunhi","2023","images/maya.jpg","social"),

-- 🔹 Recent Projects
("Urdu","heroine","Maya Ali","Jo Bichar Gaye","2021","images/maya.jpg","historical"),
("Urdu","heroine","Maya Ali","Jafaa","2023","images/maya.jpg","emotional");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),

-- 🔹 Critically Acclaimed
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),

-- 🔹 Strong Female-Centric Roles
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),

-- 🔹 Blockbusters & Recent
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Iqra Aziz","Suno Chanda","2018","images/iqra.jpg","comedy"),
("Urdu","heroine","Iqra Aziz","Ranjha Ranjha Kardi","2018","images/iqra.jpg","emotional"),

-- 🔹 Popular Romantic & Social Projects
("Urdu","heroine","Iqra Aziz","Khuda Aur Mohabbat 3","2021","images/iqra.jpg","romantic"),
("Urdu","heroine","Iqra Aziz","Jhooti","2019","images/iqra.jpg","social"),
("Urdu","heroine","Iqra Aziz","Qurban","2018","images/iqra.jpg","romantic"),

-- 🔹 Comedy & Youth Roles
("Urdu","heroine","Iqra Aziz","Suno Chanda 2","2019","images/iqra.jpg","comedy"),
("Urdu","heroine","Iqra Aziz","Aik Thi Laila","2017","images/iqra.jpg","romantic"),

-- 🔹 Recent Projects
("Urdu","heroine","Iqra Aziz","Burns Road Kay Romeo Juliet","2024","images/iqra.jpg","romantic"),
("Urdu","heroine","Iqra Aziz","Mannat Murad","2023","images/iqra.jpg","emotional");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Urdu","heroine","Mehwish Hayat","Insha’Allah","2009","images/mehwish.jpg","romantic"),
("Urdu","heroine","Mehwish Hayat","Miss Firefly","2013","images/mehwish.jpg","romantic"),

-- 🔹 Popular Urdu Films
("Urdu","heroine","Mehwish Hayat","Jawani Phir Nahi Ani","2015","images/mehwish.jpg","comedy"),
("Urdu","heroine","Mehwish Hayat","Actor in Law","2016","images/mehwish.jpg","comedy"),
("Urdu","heroine","Mehwish Hayat","Punjab Nahi Jaungi","2017","images/mehwish.jpg","romantic"),
("Urdu","heroine","Mehwish Hayat","Load Wedding","2018","images/mehwish.jpg","social"),

-- 🔹 Strong & Social Roles
("Urdu","heroine","Mehwish Hayat","Baaji","2019","images/mehwish.jpg","emotional"),
("Urdu","heroine","Mehwish Hayat","London Nahi Jaunga","2022","images/mehwish.jpg","romantic"),

-- 🔹 Recent / International
("Urdu","heroine","Mehwish Hayat","Ms. Marvel","2022","images/mehwish.jpg","action");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Urdu","heroine","Sanam Saeed","Zindagi Gulzar Hai","2012","images/sanam.jpg","romantic"),
("Urdu","heroine","Sanam Saeed","Mera Naseeb","2011","images/sanam.jpg","emotional"),
("Urdu","heroine","Sanam Saeed","Talkhiyaan","2013","images/sanam.jpg","emotional"),
("Urdu","heroine","Sanam Saeed","Diyar-e-Dil","2015","images/sanam.jpg","family"),
("Urdu","heroine","Sanam Saeed","Momina Mustehsan","2016","images/sanam.jpg","social"),
("Urdu","heroine","Sanam Saeed","Cake","2018","images/sanam.jpg","family"),
("Urdu","heroine","Sanam Saeed","Dobara Phir Se","2016","images/sanam.jpg","romantic"),
("Urdu","heroine","Sanam Saeed","Ibn-e-Habib","2022","images/sanam.jpg","social"),
("Urdu","heroine","Sanam Saeed","Khaas","2019","images/sanam.jpg","emotional"),
("Urdu","heroine","Sanam Saeed","Bakhtawar","2020","images/sanam.jpg","social");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Urdu","heroine","Yumna Zaidi","Thakan","2012","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Yeh Raha Dil","2017","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Dar Si Jati Hai Sila","2017","images/yumna.jpg","emotional"),
("Urdu","heroine","Yumna Zaidi","Ishq Zah-e-Naseeb","2019","images/yumna.jpg","psychological"),
("Urdu","heroine","Yumna Zaidi","Pyar Ke Sadqay","2020","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Bakhtawar","2020","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Parizaad","2021","images/yumna.jpg","social"),
("Urdu","heroine","Yumna Zaidi","Sinf-e-Aahan","2021","images/yumna.jpg","patriotic"),
("Urdu","heroine","Yumna Zaidi","Tere Bin","2022","images/yumna.jpg","romantic"),
("Urdu","heroine","Yumna Zaidi","Nayab","2024","images/yumna.jpg","inspirational");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES
("Urdu","heroine","Nadia Jamil","Dhoop Mein Sawan","1998","images/nadia.jpg","family"),
("Urdu","heroine","Nadia Jamil","Meri Zaat Zarra-e-Benishan","2009","images/nadia.jpg","emotional"),
("Urdu","heroine","Nadia Jamil","Jackson Heights","2014","images/nadia.jpg","social"),
("Urdu","heroine","Nadia Jamil","Dar Si Jati Hai Sila","2017","images/nadia.jpg","emotional"),
("Urdu","heroine","Nadia Jamil","Baaghi","2017","images/nadia.jpg","social"),
("Urdu","heroine","Nadia Jamil","Yaqeen Ka Safar","2017","images/nadia.jpg","emotional"),
("Urdu","heroine","Nadia Jamil","Aisi Hai Tanhai","2017","images/nadia.jpg","social"),
("Urdu","heroine","Nadia Jamil","Daldal","2018","images/nadia.jpg","thriller"),
("Urdu","heroine","Nadia Jamil","Pehchaan","2022","images/nadia.jpg","social"),
("Urdu","heroine","Nadia Jamil","Jafaa","2023","images/nadia.jpg","emotional");


INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Jayesh More","Bey Yaar","2014","images/jayesh.jpg","friendship"),
("Gujarati","hero","Jayesh More","Wrong Side Raju","2016","images/jayesh.jpg","thriller"),

-- 🔹 Popular Social & Drama Films
("Gujarati","hero","Jayesh More","Ventilator","2016","images/jayesh.jpg","family"),
("Gujarati","hero","Jayesh More","Shu Thayu?","2018","images/jayesh.jpg","social"),
("Gujarati","hero","Jayesh More","Have Thase Baap Re","2019","images/jayesh.jpg","social"),

-- 🔹 Romantic & Youth-Centric
("Gujarati","hero","Jayesh More","Mijaaj","2018","images/jayesh.jpg","romantic"),
("Gujarati","hero","Jayesh More","Short Circuit","2019","images/jayesh.jpg","romantic"),

-- 🔹 Comedy & Family Entertainers
("Gujarati","hero","Jayesh More","Gujjubhai The Great","2015","images/jayesh.jpg","comedy"),
("Gujarati","hero","Jayesh More","Gujjubhai Most Wanted","2018","images/jayesh.jpg","comedy"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Jayesh More","3 Ekka","2023","images/jayesh.jpg","comedy"),
("Gujarati","hero","Jayesh More","Kutch Express","2023","images/jayesh.jpg","family");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Classic Gujarati & Theatre-Based Films
("Gujarati","hero","Sanjay Goradia","Gujjubhai The Great","2015","images/sanjay.jpg","comedy"),
("Gujarati","hero","Sanjay Goradia","Gujjubhai Most Wanted","2018","images/sanjay.jpg","comedy"),

-- 🔹 Family & Comedy Entertainers
("Gujarati","hero","Sanjay Goradia","Chhello Divas","2015","images/sanjay.jpg","family"),
("Gujarati","hero","Sanjay Goradia","Ventilator","2016","images/sanjay.jpg","family"),
("Gujarati","hero","Sanjay Goradia","Kevi Rite Jaish","2012","images/sanjay.jpg","comedy"),

-- 🔹 Popular Comedy & Drama Roles
("Gujarati","hero","Sanjay Goradia","Bey Yaar","2014","images/sanjay.jpg","friendship"),
("Gujarati","hero","Sanjay Goradia","Shu Thayu?","2018","images/sanjay.jpg","social"),
("Gujarati","hero","Sanjay Goradia","Have Thase Baap Re","2019","images/sanjay.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Sanjay Goradia","3 Ekka","2023","images/sanjay.jpg","comedy"),
("Gujarati","hero","Sanjay Goradia","Kutch Express","2023","images/sanjay.jpg","family");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Classic Gujarati & Theatre-Based Cinema
("Gujarati","hero","Manoj Joshi","Gujjubhai The Great","2015","images/manoj.jpg","comedy"),
("Gujarati","hero","Manoj Joshi","Gujjubhai Most Wanted","2018","images/manoj.jpg","comedy"),

-- 🔹 Family & Social Films
("Gujarati","hero","Manoj Joshi","Ventilator","2016","images/manoj.jpg","family"),
("Gujarati","hero","Manoj Joshi","Chhello Divas","2015","images/manoj.jpg","family"),
("Gujarati","hero","Manoj Joshi","Saheb","2019","images/manoj.jpg","family"),

-- 🔹 Comedy & Drama Roles
("Gujarati","hero","Manoj Joshi","Kevi Rite Jaish","2012","images/manoj.jpg","comedy"),
("Gujarati","hero","Manoj Joshi","Order Order Out of Order","2019","images/manoj.jpg","comedy"),

-- 🔹 Strong Supporting / Character Roles
("Gujarati","hero","Manoj Joshi","Bey Yaar","2014","images/manoj.jpg","friendship"),
("Gujarati","hero","Manoj Joshi","Wrong Side Raju","2016","images/manoj.jpg","thriller"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Manoj Joshi","3 Ekka","2023","images/manoj.jpg","comedy"),
("Gujarati","hero","Manoj Joshi","Kutch Express","2023","images/manoj.jpg","family");








INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Jimit Trivedi","Kevi Rite Jaish","2012","images/jimit.jpg","comedy"),
("Gujarati","hero","Jimit Trivedi","Bey Yaar","2014","images/jimit.jpg","friendship"),

-- 🔹 Popular Comedy & Family Films
("Gujarati","hero","Jimit Trivedi","Gujjubhai The Great","2015","images/jimit.jpg","comedy"),
("Gujarati","hero","Jimit Trivedi","Gujjubhai Most Wanted","2018","images/jimit.jpg","comedy"),
("Gujarati","hero","Jimit Trivedi","Ventilator","2016","images/jimit.jpg","family"),

-- 🔹 Social & Drama Roles
("Gujarati","hero","Jimit Trivedi","Wrong Side Raju","2016","images/jimit.jpg","thriller"),
("Gujarati","hero","Jimit Trivedi","Shu Thayu?","2018","images/jimit.jpg","social"),
("Gujarati","hero","Jimit Trivedi","Have Thase Baap Re","2019","images/jimit.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Jimit Trivedi","3 Ekka","2023","images/jimit.jpg","comedy"),
("Gujarati","hero","Jimit Trivedi","Kutch Express","2023","images/jimit.jpg","family");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Classic & Theatre-Based Gujarati Cinema
("Gujarati","hero","Siddharth Randeria","Gujjubhai The Great","2015","images/siddharth.jpg","comedy"),
("Gujarati","hero","Siddharth Randeria","Gujjubhai Most Wanted","2018","images/siddharth.jpg","comedy"),

-- 🔹 Family & Social Films
("Gujarati","hero","Siddharth Randeria","Ventilator","2016","images/siddharth.jpg","family"),
("Gujarati","hero","Siddharth Randeria","Chhello Divas","2015","images/siddharth.jpg","family"),
("Gujarati","hero","Siddharth Randeria","Saheb","2019","images/siddharth.jpg","family"),

-- 🔹 Comedy & Drama
("Gujarati","hero","Siddharth Randeria","Short Circuit","2019","images/siddharth.jpg","comedy"),
("Gujarati","hero","Siddharth Randeria","Order Order Out of Order","2019","images/siddharth.jpg","comedy"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Siddharth Randeria","3 Ekka","2023","images/siddharth.jpg","comedy"),
("Gujarati","hero","Siddharth Randeria","Kutch Express","2023","images/siddharth.jpg","family");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Aarjav Trivedi","Shu Thayu?","2018","images/aarjav.jpg","social"),
("Gujarati","hero","Aarjav Trivedi","Pagalpanti","2018","images/aarjav.jpg","comedy"),

-- 🔹 Popular Comedy & Family Films
("Gujarati","hero","Aarjav Trivedi","Baap Kamaal Dikro Dhamaal","2017","images/aarjav.jpg","family"),
("Gujarati","hero","Aarjav Trivedi","Sharato Lagu","2018","images/aarjav.jpg","romantic"),
("Gujarati","hero","Aarjav Trivedi","Gujjubhai The Great","2015","images/aarjav.jpg","comedy"),

-- 🔹 Romantic & Youth-Based
("Gujarati","hero","Aarjav Trivedi","Prem Prakaran","2022","images/aarjav.jpg","romantic"),
("Gujarati","hero","Aarjav Trivedi","Short Circuit","2019","images/aarjav.jpg","romantic"),

-- 🔹 Social & Drama Films
("Gujarati","hero","Aarjav Trivedi","Have Thase Baap Re","2019","images/aarjav.jpg","social"),
("Gujarati","hero","Aarjav Trivedi","Raado","2022","images/aarjav.jpg","action"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Aarjav Trivedi","3 Ekka","2023","images/aarjav.jpg","comedy"),
("Gujarati","hero","Aarjav Trivedi","Kutch Express","2023","images/aarjav.jpg","family");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough (Gujarati Cinema)
("Gujarati","hero","Pratik Gandhi","Bey Yaar","2014","images/pratik.jpg","friendship"),
("Gujarati","hero","Pratik Gandhi","Wrong Side Raju","2016","images/pratik.jpg","thriller"),

-- 🔹 Popular Gujarati Films
("Gujarati","hero","Pratik Gandhi","Love Ni Bhavai","2017","images/pratik.jpg","romantic"),
("Gujarati","hero","Pratik Gandhi","Ventilator","2016","images/pratik.jpg","family"),
("Gujarati","hero","Pratik Gandhi","Tamburo","2017","images/pratik.jpg","family"),

-- 🔹 Social & Experimental Roles
("Gujarati","hero","Pratik Gandhi","Shu Thayu?","2018","images/pratik.jpg","social"),
("Gujarati","hero","Pratik Gandhi","Vitamin She","2017","images/pratik.jpg","social"),

-- 🔹 Strong Character-Driven Films
("Gujarati","hero","Pratik Gandhi","Mitron","2018","images/pratik.jpg","family"),
("Gujarati","hero","Pratik Gandhi","Agni Dev","2019","images/pratik.jpg","action"),

-- 🔹 Recent / Notable Projects
("Gujarati","hero","Pratik Gandhi","Raavan Leela","2020","images/pratik.jpg","romantic"),
("Gujarati","hero","Pratik Gandhi","Kutch Express","2023","images/pratik.jpg","family");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Chirag Patil","Reva","2018","images/chirag.jpg","emotional"),

-- 🔹 Popular Romantic & Drama Films
("Gujarati","hero","Chirag Patil","Ventilator","2016","images/chirag.jpg","family"),
("Gujarati","hero","Chirag Patil","Mijaaj","2018","images/chirag.jpg","romantic"),
("Gujarati","hero","Chirag Patil","Short Circuit","2019","images/chirag.jpg","romantic"),

-- 🔹 Social & Experimental Cinema
("Gujarati","hero","Chirag Patil","Have Thase Baap Re","2019","images/chirag.jpg","social"),
("Gujarati","hero","Chirag Patil","Prem Prakaran","2022","images/chirag.jpg","romantic"),

-- 🔹 Thriller & Dark Roles
("Gujarati","hero","Chirag Patil","Sharato Lagu","2018","images/chirag.jpg","romantic"),
("Gujarati","hero","Chirag Patil","Shubh Aarambh","2017","images/chirag.jpg","family"),

-- 🔹 Recent Gujarati Projects
("Gujarati","hero","Chirag Patil","3 Ekka","2023","images/chirag.jpg","comedy"),
("Gujarati","hero","Chirag Patil","Kutch Express","2023","images/chirag.jpg","family");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Yash Soni","Chhello Divas","2015","images/yash.jpg","youth"),
("Gujarati","hero","Yash Soni","Wrong Side Raju","2016","images/yash.jpg","thriller"),

-- 🔹 Popular Romantic & Comedy Films
("Gujarati","hero","Yash Soni","Love Ni Bhavai","2017","images/yash.jpg","romantic"),
("Gujarati","hero","Yash Soni","Naadi Dosh","2022","images/yash.jpg","romantic"),
("Gujarati","hero","Yash Soni","Raado","2022","images/yash.jpg","action"),

-- 🔹 Family & Drama Films
("Gujarati","hero","Yash Soni","Karsandas Pay & Use","2017","images/yash.jpg","family"),
("Gujarati","hero","Yash Soni","Tamburo","2017","images/yash.jpg","family"),
("Gujarati","hero","Yash Soni","Rado","2022","images/yash.jpg","action"),

-- 🔹 Youth & Social Films
("Gujarati","hero","Yash Soni","Gujarat 11","2019","images/yash.jpg","sports"),
("Gujarati","hero","Yash Soni","Dhunki","2019","images/yash.jpg","motivational"),

-- 🔹 Recent Gujarati Movies
("Gujarati","hero","Yash Soni","Trikon","2022","images/yash.jpg","romantic"),
("Gujarati","hero","Yash Soni","Kutch Express","2023","images/yash.jpg","family");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","hero","Malhar Thakar","Chhello Divas","2015","images/malhar.jpg","youth"),
("Gujarati","hero","Malhar Thakar","Thai Jashe!","2016","images/malhar.jpg","motivational"),

-- 🔹 Popular Romantic & Comedy Films
("Gujarati","hero","Malhar Thakar","Love Ni Bhavai","2017","images/malhar.jpg","romantic"),
("Gujarati","hero","Malhar Thakar","Sharato Lagu","2018","images/malhar.jpg","romantic"),
("Gujarati","hero","Malhar Thakar","Passport","2018","images/malhar.jpg","comedy"),
("Gujarati","hero","Malhar Thakar","GujjuBhai – Most Wanted","2018","images/malhar.jpg","comedy"),

-- 🔹 Family & Drama Films
("Gujarati","hero","Malhar Thakar","Order Order Out of Order","2019","images/malhar.jpg","family"),
("Gujarati","hero","Malhar Thakar","Saheb","2019","images/malhar.jpg","family"),

-- 🔹 Romantic & Youth-Centric
("Gujarati","hero","Malhar Thakar","Milan Talkies","2019","images/malhar.jpg","romantic"),
("Gujarati","hero","Malhar Thakar","Chorani Na Fera","2021","images/malhar.jpg","romantic"),

-- 🔹 Recent Gujarati Hits
("Gujarati","hero","Malhar Thakar","Dear Father","2022","images/malhar.jpg","emotional"),
("Gujarati","hero","Malhar Thakar","Vickida No Varghodo","2022","images/malhar.jpg","family"),
("Gujarati","hero","Malhar Thakar","3 Ekka","2023","images/malhar.jpg","comedy"),
("Gujarati","hero","Malhar Thakar","Kutch Express","2023","images/malhar.jpg","family");










INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Niilam Paanchal","Chhello Divas","2015","images/niilam.jpg","youth"),
("Gujarati","heroine","Niilam Paanchal","Tamburo","2017","images/niilam.jpg","family"),

-- 🔹 Popular Romantic & Comedy Films
("Gujarati","heroine","Niilam Paanchal","Love Ni Bhavai","2017","images/niilam.jpg","romantic"),
("Gujarati","heroine","Niilam Paanchal","Gujjubhai The Great","2015","images/niilam.jpg","comedy"),
("Gujarati","heroine","Niilam Paanchal","Sharato Lagu","2018","images/niilam.jpg","romantic"),

-- 🔹 Family & Social Roles
("Gujarati","heroine","Niilam Paanchal","Ventilator","2016","images/niilam.jpg","family"),
("Gujarati","heroine","Niilam Paanchal","Have Thase Baap Re","2019","images/niilam.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Niilam Paanchal","Vickida No Varghodo","2022","images/niilam.jpg","family"),
("Gujarati","heroine","Niilam Paanchal","3 Ekka","2023","images/niilam.jpg","comedy"),
("Gujarati","heroine","Niilam Paanchal","Kutch Express","2023","images/niilam.jpg","family");









INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Esha Kansara","Midnights with Menka","2018","images/esha.jpg","romantic"),
("Gujarati","heroine","Esha Kansara","Gujjubhai The Great","2015","images/esha.jpg","comedy"),

-- 🔹 Popular Romantic & Youth Films
("Gujarati","heroine","Esha Kansara","Love Ni Bhavai","2017","images/esha.jpg","romantic"),
("Gujarati","heroine","Esha Kansara","Sharato Lagu","2018","images/esha.jpg","romantic"),

-- 🔹 Family & Social Roles
("Gujarati","heroine","Esha Kansara","Ventilator","2016","images/esha.jpg","family"),
("Gujarati","heroine","Esha Kansara","Have Thase Baap Re","2019","images/esha.jpg","social"),

-- 🔹 Drama & Emotional Films
("Gujarati","heroine","Esha Kansara","Tamburo","2017","images/esha.jpg","family"),
("Gujarati","heroine","Esha Kansara","Shu Thayu?","2018","images/esha.jpg","emotional"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Esha Kansara","Vickida No Varghodo","2022","images/esha.jpg","family"),
("Gujarati","heroine","Esha Kansara","3 Ekka","2023","images/esha.jpg","comedy");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Jinal Joshi","Kevi Rite Jaish","2012","images/jinal.jpg","romantic"),
("Gujarati","heroine","Jinal Joshi","Bey Yaar","2014","images/jinal.jpg","friendship"),

-- 🔹 Popular Comedy & Family Films
("Gujarati","heroine","Jinal Joshi","Gujjubhai The Great","2015","images/jinal.jpg","comedy"),
("Gujarati","heroine","Jinal Joshi","Ventilator","2016","images/jinal.jpg","family"),
("Gujarati","heroine","Jinal Joshi","Tamburo","2017","images/jinal.jpg","family"),

-- 🔹 Romantic & Social Roles
("Gujarati","heroine","Jinal Joshi","Shu Thayu?","2018","images/jinal.jpg","social"),
("Gujarati","heroine","Jinal Joshi","Have Thase Baap Re","2019","images/jinal.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Jinal Joshi","Vickida No Varghodo","2022","images/jinal.jpg","family"),
("Gujarati","heroine","Jinal Joshi","3 Ekka","2023","images/jinal.jpg","comedy"),
("Gujarati","heroine","Jinal Joshi","Kutch Express","2023","images/jinal.jpg","family");






INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Bhakti Kubavat","Karsandas Pay & Use","2017","images/bhakti.jpg","family"),
("Gujarati","heroine","Bhakti Kubavat","Tamburo","2017","images/bhakti.jpg","family"),

-- 🔹 Popular Comedy & Romantic Films
("Gujarati","heroine","Bhakti Kubavat","Love Ni Bhavai","2017","images/bhakti.jpg","romantic"),
("Gujarati","heroine","Bhakti Kubavat","Sharato Lagu","2018","images/bhakti.jpg","romantic"),
("Gujarati","heroine","Bhakti Kubavat","Affraa Taffri","2020","images/bhakti.jpg","comedy"),

-- 🔹 Social & Emotional Roles
("Gujarati","heroine","Bhakti Kubavat","Have Thase Baap Re","2019","images/bhakti.jpg","social"),
("Gujarati","heroine","Bhakti Kubavat","Chorani Na Fera","2021","images/bhakti.jpg","romantic"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Bhakti Kubavat","Vickida No Varghodo","2022","images/bhakti.jpg","family"),
("Gujarati","heroine","Bhakti Kubavat","3 Ekka","2023","images/bhakti.jpg","comedy"),
("Gujarati","heroine","Bhakti Kubavat","Kutch Express","2023","images/bhakti.jpg","family");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Shraddha Dangar","Reva","2018","images/shraddha.jpg","emotional"),
("Gujarati","heroine","Shraddha Dangar","Hellaro","2019","images/shraddha.jpg","inspirational"),

-- 🔹 Popular & Critically Acclaimed
("Gujarati","heroine","Shraddha Dangar","Machchhu","2020","images/shraddha.jpg","thriller"),
("Gujarati","heroine","Shraddha Dangar","Luv Ni Love Storys","2020","images/shraddha.jpg","romantic"),

-- 🔹 Strong Female-Centric & Social Roles
("Gujarati","heroine","Shraddha Dangar","Gujarat 11","2019","images/shraddha.jpg","sports"),
("Gujarati","heroine","Shraddha Dangar","Pappa Tamne Nahi Samjaay","2017","images/shraddha.jpg","family"),

-- 🔹 Drama & Emotional Films
("Gujarati","heroine","Shraddha Dangar","Have Thase Baap Re","2019","images/shraddha.jpg","social"),
("Gujarati","heroine","Shraddha Dangar","Tamburo","2017","images/shraddha.jpg","family"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Shraddha Dangar","Vash","2023","images/shraddha.jpg","thriller"),
("Gujarati","heroine","Shraddha Dangar","3 Ekka","2023","images/shraddha.jpg","comedy");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Alisha Prajapati","Luv Ni Love Storys","2020","images/alisha.jpg","romantic"),
("Gujarati","heroine","Alisha Prajapati","Prem Prakaran","2022","images/alisha.jpg","romantic"),

-- 🔹 Popular Romantic & Youth Films
("Gujarati","heroine","Alisha Prajapati","Chorani Na Fera","2021","images/alisha.jpg","romantic"),
("Gujarati","heroine","Alisha Prajapati","Mijaaj","2018","images/alisha.jpg","romantic"),

-- 🔹 Family & Social Roles
("Gujarati","heroine","Alisha Prajapati","Have Thase Baap Re","2019","images/alisha.jpg","social"),
("Gujarati","heroine","Alisha Prajapati","Tamburo","2017","images/alisha.jpg","family"),

-- 🔹 Comedy & Entertainment
("Gujarati","heroine","Alisha Prajapati","Affraa Taffri","2020","images/alisha.jpg","comedy"),
("Gujarati","heroine","Alisha Prajapati","Gujjubhai Most Wanted","2018","images/alisha.jpg","comedy"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Alisha Prajapati","Vickida No Varghodo","2022","images/alisha.jpg","family"),
("Gujarati","heroine","Alisha Prajapati","3 Ekka","2023","images/alisha.jpg","comedy");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Strong Character Roles
("Gujarati","heroine","Pratiksha Lonkar","Gujjubhai The Great","2015","images/pratiksha.jpg","family"),
("Gujarati","heroine","Pratiksha Lonkar","Ventilator","2016","images/pratiksha.jpg","family"),

-- 🔹 Popular Family & Social Films
("Gujarati","heroine","Pratiksha Lonkar","Chhello Divas","2015","images/pratiksha.jpg","family"),
("Gujarati","heroine","Pratiksha Lonkar","Have Thase Baap Re","2019","images/pratiksha.jpg","social"),
("Gujarati","heroine","Pratiksha Lonkar","Tamburo","2017","images/pratiksha.jpg","family"),

-- 🔹 Emotional & Drama Roles
("Gujarati","heroine","Pratiksha Lonkar","Shu Thayu?","2018","images/pratiksha.jpg","emotional"),
("Gujarati","heroine","Pratiksha Lonkar","Short Circuit","2019","images/pratiksha.jpg","family"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Pratiksha Lonkar","Vickida No Varghodo","2022","images/pratiksha.jpg","family"),
("Gujarati","heroine","Pratiksha Lonkar","Kutch Express","2023","images/pratiksha.jpg","family"),
("Gujarati","heroine","Pratiksha Lonkar","3 Ekka","2023","images/pratiksha.jpg","comedy");




INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Kinjal Rajpriya","Chhello Divas","2015","images/kinjal.jpg","youth"),
("Gujarati","heroine","Kinjal Rajpriya","Gujjubhai The Great","2015","images/kinjal.jpg","comedy"),

-- 🔹 Popular Romantic & Drama Films
("Gujarati","heroine","Kinjal Rajpriya","Love Ni Bhavai","2017","images/kinjal.jpg","romantic"),
("Gujarati","heroine","Kinjal Rajpriya","Sharato Lagu","2018","images/kinjal.jpg","romantic"),
("Gujarati","heroine","Kinjal Rajpriya","Mijaaj","2018","images/kinjal.jpg","romantic"),

-- 🔹 Family & Social Roles
("Gujarati","heroine","Kinjal Rajpriya","Ventilator","2016","images/kinjal.jpg","family"),
("Gujarati","heroine","Kinjal Rajpriya","Have Thase Baap Re","2019","images/kinjal.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Kinjal Rajpriya","Vickida No Varghodo","2022","images/kinjal.jpg","family"),
("Gujarati","heroine","Kinjal Rajpriya","3 Ekka","2023","images/kinjal.jpg","comedy"),
("Gujarati","heroine","Kinjal Rajpriya","Kutch Express","2023","images/kinjal.jpg","family");





INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Aarohi Patel","Love Ni Bhavai","2017","images/aarohi.jpg","romantic"),
("Gujarati","heroine","Aarohi Patel","Gujjubhai – Most Wanted","2018","images/aarohi.jpg","comedy"),

-- 🔹 Popular Romantic & Drama Films
("Gujarati","heroine","Aarohi Patel","Sharato Lagu","2018","images/aarohi.jpg","romantic"),
("Gujarati","heroine","Aarohi Patel","Mijaaj","2018","images/aarohi.jpg","romantic"),
("Gujarati","heroine","Aarohi Patel","Prem Prakaran","2022","images/aarohi.jpg","romantic"),

-- 🔹 Family & Social Roles
("Gujarati","heroine","Aarohi Patel","Tamburo","2017","images/aarohi.jpg","family"),
("Gujarati","heroine","Aarohi Patel","Have Thase Baap Re","2019","images/aarohi.jpg","social"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Aarohi Patel","Vickida No Varghodo","2022","images/aarohi.jpg","family"),
("Gujarati","heroine","Aarohi Patel","3 Ekka","2023","images/aarohi.jpg","comedy"),
("Gujarati","heroine","Aarohi Patel","Kutch Express","2023","images/aarohi.jpg","family");







INSERT INTO movies (language, role_type, name, movie, year, hero_image, mood) VALUES

-- 🔹 Early & Breakthrough
("Gujarati","heroine","Deeksha Joshi","Bypass Road","2014","images/deeksha.jpg","romantic"),
("Gujarati","heroine","Deeksha Joshi","Tamburo","2017","images/deeksha.jpg","family"),

-- 🔹 Popular Romantic & Drama Films
("Gujarati","heroine","Deeksha Joshi","Affraa Taffri","2020","images/deeksha.jpg","comedy"),
("Gujarati","heroine","Deeksha Joshi","Luv Ni Love Storys","2020","images/deeksha.jpg","romantic"),
("Gujarati","heroine","Deeksha Joshi","Sharato Lagu","2018","images/deeksha.jpg","romantic"),

-- 🔹 Social & Emotional Roles
("Gujarati","heroine","Deeksha Joshi","Mijaaj","2018","images/deeksha.jpg","romantic"),
("Gujarati","heroine","Deeksha Joshi","Vickida No Varghodo","2022","images/deeksha.jpg","family"),

-- 🔹 Recent Gujarati Movies
("Gujarati","heroine","Deeksha Joshi","3 Ekka","2023","images/deeksha.jpg","comedy"),
("Gujarati","heroine","Deeksha Joshi","Kutch Express","2023","images/deeksha.jpg","family"),
("Gujarati","heroine","Deeksha Joshi","Dear Father","2022","images/deeksha.jpg","emotional");

select *from movies;



