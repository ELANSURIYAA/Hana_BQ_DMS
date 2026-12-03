<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_TLOGF_X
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
            <td style="padding:8px;border:1px solid #ddd;">Base View for Transaction Log Extensions table</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_TLOGF_X is a HANA Calculation View that serves as a base dimension view for the Transaction Log Extensions table (/POSDW/TLOGF_X). It filters and projects retail transaction data, specifically focusing on record qualifier 25 while excluding workstation ID 0000000000 and zero update timestamps, to provide a clean dataset of prescription-related transaction metrics for retail stores.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-node architecture with one Projection node (Projection_1) that reads directly from the source table /POSDW/TLOGF_X in schema SAPABAP1 and applies filter conditions to produce a refined dimensional output. The view is configured as a DIMENSION data category with TREE_BASED calculation scenario type and Projection output view type.

<b>Key Components:</b> The asset contains one Calculation View (CV_BASE_TLOGF_X) with a single Projection node that maps 14 attributes from the source table, including client (MANDT), retail store ID, business day date, record qualifier, workstation ID, archived flag, update timestamp, customer type, and various prescription count fields (new scripts, refills, and Medicare-related counts for 84-day supplies). Three filter conditions are applied at the Projection node level: RECORDQUALIFIER equals 25 (inclusive), WORKSTATIONID not equal to 0000000000 (exclusive), and ZZ_UPD_TIMESTAMP not equal to 0 (exclusive).

<b>Dependencies & Performance:</b> The view depends on the SAPABAP1 schema and the /POSDW/TLOGF_X database table. It is configured with checkAnalyticPrivileges set to false and applyPrivilegeType set to NONE, indicating no analytic privilege enforcement. The view uses TREE_BASED calculation scenario type which leverages the HANA Calculation Engine for optimized processing. The filter conditions applied at the Projection node level enable early data reduction, improving query performance by eliminating unwanted records before further processing.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - Source Table /POSDW/TLOGF_X
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 - Filter and Map Attributes
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Filter: RECORDQUALIFIER = 25
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Filter: WORKSTATIONID ≠ 0000000000
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Filter: ZZ_UPD_TIMESTAMP ≠ 0
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Output Calculation View CV_BASE_TLOGF_X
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail store identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Business day date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDQUALIFIER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with Filter - Only records with value = 25 (inclusive filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with Filter - Excludes records with value = 0000000000 (exclusive filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ARCHIVED</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Archive flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with Filter - Excludes records with value = 0 (exclusive filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Customer type</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Prescription count for new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Prescription count for refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Prescription count for 84-day supply new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Prescription count for 84-day supply refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Medicare prescription count for 84-day supply new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">/POSDW/TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Medicare prescription count for 84-day supply refills</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 source table (/POSDW/TLOGF_X in schema SAPABAP1)</td>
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
<td style="padding:8px;border:1px solid #ddd;">0 aggregation expressions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">3 filter conditions (RECORDQUALIFIER = 25, WORKSTATIONID ≠ 0000000000, ZZ_UPD_TIMESTAMP ≠ 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">3 filter conditions applied at Projection node level</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single-step workflow with 1 Projection node, no nested calculation views</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">TREE_BASED calculation scenario leveraging HANA Calculation Engine; early filter application at Projection node for data reduction; no analytic privilege enforcement (checkAnalyticPrivileges=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in asset metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Direct dependency on SAPABAP1 schema and /POSDW/TLOGF_X table; no external ABAP routines, function modules, or SDA connections</td>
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
<li>The calculation view outputs a filtered dimensional dataset containing 14 attributes related to retail pharmacy transaction logs, including client, retail store ID, business day date, workstation ID, customer type, and various prescription metrics (new scripts, refills, 84-day supply counts for both regular and Medicare prescriptions).</li>
<li>The output supports retail pharmacy business reporting needs by providing clean, pre-filtered transaction data focused on record qualifier 25, excluding invalid workstation IDs and unprocessed records (zero timestamps), enabling accurate prescription volume analysis and Medicare compliance tracking.</li>
<li>The view is configured as an internal visibility DIMENSION type calculation view, designed for consumption by higher-level analytic views, composite providers, or direct SQL queries from SAP Analytics Cloud, BusinessObjects, or other reporting tools that require dimensional data for retail pharmacy operations analysis.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0285 USD
