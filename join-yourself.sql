SELECT 
    mgr.FirstName AS ManagerFirstName,
    mgr.LastName AS ManagerLastName,
    mgr.Title AS ManagerTitle,
    COUNT(emp.EmployeeId) AS SubordinateCount
FROM employees mgr  -- менеджеры
INNER JOIN employees emp ON mgr.EmployeeId = emp.ReportsTo  -- подчиненные
WHERE mgr.ReportsTo IS NULL  -- менеджеры, которые никому не подчиняются (верхний уровень)
GROUP BY mgr.EmployeeId, mgr.FirstName, mgr.LastName, mgr.Title
ORDER BY ManagerLastName ASC, ManagerFirstName ASC;