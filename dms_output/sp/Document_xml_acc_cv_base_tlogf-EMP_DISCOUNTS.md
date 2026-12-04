<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_TLOGF
    </div>
    <table style="border-collapse:collapse;width:100%;">
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;width:150px;"><b>Author</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Ascendion AAVA</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Created On</b></td>
            <td style="padding:8px;border:1px solid #ddd;">2026-12-04</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Base View for Transaction Log Flat table</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_TLOGF is a HANA Calculation View designed to provide a filtered and aggregated view of retail transaction log data from the /POSDW/TLOGF table. The view applies multiple filter conditions to extract relevant transaction records based on record qualifiers, transaction types, workstation IDs, archive status, and update timestamps, while aggregating sales and reduction amounts for reporting and analytical purposes.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-layer architecture with one Projection node that reads directly from the source table /POSDW/TLOGF in the SAPABAP1 schema, applies multiple filter conditions on key fields, and outputs a refined dataset for aggregation. The view is configured as a CUBE data category with aggregation output type, enabling direct consumption by reporting tools.

<b>Key Components:</b> The asset consists of a single Calculation View (CV_BASE_TLOGF) containing one Projection node (Projection_1) that sources data from the database table /POSDW/TLOGF. The view defines 11 attributes (dimensions) including MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, and TRANSCURRENCY, along with 2 base measures (SALESAMOUNT and REDUCTIONAMOUNT) aggregated using SUM function.

<b>Dependencies & Performance:</b> The view depends on the SAPABAP1 schema and the /POSDW/TLOGF table as its sole data source, with no external function modules, ABAP routines, or SDA connections. Performance optimization is achieved through early filtering in the Projection node using IN and NOT IN list filters on RECORDQUALIFIER and TRANSTYPECODE, single-value filters on WORKSTATIONID, ARCHIVED, and ZZ_UPD_TIMESTAMP, ensuring reduced data volume before aggregation. The view is configured with checkAnalyticPrivileges set to false and executionSemantic set to UNDEFINED, leveraging HANA's Calculation Engine for optimized query execution.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - Source Table /POSDW/TLOGF
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection Node - Filter RECORDQUALIFIER IN (5,6)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter TRANSTYPECODE NOT IN (1107,1197,1020)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter WORKSTATIONID NOT EQUAL 0000000000
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ARCHIVED EQUAL Empty String
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ZZ_UPD_TIMESTAMP NOT EQUAL 0
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Select Attributes and Measures
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate SALESAMOUNT and REDUCTIONAMOUNT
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - IN list filter including values 5 and 6</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - NOT IN list filter excluding values 1107, 1197, and 1020</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter excluding 0000000000</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM function applied</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM function applied</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter including empty string</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Single value filter excluding 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 source table (/POSDW/TLOGF)</td>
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
<td style="padding:8px;border:1px solid #ddd;">2 aggregations (SUM on SALESAMOUNT and REDUCTIONAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">5 filter conditions applied in Projection node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">5 filter conditions (IN, NOT IN, single value filters on RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, ZZ_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple single-layer architecture with 1 Projection node feeding directly to aggregation output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Early filtering in Projection node reduces data volume before aggregation; HANA Calculation Engine optimized execution; no partitioning or indexing specified in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on SAPABAP1 schema and /POSDW/TLOGF table; no external ABAP routines, function modules, BW variables, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">25</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs an aggregated dataset containing 11 dimensional attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY) and 2 aggregated measures (SALESAMOUNT and REDUCTIONAMOUNT).</li>
<li>The output supports retail transaction analysis by providing filtered and aggregated sales and reduction amounts by store, business day, transaction type, and other retail dimensions, enabling business teams to analyze transaction patterns and financial performance.</li>
<li>The view is configured with visibility set to reportingEnabled, making it consumable by SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or direct SQL queries from HANA-based applications.</li>
<li>The aggregation output type enables efficient reporting queries with automatic grouping by the dimensional attributes and pre-calculated SUM aggregations on the measure fields.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0324 USD
