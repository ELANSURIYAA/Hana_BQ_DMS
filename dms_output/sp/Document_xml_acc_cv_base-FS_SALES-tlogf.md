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

CV_BASE_TLOGF is a HANA Calculation View that serves as a base aggregation view for the Transaction Log Flat table (/POSDW/TLOGF). The view filters and aggregates retail transaction data by applying multiple filter conditions on record qualifiers, transaction types, workstation IDs, archived status, and update timestamps to provide cleaned transaction metrics for downstream reporting and analytics.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-node architecture consisting of one Projection node that reads from the source table /POSDW/TLOGF in the SAPABAP1 schema and applies multiple filter conditions before exposing the filtered dataset as an aggregation-enabled output. The view is configured as a CUBE data category with aggregation output type, enabling sum aggregations on measures.

<b>Key Components:</b> The primary components include a Projection node (Projection_1) that performs filtering operations, a source data table (/POSDW/TLOGF) containing retail transaction log data, 11 attribute fields (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY), and 2 base measures (SALESAMOUNT, REDUCTIONAMOUNT) with sum aggregation type. The view applies six distinct filter conditions within the Projection node to restrict data based on business logic requirements.

<b>Dependencies & Performance:</b> The view depends on the SAPABAP1 schema and the /POSDW/TLOGF base table. Performance is optimized through early filtering at the Projection node level, reducing the dataset before aggregation. The view is configured with checkAnalyticPrivileges set to false and enforceSqlExecution set to false, allowing the HANA Calculation Engine to optimize execution. The CUBE data category enables efficient aggregation processing using HANA's column store engine capabilities.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: Source Table /POSDW/TLOGF (SAPABAP1 Schema)
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1: Select 13 Fields from Source Table
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: RECORDQUALIFIER IN (5, 6)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: TRANSTYPECODE NOT IN (1107, 1197, 1020)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: WORKSTATIONID NOT EQUAL '0000000000'
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: ARCHIVED = '' (Empty/Blank)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: ZZ_UPD_TIMESTAMP NOT EQUAL 0
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation: SUM(SALESAMOUNT), SUM(REDUCTIONAMOUNT)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Output Aggregation View with 11 Attributes and 2 Measures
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter: IN (5, 6) - includes only record qualifiers 5 and 6</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter: NOT IN (1107, 1197, 1020) - excludes these transaction type codes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter: NOT EQUAL '0000000000' - excludes default/null workstation ID</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping) - Measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping) - Measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter: EQUAL '' (empty/blank) - includes only non-archived records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter: NOT EQUAL 0 - excludes records with zero/initial timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">DISCTYPECODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment (1:1 mapping)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 (Single Projection node)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 (Source table: /POSDW/TLOGF in SAPABAP1 schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No join operations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No intermediate result sets or temp tables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">2 (SUM aggregation on SALESAMOUNT and REDUCTIONAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">6 (Six filter conditions applied: RECORDQUALIFIER IN filter, TRANSTYPECODE NOT IN filter, WORKSTATIONID exclusion, ARCHIVED empty filter, ZZ_UPD_TIMESTAMP non-zero filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 (Six filter conditions with inclusion/exclusion logic)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 (Single-step workflow: source to projection to output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Early filtering at Projection node reduces dataset size before aggregation; HANA Calculation Engine optimization enabled; Column store engine utilized for CUBE data category; No explicit partitioning or indexing defined in view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Low - Single dependency on SAPABAP1 schema table /POSDW/TLOGF; No external ABAP routines, function modules, BW variables, or SDA connections</td>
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
<li>The calculation view outputs an aggregated dataset containing 11 attribute dimensions (MANDT, RETAILSTOREID, BUSINESSDAYDATE, RECORDQUALIFIER, TRANSTYPECODE, WORKSTATIONID, ARCHIVED, RETAILTYPECODE, ZZ_UPD_TIMESTAMP, DISCTYPECODE, TRANSCURRENCY) and 2 aggregated measures (SALESAMOUNT and REDUCTIONAMOUNT with SUM aggregation).</li>
<li>The output provides filtered retail transaction data that excludes archived records, specific transaction types (1107, 1197, 1020), default workstation IDs, and zero update timestamps, enabling accurate sales and discount analysis for active retail operations.</li>
<li>The view is configured with reportingEnabled visibility and CUBE data category, making it consumable by SAP Analytics Cloud, BEx Analyzer, Analysis for Office, BusinessObjects, or direct SQL queries for retail sales reporting and analytics dashboards.</li>
<li>The aggregated output supports business reporting needs for retail store performance analysis, daily sales tracking, and discount/reduction analysis across different retail store locations and transaction types.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0324 USD
