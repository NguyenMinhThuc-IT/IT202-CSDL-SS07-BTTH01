-- Khởi tạo Database
CREATE DATABASE Company_Management;
USE Company_Management;

-- Tạo bảng Departments
CREATE TABLE Departments (
    DeptId INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Rating VARCHAR(20)
);

-- Tạo bảng Employees
CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Phone VARCHAR(15),
    KpiScore INT,
    DeptId INT,
    FOREIGN KEY (DeptId) REFERENCES Departments(DeptId)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments (DeptId, DeptName, Rating) VALUES 
(1, 'Sales', 'Excellent'),
(2, 'HR', 'Good');

INSERT INTO Employees (EmpId, EmpName, Phone, KpiScore, DeptId) VALUES 
(101, 'Nguyễn Văn Tuấn', '0901112233', 85, 1),
(102, 'Trần Mai Phương', '0912223344', 92, 1),
(103, 'Lê Hoàng Phúc', '0923334455', 75, 2),
(104, 'Phạm Hải Yến', '0934445566', 88, 2);

SELECT EmpName, KpiScore
FROM Employees
WHERE KpiScore > (SELECT AVG(KpiScore) FROM Employees);

SELECT EmpId, EmpName, Phone, KpiScore, DeptId
FROM Employees
WHERE DeptId IN (SELECT DeptId FROM Departments WHERE Rating = 'Excellent');

SELECT *
FROM (
    SELECT EmpName, Phone 
    FROM Employees
) AS EmployeeContacts;
