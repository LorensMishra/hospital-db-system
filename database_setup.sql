/*
	1. Firstly drop database hospital if it already exists
	2. Create database hospital name
*/
DROP DATABASE IF EXISTS hospital;
CREATE DATABASE hospital;


--	Table structure matching CSV format for hospital.csv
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
--	Show the table structure
	SELECT * FROM hospital_data;

/*	
	Right click on table hospital_data and import data from csv file 
	again chek the data same as csv file or not
*/
	SELECT * FROM hospital_data;

