# ALL TABLES


CREATE TABLE Pharmacy (
    pharmacy_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE Drug_name (
    standard_name VARCHAR(100) PRIMARY KEY,
    standard_dosage VARCHAR(50),
    category VARCHAR(50)
);

CREATE TABLE Medicine_info (
    medicine_id INT PRIMARY KEY,
    scientific_name VARCHAR(150),
    standard_name VARCHAR(100),
    FOREIGN KEY (standard_name) REFERENCES Drug_name(standard_name)
);

CREATE TABLE Pharmacist (
    pharmacist_id INT PRIMARY KEY,
    pharmacy_id INT NOT NULL,
    fname VARCHAR(50),
    lname VARCHAR(50),
    ph_phone VARCHAR(20),
    ph_email VARCHAR(100),
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id)
);

CREATE TABLE Inventory (
    pharmacy_id INT,
    medicine_id INT,
    stock INT DEFAULT 0,
    expiration DATE,
    PRIMARY KEY (pharmacy_id, medicine_id),
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicine_info(medicine_id)
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    fname VARCHAR(50),
    lname VARCHAR(50),
    license_num VARCHAR(50),
    specialization VARCHAR(100),
    d_phone VARCHAR(20),
    d_email VARCHAR(100)
);

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    fname VARCHAR(50),
    lname VARCHAR(50),
    gender CHAR(1),
    date_of_birth DATE,
    p_phone VARCHAR(20),
    p_address VARCHAR(255),
    insurance_provider VARCHAR(100)
);

CREATE TABLE Prescribes (
    doctor_id INT,
    medicine_id INT,
    date_issued DATE,
    dosage VARCHAR(50),
    quantity INT DEFAULT 1,
    PRIMARY KEY (doctor_id, medicine_id, date_issued),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicine_info(medicine_id)
);

CREATE TABLE Seen (
    doctor_id INT,
    patient_id INT,
    PRIMARY KEY (doctor_id, patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);