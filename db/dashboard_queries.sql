-- Who is out this week: approved leave overlapping the current week
select u.name, d.dept_name, l.start_date, l.end_date
from leave_requests l
join users u on l.user_id = u.user_id
join departments d on u.dept_id = d.dept_id
where l.status = 'approved'
and l.start_date <= date_trunc('week', current_date) + interval '6 days'
and l.end_date >= date_trunc('week', current_date);

-- Remaining leave balance per employee, per leave type
select u.name, l.leave_name, lr.remaining_days
from leave_balances lr
join users u on lr.user_id = u.user_id
join leave_types l on lr.leave_id = l.leave_id
order by u.name;

-- Top 3 departments by total approved leave days
select d.dept_name, sum(l.total_days) as total_leave_days
from leave_requests l
join users u on u.user_id = l.user_id
join departments d on u.dept_id = d.dept_id
where l.status = 'approved'
group by dept_name
order by total_leave_days desc
limit 3;

-- Monthly trend of approved leave days
select date_trunc('month', l.start_date) as month, sum(l.total_days) as total_days
from leave_requests l
where status = 'approved'
group by date_trunc('month', l.start_date)
order by month;