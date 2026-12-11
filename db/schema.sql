create table departments(
    dept_id serial primary key,
    dept_name varchar(100) not null unique
);
create table users(
    user_id serial primary key,
    name varchar(100) not null,
    email varchar(100) not null unique,
    password_hash varchar(255) not null,
    role varchar(20) not null
        CHECK(role IN('admin','manager','employee')),
    dept_id int references departments(dept_id),
	manager_id int references users(user_id),
    created_at timestamp default current_timestamp,
    is_active boolean default true	

);
create table leave_types(
    leave_id serial  primary key,
    leave_name varchar(100) not null unique,
    yearly_quota int not null check(yearly_quota>=0),
    is_paid boolean default true
);
create table leave_balances(
    balances_id serial primary key,
    user_id int not null references users(user_id),
    leave_id int not null references leave_types(leave_id),
    balance_year  smallint not null,
    allocated_days numeric(5,2) not null check(allocated_days>=0),
    used_days numeric(5,2)not null default 0 check(used_days>=0),
    remaining_days numeric(5,2) generated always as(allocated_days-used_days) stored,
     unique(user_id,leave_id,balance_year),
    check(used_days<=allocated_days)
);
create table leave_requests(
    request_id serial  primary key,
    user_id int not null references users(user_id),
    leave_id int not null references leave_types(leave_id),
    start_date date not null,
    end_date date not null,
    total_days numeric(5,2) generated always as (end_date - start_date + 1) stored,
    reason text not null,
    status varchar(20) not null default 'pending' check(status IN('pending','approved','rejected','cancelled')),
    applied_at timestamptz default current_timestamp,
    decided_by int references users(user_id),
    decided_at timestamptz,
    decision_note text,
    check(end_date>=start_date)

);
--helpful indexes

CREATE INDEX idx_users_dept ON users(dept_id);
CREATE INDEX idx_balance_user ON leave_balances(user_id);
CREATE INDEX idx_requests_user ON leave_requests(user_id);
CREATE INDEX idx_requests_status ON leave_requests(status);
CREATE INDEX idx_requests_dates ON leave_requests(start_date, end_date);
