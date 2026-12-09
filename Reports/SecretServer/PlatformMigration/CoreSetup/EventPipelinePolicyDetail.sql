SELECT
	epp.EventPipelinePolicyId AS [Policy ID]
	,epp.EventPipelinePolicyName AS [Pipeline Policy Name]
	,ISNULL(epp.EventPipelinePolicyDescription, '') AS [Pipeline Policy Description]
	,ISNULL(eet.EventEntityType, CAST(epp.EventEntityTypeId AS NVARCHAR(20))) AS [Type]
	,COUNT(DISTINCT ep.EventPipelineId) AS [Active Pipelines Assigned]
	,ISNULL(CAST(runs.RunCount AS NVARCHAR(20)), 'Never Run') AS [Lifetime Run Count]
	,runs.LastRun AS [Last Run]
FROM tbEventPipelinePolicy epp
INNER JOIN tbEventPipelinePolicyMap eppm ON eppm.EventPipelinePolicyId = epp.EventPipelinePolicyId
INNER JOIN tbEventPipeline ep ON ep.EventPipelineId = eppm.EventPipelineId
LEFT JOIN tbEventEntityType eet ON eet.EventEntityTypeId = epp.EventEntityTypeId
LEFT JOIN (
	SELECT EventPipelinePolicyId, COUNT(*) AS RunCount, MAX(StartDateTime) AS LastRun
	FROM tbEventPipelinePolicyRun
	GROUP BY EventPipelinePolicyId
) runs ON runs.EventPipelinePolicyId = epp.EventPipelinePolicyId
WHERE epp.Active = 1 AND ep.Active = 1
GROUP BY epp.EventPipelinePolicyId, epp.EventPipelinePolicyName, epp.EventPipelinePolicyDescription, eet.EventEntityType, epp.EventEntityTypeId, runs.RunCount, runs.LastRun
ORDER BY epp.EventPipelinePolicyName
