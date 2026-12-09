SELECT
	pr.PasswordRequirementId AS [Password Requirement ID]
	,pr.Name AS [Password Requirement]
	,(SELECT MIN(pra.Date) FROM tbPasswordRequirementAudit pra WHERE pra.PasswordRequirementId = pr.PasswordRequirementId AND pra.Action LIKE '%EATE') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbPasswordRequirementAudit pra JOIN tbUser u ON pra.UserId = u.UserId WHERE pra.PasswordRequirementId = pr.PasswordRequirementId AND pra.Action LIKE '%EATE' ORDER BY pra.Date) AS [Created By]
FROM tbPasswordRequirement pr
WHERE EXISTS (SELECT 1 FROM tbPasswordRequirementAudit pra WHERE pra.PasswordRequirementId = pr.PasswordRequirementId AND pra.Action LIKE '%EATE')
ORDER BY pr.Name
