-- Data Cleaning Queries for Healthcare Dataset

-- 1. Create a cleaned table (example schema structure based on dataset)

CREATE TABLE healthcare_cleaned AS
SELECT *
FROM raw_healthcare_data
WHERE Patient_ID IS NOT NULL;


-- 2. Standardize Date Formats

UPDATE healthcare_cleaned
SET date_of_admission = STR_TO_DATE(date_of_admission, '%Y-%m-%d'),
    discharge_date = STR_TO_DATE(discharge_date, '%Y-%m-%d');


-- 3. Handle Missing Values


DELETE FROM healthcare_cleaned
WHERE billing_amount IS NULL OR billing_amount = 0;


-- 4. Standardize Categorical Variables

UPDATE healthcare_cleaned
SET gender = UPPER(SUBSTRING(gender, 1, 1))
WHERE gender IN ('Male', 'Female', 'm', 'f');


-- 5. Calculate Length of Stay (if not already provided)

ALTER TABLE healthcare_cleaned ADD COLUMN length_of_stay INT;
UPDATE healthcare_cleaned
SET length_of_stay = DATEDIFF(discharge_date, date_of_admission);

