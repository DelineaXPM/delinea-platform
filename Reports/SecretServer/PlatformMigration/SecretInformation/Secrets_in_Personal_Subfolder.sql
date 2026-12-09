SELECT
	s.SecretID AS [SecretId]
	,s.SecretName AS [Secret Name]
	,f.FolderPath AS [Location]
FROM tbSecret s
INNER JOIN tbFolder f ON s.FolderId = f.FolderId
CROSS JOIN tbConfiguration cfg
WHERE s.Active = 1
	AND f.FolderPath LIKE '\' + cfg.PersonalFolderName + '\%\%'
ORDER BY s.Created DESC
