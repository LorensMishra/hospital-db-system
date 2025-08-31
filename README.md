# Hospital Database Management System

A comprehensive PostgreSQL database solution for managing hospital data, including patient statistics, medical expenses, and department-wise analytics.

## 📁 Repository Structure

```
hospital-db-system/
│
├── database_setup.sql    # Database creation and table schema
├── queries.sql          # All SQL queries for analysis
├── hospital.csv         # Sample data file
└── README.md           # This file
```

## 🚀 Quick Start

### Prerequisites
- PostgreSQL installed and running
- Access to psql or pgAdmin interface

### Installation Steps

1. **Create the database:**
```sql
DROP DATABASE IF EXISTS hospital;
CREATE DATABASE hospital;
```

2. **Create the table structure:**
```sql
CREATE TABLE hospital_data (
    hospital_name VARCHAR(255),
    location VARCHAR(100),
    department VARCHAR(100),
    doctors_count INTEGER,
    patients_count INTEGER,
    admission_date DATE,
    discharge_date DATE,
    medical_expenses NUMERIC(10, 2)
);
```

3. **Import data from CSV:**
   - Using pgAdmin: Right-click on table → Import → Select CSV file
   - Using command line:
   ```sql
   COPY hospital_data FROM '/path/to/hospital.csv' DELIMITER ',' CSV HEADER;
   ```

## 📊 Analytical Queries

The repository includes 10 comprehensive SQL queries for hospital data analysis:

### 1. Total Number of Patients
```sql
SELECT SUM(patients_count) AS total_patients FROM hospital_data;
```

### 2. Average Doctors per Hospital
```sql
SELECT AVG(doctors_count) AS avg_doctors_per_hospital FROM hospital_data;
```

### 3. Top 3 Departments by Patient Count
```sql
SELECT department, SUM(patients_count) AS total_patients
FROM hospital_data
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;
```

### 4. Hospital with Maximum Medical Expenses
```sql
SELECT hospital_name, location, SUM(medical_expenses) AS total_expenses
FROM hospital_data
GROUP BY hospital_name, location
ORDER BY total_expenses DESC
LIMIT 1;
```

### 5. Daily Average Medical Expenses
```sql
SELECT 
    hospital_name,
    location,
    SUM(medical_expenses) / SUM(discharge_date - admission_date + 1) AS avg_daily_expenses
FROM hospital_data
GROUP BY hospital_name, location;
```

### 6. Longest Hospital Stay
```sql
SELECT 
    hospital_name,
    location,
    department,
    (discharge_date - admission_date) AS stay_duration
FROM hospital_data
ORDER BY stay_duration DESC
LIMIT 1;
```

### 7. Total Patients Treated Per City
```sql
SELECT 
    location AS city,
    SUM(patients_count) AS total_patients
FROM hospital_data
GROUP BY location
ORDER BY total_patients DESC;
```

### 8. Average Length of Stay Per Department
```sql
SELECT 
    department,
    AVG(discharge_date - admission_date) AS avg_stay_days
FROM hospital_data
GROUP BY department
ORDER BY avg_stay_days DESC;
```

### 9. Department with Lowest Number of Patients
```sql
SELECT 
    department,
    SUM(patients_count) AS total_patients
FROM hospital_data
GROUP BY department
ORDER BY total_patients ASC
LIMIT 1;
```

### 10. Monthly Medical Expenses Report
```sql
SELECT 
    EXTRACT(YEAR FROM admission_date) AS year,
    EXTRACT(MONTH FROM admission_date) AS month,
    SUM(medical_expenses) AS total_expenses
FROM hospital_data
GROUP BY year, month
ORDER BY year, month;
```

## 📋 Data Structure

The `hospital_data` table contains the following fields:
- `hospital_name`: Name of the hospital (VARCHAR)
- `location`: City where hospital is located (VARCHAR)
- `department`: Medical department (VARCHAR)
- `doctors_count`: Number of doctors (INTEGER)
- `patients_count`: Number of patients (INTEGER)
- `admission_date`: Patient admission date (DATE)
- `discharge_date`: Patient discharge date (DATE)
- `medical_expenses`: Total medical expenses (NUMERIC)

## 🛠️ Usage Tips

1. Ensure dates in your CSV file match the format expected by PostgreSQL (YYYY-MM-DD)
2. For DD-MM-YYYY format, use the TO_DATE() function during import
3. Verify data integrity after import with:
   ```sql
   SELECT COUNT(*) FROM hospital_data;
   SELECT * FROM hospital_data LIMIT 5;
   ```

## 📈 Sample Insights

This database system can help you:
- Track patient demographics across cities
- Analyze department-wise performance metrics
- Monitor medical expenses and resource allocation
- Optimize hospital operations based on stay durations

<img width="377" height="196" alt="image" src="https://github.com/user-attachments/assets/bb158251-2361-4e9e-b180-35de29190525" />
<img width="1517" height="152" alt="image" src="https://github.com/user-attachments/assets/c504c2cc-2552-4ded-b702-c45fd6f54740" />

