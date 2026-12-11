SELECT
	f.FolderID AS [Folder ID]
	,f.FolderPath AS [Folder Path]
	,CASE WHEN f.FolderPath LIKE '\' + cfg.PersonalFolderName + '\%' THEN 'Yes' ELSE 'No' END AS [Under Personal Folders]
	,ISNULL(o.DisabledOwnerCount, 0) AS [Disabled Owners]
	,CASE
		WHEN o.DisabledOwnerCount IS NULL THEN 'None'
		WHEN o.DisabledOwnerCount = 1 THEN o.FirstOwner
		WHEN o.DisabledOwnerCount = 2 THEN o.FirstOwner + ', ' + o.LastOwner
		ELSE o.FirstOwner + ', ' + o.LastOwner + ' and ' + CAST(o.DisabledOwnerCount - 2 AS NVARCHAR(10)) + ' more'
	END AS [Owner Permission Held By Disabled Users]
FROM tbFolder f
CROSS JOIN tbConfiguration cfg
LEFT JOIN (
	SELECT
		gfp.FolderId
		,COUNT(DISTINCT u.UserId) AS DisabledOwnerCount
		,MIN(ISNULL(u.DisplayName, u.UserName)) AS FirstOwner
		,MAX(ISNULL(u.DisplayName, u.UserName)) AS LastOwner
	FROM vGroupFolderPermissions gfp
	INNER JOIN tbUserGroup ug ON ug.GroupID = gfp.GroupId
	INNER JOIN tbUser u ON u.UserId = ug.UserID
	WHERE gfp.OwnerPermission = 1
		AND u.Enabled = 0
	GROUP BY gfp.FolderId
) o ON o.FolderId = f.FolderID
WHERE f.IsSystemFolder = 0
	AND NOT EXISTS (
		SELECT 1
		FROM vGroupFolderPermissions gfp
		INNER JOIN tbUserGroup ug ON ug.GroupID = gfp.GroupId
		INNER JOIN tbUser u ON u.UserId = ug.UserID
		WHERE gfp.FolderId = f.FolderID
			AND gfp.OwnerPermission = 1
			AND u.Enabled = 1
	)
ORDER BY f.FolderPath
