CREATE DATABASE Hospital_Management;
USE Hospital_Management;
DROP DATABASE Hospital_Management;
CREATE TABLE patinets (
	patient_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    room_number INT ,
    hiv_status VARCHAR(50),
    mental_health_history VARCHAR(255)
);

INSERT INTO patinets (patient_id, full_name, age, room_number, hiv_status, mental_health_history)
VALUES
(1, 'Minh Thu', 30, '101', 'Negative', 'None'),
(2, 'Hồng Văn', 40, '101', 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, '101', 'Negative', 'None');


CREATE VIEW reception_patient_view AS
SELECT patient_id, full_name, age, room_number
FROM patinets
WHERE age >= 0
WITH CHECK OPTION;

-- KIỂM TRA DỮ LIỆU:
SELECT * 
FROM reception_patient_view;

-- cập nhật tuổi hợp lệ:
UPDATE  reception_patient_view
SET age = 25
WHERE patient_id = 3;

-- cập nhật tuổi không hợp lệ: 
UPDATE reception_patient_view
SET age = -25
WHERE patient_id = 3;

-- KIỂM TRA DỮ LIÊU: 
SELECT * 
FROM reception_patient_view 
WHERE patient_id = 3;
