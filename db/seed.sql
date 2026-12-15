insert into departments (dept_name) values
('Engineering'), ('Sales'), ('HR'), ('Design');

insert into leave_types (leave_name, yearly_quota) values
('annual', 18), ('sick', 10), ('casual', 6);

-- managers and admin first (no manager_id needed)
insert into users (name, email, password_hash, role, dept_id, manager_id) values
('rahul', 'rahul@example.com', 'hash2', 'manager', (select dept_id from departments where dept_name='Engineering'), NULL),
('Kavya', 'kavya@example.com', 'hash4', 'manager', (select dept_id from departments where dept_name='Sales'), NULL),
('Divya', 'divya@example.com', 'hash8', 'manager', (select dept_id from departments where dept_name='HR'), NULL),
('Rohan', 'rohan@example.com', 'hash11', 'manager', (select dept_id from departments where dept_name='Design'), NULL),
('admin', 'admin@leavedesk.com', 'hash20', 'admin', NULL, NULL);

-- employees, looked up by manager name — no hardcoded IDs
insert into users (name, email, password_hash, role, dept_id, manager_id) values
('Bhavani', 'bhavani@gmail.com', 'hash1', 'employee', (select dept_id from departments where dept_name='Engineering'), (select user_id from users where name='rahul')),
('Priya', 'priya@example.com', 'hash3', 'employee', (select dept_id from departments where dept_name='Engineering'), (select user_id from users where name='rahul')),
('Pooja', 'pooja@example.com', 'hash14', 'employee', (select dept_id from departments where dept_name='Engineering'), (select user_id from users where name='rahul')),
('Nikhil', 'nikhil@example.com', 'hash15', 'employee', (select dept_id from departments where dept_name='Engineering'), (select user_id from users where name='rahul')),
('Arjun', 'arjun@example.com', 'hash5', 'employee', (select dept_id from departments where dept_name='Sales'), (select user_id from users where name='Kavya')),
('Sneha', 'sneha@example.com', 'hash6', 'employee', (select dept_id from departments where dept_name='Sales'), (select user_id from users where name='Kavya')),
('Vikram', 'vikram@example.com', 'hash7', 'employee', (select dept_id from departments where dept_name='Sales'), (select user_id from users where name='Kavya')),
('Deepa', 'deepa@example.com', 'hash16', 'employee', (select dept_id from departments where dept_name='Sales'), (select user_id from users where name='Kavya')),
('Varun', 'varun@example.com', 'hash19', 'employee', (select dept_id from departments where dept_name='Sales'), (select user_id from users where name='Kavya')),
('Karthik', 'karthik@example.com', 'hash9', 'employee', (select dept_id from departments where dept_name='HR'), (select user_id from users where name='Divya')),
('Meera', 'meera@example.com', 'hash10', 'employee', (select dept_id from departments where dept_name='HR'), (select user_id from users where name='Divya')),
('Manoj', 'manoj@example.com', 'hash17', 'employee', (select dept_id from departments where dept_name='HR'), (select user_id from users where name='Divya')),
('Ananya', 'ananya@example.com', 'hash12', 'employee', (select dept_id from departments where dept_name='Design'), (select user_id from users where name='Rohan')),
('Suresh', 'suresh@example.com', 'hash13', 'employee', (select dept_id from departments where dept_name='Design'), (select user_id from users where name='Rohan')),
('Lakshmi', 'lakshmi@example.com', 'hash18', 'employee', (select dept_id from departments where dept_name='Design'), (select user_id from users where name='Rohan'));

insert into leave_balances (user_id, leave_id, balance_year, allocated_days, used_days)
select u.user_id, lt.leave_id, 2026, lt.yearly_quota, 0
from users u
cross join leave_types lt;

-- leave requests (4 practice rows, one for each status)
insert into leave_requests (user_id, leave_id, start_date, end_date, reason, status, decided_by, decided_at, decision_note) values
(6, 1, '2026-12-10', '2026-12-12', 'Family trip', 'pending', NULL, NULL, NULL),
(7, 2, '2026-12-01', '2026-12-02', 'Fever', 'approved', 1, now(), NULL),
(8, 3, '2026-12-15', '2026-12-15', 'Personal work', 'rejected', 1, now(), 'Team is short that day'),
(6, 3, '2026-12-20', '2026-12-21', 'Changed plans', 'cancelled', NULL, NULL, NULL);

-- 56 more leave requests (Oct to Dec 2026), with 4 above makes 60
insert into leave_requests (user_id, leave_id, start_date, end_date, reason, status, decided_by, decided_at, decision_note) values
(6,1,'2026-10-05','2026-10-07','Diwali trip','approved',1,now(),NULL),
(6,2,'2026-11-03','2026-11-03','Fever','approved',1,now(),NULL),
(7,1,'2026-10-12','2026-10-16','Vacation','approved',1,now(),NULL),
(7,3,'2026-11-10','2026-11-10','Bank work','rejected',1,now(),'Deadline day'),
(8,1,'2026-11-17','2026-11-21','Wedding','approved',1,now(),NULL),
(8,2,'2026-10-20','2026-10-21','Cold','approved',1,now(),NULL),
(9,1,'2026-12-22','2026-12-26','Year end trip','pending',NULL,NULL,NULL),
(9,3,'2026-10-28','2026-10-28','Personal work','approved',1,now(),NULL),
(9,2,'2026-11-24','2026-11-25','Fever','cancelled',NULL,NULL,NULL),
(6,3,'2026-12-05','2026-12-05','Errand','pending',NULL,NULL,NULL),
(7,2,'2026-12-08','2026-12-09','Dental','pending',NULL,NULL,NULL),
(8,3,'2026-10-09','2026-10-09','Personal work','rejected',1,now(),'Short staffed'),
(10,1,'2026-10-14','2026-10-18','Vacation','approved',2,now(),NULL),
(10,2,'2026-11-05','2026-11-06','Flu','approved',2,now(),NULL),
(11,1,'2026-11-23','2026-11-27','Family event','approved',2,now(),NULL),
(11,3,'2026-10-02','2026-10-02','Personal work','approved',2,now(),NULL),
(12,1,'2026-12-14','2026-12-18','Vacation','pending',NULL,NULL,NULL),
(12,2,'2026-10-26','2026-10-27','Fever','approved',2,now(),NULL),
(12,3,'2026-11-12','2026-11-12','Errand','rejected',2,now(),'Client meeting'),
(13,1,'2026-10-19','2026-10-23','Trip','approved',2,now(),NULL),
(13,3,'2026-11-18','2026-11-18','Bank work','cancelled',NULL,NULL,NULL),
(14,1,'2026-11-25','2026-11-30','Hometown visit','approved',2,now(),NULL),
(14,2,'2026-10-06','2026-10-07','Fever','approved',2,now(),NULL),
(14,3,'2026-12-03','2026-12-03','Personal work','pending',NULL,NULL,NULL),
(10,3,'2026-12-11','2026-12-11','Errand','pending',NULL,NULL,NULL),
(13,2,'2026-12-01','2026-12-02','Migraine','approved',2,now(),NULL),
(15,1,'2026-10-21','2026-10-23','Short trip','approved',3,now(),NULL),
(15,2,'2026-11-09','2026-11-10','Fever','approved',3,now(),NULL),
(16,1,'2026-11-26','2026-11-30','Wedding','approved',3,now(),NULL),
(16,3,'2026-10-15','2026-10-15','Personal work','approved',3,now(),NULL),
(17,1,'2026-12-07','2026-12-11','Vacation','rejected',3,now(),'Audit week'),
(17,2,'2026-10-30','2026-10-30','Cold','approved',3,now(),NULL),
(17,3,'2026-11-19','2026-11-19','Errand','approved',3,now(),NULL),
(15,3,'2026-12-16','2026-12-16','Personal work','pending',NULL,NULL,NULL),
(16,2,'2026-12-04','2026-12-04','Checkup','pending',NULL,NULL,NULL),
(15,1,'2026-12-28','2026-12-31','Year end','pending',NULL,NULL,NULL),
(18,1,'2026-10-08','2026-10-12','Festival','approved',4,now(),NULL),
(18,2,'2026-11-13','2026-11-13','Fever','approved',4,now(),NULL),
(19,1,'2026-11-16','2026-11-20','Vacation','approved',4,now(),NULL),
(19,3,'2026-10-22','2026-10-22','Personal work','rejected',4,now(),'Design review'),
(20,1,'2026-12-14','2026-12-17','Trip','pending',NULL,NULL,NULL),
(20,2,'2026-10-13','2026-10-14','Fever','approved',4,now(),NULL),
(20,3,'2026-11-26','2026-11-26','Errand','approved',4,now(),NULL),
(18,3,'2026-12-09','2026-12-09','Bank work','pending',NULL,NULL,NULL),
(19,2,'2026-12-02','2026-12-03','Cold','cancelled',NULL,NULL,NULL),
(18,1,'2026-12-21','2026-12-24','Holiday','pending',NULL,NULL,NULL),
(19,1,'2026-10-26','2026-10-27','Family event','cancelled',NULL,NULL,NULL),
(6,1,'2026-11-26','2026-11-27','Short break','approved',1,now(),NULL),
(7,1,'2026-11-30','2026-12-01','Short trip','approved',1,now(),NULL),
(9,1,'2026-10-14','2026-10-15','Function','approved',1,now(),NULL),
(10,1,'2026-12-24','2026-12-28','Holiday','pending',NULL,NULL,NULL),
(12,1,'2026-11-02','2026-11-04','Trip','approved',2,now(),NULL),
(17,1,'2026-11-02','2026-11-03','Family event','approved',3,now(),NULL),
(20,1,'2026-10-05','2026-10-06','Function','approved',4,now(),NULL),
(8,3,'2026-12-12','2026-12-12','Errand','pending',NULL,NULL,NULL),
(11,2,'2026-12-15','2026-12-16','Fever','cancelled',NULL,NULL,NULL);

insert into leave_requests (user_id, leave_id, start_date, end_date, reason, status, applied_at, decided_by, decided_at)
values (6, 1, '2026-12-09', '2026-12-12', 'Testing out-this-week query', 'approved', '2026-12-01', 1, '2026-12-02');