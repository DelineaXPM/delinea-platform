SELECT
	u.UserId AS [UserId]
	,u.UserName AS [Username]
	,u.DisplayName AS [Display Name]
	,ISNULL(d.FriendlyName, 'Local') AS [Domain]
	,CASE WHEN u.IsApplicationAccount = 1 THEN 'Yes' ELSE 'No' END AS [Application Account]
	,u.LastLogin AS [Last Login]

FROM tbUser u

LEFT JOIN tbDomain d ON u.DomainId = d.DomainId

WHERE (u.EmailAddress LIKE '' OR u.EmailAddress IS NULL)
	AND u.Enabled = 1

ORDER BY u.UserName
