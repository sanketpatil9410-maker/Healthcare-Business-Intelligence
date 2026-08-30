-- Create the database
CREATE DATABASE healthcare_analytics;
USE healthcare_analytics;

-- Create the table schema
CREATE TABLE healthcare_cleaned (
    name VARCHAR(255),
    age INT,
    gender VARCHAR(50),
    blood_type VARCHAR(10),
    medical_condition VARCHAR(100),
    date_of_admission DATE,
    doctor VARCHAR(255),
    hospital VARCHAR(255),
    insurance_provider VARCHAR(100),
    billing_amount DECIMAL(15, 2),
    room_number INT,
    admission_type VARCHAR(50),
    discharge_date DATE,
    medication VARCHAR(100),
    test_results VARCHAR(50),
    length_of_stay INT,
    age_group VARCHAR(20),
    admission_month VARCHAR(20),
    admission_year INT,
    admission_quarter VARCHAR(10),
    admission_day VARCHAR(20)
);
