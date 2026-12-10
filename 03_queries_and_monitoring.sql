USE DATABASE weather_db;
USE SCHEMA raw_data;

-- 1. View all ingested rows ordered by latest load time
SELECT *
FROM weather_raw
ORDER BY loaded_at DESC;

-- 2. Extract fields from JSON (VARIANT) into regular columns
SELECT
  raw_data:location.district::STRING AS district,
  raw_data:location.state::STRING AS state,
  raw_data:annual_summary.average_temperature_celsius.mean::FLOAT AS mean_temp_c,
  raw_data:annual_summary.average_annual_rainfall_mm::NUMBER AS annual_rainfall_mm,
  loaded_at
FROM weather_raw
ORDER BY loaded_at DESC;

-- 3. Check Snowpipe status
SELECT SYSTEM$PIPE_STATUS('weather_pipe');
