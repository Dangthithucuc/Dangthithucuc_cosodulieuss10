create database ss10;
use ss10;
    create table patients (
    patient_id int primary key ,
    full_name varchar(100),
    age int,
    room_number int,
    hiv_status varchar(50),
    mental_health_history varchar(255)
    );
    insert into patients ( patient_id, full_name,  age, room_number, hiv_status,  mental_health_history)
    values 
    (1,'Minh Thu', 30, 101, 'Negative', 'None'),
    (2,'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
    (3, 'Cao cường', 25, 103, 'Negative', 'None');
    create view reception_patient_view
    select  patient_id, full_name, age, room_number
    from patients
    where age >= 0
    with check option;
    
    
    