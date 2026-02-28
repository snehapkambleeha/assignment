
-- CREATE TABLE Theatre
CREATE TABLE Theatre (
    TheatreID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Capacity INT NOT NULL
    );
    
-- CREATE TABLE Language
CREATE TABLE Language (
  LanguageID INT PRIMARY KEY,
  LanguageName VARCHAR(100)
);

-- CREATE TABLE Movie
CREATE TABLE Movie (
    MovieID INT PRIMARY KEY,
    MovieName VARCHAR(100),
    Duration INT, -- Duration in minutes
    Genre VARCHAR(50),
    LanguageID INT,
    UA Boolean,
    FOREIGN KEY (LanguageID) REFERENCES Language(LanguageID)
);

-- CREATE TABLE Screening
CREATE TABLE Screening (
    ScreeningID INT PRIMARY KEY,
    TheatreID INT,
    MovieID INT,
    Date DATE,
    Time TIME,
    FOREIGN KEY (TheatreID) REFERENCES Theatre(TheatreID),
    FOREIGN KEY (MovieID) REFERENCES Movie(MovieID)
);

-- Insert Values
INSERT INTO Theatre (TheatreID, Name, Location, Capacity) VALUES
(1, 'PVR INOX', 'Andheri', 250),
(2, 'Regale', 'Churchgate', 400),
(3, 'Topiwala', 'Goregaon', 250),
(4, 'Cinemax', 'Bandra', 400);

INSERT INTO Language (LanguageID, LanguageName) VALUES
(1, 'Marathi'),
(2, 'English'),
(3, 'Hindi');

INSERT INTO Movie (MovieID, MovieName, Duration, Genre,LanguageID,UA) VALUES
(1, 'Fast and furious', 120, 'Action',2,false),
(2, 'Lala land', 125, 'Romance',2,TRUE),
(3, 'Swadesh', 120, 'patriotism',3,TRUE),
(4, 'Kaakan', 125, 'Romance',1,TRUE);

INSERT INTO Screening (ScreeningID, TheatreID, MovieID, Date, Time) VALUES
(1, 1, 1, '2026-02-26', '18:00'),
(2, 2, 2, '2026-02-26', '20:00'),
(3, 3, 1, '2026-02-27', '18:00'),
(4, 1, 4, '2026-02-27', '20:00'),
(5, 4, 3, '2026-02-27', '18:00'),
(6, 3, 4, '2026-02-26', '20:00'),
(7, 2, 2, '2026-02-28', '10:00');


-- Show tables
select * from Theatre;
select * from Language;
select * from Movie;
select * from Screening;

-- Show Values from Screening
SELECT  m.MovieName, m.Genre, l.LanguageName,s.Date, s.Time, if( m.UA = TRUE, 'UA','UA-18+') AS UA
FROM Screening s
JOIN Movie m ON s.MovieID=m.MovieID
JOIN Language l ON l.LanguageID = m.LanguageID;







