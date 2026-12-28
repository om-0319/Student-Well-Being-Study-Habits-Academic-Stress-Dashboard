-- 1. Database setup
CREATE DATABASE [Tableau Project 1];
GO
USE [Tableau Project 1];
GO

-- 2. Inspect schema & initial counts
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME LIKE 'Depression Student Dataset';

SELECT * FROM [dbo].[Depression Student Dataset];

SELECT Academic_Pressure, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Academic_Pressure;
SELECT Study_Satisfaction, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Study_Satisfaction;
SELECT Sleep_Duration, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Sleep_Duration;
SELECT Dietary_Habits, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Dietary_Habits;
SELECT Have_you_ever_had_suicidal_thoughts, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Have_you_ever_had_suicidal_thoughts;
SELECT Study_Hours, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Study_Hours;
SELECT Financial_Stress, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Financial_Stress;
SELECT Family_History_of_Mental_Illness, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Family_History_of_Mental_Illness;
SELECT Depression, COUNT(*) AS cnt FROM [dbo].[Depression Student Dataset] GROUP BY Depression;

-- 3. Add Age_Group
SELECT Age, COUNT(*) AS cnt
FROM [dbo].[Depression Student Dataset]
GROUP BY Age
ORDER BY Age DESC;

ALTER TABLE [dbo].[Depression Student Dataset] ADD Age_Group VARCHAR(MAX);
GO

UPDATE [dbo].[Depression Student Dataset]
SET Age_Group = CASE
    WHEN Age BETWEEN 18 AND 24 THEN 'A1'
    WHEN Age BETWEEN 25 AND 30 THEN 'A2'
    ELSE 'A3'
END;

SELECT Age_Group, COUNT(*) AS cnt
FROM [dbo].[Depression Student Dataset]
GROUP BY Age_Group;

-- 4. Add surrogate index & recode Depression
ALTER TABLE [dbo].[Depression Student Dataset] ADD index_column INT IDENTITY(1,1);
ALTER TABLE [dbo].[Depression Student Dataset] ALTER COLUMN Depression VARCHAR(MAX);
GO

UPDATE [dbo].[Depression Student Dataset] SET Depression = 'No'  WHERE Depression = '0';
UPDATE [dbo].[Depression Student Dataset] SET Depression = 'Yes' WHERE Depression = '1';

SELECT Depression, COUNT(*) AS cnt
FROM [dbo].[Depression Student Dataset]
GROUP BY Depression;

-- 5. Recode Gender
SELECT Gender, COUNT(*) AS cnt
FROM [dbo].[Depression Student Dataset]
GROUP BY Gender;

UPDATE [dbo].[Depression Student Dataset] SET Gender = 'F' WHERE Gender = 'Female';
UPDATE [dbo].[Depression Student Dataset] SET Gender = 'M' WHERE Gender = 'Male';