SELECT
	f.FolderID AS [Folder ID]
	,f.FolderPath AS [Folder Path]
	,CASE WHEN f.FolderPath LIKE '\' + cfg.PersonalFolderName + '\%' THEN 'Yes' ELSE 'No' END AS [Under Personal Folders]
	,o.DisabledOwnerCount AS [Disabled Owners]
	,ISNULL(o.DisabledOwners, 'None') AS [Owner Permission Held By Disabled Users]
FROM tbFolder f
CROSS JOIN tbConfiguration cfg
OUTER APPLY (
	SELECT
		COUNT(*) AS DisabledOwnerCount
		,STRING_AGG(CAST(x.OwnerName AS NVARCHAR(MAX)), ', ') WITHIN GROUP (ORDER BY x.OwnerName) AS DisabledOwners
	FROM (
		SELECT DISTINCT
			u.UserId
			,ISNULL(u.DisplayName, u.UserName) AS OwnerName
		FROM vGroupFolderPermissions gfp
		INNER JOIN tbUserGroup ug ON ug.GroupID = gfp.GroupId
		INNER JOIN tbUser u ON u.UserId = ug.UserID
		WHERE gfp.FolderId = f.FolderID
			AND gfp.OwnerPermission = 1
			AND u.Enabled = 0
	) x
) o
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
