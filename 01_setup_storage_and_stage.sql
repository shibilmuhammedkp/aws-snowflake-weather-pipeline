USE ROLE ACCOUNTADMIN;

CREATE DATABASE IF NOT EXISTS weather_db;
USE DATABASE weather_db;

CREATE SCHEMA IF NOT EXISTS raw_data;
USE SCHEMA raw_data;

CREATE OR REPLACE FILE FORMAT weather_json_format
  TYPE = JSON;

-- Replace <AWS_ACCOUNT_ID> before running
CREATE OR REPLACE STORAGE INTEGRATION weather_s3_integration
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::<AWS_ACCOUNT_ID>:role/snowflake-weather-s3-role'
  ALLOWED_LOCATIONS = ('s3://weatherdata-pipeline-shibil-2026/');

CREATE OR REPLACE STAGE weather_stage
  STORAGE_INTEGRATION = weather_s3_integration
  URL = 's3://weatherdata-pipeline-shibil-2026/'
  FILE_FORMAT = weather_json_format;

LIST @weather_stage;
