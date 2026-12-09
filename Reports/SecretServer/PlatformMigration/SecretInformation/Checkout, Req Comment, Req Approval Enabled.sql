SELECT
	s.SecretID,
	ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path],
	s.SecretName AS [Secret Name],
	'Require Checkout' AS [Feature],
	'' AS [Approval Required For]
FROM tbSecret s WITH (NOLOCK)
	LEFT JOIN tbFolder f WITH (NOLOCK)
	ON s.FolderId = f.FolderId
WHERE
	s.Active = 1
	AND s.CheckOutEnabled = 1

UNION ALL

SELECT
	s.SecretID,
	ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path],
	s.SecretName AS [Secret Name],
	'Require Approval' AS [Feature],
	STUFF(
		CASE WHEN s.RequireApprovalForAccess = 1 THEN ', Viewers' ELSE '' END
		+ CASE WHEN s.RequireApprovalForAccessForEditors = 1 THEN ', Editors' ELSE '' END
		+ CASE WHEN s.RequireApprovalForAccessForOwnersAndApprovers = 1 THEN ', Owners and Approvers' ELSE '' END
	, 1, 2, '') AS [Approval Required For]
FROM tbSecret s WITH (NOLOCK)
	LEFT JOIN tbFolder f WITH (NOLOCK)
	ON s.FolderId = f.FolderId
WHERE
	s.Active = 1
	AND (s.RequireApprovalForAccess = 1
		OR s.RequireApprovalForAccessForEditors = 1
		OR s.RequireApprovalForAccessForOwnersAndApprovers = 1)

UNION ALL

SELECT
	s.SecretID,
	ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path],
	s.SecretName AS [Secret Name],
	'Require Comment' AS [Feature],
	'' AS [Approval Required For]
FROM tbSecret s WITH (NOLOCK)
	LEFT JOIN tbFolder f WITH (NOLOCK)
	ON s.FolderId = f.FolderId
WHERE
	s.Active = 1
	AND s.RequireViewComment = 1

ORDER BY SecretID ASC
