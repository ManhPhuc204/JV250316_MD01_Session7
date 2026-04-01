create schema ex6

CREATE TABLE ex6.patients (
    patient_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    city VARCHAR(50),
    symptoms TEXT[]
);

CREATE TABLE ex6.doctors (
    doctor_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50)
);
CREATE TABLE ex6.appointments (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES ex6.patients(patient_id),
    doctor_id INT REFERENCES ex6.doctors(doctor_id),
    appointment_date DATE,
    diagnosis VARCHAR(200),
    fee NUMERIC(10,2)
);

INSERT INTO ex6.patients (full_name, phone, city, symptoms)
VALUES
    ('Nguyễn Văn A', '0901234567', 'Hà Nội', ARRAY['sốt', 'ho']),
    ('Trần Thị B', '0912345678', 'Đà Nẵng', ARRAY['đau đầu']),
    ('Lê Văn C', '0923456789', 'TP.HCM', ARRAY['mệt mỏi', 'chóng mặt']),
    ('Phạm Thị D', '0934567890', 'Hải Phòng', ARRAY['ho', 'khó thở']),
    ('Hoàng Văn E', '0945678901', 'Cần Thơ', ARRAY['sốt']),
    ('Đặng Thị F', '0956789012', 'Hà Nội', ARRAY['đau bụng']),
    ('Bùi Văn G', '0967890123', 'Đà Nẵng', ARRAY['dị ứng']),
    ('Võ Thị H', '0978901234', 'TP.HCM', ARRAY['mất ngủ']),
    ('Đỗ Văn I', '0989012345', 'Huế', ARRAY['ho', 'sốt']),
    ('Ngô Thị K', '0990123456', 'Hà Nội', ARRAY['chóng mặt']);
INSERT INTO ex6.doctors (full_name, department)
VALUES
    ('Bác sĩ Minh', 'Nội'),
    ('Bác sĩ Lan', 'Ngoại'),
    ('Bác sĩ Hùng', 'Tai Mũi Họng'),
    ('Bác sĩ Hoa', 'Nhi'),
    ('Bác sĩ Tuấn', 'Tim mạch');
INSERT INTO ex6.appointments (patient_id, doctor_id, appointment_date, diagnosis, fee)
VALUES
    (1, 1, '2025-03-01', 'Cảm cúm', 200000),
    (2, 2, '2025-03-02', 'Đau đầu mãn tính', 300000),
    (3, 1, '2025-03-03', 'Thiếu máu', 250000),
    (4, 3, '2025-03-04', 'Viêm họng', 220000),
    (5, 4, '2025-03-05', 'Sốt siêu vi', 180000),
    (6, 2, '2025-03-06', 'Đau dạ dày', 350000),
    (7, 5, '2025-03-07', 'Dị ứng thời tiết', 270000),
    (8, 4, '2025-03-08', 'Rối loạn giấc ngủ', 260000),
    (9, 3, '2025-03-09', 'Viêm phế quản', 300000),
    (10, 1, '2025-03-10', 'Chóng mặt', 210000);
--2
create index idx_patient_phone on ex6.patients(phone);
create index idx_hash_patient_city on ex6.patients using hash(city);
create index idx_gin_patient_symtoms on ex6.patients using gin(symptoms);

select *
from ex6.patients p
where 'ho'= any (p.symptoms) or
      'khó thở' = any (p.symptoms);
create index idx_gist_appointment_fee on ex6.appointments using gist(fee);
--3
create index idx_date on ex6.appointments (appointment_date);
cluster ex6.appointments using idx_date;
--4

create view ex6.vw_appointment
as
select p.full_name as patient_fullname,
       d.full_name as doctor_fullname,
       a.appointment_date,
       a.fee
from ex6.appointments a
join ex6.patients p on a.patient_id = p.patient_id
join ex6.doctors d on a.doctor_id = d.doctor_id;
--a
select patient_fullname,
       sum(fee) as tong_phi
from ex6.vw_appointment
group by patient_fullname
order by tong_phi desc
limit 3;
--b
select doctor_fullname,
       count(*)
from ex6.vw_appointment
group by doctor_fullname;