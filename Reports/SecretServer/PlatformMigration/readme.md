# Platform Migration Reports

SQL reports for migrating Secret Server into the Delinea Platform. Add each one as a custom report in Secret Server (**Reports** > **New Report**) and paste in the SQL.

Start with the inventory report. It summarizes the instance and counts the items that need attention. The other reports list the individual rows behind those counts.

## Inventory reports

| Report | Use it for |
|---|---|
| [Platform_Migration_Inventory.sql](Platform_Migration_Inventory.sql) | The main pre-migration inventory, including the Cleanup Items section. |
| [LEGACY-Platform_Migration_Inventory.sql](LEGACY-Platform_Migration_Inventory.sql) | The same inventory for Secret Server 11.0 or later on SQL Server 2016 or later. It has no `UsePlatformSettings` row and no `STRING_AGG`. |
| [Platform_Merge_Inventory.sql](Platform_Merge_Inventory.sql) | Inventory for platform merge projects. |

## Cleanup items

Each row in the inventory's **Cleanup Items** section has a detail report. Fix what these reports return before you migrate.

| Inventory row | Detail report |
|---|---|
| Users missing email address | [Users_missing_Email_Address.sql](Users_missing_Email_Address.sql) |
| Duplicate Secret Count | [Secrets_with_Duplicate_Names.sql](Secrets_with_Duplicate_Names.sql), or [Secrets_with_Duplicate_Names - Detailed.sql](Secrets_with_Duplicate_Names%20-%20Detailed.sql) to include each secret's owners |
| Secrets Without Folders | [Secrets_Without_Folders.sql](Secrets_Without_Folders.sql), or [Secrets_Without_Folders - Detailed.sql](Secrets_Without_Folders%20-%20Detailed.sql) to include each secret's owners |
| Secrets Without Owners | [Secrets_without_Group_or_User_Owners.sql](Secrets_without_Group_or_User_Owners.sql) |
| Secrets With Leading or Trailing Spaces | [Secrets_with_leading_trailing_spaces.sql](Secrets_with_leading_trailing_spaces.sql) |
| Shared Secrets in Personal Folders | [Personal_Folders_Shared_Secrets.sql](Personal_Folders_Shared_Secrets.sql) (one row per user with access, so expect more rows than the inventory count) |
| Secrets Using Inactive Templates | [Secrets_Using_Inactive_Template.sql](Secrets_Using_Inactive_Template.sql) |
| Templates with Duplicate Fields | [Templates with Duplicate Field Names.sql](Templates%20with%20Duplicate%20Field%20Names.sql) |
| Secrets in Inactive Personal Folders | [Secrets_in_Personal_Folder_Inactive_User.sql](Secrets_in_Personal_Folder_Inactive_User.sql) |
| Folders With Leading or Trailing Spaces | [Folders_with_leading_trailing_spaces.sql](Folders_with_leading_trailing_spaces.sql) |
| Folders Without Owners | [Folders_without_Owners.sql](Folders_without_Owners.sql) |
| Incorrect folderpaths | [Folders_with_Incorrect_Folder_Paths.sql](Folders_with_Incorrect_Folder_Paths.sql) |

## Other inventory rows with a detail report

| Inventory row | Detail report |
|---|---|
| Total Number of Users, Domain Users, Local Users, Application Accounts | [All-Active-Users by Type.sql](All-Active-Users%20by%20Type.sql) |
| Users with custom ownership | [Users_With_Custom_Onwership.sql](Users_With_Custom_Onwership.sql) |
| Groups with custom ownership | [Groups_with_Custom_Onwership.sql](Groups_with_Custom_Onwership.sql) |
| Modified Templates | [Templates_with_Modifications.sql](Templates_with_Modifications.sql) |
| Custom Templates | [New_Templates.sql](New_Templates.sql) |
| Custom Scripts | [New_Scripts.sql](New_Scripts.sql) |
| Custom Launchers | [New_Launchers.sql](New_Launchers.sql) |
| Custom Password Changers | [New_Password_Changers.sql](New_Password_Changers.sql) |
| Custom Password Requirements | [New_Password_Requirements.sql](New_Password_Requirements.sql) |
| Custom Character Sets | [New_Character_Sets.sql](New_Character_Sets.sql) |
| Direct Secret Policy Assignments | [Secrets_with_Direct_Policy_Assignment.sql](Secrets_with_Direct_Policy_Assignment.sql) |
| Direct and Folder Policy Assignments | [Policy Assignments.sql](Policy%20Assignments.sql) |
| Number of Secrets | [Secrets_Full_List.sql](Secrets_Full_List.sql) |
| Secrets in Personal Subfolders | [Secrets_in_Personal_Subfolder.sql](Secrets_in_Personal_Subfolder.sql) |
| Secrets With Files | [Secrets_With_Files.sql](Secrets_With_Files.sql) |
| Checkout Enabled, Comment Required, Requiring Approval | [Checkout, Req Comment, Req Approval Enabled.sql](Checkout,%20Req%20Comment,%20Req%20Approval%20Enabled.sql) |
| Secrets Requiring Approval (with approvers) | [Secrets_with_Approvers_Mapped.sql](Secrets_with_Approvers_Mapped.sql) |
| Dependencies (script dependencies only) | [Secrets_with_Script_Dependencies.sql](Secrets_with_Script_Dependencies.sql) |
| Categorized Lists | [Categorized_Lists_with_Options_Mapped.sql](Categorized_Lists_with_Options_Mapped.sql) |
| SQL Report Schedules | [SQL_Scheduled_Reports.sql](SQL_Scheduled_Reports.sql) |
| SQL Reports or Categories with Custom Permissions | [Reports_with_Custom_Permissions.sql](Reports_with_Custom_Permissions.sql), [Report_Categories_with_Custom_Permissions.sql](Report_Categories_with_Custom_Permissions.sql) |

## Other reports

These have no inventory row. Most are for checking the target after migration.

| Report | Lists |
|---|---|
| [Folders_with_Secret_Count.sql](Folders_with_Secret_Count.sql) | Every folder and how many secrets it holds. |
| [Folders_without_Secrets.sql](Folders_without_Secrets.sql) | Empty folders. Parent folders that only hold subfolders show up here too. |
| [Personal_Folders_With_Subfolders.sql](Personal_Folders_With_Subfolders.sql) | Subfolders under personal folders. These aren't created automatically on the target. |
| [Secret Count Per Personal Folder.sql](Secret%20Count%20Per%20Personal%20Folder.sql) | Each personal folder, its user, whether the user is enabled, and its active secret count. |
| [Secrets_or_Folders_with_MetaData.sql](Secrets_or_Folders_with_MetaData.sql) | Secrets and folders with metadata. |
| [Secrets_with_AutoChange_and_HB_Enabled.sql](Secrets_with_AutoChange_and_HB_Enabled.sql) | Secrets with auto-change or heartbeat enabled. |
| [Secrets_with_Categorized_Lists_Mapped.sql](Secrets_with_Categorized_Lists_Mapped.sql) | Secrets that use categorized lists. |
| [Secrets_with_Categorized_Lists_and_Options_Mapped.sql](Secrets_with_Categorized_Lists_and_Options_Mapped.sql) | Secrets that use categorized lists, with each list's options. |
| [Secrets_with_Privileged_and_Associated_Accounts.sql](Secrets_with_Privileged_and_Associated_Accounts.sql) | Secrets with privileged accounts assigned. |
| [Templates_with_Launchers_Mapped.sql](Templates_with_Launchers_Mapped.sql) | Templates and their launchers. |
| [Templates_with_Lists.sql](Templates_with_Lists.sql) | Active templates with list fields, which have to be remapped by hand. |
| [Templates_with_PW_Changers_Mapped.sql](Templates_with_PW_Changers_Mapped.sql) | Active templates and their password changers. |
| [Templates_with_Special_Characters_in_Field_Slug_Name.sql](Templates_with_Special_Characters_in_Field_Slug_Name.sql) | Templates with a field slug containing a special character other than a dash. |
| [Users_and_Groups_with_IP_Restrictions_Mapped.sql](Users_and_Groups_with_IP_Restrictions_Mapped.sql) | Users and groups with IP restrictions. |
| [statistics/Secret and Folder activity counts for the past 30 days.sql](statistics/Secret%20and%20Folder%20activity%20counts%20for%20the%20past%2030%20days.sql) | How many secrets and folders had activity each day for the last 30 days. Views, password displays and exports don't count. |

## Adding a report

Save the report in Secret Server and run it before you open a pull request. Secret Server checks a report's SQL when you save it, and it rejects some things SQL Server accepts:

- CTEs (`WITH ... AS`), `FOR XML PATH`, `SET` statements, and trailing semicolons.
- Comment text that reads like SQL. For example, a trailing `/* */` block containing "each user, or" fails with "The SQL that was entered is not valid for reporting", so leave comments out. The file name should say what the report covers.
