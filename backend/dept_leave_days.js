const fs = require('fs');

const data = JSON.parse(fs.readFileSync('./db/leave_data.json', 'utf8'));

const deptTotals = data.reduce((acc, request) => {
  if (request.status === 'approved') {
    if (!acc[request.dept_name]) {
      acc[request.dept_name] = 0;
    }
    acc[request.dept_name] += request.total_days;
  }
  return acc;
}, {});

console.log(deptTotals);