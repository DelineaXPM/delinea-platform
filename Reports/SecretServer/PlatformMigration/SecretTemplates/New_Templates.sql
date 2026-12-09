SELECT
	st.SecretTypeID AS [Template ID]
	,st.SecretTypeName AS [Template]
	,(SELECT MIN(a.DateRecorded) FROM tbAudit a WHERE a.ItemId = st.SecretTypeID AND a.AuditTypeId = 3 AND a.Action LIKE '%EATE') AS [Created]
	,(SELECT TOP 1 u.DisplayName FROM tbAudit a JOIN tbUser u ON a.UserId = u.UserId WHERE a.ItemId = st.SecretTypeID AND a.AuditTypeId = 3 AND a.Action LIKE '%EATE' ORDER BY a.DateRecorded) AS [Created By]
	,(SELECT COUNT(*) FROM tbSecret s WHERE s.SecretTypeID = st.SecretTypeID AND s.Active = 1) AS [Active Secrets]
FROM tbSecretType st
WHERE st.Active = 1
	AND EXISTS (SELECT 1 FROM tbAudit a WHERE a.ItemId = st.SecretTypeID AND a.AuditTypeId = 3 AND a.Action LIKE '%EATE')
ORDER BY st.SecretTypeName
