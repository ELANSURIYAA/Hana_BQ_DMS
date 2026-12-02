<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_TLOGF_COVID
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
            <td style="padding:8px;border:1px solid #ddd;">Base View for Transaction Log Flat table</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_TLOGF_COVID is a HANA Calculation View designed to provide a filtered and aggregated view of retail transaction log data from the /POSDW/TLOGF table. The view applies multiple filter conditions to extract specific transaction records (record qualifiers 5 and 6, excluding certain transaction types, and filtering for a specific item ID A01-433556) and aggregates sales amounts for reporting and analysis purposes.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-node architecture consisting of one Projection node (Projection_1) that reads from the base table /POSDW/TLOGF in the SAPABAP1 schema and applies multiple filter conditions before exposing the output as an Aggregation view type. The view is configured as a CUBE data category with cross-client access and translation relevance enabled.

<b>Key Components:</b> The primary components include a single Data Source (/POSDW/TLOGF base table), one Projection node with embedded filter logic, 11 attribute fields (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY), and 1 base measure (SALESAMOUNT with SUM aggregation). The logical model defines the output structure with attribute hierarchies disabled and reporting enabled visibility.

<b>Dependencies & Performance:</b> The view depends on the SAPABAP1 schema and the /POSDW/TLOGF table, with no external ABAP routines, function modules, or SDA connections. Performance is optimized through early filtering at the Projection node level using IN/NOT IN operators for RECORDQUALIFIER and TRANSTYPECODE, single-value filters for WORKSTATIONID, ARCHIVED, ZZ_UPD_TIMESTAMP, and ITEMID, reducing data volume before aggregation. The view leverages the HANA Calculation Engine for aggregation processing with SQL execution enforcement disabled, allowing the optimizer to choose between Column and Join engines based on query patterns.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - /POSDW/TLOGF Table
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 - Filter RECORDQUALIFIER IN (5,6)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter TRANSTYPECODE NOT IN (1107,1197,1020)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter WORKSTATIONID <> 0000000000
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ARCHIVED = '' (Empty)
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ZZ_UPD_TIMESTAMP <> 0
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ITEMID = A01-433556
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate SALESAMOUNT (SUM)
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Output Aggregation View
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
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - IN list filter including values 5 and 6</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - NOT IN list filter excluding values 1107, 1197, 1020</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter excluding 0000000000</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Base measure with SUM aggregation type</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter including empty string</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter excluding 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">ITEMID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ITEMID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter including A01-433556</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 Projection node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source table (/POSDW/TLOGF from SAPABAP1 schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 joins</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate result sets</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">1 aggregation (SUM on SALESAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">6 filter conditions applied at Projection node level (RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, ZZ_UPD_TIMESTAMP, ITEMID)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 filter conditions (2 list-based IN/NOT IN filters, 4 single-value filters)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single-node linear flow with no nested views or chained dependencies</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Early filtering at Projection node reduces data volume before aggregation; SQL execution enforcement disabled allowing HANA optimizer flexibility; no partitioning or indexing strategy evident in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in view definition; depends on /POSDW/TLOGF table volume and filter selectivity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on SAPABAP1./POSDW/TLOGF table; no external ABAP routines, function modules, BW variables, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">25</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Sensitive Classification</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;" colspan="2">No sensitive data found</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs an aggregated dataset containing 11 attribute fields (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY) and 1 measure (SALESAMOUNT with SUM aggregation).</li>
<li>The output is specifically filtered for item A01-433556 with record qualifiers 5 and 6, excluding transaction types 1107, 1197, and 1020, providing focused retail transaction analysis for COVID-related business reporting needs.</li>
<li>The view is configured with reporting-enabled visibility and can be consumed directly via SQL queries, SAP Analytics Cloud, BusinessObjects, BEx Analyzer, or Analysis for Office for retail sales performance analysis and business intelligence reporting.</li>
<li>The aggregated SALESAMOUNT measure supports key performance indicator tracking and financial reporting for the specific filtered transaction subset.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
