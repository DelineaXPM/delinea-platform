SELECT
	s.SecretID AS [Secret ID]
	,s.SecretName AS [Secret Name]
	,ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path]
	,st.SecretTypeName AS [Template]
	,s.Created AS [Created]
	,ISNULL(s.LastSuccessfulPasswordChangeDate, s.Created) AS [Password Last Set]
	,CASE
		WHEN acc.Total IS NULL THEN NULL
		WHEN acc.Total = 1 THEN acc.First
		WHEN acc.Total = 2 THEN acc.First + ', ' + acc.Second
		ELSE acc.First + ', ' + acc.Second + ' and ' + CAST(acc.Total - 2 AS NVARCHAR(10)) + ' more'
	END AS [Who Has Access]
	,CASE
		WHEN vw.Total IS NULL THEN NULL
		WHEN vw.Total = 1 THEN vw.First
		WHEN vw.Total = 2 THEN vw.First + ', ' + vw.Second
		ELSE vw.First + ', ' + vw.Second + ' and ' + CAST(vw.Total - 2 AS NVARCHAR(10)) + ' more'
	END AS [Last Viewed By]
FROM tbSecret s
LEFT JOIN tbSecretType st ON st.SecretTypeId = s.SecretTypeId
LEFT JOIN tbFolder f ON f.FolderId = s.FolderId
LEFT JOIN (
	SELECT
		r.SecretID
		,COUNT(*) AS Total
		,MAX(CASE WHEN r.Seq = 1 THEN r.Label END) AS First
		,MAX(CASE WHEN r.Seq = 2 THEN r.Label END) AS Second
	FROM (
		SELECT
			x.SecretID
			,CAST(x.Holder + ' (' + x.PermissionName + ')' AS NVARCHAR(MAX)) AS Label
			,ROW_NUMBER() OVER (PARTITION BY x.SecretID ORDER BY x.Permissions DESC, x.Holder) AS Seq
		FROM (
			SELECT
				acl.SecretID
				,acl.Permissions
				,CASE
					WHEN g.IsPersonal = 1 THEN ISNULL(ud.DisplayName, gd.DisplayName)
					ELSE ISNULL(gd.DisplayName, g.GroupName)
				END AS Holder
				,CASE acl.Permissions
					WHEN 15 THEN 'Owner'
					WHEN 7 THEN 'Edit'
					WHEN 3 THEN 'View'
					WHEN 1 THEN 'List'
					ELSE CAST(acl.Permissions AS VARCHAR(10))
				END AS PermissionName
			FROM tbSecretACL acl
			INNER JOIN tbSecret s2 ON s2.SecretID = acl.SecretID
			INNER JOIN tbGroup g ON g.GroupID = acl.GroupID
			LEFT JOIN vGroupDisplayName gd ON gd.GroupId = g.GroupID
			LEFT JOIN tbUserGroup pug ON pug.GroupID = g.GroupID AND g.IsPersonal = 1
			LEFT JOIN vUserDisplayName ud ON ud.UserId = pug.UserID
			WHERE s2.Active = 1
				AND NOT EXISTS (
					SELECT 1
					FROM tbSecretACL oacl
					INNER JOIN tbUserGroup ug ON ug.GroupID = oacl.GroupID
					INNER JOIN tbUser u ON u.UserId = ug.UserID AND u.Enabled = 1
					WHERE oacl.SecretID = s2.SecretID AND oacl.Permissions = 15
				)
		) x
	) r
	GROUP BY r.SecretID
) acc ON acc.SecretID = s.SecretID
LEFT JOIN (
	SELECT
		r.SecretID
		,COUNT(*) AS Total
		,MAX(CASE WHEN r.Seq = 1 THEN r.Label END) AS First
		,MAX(CASE WHEN r.Seq = 2 THEN r.Label END) AS Second
	FROM (
		SELECT
			v.SecretID
			,CAST(ISNULL(vd.DisplayName, CAST(v.UserId AS VARCHAR(10))) + ' (' + FORMAT(v.LastView, 'M/d/yyyy') + ')' AS NVARCHAR(MAX)) AS Label
			,ROW_NUMBER() OVER (PARTITION BY v.SecretID ORDER BY v.LastView DESC) AS Seq
		FROM (
			SELECT a.SecretID, a.UserId, MAX(a.DateRecorded) AS LastView
			FROM tbAuditSecret a
			INNER JOIN tbSecret s3 ON s3.SecretID = a.SecretID
			WHERE a.Action = 'VIEW'
				AND s3.Active = 1
				AND NOT EXISTS (
					SELECT 1
					FROM tbSecretACL oacl
					INNER JOIN tbUserGroup ug ON ug.GroupID = oacl.GroupID
					INNER JOIN tbUser u ON u.UserId = ug.UserID AND u.Enabled = 1
					WHERE oacl.SecretID = s3.SecretID AND oacl.Permissions = 15
				)
			GROUP BY a.SecretID, a.UserId
		) v
		LEFT JOIN vUserDisplayName vd ON vd.UserId = v.UserId
	) r
	GROUP BY r.SecretID
) vw ON vw.SecretID = s.SecretID
WHERE s.Active = 1
	AND NOT EXISTS (
		SELECT 1
		FROM tbSecretACL acl
		INNER JOIN tbUserGroup ug ON ug.GroupID = acl.GroupID
		INNER JOIN tbUser u ON u.UserId = ug.UserID AND u.Enabled = 1
		WHERE acl.SecretID = s.SecretID AND acl.Permissions = 15
	)
ORDER BY [Folder Path], [Secret Name]
