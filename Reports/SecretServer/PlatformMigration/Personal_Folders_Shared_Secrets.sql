SELECT 
    pf.FolderPath,
    fo.DisplayName AS [FolderOwner],
    fo.Enabled AS [FolderEnabled],
    s.secretid,
    s.SecretName,
    t.SecretTypeName AS [Template],
    CASE 
        WHEN (acl.Permissions = 15) THEN 'Owner'
        WHEN (acl.Permissions = 7) THEN 'Edit'
        WHEN (acl.Permissions = 3) THEN 'View'
        WHEN (acl.Permissions = 1) THEN 'List'
        ELSE CONCAT('Permission ID: ', acl.Permissions)
    END AS [accessLevel],
    CASE 
        WHEN (g.IsPersonal = 1) THEN 'Direct Assignment'
        ELSE g.GroupName 
    END AS [Permissions From],
    vdn.Username
FROM (
    SELECT 
        f.FolderID,
        f.FolderPath,
        ISNULL(f.UserId, root_f.UserId) AS OwnerUserId
    FROM tbFolder f WITH (NOLOCK)
    CROSS JOIN (SELECT PersonalFolderName FROM tbConfiguration) cfg
    LEFT JOIN tbFolder root_f WITH (NOLOCK) ON f.UserId IS NULL
        AND root_f.FolderPath = '\' + cfg.PersonalFolderName + '\' + 
        SUBSTRING(
            f.FolderPath, 
            LEN(cfg.PersonalFolderName) + 3,
            CASE 
                WHEN CHARINDEX('\', f.FolderPath, LEN(cfg.PersonalFolderName) + 3) > 0
                THEN CHARINDEX('\', f.FolderPath, LEN(cfg.PersonalFolderName) + 3) - LEN(cfg.PersonalFolderName) - 3
                ELSE LEN(f.FolderPath) - LEN(cfg.PersonalFolderName) - 2
            END
        )
    WHERE f.FolderPath LIKE '\' + cfg.PersonalFolderName + '\%'
) pf
JOIN tbSecret s WITH (NOLOCK) ON s.FolderId = pf.FolderID AND s.Active = 1
JOIN tbSecretType t WITH (NOLOCK) ON t.SecretTypeID = s.SecretTypeID
JOIN tbSecretACL acl WITH (NOLOCK) ON acl.SecretID = s.SecretID
JOIN tbGroup g WITH (NOLOCK) ON acl.GroupID = g.GroupID AND (g.Active = 1 OR g.IsPersonal = 1)
JOIN tbUserGroup ug WITH (NOLOCK) ON acl.GroupID = ug.GroupID
JOIN tbUser u WITH (NOLOCK) ON ug.UserID = u.UserId
LEFT JOIN vUserDisplayName vdn ON vdn.UserId = u.UserId
LEFT JOIN tbUser fo WITH (NOLOCK) ON fo.UserId = pf.OwnerUserId
WHERE pf.OwnerUserId <> u.UserId
