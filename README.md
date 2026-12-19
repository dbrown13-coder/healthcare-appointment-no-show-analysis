# Healthcare Appointment No-Show Analysis

## Project Overview
This healthcare data analytics project uses SQL and Microsoft Excel to analyze over 110,000 medical appointments, identify patient no-show patterns, and develop recommendations to improve healthcare operations and patient access.

## Project Objectives
- Identify the overall appointment no-show rate.
- Analyze appointment attendance patterns.
- Compare no-show rates across days of the week.
- Identify neighborhoods with higher no-show rates.
- Develop data-driven healthcare recommendations.

## Tools and Technologies
- SQL
- SQLite
- DB Browser for SQLite
- Microsoft Excel
- GitHub

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Valid appointments | 110,521 |
| Missed appointments | 22,314 |
| Attended appointments | 88,207 |
| No-show rate | 20.19% |
| Attendance rate | 79.81% |

## Data Cleaning and Methodology
- Identified invalid appointment records.
- Excluded negative patient ages.
- Excluded appointments occurring before their scheduling dates.
- Calculated appointment attendance and no-show rates.
- Grouped appointment records by weekday and neighborhood.
- Applied a minimum of 100 appointments for neighborhood comparisons.

## Key Findings
- Approximately one in five appointments was missed.
- Friday had the highest no-show rate among weekdays at 21.23%.
- Thursday had the lowest weekday no-show rate at 19.35%.
- Saturday had a higher no-show rate but a substantially smaller sample size.

## Healthcare Recommendations
- Evaluate targeted appointment reminders.
- Investigate barriers to patient attendance.
- Consider additional patient outreach on higher-risk appointment days.
- Monitor appointment attendance through recurring performance reports.

## Technical Skills Demonstrated
- Data cleaning and validation
- SQL filtering and aggregation
- CASE WHEN statements
- GROUP BY and ORDER BY
- Date functions
- KPI development
- Excel data visualization
- Healthcare data interpretation

## Limitations
This observational analysis identifies patterns but does not establish causation. Additional research is needed to determine why patients miss appointments.

## About the Author
Public Health student at California State University, East Bay, with interests in healthcare analytics, clinical informatics, and improving patient outcomes through data-driven decision-making.

## Dashboard Preview

![Healthcare Dashboard](healthcare-dashboard.png..png)

## Data Visualizations

### Appointment Attendance Breakdown

![Appointment Attendance](appointment-attendance.png)

### No-Show Rate by Day of Week

![Weekday Analysis](weekday-analysis.png)

### Top 10 Neighborhoods by No-Show Rate

![Neighborhood Analysis](%20neighborhood-analysis.png)

## Dataset Source

- **Dataset:** Medical Appointment No Shows
- **Author:** Joni Hoppen / Aquarela Analytics
- **Source:** [Kaggle](https://www.kaggle.com/datasets/joniarroba/noshowappointments)
- **License:** [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)
- **Original records:** 110,527
- **Records after cleaning:** 110,521

The dataset was cleaned, filtered, and aggregated using SQL for educational and noncommercial portfolio purposes. Adapted dataset materials are shared under the original license.
