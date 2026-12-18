-- Healthcare Appointment No-Show Analysis

-- 1. Original dataset count
SELECT COUNT(*) AS original_records
FROM appointments;

-- 2. Data quality check
SELECT COUNT(*) AS invalid_records
FROM appointments
WHERE Age < 0
OR DATE(AppointmentDay) < DATE(ScheduledDay);

-- 3. Valid appointment records
SELECT COUNT(*) AS valid_records
FROM appointments
WHERE Age >= 0
AND DATE(AppointmentDay) >= DATE(ScheduledDay);

-- 4. Key Performance Indicators
SELECT COUNT(*) AS total_appointments,
SUM(CASE WHEN "No-show" = 'Yes'
THEN 1 ELSE 0 END) AS missed_appointments,
SUM(CASE WHEN "No-show" = 'No'
THEN 1 ELSE 0 END) AS attended_appointments,
ROUND(100.0 * SUM(CASE WHEN "No-show" = 'Yes'
THEN 1 ELSE 0 END) / COUNT(*), 2)
AS no_show_rate
FROM appointments
WHERE Age >= 0
AND DATE(AppointmentDay) >= DATE(ScheduledDay);

-- 5. Weekday Analysis
SELECT STRFTIME('%w', AppointmentDay) AS weekday,
COUNT(*) AS total_appointments,
ROUND(100.0 * SUM(CASE WHEN "No-show" = 'Yes'
THEN 1 ELSE 0 END) / COUNT(*), 2)
AS no_show_rate
FROM appointments
WHERE Age >= 0
AND DATE(AppointmentDay) >= DATE(ScheduledDay)
GROUP BY weekday
ORDER BY no_show_rate DESC;

-- 6. Top 10 Neighborhoods
SELECT Neighbourhood,
COUNT(*) AS total_appointments,
ROUND(100.0 * SUM(CASE WHEN "No-show" = 'Yes'
THEN 1 ELSE 0 END) / COUNT(*), 2)
AS no_show_rate
FROM appointments
WHERE Age >= 0
AND DATE(AppointmentDay) >= DATE(ScheduledDay)
GROUP BY Neighbourhood
HAVING COUNT(*) >= 100
ORDER BY no_show_rate DESC
LIMIT 10;