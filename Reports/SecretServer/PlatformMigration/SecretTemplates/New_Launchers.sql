SELECT
	lt.LauncherTypeId AS [Launcher ID]
	,lt.Name AS [Launcher]
	,(SELECT MIN(a.DateRecorded) FROM tbAudit a WHERE a.ItemId = lt.LauncherTypeId AND a.AuditTypeId = 4 AND a.Action LIKE '%EATE') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbAudit a JOIN tbUser u ON a.UserId = u.UserId WHERE a.ItemId = lt.LauncherTypeId AND a.AuditTypeId = 4 AND a.Action LIKE '%EATE' ORDER BY a.DateRecorded) AS [Created By]
FROM tbLauncherType lt
WHERE lt.Active = 1
	AND EXISTS (SELECT 1 FROM tbAudit a WHERE a.ItemId = lt.LauncherTypeId AND a.AuditTypeId = 4 AND a.Action LIKE '%EATE')
ORDER BY lt.Name
