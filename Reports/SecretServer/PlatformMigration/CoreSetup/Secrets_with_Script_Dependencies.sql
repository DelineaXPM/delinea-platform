SELECT
	s.SecretID AS [SecretId]
	,s.SecretName AS [Secret]
	,ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path]
	,sd.ServiceName AS [Dependency Name]
	,sdt.SecretDependencyTypeName AS [Dependency Type]
	,sd.MachineName AS [Machine Name]
	,sdg.Name AS [Dependency Group]
	,pa.SecretName AS [Privileged Account]
	,sd.ScriptId AS [Script ID]
	,ISNULL(sc.Name, 'Script not found') AS [Script Name]
FROM tbSecretDependency sd
INNER JOIN tbSecret s ON s.SecretID = sd.SecretId
LEFT JOIN tbFolder f ON f.FolderID = s.FolderId
LEFT JOIN tbSecret pa ON pa.SecretID = sd.PrivilegedAccountSecretId
LEFT JOIN tbSecretDependencyType sdt ON sdt.SecretDependencyTypeId = sd.SecretDependencyTypeId
LEFT JOIN tbSecretDependencyGroup sdg ON sdg.SecretDependencyGroupId = sd.SecretDependencyGroupId
LEFT JOIN tbScript sc ON sc.ScriptId = sd.ScriptId
WHERE sd.Active = 1
	AND s.Active = 1
	AND sd.ScriptId IS NOT NULL
ORDER BY [Folder Path], [Secret], [Dependency Name]
