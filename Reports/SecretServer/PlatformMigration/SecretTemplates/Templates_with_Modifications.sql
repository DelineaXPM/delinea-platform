SELECT
	st.SecretTypeID AS [Template ID]
	,st.SecretTypeName AS [Template]
	,c.ChangeCount AS [Number of Changes]
	,c.LastChanged AS [Last Changed]
	,lc.ChangedBy AS [Last Changed By]
	,k.Kinds AS [Kinds of Change]
FROM tbSecretType st
INNER JOIN (
	SELECT
		a.ItemId
		,COUNT(*) AS ChangeCount
		,MAX(a.DateRecorded) AS LastChanged
	FROM tbAudit a
	WHERE a.AuditTypeId = 3
		AND a.Action IN ('EDIT', 'FIELD EXPOSED')
		AND a.UserId <> 1
	GROUP BY a.ItemId
) c ON c.ItemId = st.SecretTypeID
LEFT JOIN (
	SELECT
		d.ItemId
		,STRING_AGG(d.Kind, ', ') WITHIN GROUP (ORDER BY d.Kind) AS Kinds
	FROM (
		SELECT DISTINCT
			a.ItemId
			,v.Kind
		FROM tbAudit a
		CROSS APPLY (VALUES
			(CASE WHEN a.Action = 'FIELD EXPOSED' THEN 'Fields exposed' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE 'Field (%'
				AND NOT (a.Notes LIKE '%Details: PasswordTypeFieldId:%' AND LEN(a.Notes) - LEN(REPLACE(a.Notes, CHAR(59), '')) = 1)
				THEN 'Fields' END)
			,(CASE WHEN a.Action = 'EDIT' AND (a.Notes LIKE '%PasswordType%' OR a.Notes LIKE 'RPC%' OR a.Notes LIKE '%' + CHAR(59) + ' RPC%' OR a.Notes LIKE '%DefaultPrivilegedAccountSecretId%')
				THEN 'Password changing' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Launcher%' THEN 'Launchers' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Extended Mapping%' THEN 'Extended mappings' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%OneTimePassword%' THEN 'One-time password' END)
			,(CASE WHEN a.Action = 'EDIT' AND (a.Notes LIKE 'Name:%' OR a.Notes LIKE '%' + CHAR(59) + ' Name:%') THEN 'Name' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Expiration%' THEN 'Expiration' END)
			,(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%HeartBeat%' THEN 'Heartbeat' END)
			,(CASE WHEN a.Action = 'EDIT'
				AND NOT (a.Notes LIKE 'Field (%' OR a.Notes LIKE '%PasswordType%' OR a.Notes LIKE 'RPC%' OR a.Notes LIKE '%' + CHAR(59) + ' RPC%'
					OR a.Notes LIKE '%DefaultPrivilegedAccountSecretId%' OR a.Notes LIKE '%Launcher%' OR a.Notes LIKE '%Extended Mapping%'
					OR a.Notes LIKE '%OneTimePassword%' OR a.Notes LIKE 'Name:%' OR a.Notes LIKE '%' + CHAR(59) + ' Name:%'
					OR a.Notes LIKE '%Expiration%' OR a.Notes LIKE '%HeartBeat%')
				THEN 'Other settings' END)
		) v (Kind)
		WHERE a.AuditTypeId = 3
			AND a.Action IN ('EDIT', 'FIELD EXPOSED')
			AND a.UserId <> 1
			AND v.Kind IS NOT NULL
	) d
	GROUP BY d.ItemId
) k ON k.ItemId = st.SecretTypeID
OUTER APPLY (
	SELECT TOP 1
		ISNULL(u.DisplayName, u.UserName) AS ChangedBy
	FROM tbAudit a
	LEFT JOIN tbUser u ON u.UserId = a.UserId
	WHERE a.AuditTypeId = 3
		AND a.ItemId = st.SecretTypeID
		AND a.Action IN ('EDIT', 'FIELD EXPOSED')
		AND a.UserId <> 1
	ORDER BY a.DateRecorded DESC, a.AuditId DESC
) lc
WHERE st.Active = 1
	AND NOT EXISTS (
		SELECT 1
		FROM tbAudit b
		WHERE b.AuditTypeId = 3
			AND b.Action LIKE 'CREAT[E]'
			AND b.ItemId = st.SecretTypeID
	)
ORDER BY st.SecretTypeID
