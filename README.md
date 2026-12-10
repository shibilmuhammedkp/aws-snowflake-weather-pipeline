# Automated Weather Data Ingestion Pipeline (AWS S3 -> Snowpipe -> Snowflake)

## Overview
An event-driven cloud data ingestion pipeline that automatically loads JSON weather and climate files uploaded to an AWS S3 bucket into Snowflake using Snowpipe and Amazon SQS notifications.

## Architecture
`AWS S3 (weatherdata-pipeline-shibil-2026)` → `S3 Event Notifications (SQS)` → `Snowpipe (AUTO_INGEST = TRUE)` → `Snowflake (WEATHER_RAW Table)`

## Project Structure
- `sql/01_setup_storage_and_stage.sql` — Database, schema, JSON file format, storage integration, and external S3 stage setup.
- `sql/02_create_table_and_pipe.sql` — `WEATHER_RAW` table creation (`VARIANT` and `LOADED_AT`), initial load, and auto-ingest Snowpipe setup.
- `sql/03_queries_and_monitoring.sql` — Verification queries, JSON field extraction, and Snowpipe status monitoring.
- `sample_data/malappuram_climate.json` — Sample JSON climate data used to test ingestion.

## Steps Completed
1. Created AWS S3 bucket (`weatherdata-pipeline-shibil-2026`) and IAM role (`snowflake-weather-s3-role`) configured with Snowflake's IAM User ARN and External ID.
2. Created Snowflake database `WEATHER_DB`, schema `RAW_DATA`, `WEATHER_S3_INTEGRATION`, `WEATHER_JSON_FORMAT`, and external stage `WEATHER_STAGE`.
3. Created `WEATHER_RAW` table, ran an initial load, and created `WEATHER_PIPE` with `AUTO_INGEST = TRUE`.
4. Configured S3 object-create event notification pointing to the pipe's SQS `notification_channel` ARN.
5. Uploaded `malappuram_climate.json` to S3 and verified automatic loading into `WEATHER_RAW`.

## Security Note
Sensitive identifiers such as AWS Account ID, IAM Role ARN, External ID, and SQS ARN are omitted or represented as placeholders.
