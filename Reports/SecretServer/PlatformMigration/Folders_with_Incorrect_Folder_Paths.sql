SELECT
	f.FolderID AS [Folder ID]
	,f.FolderName AS [Folder Name]
	,f.FolderPath AS [Folder Path]
	,p.FolderID AS [Parent Folder ID]
	,p.FolderPath AS [Parent Folder Path]
	,p.FolderPath + '\' + f.FolderName AS [Expected Folder Path]

FROM tbFolder f

INNER JOIN tbFolder p ON p.FolderID = f.ParentFolderId

WHERE f.FolderPath NOT LIKE p.FolderPath + '%'

ORDER BY f.FolderPath
