-- Validation 1: Verify imported record count
-- Expected: 5435
-- Actual: 5435
-- Result: Passed

SELECT COUNT(*)
FROM hospitals_raw;

-- Validation 2: Check facility ID uniqueness
-- Total records: 5435
-- Unique facility IDs: 5435
-- Result: Passed. No duplicate or NULL IDs.

select count (
distinct facility_id
)
from hospitals_raw;

-- Validation 3: Count unavailable ratings
-- Result: 2269 records

SELECT COUNT(*)
FROM hospitals_raw
WHERE hospital_overall_rating = 'Not Available';

-- Validation 4: Check for NULL hospital ratings
-- Result: 0 NULL values

SELECT COUNT(*)
FROM hospitals_raw
WHERE hospital_overall_rating IS NULL;

-- Validation 5: Check for invalid hospital ratings
-- Result: 0 invalid values
-- Validation passed

SELECT COUNT(*)
FROM hospitals_raw
WHERE hospital_overall_rating
NOT IN ('1','2','3','4','5','Not Available');

-- Validation 6: Verify facility ID length
-- Expected length: 6 characters
-- Invalid lengths: 0
-- Result: Passed

SELECT Count(*)
FROM hospitals_raw
WHERE length(facility_id)<> 6;

-- Validation 7: Check for missing facility names
-- Result: 0 missing names
-- Validation passed

SELECT COUNT(*) 
FROM hospitals_raw 
WHERE facility_name IS NULL OR TRIM(facility_name) = '';



