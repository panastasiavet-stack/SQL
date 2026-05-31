CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Roles (
    RoleID INT PRIMARY KEY,
    RoleName VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(100),
    ManagerID INT,
    DepartmentID INT,
    RoleID INT,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    StartDate DATE,
    EndDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Tasks (
    TaskID INT PRIMARY KEY,
    TaskName VARCHAR(100) NOT NULL,
    AssignedTo INT,
    ProjectID INT,
    FOREIGN KEY (AssignedTo) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
);

-- Добавление отделов
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Отдел продаж'),
(2, 'Отдел маркетинга'),
(3, 'IT-отдел'),
(4, 'Отдел разработки'),
(5, 'Отдел поддержки');

-- Добавление ролей
INSERT INTO Roles (RoleID, RoleName) VALUES
(1, 'Менеджер'),
(2, 'Директор'),
(3, 'Генеральный директор'),
(4, 'Разработчик'),
(5, 'Специалист по поддержке'),
(6, 'Маркетолог');

-- Добавление сотрудников
INSERT INTO Employees (EmployeeID, Name, Position, ManagerID, DepartmentID, RoleID) VALUES
(1, 'Иван Иванов', 'Генеральный директор', NULL, 1, 3),
(2, 'Петр Петров', 'Директор по продажам', 1, 1, 2),
(3, 'Светлана Светлова', 'Директор по маркетингу', 1, 2, 2),
(4, 'Алексей Алексеев', 'Менеджер по продажам', 2, 1, 1),
(5, 'Мария Мариева', 'Менеджер по маркетингу', 3, 2, 1),
(6, 'Андрей Андреев', 'Разработчик', 1, 4, 4),
(7, 'Елена Еленова', 'Специалист по поддержке', 1, 5, 5),
(8, 'Олег Олегов', 'Менеджер по продукту', 2, 1, 1),
(9, 'Татьяна Татеева', 'Маркетолог', 3, 2, 6),
(10, 'Николай Николаев', 'Разработчик', 6, 4, 4),
(11, 'Ирина Иринина', 'Разработчик', 6, 4, 4),
(12, 'Сергей Сергеев', 'Специалист по поддержке', 7, 5, 5),
(13, 'Кристина Кристинина', 'Менеджер по продажам', 4, 1, 1),
(14, 'Дмитрий Дмитриев', 'Маркетолог', 3, 2, 6),
(15, 'Виктор Викторов', 'Менеджер по продажам', 4, 1, 1),
(16, 'Анастасия Анастасиева', 'Специалист по поддержке', 7, 5, 5),
(17, 'Максим Максимов', 'Разработчик', 6, 4, 4),
(18, 'Людмила Людмилова', 'Специалист по маркетингу', 3, 2, 6),
(19, 'Наталья Натальева', 'Менеджер по продажам', 4, 1, 1),
(20, 'Александр Александров', 'Менеджер по маркетингу', 3, 2, 1),
(21, 'Галина Галина', 'Специалист по поддержке', 7, 5, 5),
(22, 'Павел Павлов', 'Разработчик', 6, 4, 4),
(23, 'Марина Маринина', 'Специалист по маркетингу', 3, 2, 6),
(24, 'Станислав Станиславов', 'Менеджер по продажам', 4, 1, 1),
(25, 'Екатерина Екатеринина', 'Специалист по поддержке', 7, 5, 5),
(26, 'Денис Денисов', 'Разработчик', 6, 4, 4),
(27, 'Ольга Ольгина', 'Маркетолог', 3, 2, 6),
(28, 'Игорь Игорев', 'Менеджер по продукту', 2, 1, 1),
(29, 'Анастасия Анастасиевна', 'Специалист по поддержке', 7, 5, 5),
(30, 'Валентин Валентинов', 'Разработчик', 6, 4, 4);

-- Добавление проектов
INSERT INTO Projects (ProjectID, ProjectName, StartDate, EndDate, DepartmentID) VALUES
(1, 'Проект A', '2025-01-01', '2025-12-31', 1),
(2, 'Проект B', '2025-02-01', '2025-11-30', 2),
(3, 'Проект C', '2025-03-01', '2025-10-31', 4),
(4, 'Проект D', '2025-04-01', '2025-09-30', 5),
(5, 'Проект E', '2025-05-01', '2025-08-31', 3);

-- Добавление задач
INSERT INTO Tasks (TaskID, TaskName, AssignedTo, ProjectID) VALUES
(1, 'Задача 1: Подготовка отчета по продажам', 4, 1),
(2, 'Задача 2: Анализ рынка', 9, 2),
(3, 'Задача 3: Разработка нового функционала', 10, 3),
(4, 'Задача 4: Поддержка клиентов', 12, 4),
(5, 'Задача 5: Создание рекламной кампании', 5, 2),
(6, 'Задача 6: Обновление документации', 6, 3),
(7, 'Задача 7: Проведение тренинга для сотрудников', 8, 1),
(8, 'Задача 8: Тестирование нового продукта', 11, 3),
(9, 'Задача 9: Ответы на запросы клиентов', 12, 4),
(10, 'Задача 10: Подготовка маркетинговых материалов', 9, 2),
(11, 'Задача 11: Интеграция с новым API', 10, 3),
(12, 'Задача 12: Настройка системы поддержки', 7, 5),
(13, 'Задача 13: Проведение анализа конкурентов', 9, 2),
(14, 'Задача 14: Создание презентации для клиентов', 4, 1),
(15, 'Задача 15: Обновление сайта', 6, 3);

-- 1 задание
WITH RECURSIVE OrgHierarchy AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM
        EMPLOYEES e
    WHERE
        e.EmployeeID = 1 
    
    UNION ALL
    
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM
        EMPLOYEES e
    INNER JOIN
        OrgHierarchy oh ON e.ManagerID = oh.EmployeeID
),
EmployeeProjects AS (
    SELECT
        oh.EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ', ') AS ProjectNames
    FROM
        OrgHierarchy oh
    LEFT JOIN
        TASKS t ON oh.EmployeeID = t.AssignedTo 
    LEFT JOIN
        PROJECTS p ON t.ProjectID = p.ProjectID 
    GROUP BY
        oh.EmployeeID
),
EmployeeTasks AS (
    SELECT
        oh.EmployeeID,
        STRING_AGG(DISTINCT t.TaskName, ', ') AS TaskNames
    FROM
        OrgHierarchy oh
    LEFT JOIN
        TASKS t ON oh.EmployeeID = t.AssignedTo 
    GROUP BY
        oh.EmployeeID
)
SELECT
    oh.EmployeeID,
    oh.Name AS "Имя сотрудника",
    oh.ManagerID,
    d.DepartmentName AS "Название отдела",
    r.RoleName AS "Название роли",
    COALESCE(ep.ProjectNames, 'NULL') AS "Название проектов",
    COALESCE(et.TaskNames, 'NULL') AS "Название задач"
FROM
    OrgHierarchy oh
INNER JOIN
    DEPARTMENTS d ON oh.DepartmentID = d.DepartmentID 
INNER JOIN
    ROLES r ON oh.RoleID = r.RoleID                 
LEFT JOIN
    EmployeeProjects ep ON oh.EmployeeID = ep.EmployeeID 
LEFT JOIN
    EmployeeTasks et ON oh.EmployeeID = et.EmployeeID   
ORDER BY
    oh.Name;

-- 2 задание

WITH RECURSIVE EmployeeHierarchy AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM
        EMPLOYEES AS e
    WHERE
        e.EmployeeID = 1

    UNION ALL

    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM
        EMPLOYEES AS e
    JOIN
        EmployeeHierarchy AS eh ON e.ManagerID = eh.EmployeeID
),
EmployeeProjects AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ', ') AS ProjectNames
    FROM
        TASKS AS t
    JOIN
        PROJECTS AS p ON t.ProjectID = p.ProjectID
    GROUP BY
        t.AssignedTo
),
EmployeeTasks AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(t.TaskName, ', ') AS TaskNames,
        COUNT(t.TaskID) AS TotalTasks
    FROM
        TASKS AS t
    GROUP BY
        t.AssignedTo
),
DirectSubordinates AS (
    SELECT
        e.ManagerID AS EmployeeID,
        COUNT(e.EmployeeID) AS DirectSubordinatesCount
    FROM
        EMPLOYEES AS e
    WHERE
        e.ManagerID IS NOT NULL
    GROUP BY
        e.ManagerID
)
SELECT
    eh.EmployeeID,
    eh.Name AS "Имя сотрудника",
    eh.ManagerID AS "Идентификатор менеджера",
    d.DepartmentName AS "Название отдела",
    r.RoleName AS "Название роли",
    COALESCE(ep.ProjectNames, 'NULL') AS "Название проектов",
    COALESCE(et.TaskNames, 'NULL') AS "Название задач",
    COALESCE(et.TotalTasks, 0) AS "Общее количество задач",
    COALESCE(ds.DirectSubordinatesCount, 0) AS "Общее количество подчиненных"
FROM
    EmployeeHierarchy AS eh
LEFT JOIN
    DEPARTMENTS AS d ON eh.DepartmentID = d.DepartmentID
LEFT JOIN
    ROLES AS r ON eh.RoleID = r.RoleID
LEFT JOIN
    EmployeeProjects AS ep ON eh.EmployeeID = ep.EmployeeID
LEFT JOIN
    EmployeeTasks AS et ON eh.EmployeeID = et.EmployeeID
LEFT JOIN
    DirectSubordinates AS ds ON eh.EmployeeID = ds.EmployeeID
ORDER BY
    eh.EmployeeID;

-- 3 задание

WITH RECURSIVE EmployeeSubordinates AS (
    SELECT
        e.EmployeeID AS ManagerID,
        s.EmployeeID AS SubordinateID
    FROM
        EMPLOYEES e
    JOIN
        EMPLOYEES s ON e.EmployeeID = s.ManagerID

    UNION ALL

    SELECT
        es.ManagerID,
        s.EmployeeID AS SubordinateID
    FROM
        EmployeeSubordinates es 
    JOIN
        EMPLOYEES s ON es.SubordinateID = s.ManagerID
),
TotalSubordinateCounts AS (
    SELECT
        ManagerID,
        COUNT(DISTINCT SubordinateID) AS TotalSubordinates
    FROM
        EmployeeSubordinates
    GROUP BY
        ManagerID
),
EmployeeProjects AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ', ') AS ProjectNames
    FROM
        TASKS t
    JOIN
        PROJECTS p ON t.ProjectID = p.ProjectID
    GROUP BY
        t.AssignedTo
),
EmployeeTasks AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(DISTINCT t.TaskName, ', ') AS TaskNames
    FROM
        TASKS t
    GROUP BY
        t.AssignedTo
)
SELECT
    e.EmployeeID,
    e.Name AS "Имя сотрудника",
    e.ManagerID AS "Идентификатор менеджера",
    d.DepartmentName AS "Название отдела",
    r.RoleName AS "Название роли",
    COALESCE(ep.ProjectNames, 'NULL') AS "Название проектов",
    COALESCE(et.TaskNames, 'NULL') AS "Название задач",
    tsc.TotalSubordinates AS "Общее количество подчиненных"
FROM
    EMPLOYEES e
JOIN
    ROLES r ON e.RoleID = r.RoleID 
JOIN
    DEPARTMENTS d ON e.DepartmentID = d.DepartmentID 
LEFT JOIN
    TotalSubordinateCounts tsc ON e.EmployeeID = tsc.ManagerID 
LEFT JOIN
    EmployeeProjects ep ON e.EmployeeID = ep.EmployeeID 
LEFT JOIN
    EmployeeTasks et ON e.EmployeeID = et.EmployeeID 
WHERE
    r.RoleName = 'Менеджер' 
    AND tsc.TotalSubordinates > 0;