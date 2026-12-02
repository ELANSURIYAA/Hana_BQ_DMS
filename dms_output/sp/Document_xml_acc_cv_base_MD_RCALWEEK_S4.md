<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_MD_RCALWEEK_S4
    </div>
    <table style="border-collapse:collapse;width:100%;">
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;width:150px;"><b>Author</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Ascendion AAVA</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Created On</b></td>
            <td style="padding:8px;border:1px solid #ddd;">2026-12-02</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Base View for ZTFIGL_RCALWEEK - Retail Calendar Week Master Data</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_MD_RCALWEEK_S4 is a HANA Calculation View of type DIMENSION that provides retail calendar week master data from the ZTFIGL_RCALWEEK table. The view filters data for clients 120 and 200, exposing retail calendar attributes including week numbers, retail year, retail period, retail quarter, and week start/end dates to support retail-specific time-based reporting and analysis.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view is a simple tree-based structure consisting of a single Projection node that reads directly from the source table ZTFIGL_RCALWEEK in the SAP_S4 schema and applies a client filter before exposing the output attributes. The view is configured as a dimension view with projection output type, designed for master data consumption.

<b>Key Components:</b> The asset contains one Projection node (Projection_1) that sources data from the ZTFIGL_RCALWEEK database table. The view defines nine output attributes representing retail calendar dimensions: RCLNT (Client), ZZWEEK (Week Number), ZCALYRP (Calendar Year Period), ZRYEAR (Retail Year), ZRPERIOD (Retail Period), ZRYRP (Retail Period/Year), ZRYRQTR (Retail Year Quarter), ZRWSTRTDATE (Retail Week Start Date), and ZRWENDDATE (Retail Week End Date). A list value filter is applied to the RCLNT attribute to restrict data to clients 120 and 200.

<b>Dependencies & Performance:</b> The view depends on the ZTFIGL_RCALWEEK table in the SAP_S4 schema and uses a client filter for data isolation. The calculation view is configured with checkAnalyticPrivileges set to false and applyPrivilegeType set to NONE, indicating no analytic privilege enforcement. The view uses the HANA Calculation Engine for execution and is marked as internal visibility, suggesting it serves as a base layer for other calculation views or composite providers.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - ZTFIGL_RCALWEEK Table
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 - Read Source Table
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Client Filter (120, 200)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Map Attributes to Output
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Dimension View Output
</div>
</div>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">4. Data Mapping</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Target Object/Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Target Column Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Source Object/Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Source Column Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Remarks</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RCLNT</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">RCLNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with List Value Filter (IN 120, 200)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZCALYRP</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZCALYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calendar Year Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Period/Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRQTR</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRQTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Year Quarter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Week Start Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">ZTFIGL_RCALWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Week End Date</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">5. Complexity Analysis</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Category</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Measurement</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Number of Objects/Nodes</td>
<td style="padding:8px;border:1px solid #ddd;">1 Projection Node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 (ZTFIGL_RCALWEEK table in SAP_S4 schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 Filter condition (Client filter on RCLNT for values 120 and 200)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">1 List Value Filter condition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple single-node projection workflow</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">HANA Calculation Engine execution; client filter applied at projection level for early data reduction; dimension view optimized for master data access</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in asset metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on ZTFIGL_RCALWEEK table in SAP_S4 schema; no external routines or function modules</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">15</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs nine dimension attributes representing retail calendar week master data, including client identifier, week number, calendar year period, retail year, retail period, retail period/year combination, retail year quarter, and retail week start and end dates.</li>
<li>The view serves as a base dimension layer for retail calendar-based reporting and analytics, enabling consistent time-based analysis aligned with retail business cycles rather than standard calendar periods.</li>
<li>The output is consumable by other HANA calculation views, composite providers, BEx queries, SAP Analytics Cloud, or direct SQL queries for integration into retail financial and operational reporting solutions.</li>
<li>The client filter ensures data isolation for clients 120 and 200, supporting multi-client reporting scenarios while maintaining data security and segregation.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0324 USD
