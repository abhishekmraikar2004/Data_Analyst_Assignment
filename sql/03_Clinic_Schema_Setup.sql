-- Create Patients Table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    city VARCHAR(50),
    phone VARCHAR(15)
);


-- Create Doctors Table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);


-- Create Appointments Table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);


-- Create Clinic Sales Table (Revenue)
CREATE TABLE clinic_sales (
    sale_id INT PRIMARY KEY,
    appointment_id INT,
    sales_channel VARCHAR(50),
    amount DECIMAL(10,2),
    sale_date DATE,

    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


-- Create Expenses Table
CREATE TABLE expenses (
    expense_id INT PRIMARY KEY,
    expense_type VARCHAR(100),
    amount DECIMAL(10,2),
    expense_date DATE
);



-- Insert Patients
INSERT INTO patients VALUES
(1, 'Ravi Kumar', 'Male', 'Bangalore', '9876543210'),
(2, 'Sneha Reddy', 'Female', 'Hyderabad', '9123456780'),
(3, 'Amit Sharma', 'Male', 'Delhi', '9988776655');


-- Insert Doctors
INSERT INTO doctors VALUES
(101, 'Dr. Mehta', 'Cardiology'),
(102, 'Dr. Rao', 'Dermatology'),
(103, 'Dr. Singh', 'Orthopedics');


-- Insert Appointments
INSERT INTO appointments VALUES
(1, 1, 101, '2024-01-10'),
(2, 2, 102, '2024-01-15'),
(3, 3, 103, '2024-02-01');


-- Insert Clinic Sales (Revenue)
INSERT INTO clinic_sales VALUES
(1, 1, 'Online', 3000, '2024-01-10'),
(2, 2, 'Walk-in', 2000, '2024-01-15'),
(3, 3, 'Online', 4000, '2024-02-01');


-- Insert Expenses
INSERT INTO expenses VALUES
(1, 'Medicines', 1500, '2024-01-05'),
(2, 'Electricity', 1000, '2024-01-20'),
(3, 'Equipment', 2500, '2024-02-05');