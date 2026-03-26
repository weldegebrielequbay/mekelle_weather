-- Deliverable 4: PostgreSQL DDL Script
-- Run this script inside pgAdmin or psql to create the warehouse schema

-- 1. Create the database (Uncomment if needed)
-- CREATE DATABASE weather_dw;
-- \c weather_dw;

-- =======================================================
-- DIMENSION TABLES
-- =======================================================

-- Location Dimension
CREATE TABLE location_dim (
    location_id INT PRIMARY KEY,
    latitude DECIMAL,
    longitude DECIMAL,
    elevation DECIMAL,
    utc_offset_seconds INT,
    timezone VARCHAR(100),
    timezone_abbreviation VARCHAR(10)
);

-- Date Dimension
CREATE TABLE date_dim (
    date_id INT PRIMARY KEY,    -- Surrogate key in YYYYMMDD format
    date DATE,
    year INT,
    month INT,
    day INT,
    day_of_week INT,
    quarter INT,
    is_weekend BOOLEAN
);

-- Weather Condition Dimension
CREATE TABLE weather_condition_dim (
    weather_code INT PRIMARY KEY,
    condition_description VARCHAR(100)
);

-- =======================================================
-- FACT TABLE
-- =======================================================

-- Weather Fact Table
CREATE TABLE weather_fact (
    date_id INT,
    location_id INT,
    weather_code INT,
    temperature_2m_mean DECIMAL,
    temperature_2m_max DECIMAL,
    temperature_2m_min DECIMAL,
    apparent_temperature_mean DECIMAL,
    apparent_temperature_max DECIMAL,
    apparent_temperature_min DECIMAL,
    wind_speed_10m_max DECIMAL,
    wind_gusts_10m_max DECIMAL,
    wind_direction_10m_dominant INT,
    shortwave_radiation_sum DECIMAL,
    sunrise TIME,
    sunset TIME,
    daylight_duration DECIMAL,
    sunshine_duration DECIMAL,
    precipitation_sum DECIMAL,
    rain_sum DECIMAL,
    precipitation_hours DECIMAL,
    
    -- Composite Primary Key
    PRIMARY KEY (date_id, location_id),
    
    -- Foreign Key Constraints
    FOREIGN KEY (date_id) REFERENCES date_dim(date_id),
    FOREIGN KEY (location_id) REFERENCES location_dim(location_id),
    FOREIGN KEY (weather_code) REFERENCES weather_condition_dim(weather_code)
);
