CREATE TABLE IF NOT EXISTS users (
 username VARCHAR(24) PRIMARY KEY,
 password_hash VARCHAR(180) NOT NULL,
 role_name VARCHAR(15) NOT NULL
);
CREATE TABLE IF NOT EXISTS patients (
 id INT PRIMARY KEY AUTO_INCREMENT,
 full_name VARCHAR(60) NOT NULL,
 age INT NOT NULL,
 phone VARCHAR(15) NOT NULL
);
CREATE TABLE IF NOT EXISTS staff (
 id INT PRIMARY KEY AUTO_INCREMENT,
 full_name VARCHAR(60) NOT NULL,
 department VARCHAR(60) NOT NULL,
 job VARCHAR(60) NOT NULL
);
CREATE TABLE IF NOT EXISTS admissions (
 id INT PRIMARY KEY AUTO_INCREMENT,
 patient_id INT NOT NULL,
 bed VARCHAR(10) NOT NULL,
 reason VARCHAR(80) NOT NULL,
 admitted DATE NOT NULL,
 discharged DATE,
 active INT DEFAULT 1,
 FOREIGN KEY(patient_id) REFERENCES patients(id),
 UNIQUE(patient_id,active),
 UNIQUE(bed,active)
);
CREATE TABLE IF NOT EXISTS visits (
 id INT PRIMARY KEY AUTO_INCREMENT,
 patient_id INT NOT NULL,
 staff_id INT NOT NULL,
 slot_time DATETIME NOT NULL,
 status VARCHAR(15) NOT NULL DEFAULT 'Scheduled',
 FOREIGN KEY(patient_id) REFERENCES patients(id),
 FOREIGN KEY(staff_id) REFERENCES staff(id),
 UNIQUE(staff_id,slot_time),
 UNIQUE(patient_id,slot_time)
);
CREATE TABLE IF NOT EXISTS bills (
 id INT PRIMARY KEY AUTO_INCREMENT,
 patient_id INT NOT NULL,
 description VARCHAR(80) NOT NULL,
 amount DECIMAL(10,2) NOT NULL CHECK(amount > 0),
 issued DATE NOT NULL,
 paid INT DEFAULT 0,
 FOREIGN KEY(patient_id) REFERENCES patients(id)
);
CREATE TABLE IF NOT EXISTS medicines (
 id INT PRIMARY KEY AUTO_INCREMENT,
 medicine VARCHAR(60) NOT NULL,
 quantity INT NOT NULL CHECK(quantity >= 0),
 expiry DATE NOT NULL
);
