SELECT
	sc.ScriptId AS [Script ID]
	,sc.Name AS [Script]
	,sct.Name AS [Script Type]
	,(SELECT MIN(a.DateRecorded) FROM tbAudit a WHERE a.ItemId = sc.ScriptId AND a.AuditTypeId = 5 AND a.Action LIKE '%EATE') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbAudit a JOIN tbUser u ON a.UserId = u.UserId WHERE a.ItemId = sc.ScriptId AND a.AuditTypeId = 5 AND a.Action LIKE '%EATE' ORDER BY a.DateRecorded) AS [Created By]
FROM tbScript sc
INNER JOIN tbScriptType sct ON sc.ScriptTypeId = sct.ScriptTypeId
WHERE sc.Active = 1
	AND EXISTS (SELECT 1 FROM tbAudit a WHERE a.ItemId = sc.ScriptId AND a.AuditTypeId = 5 AND a.Action LIKE '%EATE')
ORDER BY sc.Name
