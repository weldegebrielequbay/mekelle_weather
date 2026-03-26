-- Deliverable 5: Basic OLAP Queries
-- These queries demonstrate Analytical abilities joining the star schema
-- and aggregating data logically for the Business Process.

-- 1. Average Daily Temperatures by Month (Aggregation & Group By)
-- Question: Which month is the hottest on average in Mekelle?
SELECT 
    d.month, 
    AVG(f.temperature_2m_mean) AS avg_temp_c
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
GROUP BY d.month
ORDER BY avg_temp_c DESC;


-- 2. Total Yearly Precipitation & Rainy Days Count (Aggregation & Grouping)
-- Question: How much total rainfall accumulates each year, and how many raining days are there per year?
SELECT 
    d.year, 
    SUM(f.precipitation_sum) AS total_precipitation_mm,
    COUNT(f.date_id) AS total_raining_days
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
WHERE f.precipitation_sum > 0
GROUP BY d.year
ORDER BY d.year;


-- 3. Weather Condition Frequency against the Weekend (Filtering & Group By)
-- Question: Historically, does the weather tend to be sunny or rainy on the weekend?
SELECT 
    c.condition_description,
    COUNT(f.date_id) AS occurrence_count
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
JOIN weather_condition_dim c ON f.weather_code = c.weather_code
WHERE d.is_weekend = TRUE
GROUP BY c.condition_description
ORDER BY occurrence_count DESC;


-- 4. Maximum Wind Gusts by Quarter (Max Aggregation & Join)
-- Question: Which quarter of the year experiences the highest peak wind gusts?
SELECT 
    d.year, 
    d.quarter,
    MAX(f.wind_gusts_10m_max) AS max_wind_gust_kmh
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
GROUP BY d.year, d.quarter
ORDER BY d.year, d.quarter;


-- 5. Days With Extreme Heat (Filtering & Count)
-- Question: How many days had a maximum temperature above 30°C each year?
SELECT 
    d.year,
    COUNT(f.date_id) AS extreme_heat_days
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
WHERE f.temperature_2m_max > 30.0
GROUP BY d.year
ORDER BY d.year;


-- 6. Temperature Variance (Max vs Min) by Month using HAVING (Complex filtering)
-- Question: Which months experience a severe average temperature swing greater than 10 degrees?
SELECT 
    d.month, 
    AVG(f.temperature_2m_max - f.temperature_2m_min) AS avg_temp_swing
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
GROUP BY d.month
HAVING AVG(f.temperature_2m_max - f.temperature_2m_min) > 10.0
ORDER BY avg_temp_swing DESC;


-- 7. Total Sunshine Duration during Non-Rainy vs Rainy periods (Simple Dimensional Analysis)
-- Question: How much total sunshine duration occurs when there is rain vs no rain?
SELECT 
    CASE 
        WHEN c.condition_description ILIKE '%rain%' THEN 'Rainy Conditions'
        ELSE 'Non-Rainy Conditions'
    END AS condition_category,
    SUM(f.sunshine_duration) / 3600 AS total_sunshine_hours
FROM weather_fact f
JOIN weather_condition_dim c ON f.weather_code = c.weather_code
GROUP BY 
    CASE 
        WHEN c.condition_description ILIKE '%rain%' THEN 'Rainy Conditions'
        ELSE 'Non-Rainy Conditions'
    END;


-- 8. Top 10 Sunniest Days on Record (Sorting & Limit)
-- Question: What were the top 10 individual dates with the highest measured shortwave radiation?
SELECT 
    d.date, 
    c.condition_description,
    f.shortwave_radiation_sum, 
    f.temperature_2m_max
FROM weather_fact f
JOIN date_dim d ON f.date_id = d.date_id
JOIN weather_condition_dim c ON f.weather_code = c.weather_code
ORDER BY f.shortwave_radiation_sum DESC
LIMIT 10;
