SELECT
	f.FolderID AS [Folder ID]
	,f.FolderName AS [Folder Name]
	,f.FolderPath AS [Folder Path]
	,p.FolderID AS [Parent Folder ID]
	,ISNULL(p.FolderPath, '') AS [Parent Folder Path]
	,ISNULL(p.FolderPath, '') + '\' + f.FolderName AS [Expected Folder Path]

FROM tbFolder f

LEFT JOIN tbFolder p ON p.FolderID = f.ParentFolderId

WHERE (p.FolderID IS NOT NULL OR f.ParentFolderId IS NULL)
	AND f.FolderPath <> ISNULL(p.FolderPath, '') + '\' + f.FolderName

ORDER BY f.FolderPath
