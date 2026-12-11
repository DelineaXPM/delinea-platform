SELECT
	st.SecretTypeID AS [Template ID]
	,st.SecretTypeName AS [Template]
	,c.ChangeCount AS [Number of Changes]
	,c.LastChanged AS [Last Changed]
	,lc.ChangedBy AS [Last Changed By]
	,STUFF(
		CASE WHEN k.Expiration = 1 THEN ', Expiration' ELSE '' END
		+ CASE WHEN k.ExtendedMappings = 1 THEN ', Extended mappings' ELSE '' END
		+ CASE WHEN k.Fields = 1 THEN ', Fields' ELSE '' END
		+ CASE WHEN k.FieldsExposed = 1 THEN ', Fields exposed' ELSE '' END
		+ CASE WHEN k.Heartbeat = 1 THEN ', Heartbeat' ELSE '' END
		+ CASE WHEN k.Launchers = 1 THEN ', Launchers' ELSE '' END
		+ CASE WHEN k.Name = 1 THEN ', Name' ELSE '' END
		+ CASE WHEN k.OneTimePassword = 1 THEN ', One-time password' ELSE '' END
		+ CASE WHEN k.OtherSettings = 1 THEN ', Other settings' ELSE '' END
		+ CASE WHEN k.PasswordChanging = 1 THEN ', Password changing' ELSE '' END
		, 1, 2, '') AS [Kinds of Change]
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
		a.ItemId
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Expiration%' THEN 1 ELSE 0 END) AS Expiration
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Extended Mapping%' THEN 1 ELSE 0 END) AS ExtendedMappings
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE 'Field (%'
			AND NOT (a.Notes LIKE '%Details: PasswordTypeFieldId:%' AND LEN(a.Notes) - LEN(REPLACE(a.Notes, CHAR(59), '')) = 1)
			THEN 1 ELSE 0 END) AS Fields
		,MAX(CASE WHEN a.Action = 'FIELD EXPOSED' THEN 1 ELSE 0 END) AS FieldsExposed
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%HeartBeat%' THEN 1 ELSE 0 END) AS Heartbeat
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%Launcher%' THEN 1 ELSE 0 END) AS Launchers
		,MAX(CASE WHEN a.Action = 'EDIT' AND (a.Notes LIKE 'Name:%' OR a.Notes LIKE '%' + CHAR(59) + ' Name:%') THEN 1 ELSE 0 END) AS Name
		,MAX(CASE WHEN a.Action = 'EDIT' AND a.Notes LIKE '%OneTimePassword%' THEN 1 ELSE 0 END) AS OneTimePassword
		,MAX(CASE WHEN a.Action = 'EDIT'
			AND NOT (a.Notes LIKE 'Field (%' OR a.Notes LIKE '%PasswordType%' OR a.Notes LIKE 'RPC%' OR a.Notes LIKE '%' + CHAR(59) + ' RPC%'
				OR a.Notes LIKE '%DefaultPrivilegedAccountSecretId%' OR a.Notes LIKE '%Launcher%' OR a.Notes LIKE '%Extended Mapping%'
				OR a.Notes LIKE '%OneTimePassword%' OR a.Notes LIKE 'Name:%' OR a.Notes LIKE '%' + CHAR(59) + ' Name:%'
				OR a.Notes LIKE '%Expiration%' OR a.Notes LIKE '%HeartBeat%')
			THEN 1 ELSE 0 END) AS OtherSettings
		,MAX(CASE WHEN a.Action = 'EDIT' AND (a.Notes LIKE '%PasswordType%' OR a.Notes LIKE 'RPC%' OR a.Notes LIKE '%' + CHAR(59) + ' RPC%' OR a.Notes LIKE '%DefaultPrivilegedAccountSecretId%')
			THEN 1 ELSE 0 END) AS PasswordChanging
	FROM tbAudit a
	WHERE a.AuditTypeId = 3
		AND a.Action IN ('EDIT', 'FIELD EXPOSED')
		AND a.UserId <> 1
	GROUP BY a.ItemId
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
