 USE ss10;

DROP TABLE IF EXISTS patients;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    age INT,
    address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE seedPatients()
BEGIN 
    DECLARE i INT DEFAULT 1;

    WHILE i <= 10000 DO  
        INSERT INTO patients (full_name, phone, age, address)
        VALUES (
            CONCAT('Patient', i),
            CONCAT('090', LPAD(i,7,'0')),  
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL seedPatients();