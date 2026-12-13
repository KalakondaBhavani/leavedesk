const employees= [
  {requestId: 101,employeeName: "Bhavani", department: "Engineering",role: "employee",leaveType: "Casual Leave",status: "approved",totalDays: 3},
  {requestId: 102,employeeName: "Rahul",department: "Engineering",role: "manager",leaveType: "Sick Leave",status: "pending",totalDays: 2},
  {
    requestId: 103,
    employeeName: "Priya",
    department: "Engineering",
    role: "employee",
    leaveType: "Earned Leave",
    status: "approved",
    totalDays: 5
  },
  {
    requestId: 104,
    employeeName: "Arjun",
    department: "Sales",
    role: "employee",
    leaveType: "Casual Leave",
    status: "rejected",
    totalDays: 4
  },
  {
    requestId: 105,
    employeeName: "Kavya",
    department: "Sales",
    role: "manager",
    leaveType: "Sick Leave",
    status: "approved",
    totalDays: 2
  },
  {
    requestId: 106,
    employeeName: "Divya",
    department: "HR",
    role: "manager",
    leaveType: "Earned Leave",
    status: "pending",
    totalDays: 6
  },
  {
    requestId: 107,
    employeeName: "Karthik",
    department: "HR",
    role: "employee",
    leaveType: "Casual Leave",
    status: "approved",
    totalDays: 1
  },
  {
    requestId: 108,
    employeeName: "Sneha",
    department: "Sales",
    role: "employee",
    leaveType: "Earned Leave",
    status: "approved",
    totalDays: 7
  },
  {
    requestId: 109,
    employeeName: "Vikram",
    department: "Engineering",
    role: "employee",
    leaveType: "Sick Leave",
    status: "rejected",
    totalDays: 3
  },
  {
    requestId: 110,
    employeeName: "Anu",
    department: "HR",
    role: "employee",
    leaveType: "Casual Leave",
    status: "approved",
    totalDays: 2
  },
  {
    requestId: 111,
    employeeName: "Suresh",
    department: "Sales",
    role: "manager",
    leaveType: "Earned Leave",
    status: "pending",
    totalDays: 5
  },
  {
    requestId: 112,
    employeeName: "Meena",
    department: "Engineering",
    role: "employee",
    leaveType: "Casual Leave",
    status: "approved",
    totalDays: 4
  }
];

//1.Extract only the employee names from all leave requests.
const result1 = employees.map(emp => emp.name);
console.log(result1);

//2.Create an array of strings in this format:"Bhavani - Engineering - Casual Leave"
const result2 = employees.map(emp =>
    `${emp.name} - ${emp.department} - ${emp.leaveType}`
);
console.log(result2);


//3.Get only the leave requests whose status is "approved".
const result3 = employees.filter(emp => emp.status === "approved");
console.log(result3);

//4.Get all leave requests belonging to the "Engineering" department.
const result4= employees.filter(emp => emp.department === 'Engineering');
console.log(result4);

//5.Find the first employee whose leave request has totalDays greater than 4.
const result5 = employees.find(emp => emp.totalDays > 4);
console.log(result5);

//6.Find the employee named "Kavya" and extract employeeName, department, and leaveType into separate variables in one line
const { employeeName, department, leaveType } =
    employees.find(emp => emp.employeeName === "Kavya");

console.log(employeeName, department, leaveType);

//7.Calculate the total totalDays of all approved leave requests.
const result6 = employees.reduce((acc, emp) => {
    if (emp.status === 'approved') {
        acc += emp.totalDays;
    }
    return acc;
}, 0);

console.log(result6);

//8.Calculate department-wise approved leave days.
const result7 = employees.reduce((acc, emp) => {
    if (emp.status === "approved") {
        if (!acc[emp.department]) {
            acc[emp.department] = 0;
        }

        acc[emp.department] += emp.totalDays;
    }

    return acc;
}, {});

console.log(result7);

//9.Get the names of employees whose requests are approved AND whose totalDays is greater than or equal to 3.
const result8= employees
    .filter(emp => emp.status === 'approved' && emp.totalDays >= 3)
    .map(emp => emp.employeeName);

console.log(result8);

//10.Create a new array containing all existing requests plus this new request:{requestId: 113,employeeName: "Ravi",department: "Engineering",role: "employee",leaveType: "Sick Leave",status: "pending",totalDays: 2}
const updatedEmployees = [
    ...employees,
    {
        requestId: 113,
        employeeName: "Ravi",
        department: "Engineering",
        role: "employee",
        leaveType: "Sick Leave",
        status: "pending",
        totalDays: 2
    }
];

console.log(updatedEmployees);
