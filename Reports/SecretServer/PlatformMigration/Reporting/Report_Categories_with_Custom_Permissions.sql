SELECT
    RCACL.ReportCategoryID,
    RC.Name as CategoryName,
    RCACL.GroupID,
    G.GroupName as PermissionGroup,
    RCACL.Permissions,
    CASE
        WHEN RCACL.Permissions = 1 THEN 'View'
        WHEN RCACL.Permissions = 3 THEN 'Edit'
        ELSE CAST(RCACL.Permissions AS VARCHAR(10))
    END as PermissionName
FROM tbReportCategoryACL RCACL
    LEFT JOIN tbReportCategory RC ON RC.ReportCategoryId = RCACL.ReportCategoryID
    LEFT JOIN tbGroup G ON G.GroupID = RCACL.GroupID
ORDER BY
    RC.Name, G.GroupName
