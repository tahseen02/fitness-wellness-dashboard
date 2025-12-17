-- Fitness & Wellness Analytics Project
-- Tools: MySQL
-- Create a database- "fitness" 
DROP DATABASE IF EXISTS fitness;
CREATE DATABASE fitness; 
USE fitness; 
-- Create a table "fitness_data";  Raw data table: fitness_data (backup, not modified) 
DROP TABLE IF EXISTS fitness_data; 
CREATE TABLE fitness_data (
    user_id INT,
    age INT,
    gender VARCHAR(10),
    membership_level VARCHAR(50),
    workout_date VARCHAR(50),
    workout_type VARCHAR(50),
    workout_duration INT,
    calories_burned INT,
    device_used VARCHAR(50),
    heart_rate_avg INT,
    steps INT
);
-- Create a Clean analytical table: fitness_clean
-- All analysis is performed on fitness_clean 
CREATE TABLE fitness_clean AS
SELECT *
FROM fitness_data;
-- Validation check
SELECT * FROM fitness_clean LIMIT 10; 
-- =================================================
-- Data Cleaning
-- =================================================
-- 1. Identify NULLs
SELECT SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_userid, 
SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS null_gender, 
SUM(CASE WHEN membership_level IS NULL THEN 1 ELSE 0 END) AS null_membership_level, 
SUM(CASE WHEN workout_date IS NULL THEN 1 ELSE 0 END) AS null_workoutdate, 
SUM(CASE WHEN workout_type IS NULL THEN 1 ELSE 0 END) AS null_workout_type, 
SUM(CASE WHEN workout_duration IS NULL THEN 1 ELSE 0 END) AS null_workoutduration,
SUM(CASE WHEN calories_burned IS NULL THEN 1 ELSE 0 END) AS null_caloriesburned,
SUM(CASE WHEN device_used IS NULL THEN 1 ELSE 0 END) AS null_deviceused, 
SUM(CASE WHEN heart_rate_avg IS NULL THEN 1 ELSE 0 END) AS null_heart_rate_avg,
SUM(CASE WHEN steps  IS NULL THEN 1 ELSE 0 END) AS null_steps
FROM fitness_clean;
 -- 2. Find invalid negative durations 
 SELECT * FROM fitness_clean
 WHERE workout_duration < 0;  
-- 3. Find invalid negative calories
 SELECT * FROM fitness_clean
 WHERE calories_burned < 0; 
-- 4. Find messy membership_levels 
SELECT DISTINCT membership_level FROM fitness_clean; 
-- 5. Find messy workout types
SELECT DISTINCT workout_type FROM fitness_clean; 
-- 6. Find messy devices
SELECT DISTINCT device_used FROM fitness_clean;  
-- 7. Standardize the membership_level col 
UPDATE fitness_clean SET membership_level = "Free" 
WHERE lower(membership_level) = "free"; 
UPDATE fitness_clean SET membership_level = "Premium" 
WHERE lower(membership_level) IN ("premiumm", "premum", "premium");
UPDATE fitness_clean SET membership_level = "Basic" 
WHERE lower(membership_level) = "basic"; 
-- 8. Standardize the workout_type col 
UPDATE fitness_clean SET workout_type = "Yoga" 
WHERE lower(workout_type) = "yoga";
UPDATE fitness_clean SET workout_type = "HIIT" 
WHERE lower(workout_type) = "hiit";
UPDATE fitness_clean SET workout_type = "Cardio" 
WHERE lower(workout_type) = "cardio"; 
-- 9. Standardize the device_used col 
UPDATE fitness_clean SET device_used = "Mobile" 
WHERE lower(device_used) IN ("mob", "mobile"); 
UPDATE fitness_clean SET device_used = "Web" 
WHERE lower(device_used) = "web"; 
UPDATE fitness_clean SET device_used = "Smartwatch" 
WHERE lower(device_used) IN ("smart watch", "smartwatch");  
-- 10. Clean invalid ages 
UPDATE fitness_clean SET age = NULL 
WHERE age < 13 OR age > 90; 
-- 11. Clean invalid workout_duration 
UPDATE fitness_clean SET workout_duration = NULL 
WHERE workout_duration < 0 ; 
-- 12. Clean invalid calories_burned
UPDATE fitness_clean SET calories_burned = NULL 
WHERE calories_burned < 0 ; 
-- 13. Standardize the date format 
UPDATE fitness_clean SET workout_date_clean = STR_TO_DATE(workout_date, '%Y-%m-%d')
WHERE workout_date RLIKE '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'; 
UPDATE fitness_clean SET workout_date_clean = STR_TO_DATE(workout_date, '%d/%m/%Y') 
WHERE workout_date RLIKE '^[0-9]{2}/[0-9]{2}/[0-9]{4}$';
UPDATE fitness_clean SET workout_date_clean = STR_TO_DATE(workout_date, '%m-%d-%Y')
WHERE workout_date RLIKE '^[0-9]{2}-[0-9]{2}-[0-9]{4}$';  
UPDATE fitness_clean SET workout_date_clean = STR_TO_DATE(workout_date, '%b %d %Y') 
WHERE workout_date RLIKE '^[A-Za-z]{3} [0-9]{2} [0-9]{4}$'; 
-- =================================================
-- KPI 
-- =================================================
-- 1. Total number of workouts
SELECT COUNT(workout_type) AS total_workouts FROM fitness_clean; 
-- 2. Number of unique users 
SELECT COUNT(DISTINCT user_id) AS total_users FROM fitness_clean; 
-- 3. Average workout duration 
SELECT ROUND(AVG(workout_duration), 2) AS avg_duration_mins FROM fitness_clean 
WHERE workout_duration > 0; 
-- 4. Average calories burned 
SELECT ROUND(AVG(calories_burned), 2) AS avg_calories_burned FROM fitness_clean; 
-- 5. Most popular workout type 
SELECT workout_type, COUNT(workout_type) AS total_sessions FROM fitness_clean 
GROUP BY workout_type 
ORDER BY total_sessions DESC;  
-- 6. Most used device 
SELECT device_used, COUNT(device_used) AS usage_count FROM fitness_clean 
GROUP BY device_used 
ORDER BY usage_count DESC; 
-- 7. Average heart rate
SELECT AVG(heart_rate_avg) AS avg_heart_rate FROM fitness_clean; 
-- 8. Total steps logged 
SELECT SUM(steps) AS total_steps FROM fitness_clean; 
-- =================================================
-- USER BEHAVIOUR ANALYSIS 
-- =================================================
-- 1. Calories Burned by Workout Type 
SELECT workout_type, ROUND(AVG(calories_burned), 2) AS avg_calories, 
ROUND(AVG(workout_duration), 2) AS avg_duration FROM fitness_clean 
GROUP BY workout_type 
ORDER BY avg_calories DESC; 
-- 2. Workout Duration by Workout Type 
SELECT workout_type, ROUND(AVG(workout_duration), 2) AS avg_duration, 
MIN(workout_duration) AS min_duration, 
MAX(workout_duration) AS max_duration, 
COUNT(*) AS total_duration
FROM fitness_clean 
GROUP BY workout_type 
ORDER BY avg_duration DESC; 
-- 3. Workouts per Membership Level
SELECT membership_level, COUNT(*) AS total_workouts, 
ROUND(AVG(workout_duration), 2) AS avg_duration,  AVG(calories_burned) AS avg_calories 
FROM fitness_clean 
GROUP BY membership_level 
ORDER BY avg_duration DESC;   
-- 4. Device Usage by Membership Level
SELECT membership_level, device_used, COUNT(*) AS usage_count 
FROM fitness_clean 
GROUP BY membership_level, device_used 
ORDER BY membership_level, usage_count DESC; 
-- 5. Calories Burned by Device Used 
SELECT device_used, ROUND(AVG(calories_burned), 2) AS avg_calories, 
AVG(workout_duration) AS avg_duration, COUNT(*) AS total_sessions
FROM fitness_clean 
GROUP BY device_used 
ORDER BY avg_calories DESC; 
-- 6. Avg calories by gender 
SELECT gender, ROUND(AVG(calories_burned), 2) AS avg_calories, 
ROUND(AVG(workout_duration), 2) AS avg_duration, COUNT(*) AS total_sessions
FROM fitness_clean 
GROUP BY gender
ORDER BY avg_calories DESC; 
-- 7. Workout Type Preference by Gender
SELECT gender, workout_type, COUNT(*) AS total_sessions 
FROM fitness_clean 
GROUP BY gender, workout_type 
ORDER BY gender, total_sessions; 
-- 8. Device Preference by Gender 
SELECT gender, device_used, COUNT(*) AS usage_count 
FROM fitness_clean 
GROUP BY gender, device_used 
ORDER BY gender, usage_count; 
-- =================================================
-- Timeline Analysis 
-- =================================================
-- 1. Workouts per Month 
SELECT DATE_FORMAT(workout_Date, '%Y-%m') AS month, 
COUNT(*) AS total_sessions FROM fitness_clean 
GROUP BY month 
ORDER BY month;  
-- 2. Average Calories Burned per Month (HOW does workout intensity change over time?) 
SELECT DATE_FORMAT(workout_date, '%Y-%m') AS month, 
ROUND(AVG(calories_burned), 2) AS avg_calories 
FROM fitness_clean 
GROUP BY month 
ORDER BY month;  
-- 3. Average Workout Duration per Month 
SELECT DATE_FORMAT(workout_date, '%Y-%m') AS month, 
ROUND(AVG(workout_duration), 2) AS avg_duration 
FROM fitness_clean 
GROUP BY month 
ORDER BY month; 