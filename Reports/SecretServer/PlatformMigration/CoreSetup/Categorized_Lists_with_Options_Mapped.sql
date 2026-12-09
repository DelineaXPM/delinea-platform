SELECT
	cl.Name AS [List]
	,cl.Description AS [Description]
	,ISNULL(li.Category, '') AS [Category]
	,ISNULL(li.Value, 'No options defined') AS [Option]
	,ISNULL(u.SecretCount, 0) AS [Active Secrets Using List]
FROM tbCategorizedList cl
LEFT JOIN tbCategorizedListItem li ON li.CategorizedListId = cl.CategorizedListId
LEFT JOIN (
	SELECT
		sicl.CategorizedListId
		,COUNT(DISTINCT si.SecretID) AS SecretCount
	FROM tbSecretItemCategorizedList sicl
	INNER JOIN tbSecretItem si ON si.SecretItemID = sicl.SecretItemID
	INNER JOIN tbSecretField sf ON sf.SecretFieldID = si.SecretFieldID
	INNER JOIN tbSecret s ON s.SecretID = si.SecretID
	WHERE s.Active = 1
		AND sf.ListType IS NOT NULL
	GROUP BY sicl.CategorizedListId
) u ON u.CategorizedListId = cl.CategorizedListId
WHERE cl.Active = 1
ORDER BY cl.Name, li.Category, li.Value
