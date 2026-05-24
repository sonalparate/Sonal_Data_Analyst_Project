create database DA_project;
show databases;
use DA_project;
show tables;

select * from productivity;
select count(*) from productivity;
describe productivity;

# SQL Task
#1. Identify employees with frequent absences.

select distinct AttendanceStatus from productivity;

select p.employeeID, concat(FirstName,' ',LastName) as Employee_Name, Department, count(*) as total_absences
from productivity p
where AttendanceStatus = 'Absent'
group by p.employeeID, Employee_Name, Department
order by total_absences desc;

#2. Calculate average hours worked per employee.
select p.employeeID, concat(FirstName,' ',LastName) as Employee_Name, Department, avg(HoursWorked) as Average_hours
from productivity p
group by p.employeeID, Employee_Name, Department
order by Average_hours desc;

# OR
select p.employeeID, concat(FirstName,' ',LastName) as Employee_Name, Department, 
round(avg(HoursWorked),2) as Average_hours
from productivity p
group by p.employeeID, Employee_Name, Department
order by Average_hours desc;

#3. Find departments with highest absenteeism rate.

select p.department, count(*) as total_absences from productivity p
where p.attendanceStatus = 'Absent'
group by p.department order by total_absences desc; #limit 1;


#4. Determine attendance trends by day of the week.
select p.weekday, count(*) as attendance_count from productivity p
where AttendanceStatus = 'Present'
group by p.weekday
order by attendance_count desc;



#5. Identify employees with consistent overtime or under-time.
select employeeid, concat(p.firstname,' ',p.lastname) as Employee_name, p.department from productivity p
where p.overtime = 'yes';

#OR
select employeeid, concat(p.firstname,' ',p.lastname) as Employee_name, round(avg(p.hoursworked))as Avg_hours 
from productivity p 
group by employeeid, Employee_name
having Avg_hours > 9
order by Avg_hours desc;


#6. Compare average productivity by job role or department.
select p.department, avg(ProductivityScore) as Avg_Productivity from productivity p 
group by p.department
order by Avg_Productivity desc;

#7. List employees with perfect attendance records.
describe productivity;
select employeeId, concat(firstname,' ',lastname) as Employee_Name from productivity p
group by employeeId, Employee_Name
having sum(case 
when attendanceStatus='Absent'
then 1
else 0
end )=0;



