SELECT
	s.SecretID AS [Secret ID]
	,s.SecretName AS [Secret Name]
	,ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path]
	,st.SecretTypeName AS [Template]
	,s.Created AS [Created]
	,ISNULL(s.LastSuccessfulPasswordChangeDate, s.Created) AS [Password Last Set]
	,lv.LastViewed AS [Last Viewed]
	,(SELECT COUNT(*) FROM tbSecretACL acl WHERE acl.SecretID = s.SecretID) AS [Access Entries]
FROM tbSecret s
LEFT JOIN tbSecretType st ON st.SecretTypeId = s.SecretTypeId
LEFT JOIN tbFolder f ON f.FolderId = s.FolderId
LEFT JOIN (
	SELECT a.SecretID, MAX(a.DateRecorded) AS LastViewed
	FROM tbAuditSecret a
	INNER JOIN tbSecret s2 ON s2.SecretID = a.SecretID
	WHERE a.Action = 'VIEW'
		AND s2.Active = 1
		AND NOT EXISTS (
			SELECT 1
			FROM tbSecretACL acl
			INNER JOIN tbUserGroup ug ON ug.GroupID = acl.GroupID
			INNER JOIN tbUser u ON u.UserId = ug.UserID AND u.Enabled = 1
			WHERE acl.SecretID = s2.SecretID AND acl.Permissions = 15
		)
	GROUP BY a.SecretID
) lv ON lv.SecretID = s.SecretID
WHERE s.Active = 1
	AND NOT EXISTS (
		SELECT 1
		FROM tbSecretACL acl
		INNER JOIN tbUserGroup ug ON ug.GroupID = acl.GroupID
		INNER JOIN tbUser u ON u.UserId = ug.UserID AND u.Enabled = 1
		WHERE acl.SecretID = s.SecretID AND acl.Permissions = 15
	)
ORDER BY [Folder Path], [Secret Name]
