DROP DATABASE IF EXISTS ss10_ex05;
CREATE DATABASE ss10_ex05;
USE ss10_ex05;
 
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- mien bac
INSERT INTO Records_North
VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Van B', 'Fever', '2026-04-29');

-- mien nam
INSERT INTO Records_South
VALUES
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(3, 'Pham Van C', 'Covid-19', '2026-04-30');

CREATE VIEW National_Record_View AS

SELECT
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;

SELECT * 
FROM National_Record_View;