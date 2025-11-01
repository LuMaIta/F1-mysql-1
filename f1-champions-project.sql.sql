-- 1️⃣ Seleziona il database
USE project1;
-- SET GLOBAL local_infile = 1;
-- SHOW VARIABLES LIKE 'local_infile';

-- 2️⃣ Elimina la tabella se esiste
DROP TABLE IF EXISTS winners_f1;

-- 3️⃣ Crea la tabella con tutte le colonne del CSV
CREATE TABLE winners_f1 (
    Season VARCHAR(10),
    Driver VARCHAR(100),
    Age VARCHAR(10),
    Chassis VARCHAR(100),
    `Engine` VARCHAR(100),
    Tyres VARCHAR(50),
    Poles INT,
    Wins INT,
    Podiums INT,
    Fastest_laps INT,
    Points FLOAT,
    `% Points` FLOAT,
    Clinched VARCHAR(50),
    `number of rounds remaining` VARCHAR(50),
    Margin VARCHAR(50),
    `% Margin` VARCHAR(50)
);

-- 4️⃣ Importa i dati dal CSV
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/albodoro.csv'
INTO TABLE winners_f1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    Season,
    Driver,
    Age,
    Chassis,
    `Engine`,
    Tyres,
    Poles,
    Wins,
    Podiums,
    Fastest_laps,
    Points,
    `% Points`,
    Clinched,
    `number of rounds remaining`,
    Margin,
    `% Margin`
);
 /*
SELECT driver, max(age) as age FROM winners_f1
group by driver
order by age;
*/ 
-- SELECT * FROM winners_f1

SELECT Driver, MIN(Age) AS YoungestAge
FROM winners_f1
GROUP BY Driver
ORDER BY YoungestAge ASC
LIMIT 10;

SELECT Driver, SUM(Wins) AS TotalWins
FROM winners_f1
GROUP BY Driver
ORDER BY TotalWins DESC;
-- wins only counting seasons were the championship was won




