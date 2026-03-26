-- ============================================================
-- Deliverable: Load CSV Data into PostgreSQL Star Schema
-- Run this file using psql (recommended) or pgAdmin
--
-- USAGE (psql):
--   psql -U postgres -d weather_dw -f load_data.sql
--
-- NOTE: \copy reads files from the CLIENT machine (your PC),
--       which works without superuser privileges.
-- ============================================================

-- Step 1: Create and connect to the database
-- (Run these two lines manually first if the DB doesn't exist yet)
-- CREATE DATABASE weather_dw;
-- \c weather_dw


-- Step 2: Clear existing data (tables already created)
TRUNCATE weather_fact, weather_condition_dim, date_dim, location_dim CASCADE;


-- Step 3: Load dimension tables first (no dependencies)

-- 3a. Location Dimension (CSV column order: latitude,longitude,elevation,utc_offset_seconds,timezone,timezone_abbreviation,location_id)
\copy location_dim (latitude, longitude, elevation, utc_offset_seconds, timezone, timezone_abbreviation, location_id) FROM 'C:/Users/MEBRATOM/Desktop/data warehousing/location_dim.csv' DELIMITER ',' CSV HEADER;

-- 3b. Date Dimension
\copy date_dim (date_id, date, year, month, day, day_of_week, quarter, is_weekend) FROM 'C:/Users/MEBRATOM/Desktop/data warehousing/date_dim.csv' DELIMITER ',' CSV HEADER;

-- 3c. Weather Condition Dimension
\copy weather_condition_dim (weather_code, condition_description) FROM 'C:/Users/MEBRATOM/Desktop/data warehousing/weather_condition_dim.csv' DELIMITER ',' CSV HEADER;


-- Step 4: Load the fact table (depends on all dimension tables)
\copy weather_fact (date_id, location_id, weather_code, temperature_2m_mean, temperature_2m_max, temperature_2m_min, apparent_temperature_mean, apparent_temperature_max, apparent_temperature_min, wind_speed_10m_max, wind_gusts_10m_max, wind_direction_10m_dominant, shortwave_radiation_sum, sunrise, sunset, daylight_duration, sunshine_duration, precipitation_sum, rain_sum, precipitation_hours) FROM 'C:/Users/MEBRATOM/Desktop/data warehousing/weather_fact.csv' DELIMITER ',' CSV HEADER;


-- Step 5: Verify row counts
SELECT 'location_dim'         AS table_name, COUNT(*) AS row_count FROM location_dim
UNION ALL
SELECT 'date_dim',            COUNT(*) FROM date_dim
UNION ALL
SELECT 'weather_condition_dim', COUNT(*) FROM weather_condition_dim
UNION ALL
SELECT 'weather_fact',        COUNT(*) FROM weather_fact
ORDER BY table_name;
