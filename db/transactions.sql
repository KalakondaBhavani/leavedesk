-- Approve a leave request and deduct the balance, atomically (all-or-nothing)
begin;
update leave_requests
set status='approved', decided_by=1, decided_at=now()
where request_id=1;
update leave_balances
set used_days=used_days+3
where user_id=6 and leave_id=1 and balance_year=2026;
commit;