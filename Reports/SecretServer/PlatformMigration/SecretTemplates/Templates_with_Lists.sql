SELECT
	st.SecretTypeID AS [Template ID]
	,st.SecretTypeName AS [Template Name]
	,sf.SecretFieldName AS [Field Name]
	,CASE sf.ListType WHEN 1 THEN 'Generic' WHEN 2 THEN 'URL' ELSE CAST(sf.ListType AS NVARCHAR(10)) END AS [List Type]
	,COUNT(DISTINCT CASE WHEN cl.CategorizedListId IS NOT NULL THEN s.SecretID END) AS [Active Secrets Using a List]
	,COUNT(DISTINCT cl.CategorizedListId) AS [Lists Used]
FROM tbSecretType st
INNER JOIN tbSecretField sf ON sf.SecretTypeID = st.SecretTypeID
LEFT JOIN tbSecretItem si ON si.SecretFieldID = sf.SecretFieldID
LEFT JOIN tbSecret s ON s.SecretID = si.SecretID AND s.Active = 1
LEFT JOIN tbSecretItemCategorizedList sicl ON sicl.SecretItemID = si.SecretItemID AND s.SecretID IS NOT NULL
LEFT JOIN tbCategorizedList cl ON cl.CategorizedListId = sicl.CategorizedListId AND cl.Active = 1
WHERE st.Active = 1 AND sf.Active = 1 AND sf.ListType IN (1, 2)
GROUP BY st.SecretTypeID, st.SecretTypeName, sf.SecretFieldName, sf.ListType
ORDER BY st.SecretTypeName, sf.SecretFieldName
