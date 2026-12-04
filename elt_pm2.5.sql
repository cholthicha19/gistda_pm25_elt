IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'gistda_pm25_db')
BEGIN
    CREATE DATABASE gistda_pm25_db;
END
GO

USE gistda_pm25_db;
GO

-- Staging table
DROP TABLE IF EXISTS raw_pm25;
CREATE TABLE raw_pm25 (
    pv_tn NVARCHAR(100) ,
    pv_en NVARCHAR(100),
    pv_idn INT,
    pm25 FLOAT,
    dt DATETIME,
    pm25_avg24hr FLOAT
);
GO

BULK INSERT raw_pm25
FROM 'C:\Users\Public\gistda_pm2.5.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    CODEPAGE = '65001',
    ROWTERMINATOR = '0x0a'    
);
GO

-- Transform
DROP TABLE IF EXISTS clean_pm25;
SELECT
    pv_tn AS Province_Thai,
    pv_en AS Province_English,
    pv_idn AS Province_ID,
    FORMAT(pm25, 'N1') AS PM25,
    FORMAT(pm25_avg24hr, 'N1') AS PM25_avg_24hr,
    CONVERT(DATE, LEFT(dt, 19)) AS Local_date,
    CONVERT(TIME(0), LEFT(dt, 19)) AS Local_time,
    CASE
        WHEN pm25 <= 15.0 THEN N'ดีมาก'
        WHEN pm25 <= 25.0 THEN N'ดี'
        WHEN pm25 <= 37.5 THEN N'ปานกลาง'
        WHEN pm25 <= 75.0 THEN N'เริ่มมีผลกระทบต่อสุขภาพ'
        ELSE N'มีผลกระทบต่อสุขภาพ'
    END AS air_quality_level
INTO clean_pm25
FROM raw_pm25;
GO

SELECT * FROM clean_pm25 
ORDER BY Province_Thai ASC;
