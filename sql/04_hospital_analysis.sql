-- Project: Hospital Data Quality Analysis
-- Phase 4: Exploratory Data Analysis
-- Data source: CMS Hospital General Information

-- Analysis 1: Count Indiana hospital facilities
-- Result: 145 facilities

SELECT COUNT (*)
FROM hospitals_clean
WHERE state='IN';

-- Analysis 2: Indiana hospitals with emergency services
-- Result: 115 of 145 facilities (79.31%)

SELECT COUNT (*)
FROM hospitals_clean
WHERE state = 'IN' and emergency_services = 'Yes';

-- Analysis 3: Group Indiana hospitals by emergency services
-- With emergency services: 115 (79.31%)
-- Without emergency services: 30 (20.69%)
-- Total: 145 facilities

SELECT emergency_services, COUNT(*) AS hospital_count
FROM hospitals_clean
WHERE state = 'IN'
GROUP BY emergency_services
ORDER BY hospital_count DESC;

-- Analysis 4: Indiana hospitals by hospital type
-- Acute Care Hospitals: 79
-- Critical Access Hospitals: 33
-- Psychiatric: 31
-- Acute Care - Veterans Administration: 2
-- Total: 145 facilities across 4 hospital types

SELECT hospital_type, COUNT (*)
FROM hospitals_clean
WHERE state = 'IN'
GROUP BY hospital_type 
ORDER BY COUNT DESC;

-- Analysis 5: Average Indiana hospital rating
-- Result: 3.35 out of 5
-- Overall dataset average: 3.21
-- Average excludes unavailable ratings

SELECT ROUND(
    AVG(hospital_overall_rating
    ), 2)
AS average_rating
FROM hospitals_clean
WHERE state='IN';

-- Analysis 6: Indiana hospital rating availability
-- Total facilities: 145
-- Rated facilities: 89 (61.38%)
-- Unrated facilities: 56 (38.62%)

SELECT
    COUNT(*) AS total_hospitals,
    COUNT(hospital_overall_rating) AS rated_hospitals
FROM hospitals_clean
WHERE state = 'IN';