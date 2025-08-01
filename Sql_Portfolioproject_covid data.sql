use master
select * from EmployeeDemographics

select * from EmployeeSalary
select * from EmployeeDemographics
--Select *
--from EmployeeDemographics

--Group by Gender
--EXEC sp_rename 'EmployeeDemographics.agr', 'Age'
select * from EmployeeDemographics
inner join EmployeeSalary
on EmployeeDemographics.employee_id = EmployeeSalary.employee_id

select * from EmployeeDemographics
Right outer join EmployeeSalary
on EmployeeDemographics.employee_id = EmployeeSalary.employee_id

select * from 
master.dbo.EmployeeDemographics
left outer join master.dbo.EmployeeSalary
on EmployeeDemographics.employee_id = EmployeeSalary.employee_id


Exec sp_rename 'EmployeeSalary.emp_id','employee_id'


select EmployeeDemographics.employee_id,First_name, Last_name, salary from 
master.dbo.EmployeeDemographics
Inner join master.dbo.EmployeeSalary
on EmployeeDemographics.employee_id = EmployeeSalary.employee_id
Where First_name <> 'Michael' 
order by salary DESC


Select job_title, Avg(salary)
from master.dbo.EmployeeDemographics
inner join master.dbo.EmployeeSalary 
on EmployeeDemographics.employee_id = EmployeeSalary.employee_id
where job_title = 'Salesman'
Group by job_title

 Insert into EmployeeDemographics VALUES
(1011, 'Ryan', 'Howard', 26, 'Male'),
(NULL, 'Holly', 'Flax', NULL, NULL),
(1013, 'Darryl', 'Philbin', NULL, 'Male')

select * from EmployeeDemographics

Create Table WareHouseEmployeeDemographics 
(EmployeeID int, 
FirstName varchar(50), 
LastName varchar(50), 
Age int, 
Gender varchar(50)
)

Insert into WareHouseEmployeeDemographics VALUES
(1013, 'Darryl', 'Philbin', NULL, 'Male'),
(1050, 'Roy', 'Anderson', 31, 'Male'),
(1051, 'Hidetoshi', 'Hasagawa', 40, 'Male'),
(1052, 'Val', 'Johnson', 31, 'Female')

--select * from EmployeeDemographics
--select * from WareHouseEmployeeDemographics

--select * from EmployeeDemographics
--union
--select * from WareHouseEmployeeDemographics

select First_name , Last_name , Job_title , Salary ,
case 
      when Job_title = 'Salesman' then salary + (salary*.10)
      else salary + (salary*.03)
end as Salaryafterhike
from EmployeeDemographics 
join EmployeeSalary
on 
EmployeeSalary.employee_id = EmployeeDemographics.employee_id
 
Select * 
from EmployeeDemographics

--update

--UPDATE EmployeeDemographics
--set Age = 31 , Gender = 'Female'
--where  First_name = 'Holly' and Last_name = 'Flax'

--Partition by

--Select First_name, Last_name, Gender , Salary    
--, count (Gender) over (Partition by Gender) as Totalgender
--from EmployeeDemographics as dem
--join EmployeeSalary as Sal
--on dem.employee_id = sal.employee_id

CTEs

Create table #temp_employee2 (
EmployeeID int,
JobTitle varchar(100),
Salary int
)

Select * from #temp_employee2
Insert into #temp_employee2 values (
'1001', 'HR', '45000'
)
Insert into #temp_employee2 
SELECT * From EmployeeSalary

Select * From #temp_employee2

Create table #temp_employee3 (
JobTitle varchar(100),
EmployeesPerJob int ,
AvgAge int,
AvgSalary int
)

Insert into #temp_employee3
SELECT job_title , count(job_title),AVG(age),AVG(Salary)
FROM EmployeeDemographics emp
JOIN EmployeeSalary sal
	ON emp.employee_id = sal.employee_id
group by job_title

Select * from #temp_employee3

/*

Today's Topic: String Functions - TRIM, LTRIM, RTRIM, Replace, Substring, Upper, Lower

*/
CREATE TABLE EmployeeErrors (
EmployeeID varchar(50)
,FirstName varchar(50)
,LastName varchar(50)
)

Insert into EmployeeErrors Values 
('1001  ', 'Jimbo', 'Halbert')
,('  1002', 'Pamela', 'Beasely')
,('1005', 'TOby', 'Flenderson - Fired')

Select *
From EmployeeErrors
-- Using Trim, LTRIM, RTRIM
Select employeeid , trim (employeeid) as idtrim 
from EmployeeErrors
 --using replace
 select LastName , replace (LastName , '- Fired','') as Lastnamefixed
 from EmployeeErrors

 --using substring

 select  substring (FirstName,1,3) 
 from EmployeeErrors

 select  EmployeeErrors.FirstName , EmployeeDemographics.First_name
 from EmployeeErrors
 join EmployeeDemographics 
 on EmployeeErrors.FirstName = EmployeeDemographics.First_name

 Select substring(EmployeeErrors.FirstName,1,3),Substring(EmployeeDemographics.First_name,1,3)
 from EmployeeErrors
 join EmployeeDemographics
 on SUBSTRING(EmployeeErrors.FirstName,1,3) = SUBSTRING(EmployeeDemographics.First_name,1,3)

 -- stored procedures

 Create procedure Test
 as 
 select * 
 from EmployeeDemographics

 EXEC Test
 select  