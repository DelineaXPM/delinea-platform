# Platform Migration Reports

SQL reports for migrating Secret Server into the Delinea Platform. Add each one as a custom report in Secret Server (**Reports** > **New Report**) and paste in the SQL.

Start with the inventory report. It summarizes the instance and counts the items that need attention. The other reports list the individual rows behind those counts. They're in subfolders named after the inventory's sections. Reports marked "no inventory row" have no count in the inventory and are filed under the closest section. Most of those are for checking the target after migration.

## Inventory reports

| Report | Use it for |
|---|---|
| [Platform_Migration_Inventory.sql](Platform_Migration_Inventory.sql) | The main pre-migration inventory. |
| [LEGACY-Platform_Migration_Inventory.sql](LEGACY-Platform_Migration_Inventory.sql) | The same inventory for older Secret Server versions and for SQL Server 2016 or earlier, including versions before 2012. It has no `UsePlatformSettings` row and doesn't use `STRING_AGG`, which needs SQL Server 2017. |
| [Platform_Merge_Inventory.sql](Platform_Merge_Inventory.sql) | Inventory for platform merge projects. |

## UsersAndGroups

| Inventory row | Report |
|---|---|
| Total Number of Users, Domain Users, Local Users, Application Accounts | [All-Active-Users by Type.sql](UsersAndGroups/All-Active-Users%20by%20Type.sql) |
| Users with custom ownership | [Users_With_Custom_Onwership.sql](UsersAndGroups/Users_With_Custom_Onwership.sql) |
| Groups with custom ownership | [Groups_with_Custom_Onwership.sql](UsersAndGroups/Groups_with_Custom_Onwership.sql) |
| No inventory row: users and groups with IP restrictions | [Users_and_Groups_with_IP_Restrictions_Mapped.sql](UsersAndGroups/Users_and_Groups_with_IP_Restrictions_Mapped.sql) |

## SecretTemplates

| Inventory row | Report |
|---|---|
| Modified Templates | [Templates_with_Modifications.sql](SecretTemplates/Templates_with_Modifications.sql) |
| Custom Templates | [New_Templates.sql](SecretTemplates/New_Templates.sql) |
| Custom Scripts | [New_Scripts.sql](SecretTemplates/New_Scripts.sql) |
| Custom Launchers | [New_Launchers.sql](SecretTemplates/New_Launchers.sql) |
| Custom Password Changers | [New_Password_Changers.sql](SecretTemplates/New_Password_Changers.sql) |
| Custom Password Requirements | [New_Password_Requirements.sql](SecretTemplates/New_Password_Requirements.sql) |
| Custom Character Sets | [New_Character_Sets.sql](SecretTemplates/New_Character_Sets.sql) |
| No inventory row: templates and their launchers | [Templates_with_Launchers_Mapped.sql](SecretTemplates/Templates_with_Launchers_Mapped.sql) |
| No inventory row: active templates and their password changers | [Templates_with_PW_Changers_Mapped.sql](SecretTemplates/Templates_with_PW_Changers_Mapped.sql) |
| No inventory row: list fields on active templates, with how many active secrets use a categorized list in each field. Lists have to be remapped by hand | [Templates_with_Lists.sql](SecretTemplates/Templates_with_Lists.sql) |
| No inventory row: dropdown fields on active templates, one row per option | [Templates_with_Dropdowns.sql](SecretTemplates/Templates_with_Dropdowns.sql) |
| No inventory row: field slugs with a special character other than a dash | [Templates_with_Special_Characters_in_Field_Slug_Name.sql](SecretTemplates/Templates_with_Special_Characters_in_Field_Slug_Name.sql) |

## SecretPolicies

| Inventory row | Report |
|---|---|
| Direct Secret Policy Assignments | [Secrets_with_Direct_Policy_Assignment.sql](SecretPolicies/Secrets_with_Direct_Policy_Assignment.sql) |
| Direct and Folder Policy Assignments | [Policy Assignments.sql](SecretPolicies/Policy%20Assignments.sql) |

## SecretInformation

| Inventory row | Report |
|---|---|
| Number of Secrets | [Secrets_Full_List.sql](SecretInformation/Secrets_Full_List.sql) |
| Secrets in Personal Subfolders | [Secrets_in_Personal_Subfolder.sql](SecretInformation/Secrets_in_Personal_Subfolder.sql) |
| Secrets With Files | [Secrets_With_Files.sql](SecretInformation/Secrets_With_Files.sql) |
| Checkout Enabled, Comment Required, Requiring Approval | [Checkout, Req Comment, Req Approval Enabled.sql](SecretInformation/Checkout,%20Req%20Comment,%20Req%20Approval%20Enabled.sql) |
| Secrets Requiring Approval, with the approvers | [Secrets_with_Approvers_Mapped.sql](SecretInformation/Secrets_with_Approvers_Mapped.sql), or [Secrets_with_Approvers_Mapped - LEGACY.sql](SecretInformation/Secrets_with_Approvers_Mapped%20-%20LEGACY.sql) on SQL Server 2016 or earlier, with one row per approver |
| No inventory row: secrets with auto-change or heartbeat enabled | [Secrets_with_AutoChange_and_HB_Enabled.sql](SecretInformation/Secrets_with_AutoChange_and_HB_Enabled.sql) |
| No inventory row: secrets with privileged accounts assigned | [Secrets_with_Privileged_and_Associated_Accounts.sql](SecretInformation/Secrets_with_Privileged_and_Associated_Accounts.sql) |
| No inventory row: secrets and folders with metadata | [Secrets_or_Folders_with_MetaData.sql](SecretInformation/Secrets_or_Folders_with_MetaData.sql) |
| No inventory row: every folder and how many secrets it holds | [Folders_with_Secret_Count.sql](SecretInformation/Folders_with_Secret_Count.sql) |
| No inventory row: empty folders, including parents that only hold subfolders | [Folders_without_Secrets.sql](SecretInformation/Folders_without_Secrets.sql) |
| No inventory row: subfolders under personal folders, which aren't created automatically on the target | [Personal_Folders_With_Subfolders.sql](SecretInformation/Personal_Folders_With_Subfolders.sql) |
| No inventory row: each personal folder, its user, whether the user is enabled, and its active secret count | [Secret Count Per Personal Folder.sql](SecretInformation/Secret%20Count%20Per%20Personal%20Folder.sql) |

## CoreSetup

| Inventory row | Report |
|---|---|
| Event Pipeline Policies | [EventPipelinePolicyDetail.sql](CoreSetup/EventPipelinePolicyDetail.sql) (one row per active policy with at least one active pipeline, with its run count and last run) |
| Dependencies Running Scripts | [Secrets_with_Script_Dependencies.sql](CoreSetup/Secrets_with_Script_Dependencies.sql) |
| Categorized Lists | [Categorized_Lists_with_Options_Mapped.sql](CoreSetup/Categorized_Lists_with_Options_Mapped.sql) (one row per option of every active list, with how many active secrets use the list) |
| No inventory row: secrets that use categorized lists | [Secrets_with_Categorized_Lists_Mapped.sql](CoreSetup/Secrets_with_Categorized_Lists_Mapped.sql) |
| No inventory row: secrets that use categorized lists, with each list's options | [Secrets_with_Categorized_Lists_and_Options_Mapped.sql](CoreSetup/Secrets_with_Categorized_Lists_and_Options_Mapped.sql) |

## Reporting

| Inventory row | Report |
|---|---|
| SQL Report Schedules | [SQL_Scheduled_Reports.sql](Reporting/SQL_Scheduled_Reports.sql) |
| SQL Reports with Custom Permissions | [Reports_with_Custom_Permissions.sql](Reporting/Reports_with_Custom_Permissions.sql) (one row per report and group, so expect more rows than the inventory count) |
| SQL Report Categories with Custom Permissions | [Report_Categories_with_Custom_Permissions.sql](Reporting/Report_Categories_with_Custom_Permissions.sql) (one row per category and group) |

## CleanupItems

Each row in the inventory's **Cleanup Items** section has a detail report. Fix what these reports return before you migrate.

| Inventory row | Report |
|---|---|
| **Users** | |
| Users missing email address | [Users_missing_Email_Address.sql](CleanupItems/Users/Users_missing_Email_Address.sql) |
| **Secrets** | |
| Duplicate Secret Count | [Secrets_with_Duplicate_Names.sql](CleanupItems/Secrets/Secrets_with_Duplicate_Names.sql), or [Secrets_with_Duplicate_Names - Detailed.sql](CleanupItems/Secrets/Secrets_with_Duplicate_Names%20-%20Detailed.sql) to include each secret's owners |
| Secrets Without Folders | [Secrets_Without_Folders.sql](CleanupItems/Secrets/Secrets_Without_Folders.sql), or [Secrets_Without_Folders - Detailed.sql](CleanupItems/Secrets/Secrets_Without_Folders%20-%20Detailed.sql) to include each secret's owners |
| Secrets Without Owners | [Secrets_without_Owners.sql](CleanupItems/Secrets/Secrets_without_Owners.sql), or [Secrets_without_Owners - Detailed.sql](CleanupItems/Secrets/Secrets_without_Owners%20-%20Detailed.sql) to include who has access and who last viewed each secret (the first two of each, then a count of the rest) |
| Secrets With Leading or Trailing Spaces | [Secrets_with_leading_trailing_spaces.sql](CleanupItems/Secrets/Secrets_with_leading_trailing_spaces.sql) |
| Shared Secrets in Personal Folders | [Personal_Folders_Shared_Secrets.sql](CleanupItems/Secrets/Personal_Folders_Shared_Secrets.sql) (one row per user with access, so expect more rows than the inventory count) |
| **Templates** | |
| Secrets Using Inactive Templates | [Secrets_Using_Inactive_Template.sql](CleanupItems/Templates/Secrets_Using_Inactive_Template.sql) |
| Templates with Duplicate Fields | [Templates with Duplicate Field Names.sql](CleanupItems/Templates/Templates%20with%20Duplicate%20Field%20Names.sql) |
| **Folders** | |
| Secrets in Inactive Personal Folders | [Secrets_in_Personal_Folder_Inactive_User.sql](CleanupItems/Folders/Secrets_in_Personal_Folder_Inactive_User.sql) |
| Folders With Leading or Trailing Spaces | [Folders_with_leading_trailing_spaces.sql](CleanupItems/Folders/Folders_with_leading_trailing_spaces.sql) |
| Folders Without Owners | [Folders_without_Owners.sql](CleanupItems/Folders/Folders_without_Owners.sql) |
| Incorrect folderpaths | [Folders_with_Incorrect_Folder_Paths.sql](CleanupItems/Folders/Folders_with_Incorrect_Folder_Paths.sql) |

## statistics

| Report | Lists |
|---|---|
| [Secret and Folder activity counts for the past 30 days.sql](statistics/Secret%20and%20Folder%20activity%20counts%20for%20the%20past%2030%20days.sql) | How many secrets and folders had activity each day for the last 30 days. Views, password displays and exports don't count. |

## Adding a report

Put the report in the folder for the inventory section it belongs to. Save the report in Secret Server and run it before you open a pull request. Secret Server checks a report's SQL when you save it, and it rejects some things SQL Server accepts:

- CTEs (`WITH ... AS`), `FOR XML PATH`, `SET` statements, and trailing semicolons.
- Comment text that reads like SQL. For example, a trailing `/* */` block containing "each user, or" fails with "The SQL that was entered is not valid for reporting", so leave comments out. The file name should say what the report covers.
