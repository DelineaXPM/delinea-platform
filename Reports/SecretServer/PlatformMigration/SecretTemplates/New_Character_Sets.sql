SELECT
	cs.CharacterSetId AS [Character Set ID]
	,cs.Name AS [Character Set]
	,(SELECT MIN(csa.Date) FROM tbCharacterSetAudit csa WHERE csa.CharacterSetId = cs.CharacterSetId AND csa.Action LIKE '%EATE') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbCharacterSetAudit csa JOIN tbUser u ON csa.UserId = u.UserId WHERE csa.CharacterSetId = cs.CharacterSetId AND csa.Action LIKE '%EATE' ORDER BY csa.Date) AS [Created By]
FROM tbCharacterSet cs
WHERE cs.Active = 1
	AND EXISTS (SELECT 1 FROM tbCharacterSetAudit csa WHERE csa.CharacterSetId = cs.CharacterSetId AND csa.Action LIKE '%EATE')
ORDER BY cs.Name
