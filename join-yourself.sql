SELECT 
    mgr.FirstName AS ManagerFirstName,
    mgr.LastName AS ManagerLastName,
    mgr.Title AS ManagerTitle,
    COUNT(emp.EmployeeId) AS SubordinateCount
FROM employees mgr
INNER JOIN employees emp ON mgr.EmployeeId = emp.ReportsTo
GROUP BY mgr.EmployeeId, mgr.FirstName, mgr.LastName, mgr.Title
HAVING COUNT(emp.EmployeeId) > 0
ORDER BY ManagerLastName ASC, ManagerFirstName ASC;