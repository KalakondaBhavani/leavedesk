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
