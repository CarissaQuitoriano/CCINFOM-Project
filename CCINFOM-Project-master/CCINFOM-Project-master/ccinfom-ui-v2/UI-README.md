# Bootstrap UI for CCINFOM-Project

## Install
Back up or commit first. Copy this zip's `src` folder into the project and replace files.
No Java or SQL file is changed. Requires Tomcat 10.1+.

## Status
- Schools, Devices: connected to the existing servlets.
- Assessments, Maintenance, Reports: design only until the servlets below exist.

## For the backend: what the new pages expect
Form field names and record keys match the column names in laptops_db.sql.

| Module | Servlets | View servlet forwards to | Edit (GET) forwards to |
|---|---|---|---|
| Assessments | /ViewAssessment, /AddAssessment, /EditAssessment, /DeleteAssessment | assessments.jsp with `records` | editAssessmentRecord.jsp |
| Maintenance | /ViewMaintenance, /AddMaintenance, /EditMaintenance, /DeleteMaintenance | maintenance.jsp with `records` | editMaintenanceRecord.jsp |

- `records` is a List<Map<String, Object>> (like ViewSchoolsServlet).
- Create all four servlets of a module together: Edit, Delete and Cancel link to them.
- Edit (GET) sets one request attribute per column, including the ID.
- Add should reply with a 2xx status on success, or an error status with plain text.
- The backend must set assessment_result and prevAssess_date; the form does not send them.
- date_resolved arrives as an empty string when blank. Store NULL.

Reports (all GET, parameters `month`, `year`; forward to reports.jsp):

| Servlet | Set attribute `tab` | Row lists and keys |
|---|---|---|
| /BranchReport | branch | branchRows: region, schools_received, maintenance_records |
| /DeviceReport | devices | schoolRows: school_name, devices_received; dailyRows: date_received, device_id, serial_number, brand, school_name |
| /ComplianceReport | compliance | complianceRows: group_name, pass_count, fail_count |

ComplianceReport also receives group_by, school_id, region, assessment_result, prevAssess_date, newAssess_date
(blank means no filter). Its extra filters are not refilled after generating.
