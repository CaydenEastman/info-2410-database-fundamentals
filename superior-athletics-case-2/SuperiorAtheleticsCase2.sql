CREATE DATABASE Athletics;

CREATE TABLE Lesson (
    lesson_id INT PRIMARY KEY,
    lesson_date TEXT NOT NULL,
    duration TEXT NOT NULL,
    coach_id INT FOREIGN KEY REFERENCES Coach(coach_id),
    athlete_id INT FOREIGN KEY REFERENCES Athlete(athlete_id),
    area_id INT FOREIGN KEY REFERENCES Area(area_id)
)

CREATE TABLE Area(
    area_id INT PRIMARY KEY,
    area_name TEXT NOT NULL
)

CREATE TABLE Athlete(
    athlete_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    athlete_address TEXT,
    athelete_city TEXT,
    athlete_state TEXT,
    athlete_zipcode TEXT,
    phone_number TEXT NOT NULL,
    email TEXT NOT NULL,
    athelete_age INT NOT NULL
)

--I'm not sure if you want the coach table or not, but I added it just in case
CREATE TABLE Coach(
    coach_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    coach_address TEXT,
    coach_city TEXT,
    coach_state TEXT,
    coach_zipcode TEXT,
    phone_number TEXT NOT NULL,
    email TEXT NOT NULL,
    coach_experience INT NOT NULL
)