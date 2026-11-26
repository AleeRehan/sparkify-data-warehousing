# Sparkify Data Warehouse (dbt + Snowflake + AWS S3)

![Sparkify architecture](docs/Sparkify_Architecture.png)

Star-schema data warehouse for a music-streaming app, built from raw JSON song and event logs.

**Status:** In progress — SMIT Cloud Data Engineering coursework (Batch 05).

## Pipeline
1. Raw JSON files uploaded to Amazon S3 (`ap-south-1`)
2. Loaded into Snowflake RAW tables via storage integration + `COPY INTO`
3. Transformed with dbt: staging → marts (`fact_songplays` + user, song, artist, time dimensions)
4. Data quality tests (unique, not_null, relationships) and dbt docs

## Data
- `data/song_data/` — 71 song files
- `data/log_data/` — 30 event log files (8,056 events)