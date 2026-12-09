SELECT
	s.SecretID AS [SecretId]
	,s.SecretName AS [Secret Name]
	,ISNULL(f.FolderPath, 'No folder assigned') AS [Folder Path]
	,CASE
		WHEN s.RequireApprovalForAccessForOwnersAndApprovers = 1 THEN 'Approval always required'
		WHEN s.RequireApprovalForAccessForEditorsAndApprovers = 1 THEN 'Owners only'
		WHEN s.RequireApprovalForAccessForEditors = 1 THEN 'Owners and Approvers'
		ELSE 'Standard exceptions'
	END AS [Approval Exceptions]
	,a.ApproverCount AS [Approver Count]
	,a.Approvers AS [Approvers]
	,ISNULL(p.SecretPolicyName, 'None') AS [Secret Policy]
	,CASE WHEN EXISTS (
		SELECT 1
		FROM tbSecretPolicyItemMap m
		INNER JOIN tbSecretPolicyItem i ON i.SecretPolicyItemId = m.SecretPolicyItemId
		WHERE m.SecretPolicyId = s.SecretPolicyId
			AND m.PolicyApplyCode = 2
			AND i.SecretPolicyItemName = 'ApprovalGroup'
	) THEN 'Yes' ELSE 'No' END AS [Approvers Enforced by Policy]
FROM tbSecret s
INNER JOIN (
	SELECT
		x.SecretId
		,COUNT(*) AS ApproverCount
		,STRING_AGG(CAST(x.ApproverName AS NVARCHAR(MAX)), ', ') WITHIN GROUP (ORDER BY x.ApproverName) AS Approvers
	FROM (
		SELECT
			sga.SecretId
			,CASE
				WHEN g.IsPersonal = 1 THEN ISNULL(u.DisplayName, g.GroupName)
					+ CASE WHEN g.DomainId IS NULL THEN ' (Local account' ELSE ' (AD account' END
					+ CASE WHEN u.Enabled = 0 THEN ', disabled)' ELSE ')' END
				ELSE ISNULL(gdn.DisplayName, g.GroupName)
					+ CASE WHEN g.DomainId IS NULL THEN ' (Local group' ELSE ' (AD group' END
					+ CASE WHEN g.Active = 0 THEN ', inactive)' ELSE ')' END
			END AS ApproverName
		FROM tbSecretGroupApproval sga
		INNER JOIN tbGroup g ON g.GroupID = sga.GroupId
		LEFT JOIN vGroupDisplayName gdn ON gdn.GroupId = g.GroupID AND g.IsPersonal = 0
		LEFT JOIN tbUserGroup ug ON ug.GroupID = g.GroupID AND g.IsPersonal = 1
		LEFT JOIN tbUser u ON u.UserId = ug.UserID
	) x
	GROUP BY x.SecretId
) a ON a.SecretId = s.SecretID
LEFT JOIN tbFolder f ON f.FolderID = s.FolderId
LEFT JOIN tbSecretPolicy p ON p.SecretPolicyId = s.SecretPolicyId
WHERE s.Active = 1
	AND (s.RequireApprovalForAccess = 1 OR s.RequireApprovalForAccessForEditors = 1 OR s.RequireApprovalForAccessForOwnersAndApprovers = 1)
ORDER BY [Folder Path], [Secret Name]
