<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_COMP_MD_COMPFL_STATIC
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
            <td style="padding:8px;border:1px solid #ddd;">Wrapper View on Snapshot Table for Store Profile - Comp Flag</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_MD_COMPFL_STATIC is a HANA Calculation View that serves as a wrapper on the snapshot table TBL_WSS_SRP_COMPFLAG to provide store profile competition flag data. The view exposes dimensional data related to retail store competition flags across different time periods (weekly, monthly, preliminary) for both Front Store (FS) and Pharmacy (RX) business segments.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-layer architecture with one Projection node (Projection_1) that directly reads from the CDS artifact TBL_WSS_SRP_COMPFLAG and exposes all attributes to the output without transformation. The view is configured as a DIMENSION data category with TREE_BASED calculation scenario type and cross-client access enabled.

<b>Key Components:</b> The asset consists of a single Calculation View (CV_COMP_MD_COMPFL_STATIC) containing one Projection node that performs a direct pass-through of 13 attributes from the source table TBL_WSS_SRP_COMPFLAG, including client, profit center, store number, competition version, temporal dimensions (week, month, year), and six competition flag indicators for preliminary, monthly, and weekly periods across FS and RX segments.

<b>Dependencies & Performance:</b> The view has a direct dependency on the CDS artifact CVS_FRIP.Table::TBL_WSS_SRP_COMPFLAG as its sole data source. The view is configured with checkAnalyticPrivileges set to false and enforceSqlExecution set to false, indicating it relies on the HANA Calculation Engine for execution. No explicit partitioning, indexing, or performance optimization techniques are defined within the view itself.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: TBL_WSS_SRP_COMPFLAG (CDS Artifact)
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1: Direct Attribute Pass-Through
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: CV_COMP_MD_COMPFL_STATIC Output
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
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center (Retail Store)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp flag version</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZMONTH</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZMONTH</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Month</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Comp Flag Prelim</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Comp Flag Prelim</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Comp Flag Final Monthly</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Comp Flag Final Monthly</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Comp Flag Final Weekly</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Comp Flag Final Weekly</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 (TBL_WSS_SRP_COMPFLAG CDS artifact)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No join operations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No intermediate result sets)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No aggregation logic)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No transformations, filters, or calculated attributes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No conditional expressions or filters)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 (Single-layer projection view with direct pass-through)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">HANA Calculation Engine execution, cross-client access enabled, no explicit partitioning or indexing defined at view level</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the asset</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on CDS artifact TBL_WSS_SRP_COMPFLAG, no external routines or variables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">15</td>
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
<li>The calculation view outputs 13 dimensional attributes representing store competition flag data, including client (MANDT), profit center (PRCTR), store number (STRNUM), competition version (COMP_VER), temporal dimensions (ZWEEK, ZMONTH, ZYEAR), and six competition flag indicators for preliminary, monthly, and weekly periods across Front Store and Pharmacy segments.</li>
<li>The output supports retail store profiling and competitive analysis by providing versioned competition flags that enable business users to track store competitiveness across different time granularities and business segments.</li>
<li>The view is configured with internal visibility and can be consumed by downstream HANA Calculation Views, Analytic Views, or reporting tools such as SAP Analytics Cloud, BusinessObjects, or Analysis for Office for store performance and competitive positioning analysis.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
