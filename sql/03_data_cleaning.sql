-- Project: Hospital Data Quality Analysis
-- Phase 3: Data Cleaning
-- Step 1: Inspect original hospital rating values

SELECT DISTINCT (hospital_overall_rating)
FROM hospitals_raw;

-- Step 2: Convert unavailable ratings to NULL

SELECT DISTINCT
    hospital_overall_rating AS original_rating,
    NULLIF(hospital_overall_rating, 'Not Available') AS cleaned_rating
FROM hospitals_raw
ORDER BY original_rating;

-- Step 3: Convert cleaned ratings to integers

SELECT DISTINCT
    hospital_overall_rating AS original_rating,
    CAST(
        NULLIF(hospital_overall_rating, 'Not Available')
        AS INTEGER
    ) AS cleaned_rating
FROM hospitals_raw
ORDER BY original_rating;

-- Step 4: Test average rating calculation

SELECT AVG(
	CAST(NULLIF(
	hospital_overall_rating, 'Not Available') 
	AS INTEGER)) 
	FROM hospitals_raw;

-- Step 5: Round average rating to two decimal places

SELECT ROUND(
    AVG(
        CAST(
            NULLIF(hospital_overall_rating, 'Not Available')
            AS INTEGER
        )
    ), 2
) AS average_rating
FROM hospitals_raw;

-- Step 6: Create cleaned hospital table

CREATE TABLE hospitals_clean AS
SELECT
    facility_id,
    facility_name,
    address,
    city,
    state,
    zip_code,
    county_parish,
    telephone_number,
    hospital_type,
    hospital_ownership,
    emergency_services,
    birthing_friendly_designation,
    CAST(
        NULLIF(hospital_overall_rating, 'Not Available')
        AS INTEGER
    ) AS hospital_overall_rating,
    hospital_overall_rating_footnote
FROM hospitals_raw;

-- Step 7: Verify cleaned table record count
-- Expected: 5435
-- Actual: 5435
-- Result: Passed

SELECT COUNT (*)
FROM hospitals_clean;

-- Step 8: Check for lost facility IDs
-- Result: 0 missing IDs
-- Validation passed

SELECT COUNT(*)
FROM hospitals_raw AS r
LEFT JOIN hospitals_clean AS c
    ON r.facility_id = c.facility_id
WHERE c.facility_id IS NULL;

-- Step 9: Validate rating transformation
-- Expected NULL ratings: 2269
-- Actual NULL ratings: 2269
-- Result: Passed

SELECT COUNT(*)
FROM hospitals_clean
WHERE hospital_overall_rating IS NULL;

-- Step 10: Verify average hospital rating
-- Raw data average: 3.21
-- Cleaned data average: 3.21
-- Result: Passed

SELECT ROUND(
    AVG(hospital_overall_rating
    ), 2)
AS average_rating
FROM hospitals_clean;