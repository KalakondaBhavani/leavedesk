insert into departments (dept_name) values ('Engineering'), ('HR');

insert into users (name, email, password_hash, role, dept_id, manager_id) values
('rahul', 'rahul@example.com', 'hash2', 'manager', 1, NULL);

insert into users (name, email, password_hash, role, dept_id, manager_id) values
('Bhavani', 'bhavani@gmail.com', 'hash1', 'employee', 1, 1),
('Priya', 'priya@example.com', 'hash3', 'employee', 2, 1);

insert into leave_types (leave_name, yearly_quota) values
('annual', 18), ('sick', 10), ('casual', 6);