SELECT t.SecretTypeID, t.SecretTypeName AS [Template], sf.SecretFieldID, sf.SecretFieldName, sf.FieldSlugName
FROM tbSecretType t
JOIN tbSecretField sf ON sf.SecretTypeID = t.SecretTypeID AND sf.Active = 1
LEFT JOIN (
	SELECT SecretTypeID, FieldSlugName
	FROM tbSecretField
	WHERE Active = 1
	GROUP BY SecretTypeID, FieldSlugName
	HAVING COUNT(*) > 1
) slug_dups ON slug_dups.SecretTypeID = sf.SecretTypeID AND slug_dups.FieldSlugName = sf.FieldSlugName
LEFT JOIN (
	SELECT SecretTypeID, SecretFieldName
	FROM tbSecretField
	WHERE Active = 1
	GROUP BY SecretTypeID, SecretFieldName
	HAVING COUNT(*) > 1
) name_dups ON name_dups.SecretTypeID = sf.SecretTypeID AND name_dups.SecretFieldName = sf.SecretFieldName
WHERE t.Active = 1
	AND (slug_dups.FieldSlugName IS NOT NULL OR name_dups.SecretFieldName IS NOT NULL)
ORDER BY t.SecretTypeID, sf.SecretFieldName
