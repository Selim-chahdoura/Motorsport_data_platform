# 🏎️ Motorsport Data Platform

A data engineering project built with Azure Databricks, FastF1 data, Delta Lake, and Lakeflow pipelines.

The platform ingests lap, result, and weather data, transforms it through Bronze, Silver, and Gold layers, and runs the layers in order with a Databricks job.

## Architecture

```mermaid
flowchart LR
    A[FastF1 Parquet files] --> B[Bronze]
    B --> C[Silver]
    C --> D[Gold]
```

The SQL transformations and pipeline settings are versioned in Git and deployed with a Databricks bundle.

## Bronze: ingestion

FastF1 Parquet files are stored in a Unity Catalog volume, organized by season, event, and session. SQL `read_files` ingests them into three streaming tables:

- `laps_raw`
- `results_raw`
- `weather_raw`

Bronze retains the source columns and adds file and ingestion metadata.

## Silver: structured data

SQL materialized views transform Bronze into eight tables:

| Table | Purpose |
| --- | --- |
| `event` | Events within a season |
| `session` | Sessions within an event |
| `driver` | Driver identifiers and names |
| `constructor` | Constructor identifiers and names |
| `tyres` | Normalized tyre compounds |
| `lap` | One row per driver lap |
| `session_result` | Driver results by session |
| `weather_observation` | Weather readings by session and time |

Silver converts FastF1 durations from nanoseconds to seconds and connects laps and results to their dimensions.

## Gold: analytical model

Gold contains the dimensions `driver`, `constructor`, `tyres`, `session`, and `circuit`, plus the central `lap_fact` materialized view.

`lap_fact` has one row per lap. It includes lap details and the latest weather observation at or before the lap start. The `is_valid_pace_lap` flag identifies laps suitable for pace analysis while retaining all laps in the table.

The circuit reference mapping currently covers Monaco and Monza. `event_round` and `session_date` remain null until a source for those fields is added.

## Orchestration and deployment

The `motorsport_refresh_dev` Lakeflow Job runs the triggered pipelines in order:

1. Bronze
2. Silver, after Bronze succeeds
3. Gold, after Silver succeeds

`databricks.yml` defines the pipelines and job. The existing Databricks pipelines are bound to the bundle, so deployment updates them rather than creating replacements.

**Deployment publishes code and settings. Running the job processes the data.**

## Current validation

The current dataset contains 2025 Monaco and Monza data. Checks after the Gold run found:

- 2,399 Silver laps and 2,399 Gold laps
- 2,399 distinct Gold lap IDs
- 2,074 laps marked as valid pace laps
- Weather and circuit values present for all 2,399 Gold laps
- No missing Gold references to driver, constructor, session, tyre, or circuit dimensions

These counts describe the current data and will change as more events are ingested.

## Project structure

```text
databricks.yml
pipelines/
├── bronze/    # SQL ingestion definitions
├── silver/    # Structured transformations
└── gold/      # Dimensions and lap fact
```

## Next steps

- Add Lakeflow expectations and automated data quality checks
- Test reruns, corrections, and historical backfills
- Replace the small circuit mapping with a maintained reference data source
- Ingest the missing session date and event round
- Build Databricks SQL analyses and a dashboard