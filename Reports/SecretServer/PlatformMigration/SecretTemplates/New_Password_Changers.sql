SELECT
	pt.PasswordTypeId AS [Password Changer ID]
	,pt.Name AS [Password Changer]
	,(SELECT MIN(pta.Date) FROM tbPasswordTypeAudit pta WHERE pta.PasswordTypeId = pt.PasswordTypeId AND pta.Action LIKE '%EATE' AND pta.Notes LIKE 'Name:%') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbPasswordTypeAudit pta JOIN tbUser u ON pta.UserId = u.UserId WHERE pta.PasswordTypeId = pt.PasswordTypeId AND pta.Action LIKE '%EATE' AND pta.Notes LIKE 'Name:%' ORDER BY pta.Date) AS [Created By]
FROM tbPasswordType pt
WHERE pt.Active = 1
	AND EXISTS (SELECT 1 FROM tbPasswordTypeAudit pta WHERE pta.PasswordTypeId = pt.PasswordTypeId AND pta.Action LIKE '%EATE' AND pta.Notes LIKE 'Name:%')
ORDER BY pt.Name
