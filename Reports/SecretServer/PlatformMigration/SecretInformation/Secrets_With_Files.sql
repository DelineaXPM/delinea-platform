SELECT s.SecretID,
	s.SecretName,
	s.SecretID AS [SecretIDNumber],
	ISNULL(f.FolderPath, N'No folder assigned') AS [Folder Path],
	st.SecretTypeName,
	a.FileName,
	CAST(ROUND((a.FileSize / 1024.0), 2) AS DECIMAL(10, 2)) AS [File Size Kb],
	a.LastModifiedDate
FROM tbSecretItem AS i
	INNER JOIN tbFileAttachment a ON a.FileAttachmentId = i.FileAttachmentId
	INNER JOIN tbSecret AS s ON s.SecretID = i.SecretID
	LEFT JOIN tbFolder f ON f.FolderId = s.FolderId
	LEFT JOIN tbSecretType st ON st.SecretTypeId = s.SecretTypeId
WHERE s.Active = 1
	AND a.IsDeleted = 0
ORDER BY [Folder Path], s.SecretName, a.FileName
