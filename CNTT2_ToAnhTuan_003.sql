create database hackathon;
use hackathon;

-- Bang Patient
create table Patient(
	patient_id varchar(5) primary key,
    patient_full_name VARCHAR(100) not null,
    patient_dob date not null,
    patient_gender varchar(10) not null,
    patient_phone varchar(25) not null unique
);

-- Bang Doctor
create table Doctor(
	doctor_id varchar(5) primary key,
    doctor_full_name varchar(100) not null,
    doctor_specialty varchar(100) not null,
    doctor_phone varchar(15) not null unique
);

-- Bang Department
create table Department(
	department_id varchar(5) primary key,
    department_name varchar(100) not null unique,
    department_location varchar(100) not null
);

-- Bang Appointment
create table Appointment(
	appointment_id int primary key auto_increment,
    patient_id varchar(5) not null,
    doctor_id varchar(5) not null,
    department_id varchar(5) not null,
    appointment_date date not null,
    appointment_status varchar(20) not null,
    
    foreign key (patient_id) references Patient(patient_id),
    foreign key (doctor_id) references Doctor(doctor_id),
    foreign key (department_id) references Department(department_id)
);

-- Chen du lieu:
-- patient
insert into Patient values
('P001', 'Nguyễn Văn An', '1995-03-15', 'Nam', '0912345678'),
('P002', 'Trần Thị Bích', '1998-07-22', 'Nữ', '0923456789'),
('P003', 'Lê Hoàng Minh', '1987-11-05', 'Nam', '0934567890'),
('P004', 'Phạm Thu Hà', '2000-01-18', 'Nữ', '0945678901'),
('P005', 'Võ Quốc Huy', '1992-09-30', 'Nam', '0956789012');

-- doctor
insert into Doctor values
('D001', 'BS. Nguyễn Thanh Tùng', 'Nội khoa', '0901112222'),
('D002', 'BS. Trần Minh Đức', 'Ngoại khoa', '0902223333'),
('D003', 'BS. Lê Thị Lan', 'Nhi khoa', '0903334444'),
('D004', 'BS. Phạm Quốc Bảo', 'Tim mạch', '0904445555'),
('D005', 'BS. Võ Hoàng Yến', 'Da liễu', '0905556666');

-- department
insert into Department values
('DP01', 'Khoa Nội', 'Tầng 1'),
('DP02', 'Khoa Ngoại', 'Tầng 2'),
('DP03', 'Khoa Nhi', 'Tầng 3'),
('DP04', 'Khoa Tim mạch', 'Tầng 4'),
('DP05', 'Khoa Da liễu', 'Tầng 5');

-- appointment
insert into Appointment (appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_status) values
(1, 'P001', 'D001', 'DP01', '2025-10-01', 'Completed'),
(2, 'P002', 'D002', 'DP01', '2025-10-02', 'Completed'),
(3, 'P003', 'D003', 'DP01', '2025-10-03', 'Pending'),
(4, 'P004', 'D004', 'DP01', '2025-10-04', 'Cancelled'),
(5, 'P005', 'D005', 'DP01', '2025-10-05', 'Completed');

-- 3. cap nhat so dien thoai
update Patient set patient_phone = '096536868' where patient_id = 'P003';

-- 4. cap nhat trang thai appointment 
update Appointment set appointment_status = 'Cancelled' where appointment_id = 3;

-- 5. xoa du lieu co dieu kien
delete from Appointment where appointment_status = 'Cancelled' and appointment_date < '2025-10-04';

-- Phan 2: Truy van co ban
-- 6. liet ke danh sach lich hen
select appointment_id, appointment_date, appointment_status
from Appointment 
where appointment_status = 'Completed' and appointment_date > '2025-10-01';

-- 7. lay thong tin nhung benh nhan co sdt bat dau bang '09'
select patient_full_name, patient_phone, patient_gender
from Patient
where patient_phone like '09%';

-- 8. hien thi ds tat ca cac lich hen, sap xep giam dan
select  appointment_id, patient_id, appointment_date
from Appointment
order by appointment_date desc;

-- 9. lay 3 ban ghi dau tien trong appointment co status = 'Completed'
select * from Appointment
where appointment_status = 'Completed';

-- 10. hien thi thong tin benh nhan
select patient_id, patient_full_name
from Patient limit 3 offset 2;

-- Phan 3: Truy van du lieu nang cao
-- 11. hien thi ds lich hen co status = 'Completed'
select appointment_id, patient_full_name, d.doctor_id, appointment_date
from Appointment a
join Patient p on a.patient_id = p.patient_id
join Doctor d on a.doctor_id = d.doctor_id
where appointment_status = 'Completed';

-- 12. liệt kê tất cả bác sĩ bao gồm cả những bác sĩ chưa từng có lịch hẹn
select d.doctor_id, d.doctor_full_name, a.appointment_id 
from Doctor d
left join Appointment a on d.doctor_id = a.doctor_id;

-- 13. tính tổng số lịch hẹn theo từng tháng
select appointment_status, count(appointment_id) as Total_Appointment
from Appointment
group by appointment_status;

-- 14. thống kê số lượng lịch hẹn của mỗi bệnh nhân
select p.patient_id, count(a.appointment_id) as Count_Appointment
from Patient p
join Appointment a on p.patient_id = a.patient_id
group by p.patient_id
having count(a.appointment_id) >= 2;

-- 15. lấy thông tin các lịch hẹn có này muộn hơn này trung bình
select appointment_id, appointment_date, doctor_id
from Appointment 
where appointment_date > (
	select avg(appointment_date) 
	from Appointment
);

-- 16. hiển thị tên và sđt của những bệnh nhân đã từng khám tại khoa có tên là"Khoa Nội"
select p.patient_full_name, p.patient_phone
from Patient p
join Department d on p.department_id = d.department_id
join Appointment a on p.appointment_id = p.appointment_id
group by p.patient_full_name, p.patient_phone
having department_name = 'Khoa Nội';