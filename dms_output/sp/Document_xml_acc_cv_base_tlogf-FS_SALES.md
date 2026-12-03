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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-03</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Base View for Transaction Log Flat table</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_TLOGF is a HANA Calculation View that serves as a base reporting view for transaction log data from the /POSDW/TLOGF flat table. The view filters and aggregates retail transaction data based on specific record qualifiers, transaction types, and workstation criteria to support retail sales and discount analysis reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view implements a single-layer projection node that reads from the /POSDW/TLOGF database table in the SAPABAP1 schema, applies multiple filter conditions, and exposes filtered attributes and aggregated measures for downstream consumption. The view is configured as a CUBE data category with aggregation output type, enabling analytical queries with sum aggregation on sales and reduction amounts.

<b>Key Components:</b> The asset contains one Projection node (Projection_1) that maps 13 attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY) and 2 base measures (SALESAMOUNT, REDUCTIONAMOUNT) from the source table. Filter conditions are applied on RECORDQUALIFIER (IN 5,6), TRANSTYPECODE (NOT IN 1107,1197,1020), WORKSTATIONID (NOT EQUAL 0000000000), ARCHIVED (EQUAL empty string), and ZZ_UPD_TIMESTAMP (NOT EQUAL 0).

<b>Dependencies & Performance:</b> The view depends on the SAPABAP1 schema and the /POSDW/TLOGF database table. Performance is optimized through early filter pushdown at the Projection node level, reducing data volume before aggregation. The view uses the HANA Calculation Engine for aggregation processing with SUM operations on measure fields, and is configured for cross-client access with translationRelevant flag enabled for multi-language support.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - /POSDW/TLOGF Table
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 Node
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter RECORDQUALIFIER IN (5,6)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter TRANSTYPECODE NOT IN (1107,1197,1020)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter WORKSTATIONID NOT EQUAL 0000000000
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ARCHIVED EQUAL Empty String
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter ZZ_UPD_TIMESTAMP NOT EQUAL 0
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate SALESAMOUNT (SUM)
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate REDUCTIONAMOUNT (SUM)
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - CV_BASE_TLOGF Output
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - IN (5, 6)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - NOT IN (1107, 1197, 1020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - NOT EQUAL 0000000000</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - EQUAL empty string</td>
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - NOT EQUAL 0</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 (Projection_1)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 (/POSDW/TLOGF table in SAPABAP1 schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No joins present)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No intermediate result sets)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">2 (SUM on SALESAMOUNT, SUM on REDUCTIONAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">5 filter conditions (RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, ZZ_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">5 filter conditions with IN, NOT IN, EQUAL, and NOT EQUAL operators</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Low - Single projection node with direct mapping and filtering</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Early filter pushdown at Projection node, HANA Calculation Engine for aggregation, cross-client access enabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the asset</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Depends on SAPABAP1 schema and /POSDW/TLOGF table; no external ABAP routines, function modules, or SDA connections</td>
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
<li>The calculation view outputs 11 dimensional attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY) and 2 aggregated measures (SALESAMOUNT, REDUCTIONAMOUNT) for retail transaction analysis.</li>
<li>The output supports business reporting on retail store sales performance, discount analysis, and transaction type categorization by filtering out specific transaction types and invalid workstation records.</li>
<li>The view is configured with reportingEnabled visibility, making it consumable by SAP BusinessObjects, SAP Analytics Cloud, BEx Analyzer, Analysis for Office, or direct SQL queries from HANA Studio.</li>
<li>The aggregated measures enable business users to analyze total sales amounts and reduction amounts across retail stores, business days, and transaction types for operational and financial reporting.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0324 USD
