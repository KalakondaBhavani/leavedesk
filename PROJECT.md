# LeaveDesk

A small web app where employees apply for leave, managers approve or reject it, and admins see who is out and how leave is trending.

**Stack:** React (Vite) · Node.js + Express · PostgreSQL
**Hosting plan:** Vercel (frontend), Render (API and database)

## Roles

| Role | Can do |
|---|---|
| Employee | Apply for leave, see balances and request status, cancel a pending request |
| Manager | See pending requests from their team, approve or reject |
| Admin | See who is out this week and leave trends across departments |

## User stories

### 1. Employee applies for leave
As an **employee**, I want to apply for leave by choosing a leave type, dates and a reason, so that my manager can review it.

Acceptance criteria
- End date cannot be before the start date.
- A request that overlaps my existing pending or approved leave is rejected with a clear message.
- A request for more days than my balance is rejected with a clear message.
- A new request starts with the status `pending`.

### 2. Employee checks balances and request status
As an **employee**, I want to see my remaining days for each leave type and the status of each request, so that I know what I can still take.

Acceptance criteria
- Balances show annual, sick and casual leave with days left.
- My requests list shows type, dates, days and status (pending, approved, rejected, cancelled).
- The list can be filtered by status.

### 3. Employee cancels a pending request
As an **employee**, I want to cancel a request that is still pending, so that I can fix a mistake or change my plans.

Acceptance criteria
- Only pending requests can be cancelled.
- A cancelled request no longer counts as an overlap.

### 4. Manager approves or rejects requests
As a **manager**, I want to see pending requests from my team and approve or reject each one, so that leave is decided quickly.

Acceptance criteria
- I only see requests from people who report to me.
- Approving a request deducts the days from the employee's balance in the same database transaction.
- A request that has already been decided cannot be decided again.
- I can add a short note when rejecting.

### 5. Admin sees who is out this week
As an **admin**, I want a list of everyone on approved leave this week with their department and dates, so that I can plan coverage.

Acceptance criteria
- Shows approved leave that overlaps the current week, including leave that started before it.
- Sorted by start date.

### 6. Admin sees leave trends
As an **admin**, I want leave days by department and by month, so that I can spot patterns.

Acceptance criteria
- A chart of leave days per department.
- A chart of leave days per month.
- Figures come from SQL queries on approved leave only.

## Out of scope for v1

Email notifications, a calendar view, public holidays, half-day leave, and an audit log. These are good "what would you add next" answers in interviews.

## Data model (draft)

`departments`, `users`, `leave_types`, `leave_balances`, `leave_requests`. The full schema goes in `db/schema.sql` on Day 2.

## Definition of done for the project

- Live frontend and API with demo accounts for each role.
- README with screenshots, setup steps and an architecture diagram.
- API tests for login, role checks, overlap and balance rules.
