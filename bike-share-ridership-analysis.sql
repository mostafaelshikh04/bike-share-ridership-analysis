-- Bike-share ridership analysis (SQL Server / T-SQL)
-- Tables: rides, stations, users

-- Preview the three tables
SELECT * FROM rides;
SELECT * FROM stations;
SELECT * FROM users;

-- Row counts per table
SELECT
    (SELECT COUNT(*) FROM rides) AS total_rides,
    (SELECT COUNT(*) FROM stations) AS total_stations,
    (SELECT COUNT(*) FROM users) AS total_users;

-- Null checks on the rides key columns
SELECT
    COUNT(CASE WHEN ride_id IS NULL THEN 1 END) AS null_ride_ids,
    COUNT(CASE WHEN user_id IS NULL THEN 1 END) AS null_user_id,
    COUNT(CASE WHEN start_time IS NULL THEN 1 END) AS null_start_time,
    COUNT(CASE WHEN end_time IS NULL THEN 1 END) AS null_end_time
FROM rides;

-- Summary statistics for distance and ride duration
SELECT
    MIN(distance_km) AS min_dist,
    MAX(distance_km) AS max_dist,
    AVG(distance_km) AS avg_dist,
    MIN(DATEDIFF(MINUTE, start_time, end_time)) AS min_duration_min,
    MAX(DATEDIFF(MINUTE, start_time, end_time)) AS max_duration_min,
    AVG(DATEDIFF(MINUTE, start_time, end_time)) AS avg_duration_min
FROM rides;

-- Check for false starts: very short trips and zero-distance rides
SELECT
    SUM(CASE WHEN DATEDIFF(MINUTE, start_time, end_time) < 2 THEN 1 ELSE 0 END) AS short_duration_trips,
    SUM(CASE WHEN distance_km = 0 THEN 1 ELSE 0 END) AS zero_distance_trips
FROM rides;

-- Ridership by membership level
SELECT
    u.membership_level,
    COUNT(r.ride_id) AS total_rides,
    AVG(r.distance_km) AS avg_distance_km,
    AVG(DATEDIFF(MINUTE, r.start_time, r.end_time)) AS avg_duration_mins
FROM rides AS r
JOIN users AS u ON r.user_id = u.user_id
GROUP BY u.membership_level
ORDER BY total_rides DESC;

-- Monthly user signups with month-over-month growth
WITH monthly_signups AS (
    SELECT
        DATEADD(MONTH, DATEDIFF(MONTH, 0, created_at), 0) AS signup_month,
        COUNT(user_id) AS new_user_count
    FROM users
    GROUP BY DATEADD(MONTH, DATEDIFF(MONTH, 0, created_at), 0)
)
SELECT
    signup_month,
    new_user_count,
    LAG(new_user_count) OVER (ORDER BY signup_month) AS previous_month_count,
    ((new_user_count - LAG(new_user_count) OVER (ORDER BY signup_month)) * 100.0)
        / NULLIF(LAG(new_user_count) OVER (ORDER BY signup_month), 0) AS mom_growth
FROM monthly_signups
ORDER BY signup_month;
