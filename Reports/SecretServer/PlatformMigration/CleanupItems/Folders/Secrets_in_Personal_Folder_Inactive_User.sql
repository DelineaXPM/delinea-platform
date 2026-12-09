SELECT
    ps.FolderPath,
    ISNULL(vdn.DisplayName, u.UserName) + ' (' + u.UserName + ') (UserID: ' + CAST(u.UserId AS VARCHAR(10)) + ')' AS UserInfo,
    CASE
        WHEN u.Enabled = 1 THEN 'Enabled'
        ELSE 'Disabled'
    END AS AccountStatus,
    ps.SecretID,
    ps.SecretName,
    st.SecretTypeName,
    ps.Created,
    ps.LastSuccessfulPasswordChangeDate
FROM (
    SELECT TOP 2147483647 s.SecretID, s.SecretName, s.SecretTypeID, s.Created, s.LastSuccessfulPasswordChangeDate, sf.FolderID, sf.FolderPath
    FROM tbSecret s
    INNER JOIN tbFolder sf ON sf.FolderID = s.FolderId
    CROSS JOIN (SELECT PersonalFolderName FROM tbConfiguration) cfg
    WHERE s.Active = 1
        AND sf.FolderPath LIKE '\' + cfg.PersonalFolderName + '\%'
) ps
CROSS JOIN (
    SELECT TOP 2147483647 f.FolderID, f.FolderPath, f.UserId
    FROM tbFolder f
    INNER JOIN tbUser u ON u.UserId = f.UserId
    WHERE f.IsSystemFolder = 1
        AND f.UserId IS NOT NULL
        AND u.Enabled = 0
) pf
INNER JOIN tbUser u ON u.UserId = pf.UserId
LEFT JOIN vUserDisplayName vdn ON vdn.UserId = u.UserId
LEFT JOIN tbSecretType st ON ps.SecretTypeID = st.SecretTypeID
WHERE ps.FolderID = pf.FolderID
    OR LEFT(ps.FolderPath, LEN(pf.FolderPath) + 1) = pf.FolderPath + '\'
ORDER BY ISNULL(vdn.DisplayName, u.UserName), ps.FolderPath, ps.SecretName
