CREATE TABLE sleep_health (
    person_id INTEGER PRIMARY KEY,
	gender VARCHAR(20),
	age INTEGER,
	occupation VARCHAR(100),
	sleep_duration NUMERIC(3,1),
	quality_of_sleep INTEGER,
	physical_activity_level INTEGER,
	stress_level INTEGER,
	bmi_category VARCHAR(30),
	blood_pressure VARCHAR(10),
	heart_rate INTEGER,
	daily_steps INTEGER,
	sleep_disorder VARCHAR(50),
	activity_category VARCHAR(20),
	systolic_bp INTEGER,
	diastolic_bp INTEGER
);

select *
from sleep_health

select count(*)
from sleep_health;

select *
from sleep_health
limit 10;

-- Q1: Which occupations have the highest average sleep quality, and how many participants are represented in each occupation?
select
    occupation,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as 
avg_sleep_quality
from sleep_health
group by occupation
order by avg_sleep_quality DESC;
-- FINDINGS:
-- Enginners recorded the highest average sleep quality (8.41),
-- followed by lawyers and accountants (7.89 each)
-- NOTE:
-- Some occupations had very small participant groups.
-- Findings should therefore be interpreted cautiously.

-- Q2: How does stress level relate to average sleep quality?
select
    stress_level,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as
avg_sleep_quality
from sleep_health
group by stress_level
order by stress_level asc;
-- FINDINGS
-- Stress level 3 recorded the highest average sleep
-- quality (8.97), while stress level 8 recorded the lowest average (5.86)
-- Overall, the average sleep quality generally decreased as stress levels increased.
-- NOTE: 
-- The relationship is not perfectly consistent.
-- These findings show an association, not causation.

-- Q3: How does physical activity relate to sleep quality and sleep duration?
select 
    activity_category,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as avg_sleep_quality,
	round(avg(sleep_duration), 2) as avg_sleep_duration
	from sleep_health
	group by activity_category
	order by avg_sleep_quality desc;
-- FINDINGS
-- Moderate activity recorded the highest average sleep quality (7.79)
-- High activity recorded the longest average sleep duration (7.46 hrs)
-- Low activity recorded the lowest average sleep
-- Quality (6.79) and shortest sleep duration (6.81 hours)
-- NOTE:
-- Activity categories are project-defined analytical groups. Findings show associations, not causation.

-- Q4: How does sleep duration relate to average sleep quality?
select 
    sleep_duration,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as avg_sleep_quality
from sleep_health
group by sleep_duration
order by sleep_duration asc;
-- FINDINGS:
-- Shorter sleep durations generally recorded lower average sleep quality.
-- Participants sleeping around 7.1 to 7.9 hours generally recorded higher avg sleep quality.
-- Sleep durations between 8.0 and 8.5 hours recorded an avg sleep quality of 9.00
-- NOTE:
-- Some sleep-duration groups have small partcipant counts. Findings shouls be interpreted cautiously.
-- The results show association, not causation.

-- Q5 What is the distribution of sleep disorderd, and how much data is missing?
select 
    case
	    when sleep_disorder is null
then 'Not recorded'
        else sleep_disorder
	end as sleep_disorder_status,
	count(*) as total_participants,
	round(
        count(*) * 100.0 / (select
count(*) from sleep_health),
        2
	) as percentage
from sleep_health
group by sleep_disorder_status
order by total_participants desc;
-- FINDINGS:
-- 219 participants (58.56%) had no recorded sleep disorder information.
-- Sleep Apnea was recorded for 78 participants (20.86%).
-- Insomnia was recorded for 77 participants (20.59%)
-- NOTE:
-- A substantial proportion of the Sleep Disorder column is missing.
-- Missing values should not be interpreted as absence of a sleep disorder.
-- Further analysis involving this column should acknowledge the missing data limitation.

-- Q6  How does BMI category relate to sleep quality and sleep duration?
select 
    bmi_category,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as
avg_sleep_quality,
    round(avg(sleep_duration), 2) as
avg_sleep_duration
from sleep_health
group by bmi_category
order by avg_sleep_quality desc;
-- FINDINGS:
-- The Normal BMI category recorded the highest average sleep quality (7.64) and sleep duration (7.39 hours).
-- The Overweight category recorded average sleep quality of 6.90 and sleep duration of 6.77 hours.
-- The obese category recorded the lowest average sleep quality (6.40).
-- NOTE:
-- The Obese category contains only 10 participants. 
-- Findings shouls be interpreted cautiously and do not establish a causal relationship.

-- Q7 How does blood pressure relate to sleep quality and sleep duration?
select 
    systolic_bp,
	diastolic_bp,
	count(*) as total_participants,
	round(avg(quality_of_sleep), 2) as
avg_sleep_quality,
    round(avg(sleep_duration), 2) as
avg_sleep_duration
from sleep_health 
group by systolic_bp, diastolic_bp
order by systolic_bp asc, diastolic_bp asc;
-- FINDINGS
-- 1. The most common blood pressure combination was 130/85, with 99 participants.
-- 2. The 115/75 group had the highest average sleep quality among the larger groups at 8.00
-- 3. The 135/90 group had the shortest average sleep duration among the larger groups, at 6.60
-- 4. There was no consistent pattern between blood pressure combinations and average sleep quality or duration.
-- LIMITATIONS:
-- Some blood pressure combinations had very few participants, making their averages less reliable.
-- These are descriptive associations and do not establish that blood pressure influences sleep quality or duration.

-- Q8 How do age groups relate to sleep quality and sleep duration?
SELECT
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,

    COUNT(*) AS total_participants,

    ROUND(AVG(quality_of_sleep), 2) AS avg_sleep_quality,

    ROUND(AVG(sleep_duration), 2) AS avg_sleep_duration

FROM sleep_health

GROUP BY 1

ORDER BY MIN(age);
-- FINDINGS:
-- 1. Participants aged 50 and above had the highest average sleep quality (8.17) and sleep duration (7.63 hours)
-- 2. Participants under 30 had the lowest average sleep quality (5.79) and sleep duration (6.47 hours)
-- 3. The 30-39 age group had the largest representation, with 142 participants.
-- 4. Average sleep quality and duration varied across the age groups.
-- LIMITATIONS:
-- The under - 30 age group had only 19 participants, which limits comparisons with larger groups.
-- These results describe associations within this datasey and do not establish causation.

SELECT
    COUNT(*) AS total_participants,
    MIN(sleep_duration) AS minimum_duration,
    MAX(sleep_duration) AS maximum_duration,
    ROUND(AVG(sleep_duration), 4) AS avg_sleep_duration
FROM sleep_health
WHERE activity_category = 'Moderate';

SELECT
    ROUND(AVG(age), 2) AS avg_age,
    ROUND(AVG(sleep_duration), 2) AS avg_sleep_duration,
    ROUND(AVG(quality_of_sleep), 2) AS avg_sleep_quality,
    ROUND(AVG(physical_activity_level), 2) AS avg_physical_activity,
    ROUND(AVG(stress_level), 2) AS avg_stress_level
FROM sleep_health;