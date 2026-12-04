<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_MD_HRRP_NODE_S4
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
            <td style="padding:8px;border:1px solid #ddd;">Base view for HRRP_NODE - Hierarchy Master Data</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_MD_HRRP_NODE_S4 is a HANA Calculation View designed to provide hierarchy master data from the HRRP_NODE table in the SAP S/4HANA system. This dimension-type calculation view filters client-specific data (MANDT 120 and 200) and projects all hierarchy node attributes including hierarchy ID, version, node class, parent node relationships, validity dates, balance indicators, node types, and node values for downstream reporting and analytical consumption.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> This calculation view follows a simple single-layer architecture consisting of one Projection node that reads directly from the source table HRRP_NODE in the SAP_S4 schema and applies a client filter before exposing all attributes to the output layer. The view is configured as a TREE_BASED calculation scenario with DIMENSION data category and Projection output type, designed for cross-client access with translation relevance enabled.

<b>Key Components:</b> The primary components include the source DATA_BASE_TABLE HRRP_NODE from schema SAP_S4, a single Projection_1 calculation view node that performs attribute mapping and filtering, and a logical model layer that defines 11 dimension attributes (MANDT, HRYID, HRYVER, NODECLS, HRYNODE, PARNODE, HRYVALTO, HRYVALFROM, BALIND, NODETYPE, NODEVALUE) with no measures or calculated attributes.

<b>Dependencies & Performance:</b> The view depends on the HRRP_NODE base table in the SAP_S4 schema and applies a list value filter on the MANDT field to restrict data to clients 120 and 200, which optimizes query performance by reducing the dataset at the earliest stage. The view is marked as internal visibility, utilizes the HANA Column Engine for projection operations, and has SQL execution enforcement disabled with analytic privileges checking turned off for simplified access control.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: HRRP_NODE Table (SAP_S4 Schema)
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1: Filter MANDT IN (120, 200)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1: Map All Attributes (11 Fields)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Logical Model: Define Dimension Attributes
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Output Projection View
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with Filter: IN (120, 200)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">HRYID</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRYID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVER</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">NODECLS</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">NODECLS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">HRYNODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRYNODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVALTO</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVALTO</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVALFROM</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">HRYVALFROM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">BALIND</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">BALIND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">NODETYPE</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">NODETYPE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">HRRP_NODE</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 (Projection_1 node)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 (HRRP_NODE table from SAP_S4 schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No joins present)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No intermediate result sets or temp tables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No aggregation nodes or functions)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 (Client filter on MANDT field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">1 (List value filter condition: MANDT IN (120, 200))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 (Single-layer projection workflow)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Client filter applied at projection level for early data reduction; HANA Column Engine utilized for projection operations; no partitioning or indexing specified in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 external dependency (SAP_S4.HRRP_NODE base table); no ABAP routines, function modules, or SDA connections</td>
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
<li>The calculation view outputs 11 dimension attributes representing hierarchy master data including client (MANDT), hierarchy ID (HRYID), hierarchy version (HRYVER), node class (NODECLS), hierarchy node (HRYNODE), parent node (PARNODE), validity dates (HRYVALTO, HRYVALFROM), balance indicator (BALIND), node type (NODETYPE), and node value (NODEVALUE).</li>
<li>The output supports organizational hierarchy reporting and analysis requirements by providing a filtered, client-specific view of hierarchy structures for clients 120 and 200, enabling downstream applications to build parent-child relationships and time-dependent hierarchy navigation.</li>
<li>The view is designed for consumption by other HANA Calculation Views, SAP Analytics Cloud, BEx queries, or direct SQL access from reporting tools that require hierarchy master data for organizational structure analysis and financial consolidation scenarios.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
