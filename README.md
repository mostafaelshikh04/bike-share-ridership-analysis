# Bike-Share Ridership Analysis (SQL Server)

Data-quality validation and ridership analysis of a bike-share dataset using T-SQL.

## Tools
- SQL Server, T-SQL (aggregate functions, CASE statements, GROUP BY segmentation, summary statistics, month-over-month comparison)

## Dataset
Sample bike-share dataset: 15,000 rides, 25 stations, 1,000 users, in three tables (rides, stations, users).

## What the analysis covers
- **Data quality:** null checks on key columns (ride_id, user_id, start_time, end_time) - 0 nulls found.
- **Trip profile:** distance min 0 km / max 19.37 km / avg 5.85 km; duration min 0 / max 96 / avg 28 minutes.
- **Anomaly flags:** 106 short-duration trips and 1 zero-distance trip identified for cleanup.
- **Rider segmentation:** Casual riders - 10,676 rides, avg 7.0 km and 34 min per trip; Subscribers - 4,324 rides, avg 3.0 km and 14 min per trip.
- **Growth tracking:** month-over-month query comparing new-user signups to the previous month.

## Key finding
Casual riders take trips more than twice as long as Subscribers (7.0 km / 34 min vs 3.0 km / 14 min on average), the clearest behavioral difference between the two rider groups.

## Screenshots
![Tables and row counts](images/tables-and-counts.png)
![Data-quality checks and rider segments](images/data-quality-and-segments.png)

## File
- `bike-share-ridership-analysis.sql` - the full T-SQL script: row counts, null checks, distance and duration summary statistics, anomaly flags, membership segmentation and month-over-month signup growth (practice dataset)

Queries are formatted for readability; the logic is unchanged.
