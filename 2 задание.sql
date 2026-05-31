-- Создание таблицы Classes
CREATE TABLE Classes (
    class VARCHAR(100) NOT NULL,
    type ENUM('Racing', 'Street') NOT NULL,
    country VARCHAR(100) NOT NULL,
    numDoors INT NOT NULL,
    engineSize DECIMAL(3, 1) NOT NULL, -- размер двигателя в литрах
    weight INT NOT NULL,                -- вес автомобиля в килограммах
    PRIMARY KEY (class)
);

-- Создание таблицы Cars
CREATE TABLE Cars (
    name VARCHAR(100) NOT NULL,
    class VARCHAR(100) NOT NULL,
    year INT NOT NULL,
    PRIMARY KEY (name),
    FOREIGN KEY (class) REFERENCES Classes(class)
);

-- Создание таблицы Races
CREATE TABLE Races (
    name VARCHAR(100) NOT NULL,
    date DATE NOT NULL,
    PRIMARY KEY (name)
);

-- Создание таблицы Results
CREATE TABLE Results (
    car VARCHAR(100) NOT NULL,
    race VARCHAR(100) NOT NULL,
    position INT NOT NULL,
    PRIMARY KEY (car, race),
    FOREIGN KEY (car) REFERENCES Cars(name),
    FOREIGN KEY (race) REFERENCES Races(name)
);

-- Вставка данных в таблицу Classes
INSERT INTO Classes (class, type, country, numDoors, engineSize, weight) VALUES
('SportsCar', 'Racing', 'USA', 2, 3.5, 1500),
('Sedan', 'Street', 'Germany', 4, 2.0, 1200),
('SUV', 'Street', 'Japan', 4, 2.5, 1800),
('Hatchback', 'Street', 'France', 5, 1.6, 1100),
('Convertible', 'Racing', 'Italy', 2, 3.0, 1300),
('Coupe', 'Street', 'USA', 2, 2.5, 1400),
('Luxury Sedan', 'Street', 'Germany', 4, 3.0, 1600),
('Pickup', 'Street', 'USA', 2, 2.8, 2000);

-- Вставка данных в таблицу Cars
INSERT INTO Cars (name, class, year) VALUES
('Ford Mustang', 'SportsCar', 2020),
('BMW 3 Series', 'Sedan', 2019),
('Toyota RAV4', 'SUV', 2021),
('Renault Clio', 'Hatchback', 2020),
('Ferrari 488', 'Convertible', 2019),
('Chevrolet Camaro', 'Coupe', 2021),
('Mercedes-Benz S-Class', 'Luxury Sedan', 2022),
('Ford F-150', 'Pickup', 2021),
('Audi A4', 'Sedan', 2018),
('Nissan Rogue', 'SUV', 2020);

-- Вставка данных в таблицу Races
INSERT INTO Races (name, date) VALUES
('Indy 500', '2023-05-28'),
('Le Mans', '2023-06-10'),
('Monaco Grand Prix', '2023-05-28'),
('Daytona 500', '2023-02-19'),
('Spa 24 Hours', '2023-07-29'),
('Bathurst 1000', '2023-10-08'),
('Nürburgring 24 Hours', '2023-06-17'),
('Pikes Peak International Hill Climb', '2023-06-25');

-- Вставка данных в таблицу Results
INSERT INTO Results (car, race, position) VALUES
('Ford Mustang', 'Indy 500', 1),
('BMW 3 Series', 'Le Mans', 3),
('Toyota RAV4', 'Monaco Grand Prix', 2),
('Renault Clio', 'Daytona 500', 5),
('Ferrari 488', 'Le Mans', 1),
('Chevrolet Camaro', 'Monaco Grand Prix', 4),
('Mercedes-Benz S-Class', 'Spa 24 Hours', 2),
('Ford F-150', 'Bathurst 1000', 6),
('Audi A4', 'Nürburgring 24 Hours', 8),
('Nissan Rogue', 'Pikes Peak International Hill Climb', 3);

-- 1 задание
WITH CarPerformance AS (
    SELECT
        C.class AS car_class,
        C.name AS car_name,
        AVG(CAST(R.position AS DECIMAL(10, 2))) AS avg_position, 
        COUNT(R.position) AS num_races
    FROM
        Cars AS C
    JOIN
        Results AS R ON C.name = R.car
    GROUP BY
        C.class, C.name
)
SELECT
    CarPerformance.car_class AS Класс,
    CarPerformance.car_name AS Автомобиль,
    CarPerformance.avg_position AS Средняя_позиция,
    CarPerformance.num_races AS Количество_гонок
FROM (
    SELECT
        car_class,
        car_name,
        avg_position,
        num_races,
        RANK() OVER (PARTITION BY car_class ORDER BY avg_position ASC) AS rnk
    FROM
        CarPerformance
) AS RankedCarPerformance
WHERE
    rnk = 1 
ORDER BY
    Средняя_позиция ASC;

-- 2 задание
WITH CarPerformance AS (
    SELECT
        C.name AS car_name,
        C.class AS car_class,
        AVG(R.position) AS avg_position,
        COUNT(R.race) AS num_races
    FROM
        Cars AS C
    JOIN
        Results AS R ON C.name = R.car
    GROUP BY
        C.name, C.class
)
SELECT
    CP.car_name AS "Название автомобиля",
    CP.car_class AS "Класс автомобиля",
    CP.avg_position AS "Средняя позиция",
    CP.num_races AS "Количество гонок",
    CL.country AS "Страна производства класса"
FROM
    CarPerformance AS CP
JOIN
    Classes AS CL ON CP.car_class = CL.class
ORDER BY
    CP.avg_position ASC, 
    CP.car_name ASC      
LIMIT 1;

-- 3 задание
WITH CarStats AS (
    SELECT
        R.car AS car_name,
        AVG(R.position) AS avg_car_position,
        COUNT(R.race) AS num_car_races
    FROM Results AS R
    GROUP BY R.car
),
ClassAvgPositions AS (
    SELECT
        Ca.class AS class_name,
        AVG(R.position) AS avg_class_position
    FROM Cars AS Ca
    JOIN Results AS R ON Ca.name = R.car
    GROUP BY Ca.class
),
MinClassAvgPosition AS (
    SELECT
        MIN(avg_class_position) AS min_avg_pos
    FROM ClassAvgPositions
),
TargetClasses AS (
    SELECT
        CAP.class_name
    FROM ClassAvgPositions AS CAP
    JOIN MinClassAvgPosition AS MCAP ON CAP.avg_class_position = MCAP.min_avg_pos
),
TotalRacesForTargetClasses AS (
    SELECT
        SUM(CS.num_car_races) AS total_races_in_selected_classes
    FROM CarStats AS CS
    JOIN Cars AS Ca ON CS.car_name = Ca.name
    JOIN TargetClasses AS TC ON Ca.class = TC.class_name
)
SELECT
    Ca.name AS car_name,                               
    CS.avg_car_position,                               
    CS.num_car_races,                                 
    Cl.country AS class_country,                     
    (SELECT total_races_in_selected_classes FROM TotalRacesForTargetClasses) AS total_races_for_these_classes 
FROM Cars AS Ca
JOIN Classes AS Cl ON Ca.class = Cl.class
JOIN CarStats AS CS ON Ca.name = CS.car_name
JOIN TargetClasses AS TC ON Ca.class = TC.class_name
ORDER BY Ca.name;

-- 4 задание
SELECT
    T1.car_name AS "Имя автомобиля",
    T1.car_class AS "Класс автомобиля",
    T1.car_avg_position AS "Средняя позиция",
    T1.num_races_participated AS "Количество гонок",
    C.country AS "Страна производства класса"
FROM
    ( 
        SELECT
            Cars.name AS car_name,
            Cars.class AS car_class,
            AVG(Results.position) AS car_avg_position,
            COUNT(Results.race) AS num_races_participated
        FROM Cars
        JOIN Results ON Cars.name = Results.car
        GROUP BY Cars.name, Cars.class
    ) AS T1
JOIN
    ( 
        SELECT
            Cars_inner.class AS class_name,
            AVG(Results_inner.position) AS class_avg_position,
            COUNT(DISTINCT Cars_inner.name) AS num_cars_in_class
        FROM Cars AS Cars_inner
        JOIN Results AS Results_inner ON Cars_inner.name = Results_inner.car
        GROUP BY Cars_inner.class
        HAVING COUNT(DISTINCT Cars_inner.name) >= 2
    ) AS T2 ON T1.car_class = T2.class_name
JOIN
    Classes AS C ON T1.car_class = C.class
WHERE
    T1.car_avg_position < T2.class_avg_position
ORDER BY
    T1.car_class ASC,
    T1.car_avg_position ASC;

-- 5 задание
WITH CarAvgPositions AS (
    SELECT
        C.name AS car_name,
        C.class AS car_class,
        AVG(R.position) AS avg_position,
        COUNT(R.race) AS num_races_participated
    FROM
        Cars AS C
    JOIN
        Results AS R ON C.name = R.car
    GROUP BY
        C.name, C.class
    HAVING
        AVG(R.position) > 3.0
),
ClassLowAvgCarsCount AS (
    SELECT
        car_class,
        COUNT(car_name) AS num_cars_with_low_avg_pos
    FROM
        CarAvgPositions
    GROUP BY
        car_class
),
ClassTotalRaces AS (
    SELECT
        C.class AS class_name,
        COUNT(Res.race) AS total_races_for_class
    FROM
        Cars AS C
    JOIN
        Results AS Res ON C.name = Res.car
    GROUP BY
        C.class
)
SELECT
    CAP.car_name AS "Имя автомобиля",
    CAP.car_class AS "Класс автомобиля",
    CAP.avg_position AS "Средняя позиция",
    CAP.num_races_participated AS "Количество гонок (автомобиль)",
    Cl.country AS "Страна производства класса",
    CTR.total_races_for_class AS "Общее количество гонок (класс)"
FROM
    CarAvgPositions AS CAP
JOIN
    Classes AS Cl ON CAP.car_class = Cl.class
JOIN
    ClassTotalRaces AS CTR ON CAP.car_class = CTR.class_name
JOIN
    ClassLowAvgCarsCount AS CLACC ON CAP.car_class = CLACC.car_class
ORDER BY
    CLACC.num_cars_with_low_avg_pos DESC, 
    CAP.car_class,                      
    CAP.car_name;
