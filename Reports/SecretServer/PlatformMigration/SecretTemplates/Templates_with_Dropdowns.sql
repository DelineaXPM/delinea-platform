SELECT
	st.SecretTypeID AS [Template ID]
	,st.SecretTypeName AS [Template Name]
	,sf.SecretFieldName AS [Field Name]
	,sv.FieldValue AS [Dropdown Option]
FROM tbSecretType st
INNER JOIN tbSecretField sf ON sf.SecretTypeID = st.SecretTypeID
INNER JOIN tbSecretFieldValue sv ON sv.SecretFieldId = sf.SecretFieldID
WHERE st.Active = 1 AND sf.Active = 1
ORDER BY st.SecretTypeName, sf.SecretFieldName, sv.SecretFieldValueId
