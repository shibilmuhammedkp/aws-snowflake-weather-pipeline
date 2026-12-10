USE DATABASE weather_db;
USE SCHEMA raw_data;

CREATE OR REPLACE TABLE weather_raw (
  raw_data VARIANT,
  loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

COPY INTO weather_raw (raw_data)
FROM @weather_stage
FILE_FORMAT = (TYPE = JSON);

CREATE OR REPLACE PIPE weather_pipe
  AUTO_INGEST = TRUE
AS
COPY INTO weather_raw (raw_data)
FROM @weather_stage
FILE_FORMAT = (TYPE = JSON);

SHOW PIPES LIKE 'weather_pipe';
