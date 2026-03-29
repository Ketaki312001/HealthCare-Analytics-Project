create database healthcare_analysis_db;
-- kpi_1 Total Patients
SELECT COUNT(DISTINCT patient_id) AS total_patients
FROM patients;

-- Total Doctors
SELECT COUNT(DISTINCT Doctor_ID) AS total_doctorS
FROM doctor;

-- Total Visits
SELECT COUNT(*) AS total_visits
FROM visit;

-- Average Age of Patients
SELECT ROUND(AVG(age), 2) AS avg_patient_age
FROM patients;

-- Top 5 Diagnosed Conditions
SELECT Diagnosis, COUNT(*) AS diagnosis_count
FROM visit
GROUP BY Diagnosis
ORDER BY diagnosis_count DESC
LIMIT 5;


-- Follow-Up Rate
SELECT 
ROUND(
    (SUM(CASE WHEN Follow_Up_Required = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
    2
) AS follow_up_rate_percentage
FROM visit;

-- Average Treatment Cost Per Visit
SELECT ROUND(AVG(treatment_cost), 2) AS avg_treatment_cost
FROM treatment;

-- Total Lab Tests Conducted
SELECT COUNT(*) AS total_lab_tests
FROM lab_results;


-- Percentage of Abnormal Lab Results
SELECT 
ROUND(
    (SUM(CASE WHEN Test_Result = 'Abnormal' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
    2
) AS abnormal_lab_percentage
FROM lab_resultS;


-- Doctor Workload (Average Patients Per Doctor)

SELECT 
ROUND(COUNT(DISTINCT Patient_ID) * 1.0 / COUNT(DISTINCT Doctor_ID), 2)
AS avg_patients_per_doctor
FROM visit;


-- Total Revenue
SELECT round(sum(Treatment_Cost),2) AS Total_Revenue
FROM treatment;


