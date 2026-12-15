CREATE DATABASE basketball_league;
USE basketball_league;
-- 1. Teams
CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    coach_name VARCHAR(100)
);
-- 2. Players
CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(100) NOT NULL,
    jersey_number INT,
    team_id INT NOT NULL,
    height_cm INT,
    position VARCHAR(20),
    nationality VARCHAR(100),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);
-- 3. Matches
CREATE TABLE Matches (
    match_id INT PRIMARY KEY,
    match_date DATE NOT NULL,
    `round` VARCHAR(30) NOT NULL,
    home_team_id INT NOT NULL,
    away_team_id INT NOT NULL,
    home_score INT NOT NULL,
    away_score INT NOT NULL,
    FOREIGN KEY (home_team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (away_team_id) REFERENCES Teams(team_id),
    CHECK (home_team_id <> away_team_id),
    CHECK (home_score >= 0),
    CHECK (away_score >= 0)
);
-- 4. Team Statistics
CREATE TABLE Team_Stats (
    team_id INT PRIMARY KEY,
    home_wins INT NOT NULL,
    home_losses INT NOT NULL,
    away_wins INT NOT NULL,
    away_losses INT NOT NULL,
    avg_points_per_game DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    CHECK (home_wins >= 0),
    CHECK (home_losses >= 0),
    CHECK (away_wins >= 0),
    CHECK (away_losses >= 0),
    CHECK (avg_points_per_game >= 0)
);
-- 5. Player Statistics
CREATE TABLE Player_Stats (
    player_id INT PRIMARY KEY,
    games_played INT NOT NULL,
    minutes_played INT NOT NULL,
    two_points_made INT NOT NULL,
    two_points_attempted INT NOT NULL,
    three_points_made INT NOT NULL,
    three_points_attempted INT NOT NULL,
    free_throws_made INT NOT NULL,
    free_throws_attempted INT NOT NULL,
    offensive_rebounds INT NOT NULL,
    defensive_rebounds INT NOT NULL,
    assists INT NOT NULL,
    personal_fouls INT NOT NULL,
    steals INT NOT NULL,
    blocks INT NOT NULL,
    turnovers INT NOT NULL,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    CHECK (games_played >= 0),
    CHECK (minutes_played >= 0),
    CHECK (two_points_made >= 0),
    CHECK (two_points_attempted >= 0),
    CHECK (three_points_made >= 0),
    CHECK (three_points_attempted >= 0),
    CHECK (free_throws_made >= 0),
    CHECK (free_throws_attempted >= 0),
    CHECK (offensive_rebounds >= 0),
    CHECK (defensive_rebounds >= 0),
    CHECK (assists >= 0),
    CHECK (personal_fouls >= 0),
    CHECK (steals >= 0),
    CHECK (blocks >= 0),
    CHECK (turnovers >= 0),
    CHECK (two_points_made <= two_points_attempted),
    CHECK (three_points_made <= three_points_attempted),
    CHECK (free_throws_made <= free_throws_attempted)
);
START TRANSACTION;

INSERT INTO Teams (team_id, team_name, city, coach_name)
VALUES
(1, 'St Helens Saints', 'Liverpool', 'Dominic O'' Neal'),
(2, 'Myerscough Basketball Academy', 'Myerscough', 'Lewis Scott'),
(3, 'Gloucester City Kings', 'Gloucester', NULL),
(4, 'Manchester Magic Senior', 'Manchester', 'Joshua Perkins'),
(5, 'Worcester Wolves', 'Worcester', 'Dean Blake'),
(6, 'Sheffield Arrows', 'Sheffield', NULL),
(7, 'Cardiff Met Archers', 'Cardiff', 'Stefan Rosire'),
(8, 'Sheffield Sharks II', 'Sheffield', NULL),
(9, 'Birmingham City University', 'Birmingham', 'Danny Wiliams'),
(10, 'Tees Valley Mohawks', 'Middlesbrough', NULL),
(11, 'Leicester Warriors', 'Leicester', 'Karl Brown'),
(12, 'Liverpool', 'Liverpool', NULL);

-- Players (83 records)
INSERT INTO Players (`player_id`, `player_name`, `jersey_number`, `team_id`, `height_cm`, `position`, `nationality`)
VALUES
(1, 'Disraeli Lufadeju', 14, 1, 185, 'PG', 'American'),
(2, 'Oscar Baldwin', 7, 1, 208, 'C', 'Scottish'),
(3, 'Ben Tew', 15, 1, 206, 'PF', 'British'),
(4, 'Zeki Cavli', 5, 1, 193, 'PG', 'Turkish/British'),
(5, 'Kadir Crawford', 4, 1, 180, 'SG', 'British'),
(6, 'Daniel Azancot', 6, 2, 183, 'PG', 'British'),
(7, 'Olivier Esingle', 9, 2, 196, 'SG', 'Scottish British'),
(8, 'Daniel Okhuoya', 21, 2, 193, 'C', 'Scottish British'),
(9, 'Emmanuel Akubuo', 8, 2, 183, 'PF', 'British'),
(10, 'Emmanuel Kabengele', 7, 2, 193, 'SF', 'British'),
(11, 'Kyro McCalla', 12, 2, 185, 'PG', 'Jamaican'),
(12, 'Ayomide Ibirinde', 13, 2, 203, 'SG', 'British'),
(13, 'AJ Smith', 14, 2, 185, 'SF', 'Scottish'),
(14, 'Martyn Gayle', 8, 3, 190, 'SF', 'British'),
(15, 'Karl Teesdale', 6, 3, 183, 'SG', 'British'),
(16, 'Jamie Cummins', 23, 3, 196, 'C', 'British'),
(17, 'Reid Neumann', 5, 3, 198, 'PF', 'American'),
(18, 'Rhys Farrell', 9, 3, NULL, NULL, NULL),
(19, 'Jules Dang-Okodo', 7, 3, 191, 'PG', 'Cameroonian British'),
(20, 'Noah Togo', 7, 4, 183, 'PG', 'British'),
(21, 'Fortune Iguma', 12, 4, 185, 'SG', 'Nigerian'),
(22, 'Joshua Pearce', 14, 4, 201, 'C', 'British'),
(23, 'Tyme Regent-Bascombe', 11, 4, 196, 'PF', 'British'),
(24, 'Bailey Goodall', 15, 4, 193, 'SF', 'British'),
(25, 'Nathan Brown', 6, 4, 178, 'PG', 'British'),
(26, 'Luca Lara-Sanchez', 4, 4, 183, 'SG', 'British'),
(27, 'Samuel Williams', 19, 4, 198, 'C', 'British'),
(28, 'Sion Gordon', 6, 4, 193, 'PF', 'Welsh British'),
(29, 'Pharroh Gordon', 10, 4, 198, 'SF', 'British'),
(30, 'Marcus Robinson', 4, 5, 191, 'PG', 'British'),
(31, 'Harry Godwin', 1, 5, 183, 'SG', 'British'),
(32, 'Ridley Shema', 9, 5, 203, 'C', 'British'),
(33, 'Dume Okibe', 3, 5, 193, 'PF', 'British'),
(34, 'Porter Kelly', 4, 6, 185, 'PG', 'American'),
(35, 'Diogo Soares', 23, 6, 193, 'SG', 'Portuguese'),
(36, 'Mahamud Ibrahim', 44, 6, 201, 'C', 'British'),
(37, 'Joao Prado', 33, 6, 196, 'PF', 'Portuguese'),
(38, 'Hamza Ibrahim', 15, 6, 193, 'SF', 'British'),
(39, 'Malachi Nelson', 5, 6, 201, 'PG', 'British'),
(40, 'Harrun Handuleh', 10, 6, 188, 'SG', 'British'),
(41, 'Isaac Askwith', 26, 6, 191, 'SF', 'British'),
(42, 'Takeshi Croke', 7, 7, 188, 'PG', 'Canadian'),
(43, 'James Dawe', 8, 7, 188, 'SG', 'Welsh'),
(44, 'Ben Woog', 14, 7, 201, 'C', 'Welsh'),
(45, 'Gareth Williams', 10, 7, 191, 'PF', 'British'),
(46, 'Lucas Scotland', 6, 7, 188, 'SF', 'Welsh British'),
(47, 'Mark James', 5, 7, 188, 'PG', 'British'),
(48, 'Tom Gilbert', 12, 7, 188, 'SG', 'British'),
(49, 'Nathaniel Montgomery', 7, 8, 211, 'PG', 'British'),
(50, 'Sadale Hanson-Young', 10, 8, 188, 'SG', 'British'),
(51, 'Mike Tuck', 55, 8, 201, 'C', 'Canadian British'),
(52, 'Declan Kom', 7, 8, 185, 'PF', 'British'),
(53, 'Miles Moore', 13, 8, NULL, 'SF', 'British'),
(54, 'Jacob Stead', 19, 8, 183, 'PG', 'British'),
(55, 'Thomas Kelly', 9, 8, 188, 'SG', 'British'),
(56, 'Alex Cisse', 9, 8, 191, 'SF', 'British'),
(57, 'Terrell Lacey', 4, 9, 175, 'PG', 'British'),
(58, 'Ethan Haywood', 4, 9, 178, 'SG', 'British'),
(59, 'Conroy Hayden', 7, 9, 198, 'C', 'British'),
(60, 'Ronald Oberia', 3, 9, 193, 'PF', 'British'),
(61, 'Samuel Toluwase', 9, 9, 196, 'SF', 'Nigerian British'),
(62, 'Simon Payne', 10, 9, 180, 'PG', 'British'),
(63, 'Layjuan Farrell', 10, 9, 191, 'SG', 'British'),
(64, 'Sebastian Drysdale', 7, 9, 201, 'PF', 'British'),
(65, 'McFrancis Munganga', 5, 9, 193, 'SF', 'British'),
(66, 'Luke Mitchell', 8, 10, 183, 'PG', 'British'),
(67, 'Dan Kelsey', 10, 10, 203, 'C', 'British'),
(68, 'Charlie Smythe', 15, 10, 196, 'PF', 'British'),
(69, 'Jaydon Wise-Malcolm', 3, 10, NULL, 'SF', 'British'),
(70, 'Alfie Merifield', 14, 10, NULL, NULL, 'British'),
(71, 'Jake Butler', 6, 10, NULL, NULL, 'British'),
(72, 'Noah Saa', 1, 11, 193, 'SG', 'British'),
(73, 'Pakadashe Chingombe', 6, 11, 168, 'PG', 'British'),
(74, 'Zewelanji Sinkala', 8, 11, 183, 'SG', 'British'),
(75, 'Prince Banda', 5, 11, 191, 'SF', 'British'),
(76, 'Ryan Akwa-dei', 15, 11, 203, 'C', 'British'),
(77, 'Max Pedder', 12, 11, 183, 'PF', 'British'),
(78, 'Kingston Miller', 0, 11, 180, 'PG', 'British'),
(79, 'Daniel Walsh', 4, 12, 185, 'SG', 'Welsh'),
(80, 'Angelos Kiakis', 9, 12, 203, 'C', 'Greek'),
(81, 'Niall Murphy', 6, 12, 193, 'PF', 'Irish'),
(82, 'Louis Rogerson-Evans', 3, 12, 191, 'SF', 'British'),
(83, 'Kieran Forsythe', 0, 12, 185, 'PG', 'British');
-- Matches (26 records)
INSERT INTO Matches
(match_id, match_date, `round`, home_team_id,
 away_team_id, home_score, away_score)
VALUES
(1, '2026-09-18', 1, 5, 9, 83, 85),
(2, '2026-09-19', 1, 1, 11, 77, 60),
(3, '2026-09-19', 1, 2, 12, 86, 56),
(4, '2026-09-19', 1, 10, 4, 57, 73),
(5, '2026-09-26', 2, 5, 1, 71, 77),
(6, '2026-09-26', 2, 8, 2, 63, 84),
(7, '2026-09-26', 2, 11, 3, 85, 89),
(8, '2026-09-26', 2, 9, 4, 70, 89),
(9, '2026-09-26', 2, 12, 10, 84, 107),
(10, '2026-10-03', 3, 2, 6, 82, 70),
(11, '2026-10-03', 3, 4, 12, 91, 67),
(12, '2026-10-03', 3, 10, 8, 88, 67),
(13, '2026-10-03', 3, 7, 11, 81, 77),
(14, '2026-10-04', 3, 1, 9, 60, 48),
(15, '2026-10-04', 3, 3, 5, 83, 46),
(16, '2026-10-09', 4, 5, 7, 71, 44),
(17, '2026-10-10', 4, 1, 3, 75, 58),
(18, '2026-10-10', 4, 11, 2, 69, 70),
(19, '2026-10-10', 4, 4, 8, 62, 55),
(20, '2026-10-10', 4, 6, 10, 103, 78),
(21, '2026-10-10', 4, 9, 12, 125, 114),
(22, '2026-10-17', 5, 7, 1, 61, 85),
(23, '2026-10-17', 5, 2, 5, 71, 60),
(24, '2026-10-17', 5, 9, 3, 87, 102),
(25, '2026-10-17', 5, 4, 6, 57, 82),
(26, '2026-10-17', 5, 12, 8, 96, 103);
-- Team_stats
INSERT INTO Team_Stats
(team_id, home_wins, home_losses, away_wins,
 away_losses, avg_points_per_game)
VALUES
(1, 5, 0, 3, 0, 69.6),
(2, 4, 1, 3, 3, 75.5),
(3, 3, 0, 3, 2, 75),
(4, 3, 3, 3, 1, 71.9),
(5, 3, 2, 2, 2, 72),
(6, 3, 0, 1, 3, 96.9),
(7, 2, 2, 2, 2, 62.4),
(8, 2, 2, 2, 2, 81.8),
(9, 2, 3, 2, 3, 78.6),
(10, 2, 2, 1, 3, 66.8),
(11, 0, 3, 1, 4, 69.9),
(12, 0, 3, 1, 4, 69.9);
-- Player_Stats (83 records)
INSERT INTO Player_Stats (`player_id`, `games_played`, `minutes_played`, `two_points_made`, `two_points_attempted`, `three_points_made`, `three_points_attempted`, `free_throws_made`, `free_throws_attempted`, `offensive_rebounds`, `defensive_rebounds`, `assists`, `personal_fouls`, `steals`, `blocks`, `turnovers`)
VALUES
(1, 5, 167, 22, 48, 10, 28, 18, 22, 8, 16, 26, 9, 15, 1, 11),
(2, 3, 89, 16, 20, 2, 3, 8, 18, 4, 17, 8, 4, 7, 2, 12),
(3, 4, 77, 10, 24, 6, 9, 6, 10, 12, 13, 4, 8, 4, 2, 3),
(4, 3, 34, 0, 3, 0, 6, 2, 2, 2, 5, 3, 0, 1, 0, 1),
(5, 6, 63, 2, 8, 4, 21, 5, 6, 3, 3, 5, 2, 1, 0, 4),
(6, 12, 294, 24, 54, 22, 70, 7, 10, 5, 31, 48, 18, 24, 0, 26),
(7, 12, 357, 34, 68, 22, 62, 26, 36, 15, 76, 51, 22, 13, 5, 35),
(8, 12, 241, 51, 74, 13, 49, 16, 30, 21, 25, 9, 28, 9, 7, 25),
(9, 12, 196, 13, 37, 6, 26, 5, 10, 23, 16, 7, 14, 8, 1, 9),
(10, 12, 300, 22, 55, 6, 26, 12, 15, 26, 44, 21, 22, 8, 3, 17),
(11, 2, 7, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2, 1, 0, 4),
(12, 12, 197, 18, 37, 0, 6, 7, 14, 25, 27, 10, 25, 9, 4, 19),
(13, 12, 107, 14, 23, 3, 13, 5, 9, 2, 7, 11, 11, 5, 1, 13),
(14, 8, 264, 10, 27, 21, 49, 14, 17, 10, 33, 24, 9, 17, 3, 9),
(15, 7, 229, 13, 41, 23, 58, 12, 15, 7, 13, 32, 25, 20, 1, 9),
(16, 8, 193, 47, 79, 0, 1, 12, 15, 26, 36, 10, 17, 6, 4, 17),
(17, 7, 178, 11, 21, 23, 53, 3, 4, 5, 25, 8, 15, 6, 2, 8),
(18, 7, 164, 23, 41, 12, 28, 10, 14, 14, 24, 10, 11, 2, 1, 8),
(19, 7, 151, 11, 24, 14, 28, 6, 8, 1, 14, 20, 3, 8, 0, 9),
(20, 7, 158, 14, 32, 3, 25, 19, 32, 2, 18, 23, 6, 9, 0, 14),
(21, 11, 278, 24, 58, 22, 53, 33, 43, 8, 42, 19, 22, 16, 0, 24),
(22, 8, 99, 7, 10, 7, 20, 0, 0, 2, 8, 7, 6, 4, 4, 8),
(23, 6, 113, 8, 19, 4, 22, 4, 4, 20, 13, 6, 6, 6, 2, 5),
(24, 11, 267, 12, 24, 3, 13, 8, 18, 9, 41, 30, 26, 12, 7, 21),
(25, 11, 261, 30, 60, 25, 66, 17, 22, 9, 17, 31, 19, 18, 1, 22),
(26, 8, 121, 14, 25, 0, 16, 2, 8, 5, 8, 14, 9, 8, 1, 10),
(27, 10, 152, 14, 36, 2, 14, 4, 6, 6, 23, 8, 3, 9, 4, 11),
(28, 3, 41, 3, 9, 0, 0, 0, 0, 2, 4, 3, 2, 1, 0, 3),
(29, 3, 100, 9, 24, 8, 27, 3, 5, 6, 4, 5, 4, 8, 0, 7),
(30, 10, 337, 31, 61, 39, 109, 21, 32, 9, 50, 41, 19, 22, 1, 20),
(31, 10, 252, 16, 42, 21, 66, 10, 15, 4, 20, 32, 18, 14, 0, 27),
(32, 3, 26, 1, 4, 0, 2, 2, 2, 2, 2, 0, 1, 0, 1, 0),
(33, 6, 77, 4, 10, 0, 0, 1, 2, 4, 6, 3, 10, 3, 0, 8),
(34, 8, 292, 52, 81, 19, 62, 33, 51, 18, 36, 40, 15, 29, 0, 20),
(35, 8, 272, 21, 33, 9, 29, 9, 13, 6, 34, 38, 21, 15, 13, 8),
(36, 8, 256, 45, 81, 8, 26, 8, 16, 13, 34, 19, 16, 9, 2, 13),
(37, 8, 171, 40, 63, 4, 15, 22, 39, 14, 23, 6, 28, 9, 11, 17),
(38, 8, 286, 65, 105, 5, 19, 22, 37, 16, 75, 40, 19, 14, 2, 39),
(39, 8, 164, 10, 26, 4, 19, 12, 20, 10, 20, 9, 22, 10, 2, 12),
(40, 6, 21, 1, 2, 1, 4, 3, 3, 0, 5, 2, 1, 1, 0, 2),
(41, 2, 11, 0, 0, 1, 1, 0, 0, 0, 2, 0, 1, 0, 0, 1),
(42, 8, 293, 43, 77, 8, 32, 26, 34, 5, 35, 63, 14, 15, 0, 30),
(43, 7, 127, 8, 15, 9, 30, 1, 1, 3, 5, 10, 4, 5, 0, 6),
(44, 8, 234, 39, 78, 1, 6, 11, 17, 36, 64, 12, 11, 3, 2, 18),
(45, 5, 121, 14, 21, 4, 11, 1, 4, 6, 18, 7, 12, 6, 1, 10),
(46, 8, 248, 15, 46, 18, 50, 14, 18, 7, 35, 13, 12, 4, 0, 21),
(47, 7, 163, 7, 23, 5, 21, 13, 14, 5, 12, 10, 9, 19, 2, 7),
(48, 7, 132, 2, 7, 3, 19, 1, 2, 2, 16, 7, 5, 6, 1, 7),
(49, 4, 80, 5, 7, 3, 13, 2, 2, 3, 9, 15, 9, 3, 0, 12),
(50, 8, 237, 10, 36, 14, 51, 19, 26, 5, 29, 34, 8, 7, 2, 6),
(51, 8, 152, 23, 39, 8, 15, 13, 18, 16, 42, 8, 9, 7, 0, 9),
(52, 7, 234, 25, 54, 17, 31, 21, 27, 5, 21, 44, 12, 11, 6, 31),
(53, 8, 250, 37, 58, 17, 42, 20, 33, 2, 31, 12, 7, 3, 5, 18),
(54, 3, 13, 0, 0, 0, 0, 2, 2, 0, 0, 3, 1, 0, 0, 1),
(55, 2, 13, 0, 0, 0, 0, 3, 4, 0, 0, 0, 1, 0, 0, 0),
(56, 3, 13, 1, 2, 2, 3, 0, 0, 0, 4, 0, 2, 0, 0, 1),
(57, 7, 64, 0, 2, 5, 11, 0, 0, 2, 4, 7, 7, 2, 0, 7),
(58, 7, 173, 9, 21, 4, 24, 2, 4, 4, 26, 30, 19, 9, 1, 25),
(59, 7, 259, 16, 40, 0, 1, 12, 21, 37, 54, 18, 14, 5, 1, 14),
(60, 5, 131, 10, 22, 5, 25, 6, 8, 7, 16, 9, 12, 7, 8, 8),
(61, 9, 332, 63, 106, 28, 82, 90, 114, 25, 42, 22, 25, 17, 0, 31),
(62, 6, 32, 1, 1, 2, 7, 0, 0, 1, 5, 0, 2, 0, 0, 4),
(63, 4, 28, 0, 2, 0, 0, 1, 4, 5, 0, 2, 3, 2, 0, 3),
(64, 9, 52, 4, 12, 1, 13, 0, 0, 3, 3, 2, 7, 1, 0, 7),
(65, 2, 5, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 8, 254, 7, 17, 6, 27, 13, 22, 3, 24, 35, 5, 8, 0, 17),
(67, 8, 246, 21, 39, 14, 30, 6, 7, 15, 55, 24, 14, 9, 6, 20),
(68, 6, 107, 11, 19, 5, 25, 5, 9, 5, 8, 3, 12, 2, 2, 5),
(69, 2, 46, 4, 9, 1, 6, 9, 11, 3, 12, 4, 5, 1, 2, 4),
(70, 8, 191, 28, 70, 5, 27, 18, 29, 13, 25, 10, 10, 11, 2, 10),
(71, 7, 179, 18, 31, 12, 36, 15, 25, 3, 16, 29, 6, 18, 5, 20),
(72, 9, 235, 18, 49, 21, 66, 8, 14, 10, 48, 32, 22, 4, 1, 19),
(73, 7, 173, 4, 17, 6, 14, 9, 15, 2, 17, 19, 14, 10, 0, 16),
(74, 8, 233, 37, 72, 21, 43, 32, 44, 6, 21, 14, 12, 16, 1, 17),
(75, 9, 116, 9, 25, 0, 2, 2, 4, 13, 9, 6, 11, 4, 0, 4),
(76, 9, 69, 7, 18, 0, 0, 1, 7, 5, 16, 2, 9, 1, 3, 3),
(77, 4, 31, 2, 6, 0, 2, 0, 0, 3, 3, 0, 0, 2, 1, 0),
(78, 3, 12, 0, 0, 1, 1, 0, 0, 1, 2, 2, 1, 0, 0, 1),
(79, 9, 208, 4, 16, 5, 20, 3, 6, 4, 23, 24, 12, 5, 1, 26),
(80, 5, 51, 2, 5, 4, 16, 0, 0, 1, 4, 3, 3, 1, 0, 2),
(81, 4, 89, 9, 12, 4, 17, 6, 7, 4, 8, 8, 8, 6, 0, 6),
(82, 5, 173, 27, 45, 10, 25, 9, 14, 5, 35, 33, 9, 10, 1, 10),
(83, 5, 121, 11, 27, 8, 22, 2, 4, 4, 14, 6, 16, 3, 0, 12);
COMMIT;

-- CRUD Operations

-- 1. CREATE: Register a new player
INSERT INTO Players
(player_id, player_name, jersey_number, team_id,
 height_cm, position, nationality)
VALUES
(84, 'Tony Onuora', 15, 11, 200, 'PF', 'Nigerian');

-- 2. READ
select *
from players
where player_id = 84;

-- 3.UPDATE
update players
set jersey_number = 23
where player_id = 84;

-- delete
delete from players 
where player_id = 84;

-- Analytical Queries

-- Query 1: Retrieve players and their respective teams

SELECT Players.player_name,
       Teams.team_name,
       Players.position
FROM Players
INNER JOIN Teams
ON Players.team_id = Teams.team_id;

-- Query 2: Count registered players per team

SELECT Teams.team_name,
       COUNT(Players.player_id) AS total_players
from  Players
INNER JOIN Teams
ON Players.team_id = Teams.team_id
GROUP BY Teams.team_name
ORDER BY total_players DESC;

-- Query 3: calculate average player height per team 

select Teams.team_name,
       ROUND(AVG(players.height_cm),2) as  average_height
from Players
inner join teams
on Players.team_id = Teams.team_id
group by Teams.team_name 
order by average_height desc;

-- Query 4:Top five players with the most points 

select Players.player_name,
       ((2 * player_stats.two_points_made) + (3 * Player_stats.three_points_made) + (Player_stats.free_throws_made)) as total_points
from player_stats
inner join Players
on Player_stats.player_id = Players.player_id 
order by total_points desc
limit 5;

-- Query 5: To rank team by team percentage

select Teams.team_name,
       ROUND(((home_wins + away_wins)/(home_wins + away_wins + home_losses + away_losses) * 100),2) as team_percentage
from Team_stats
inner join Teams
on Team_stats.team_id = Teams.team_id
order by team_percentage desc;

-- Query 6: To compare home and away performance

SELECT Teams.team_name,
       ROUND((home_wins / (home_wins + home_losses)) * 100, 2) AS home_win_pct,
       ROUND((away_wins / (away_wins + away_losses)) * 100, 2) AS away_win_pct,
       CASE
           WHEN home_wins + home_losses = 0
                OR away_wins + away_losses = 0
                THEN 'Insufficient data'
           WHEN home_wins / (home_wins + home_losses) >
                away_wins / (away_wins + away_losses)
                THEN 'Home'
           WHEN home_wins / (home_wins + home_losses) <
                away_wins / (away_wins + away_losses)
                THEN 'Away'
           ELSE 'Equal'
       END AS better_performance
FROM Team_Stats
inner JOIN Teams
ON Team_Stats.team_id = Teams.team_id;

-- Query 7: Display match results and identify winners

SELECT Matches.match_date,
       Home.team_name AS home_team,
       Away.team_name AS away_team,
       Matches.home_score,
       Matches.away_score,
       CASE
           WHEN Matches.home_score > Matches.away_score
               THEN Home.team_name
           WHEN Matches.home_score < Matches.away_score
               THEN Away.team_name
           ELSE 'Draw'
       END AS winner
FROM Matches
INNER JOIN Teams AS Home
ON Matches.home_team_id = Home.team_id
INNER JOIN Teams AS Away
ON Matches.away_team_id = Away.team_id
ORDER BY Matches.match_date ASC;

SHOW INDEX FROM Players;

-- Database indexing

CREATE INDEX idx_match_date
ON Matches (match_date);

SHOW INDEX FROM Matches;

-- Final record count verification

SELECT 'Teams' AS table_name, COUNT(*) AS total_records
FROM Teams
UNION ALL
SELECT 'Players', COUNT(*) FROM Players
UNION ALL
SELECT 'Matches', COUNT(*) FROM Matches
UNION ALL
SELECT 'Team_Stats', COUNT(*) FROM Team_Stats
UNION ALL
SELECT 'Player_Stats', COUNT(*) FROM Player_Stats;

