USE healthcare_analytics;

-- Total Admissions
SELECT 
    COUNT(*) AS total_admissions
FROM healthcare_cleaned;

-- Total Revenue
SELECT 
    ROUND(SUM(billing_amount), 2) AS total_revenue
FROM healthcare_cleaned;

-- Average Billing Amount
SELECT 
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned;

-- Minimum & Maximum Billing
SELECT
    ROUND(MIN(billing_amount), 2) AS minimum_bill,
    ROUND(MAX(billing_amount), 2) AS maximum_bill
FROM healthcare_cleaned;

-- Admissions by Medical Condition
SELECT
    medical_condition,
    COUNT(*) AS admissions
FROM healthcare_cleaned
GROUP BY medical_condition
ORDER BY admissions DESC;

-- Revenue by Medical Condition
SELECT
    medical_condition,
    ROUND(SUM(billing_amount), 2) AS total_revenue
FROM healthcare_cleaned
GROUP BY medical_condition
ORDER BY total_revenue DESC;

-- Average Billing by Medical Condition
SELECT
    medical_condition,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY medical_condition
ORDER BY average_billing DESC;

-- Average Length of Stay by Medical Condition
SELECT
    medical_condition,
    ROUND(AVG(length_of_stay), 2) AS average_los
FROM healthcare_cleaned
GROUP BY medical_condition
ORDER BY average_los DESC;

-- Admissions by Admission Type
SELECT
    admission_type,
    COUNT(*) AS admissions
FROM healthcare_cleaned
GROUP BY admission_type
ORDER BY admissions DESC;

-- Revenue by Admission Type
SELECT
    admission_type,
    ROUND(SUM(billing_amount), 2) AS total_revenue
FROM healthcare_cleaned
GROUP BY admission_type
ORDER BY total_revenue DESC;

-- Average Billing by Admission Type
SELECT
    admission_type,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY admission_type
ORDER BY average_billing DESC;

--  Admissions by Gender
SELECT
    gender,
    COUNT(*) AS admissions
FROM healthcare_cleaned
GROUP BY gender
ORDER BY admissions DESC;

-- Admissions by Age Group
SELECT
    age_group,
    COUNT(*) AS admissions
FROM healthcare_cleaned
GROUP BY age_group
ORDER BY admissions DESC;

--  Top 10 Hospitals by Revenue
SELECT
    hospital,
    ROUND(SUM(billing_amount), 2) AS total_revenue
FROM healthcare_cleaned
GROUP BY hospital
ORDER BY total_revenue DESC
LIMIT 10;

-- Monthly Admissions
SELECT
    DATE_FORMAT(date_of_admission, '%Y-%m') AS admission_month,
    COUNT(*) AS admissions
FROM healthcare_cleaned
GROUP BY DATE_FORMAT(date_of_admission, '%Y-%m')
ORDER BY admission_month;

-- Top 10 Most Expensive Admissions
SELECT
    name,
    age,
    medical_condition,
    admission_type,
    billing_amount
FROM healthcare_cleaned
ORDER BY billing_amount DESC
LIMIT 10;

-- Average LOS by Admission Type
SELECT
    admission_type,
    ROUND(AVG(length_of_stay), 2) AS average_los
FROM healthcare_cleaned
GROUP BY admission_type
ORDER BY average_los DESC;

-- Insurance Provider Analysis
SELECT
    insurance_provider,
    COUNT(*) AS admissions,
    ROUND(SUM(billing_amount), 2) AS total_revenue,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY insurance_provider
ORDER BY total_revenue DESC;


-- Medical Condition + Admission Type

SELECT
    medical_condition,
    admission_type,
    COUNT(*) AS admissions,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY
    medical_condition,
    admission_type
ORDER BY average_billing DESC;

-- Above-Average Billing ⭐⭐⭐

SELECT
    name,
    age,
    medical_condition,
    billing_amount
FROM healthcare_cleaned
WHERE billing_amount >
(
    SELECT AVG(billing_amount)
    FROM healthcare_cleaned
)
ORDER BY billing_amount DESC;


-- High-Cost Condition + Admission Type
SELECT
    medical_condition,
    admission_type,
    ROUND(AVG(billing_amount), 2) AS average_cost
FROM healthcare_cleaned
GROUP BY
    medical_condition,
    admission_type
HAVING AVG(billing_amount) >
(
    SELECT AVG(billing_amount)
    FROM healthcare_cleaned
)
ORDER BY average_cost DESC;


-- Test Result Distribution
SELECT
    test_results,
    COUNT(*) AS patient_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_cleaned),
        2
    ) AS percentage
FROM healthcare_cleaned
GROUP BY test_results
ORDER BY patient_count DESC;


-- Age Group + Average Billing
SELECT
    age_group,
    COUNT(*) AS admissions,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY age_group
ORDER BY average_billing DESC

-- Doctor-Level Analysis
SELECT
    doctor,
    COUNT(*) AS admissions,
    ROUND(SUM(billing_amount), 2) AS total_revenue,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_cleaned
GROUP BY doctor
ORDER BY total_revenue DESC
LIMIT 10;

-- Hospital Operational Analysis
SELECT
    hospital,
    COUNT(*) AS admissions,
    ROUND(AVG(length_of_stay), 2) AS average_los,
    ROUND(AVG(billing_amount), 2) AS average_billing,
    ROUND(SUM(billing_amount), 2) AS total_revenue
FROM healthcare_cleaned
GROUP BY hospital
ORDER BY total_revenue DESC
LIMIT 10;


