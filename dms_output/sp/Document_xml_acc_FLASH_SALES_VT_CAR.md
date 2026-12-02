<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - CV_BASE_FIN_FLASH_SALES_CAR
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
            <td style="padding:8px;border:1px solid #ddd;">Base View for Flash Sales from CAR</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_FIN_FLASH_SALES_CAR is a HANA Calculation View designed to provide aggregated flash sales data from the CAR system for financial reporting purposes. The view consolidates retail store sales metrics including front store sales amounts, prescription sales, discount amounts, and various prescription counts, filtered by configurable update timestamp parameters to support incremental data extraction and reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-layer architecture with one Projection node that reads directly from the base table FLASH_SALES_VT_CAR in the CVS_FRIP schema, applies timestamp-based filtering using input parameters, and exposes the aggregated result set through the logical model output layer.

<b>Key Components:</b> The view contains one Projection calculation view node (Projection_1) sourcing from database table FLASH_SALES_VT_CAR, two input parameters (IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO) for delta filtering, two calculated attributes (CAL_UPD_TIMESTAMP_FROM and CAL_UPD_TIMESTAMP_TO) to convert parameters for filter expressions, 5 dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, ZZ_UPD_TIMESTAMP, TRANSCURRENCY), and 14 base measures covering sales amounts, discount amounts, unit counts, and prescription counts with aggregation types SUM and MAX.

<b>Dependencies & Performance:</b> The view depends on the CVS_FRIP schema and FLASH_SALES_VT_CAR table, uses COLUMN_ENGINE for filter expression evaluation to leverage HANA's columnar storage optimization, implements timestamp-based delta filtering to minimize data volume processed during incremental loads, and is configured as a CUBE data category with aggregation output type to enable efficient analytical query processing through HANA's Calculation Engine.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - FLASH_SALES_VT_CAR Table
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 Node
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate CAL_UPD_TIMESTAMP_FROM
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate CAL_UPD_TIMESTAMP_TO
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Filter ZZ_UPD_TIMESTAMP
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Map Source to Target Attributes
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate Measures
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Aggregation Output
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
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, used in filter condition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping, SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_UPD_TIMESTAMP_FROM</td>
<td style="padding:8px;border:1px solid #ddd;">IP_UPD_TIMESTAMP_FROM</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: '$$IP_UPD_TIMESTAMP_FROM$$', converts input parameter to DECIMAL(15,0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Projection_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_UPD_TIMESTAMP_TO</td>
<td style="padding:8px;border:1px solid #ddd;">IP_UPD_TIMESTAMP_TO</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: '$$IP_UPD_TIMESTAMP_TO$$', converts input parameter to DECIMAL(15,0)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 source table (FLASH_SALES_VT_CAR in CVS_FRIP schema)</td>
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
<td style="padding:8px;border:1px solid #ddd;">14 measures - 11 SUM aggregations (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, EMP_REDUCTIONAMOUNT, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS) and 3 MAX aggregations (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 Projection node with 19 field mappings, 2 calculated attributes (CAL_UPD_TIMESTAMP_FROM, CAL_UPD_TIMESTAMP_TO), 1 filter condition on ZZ_UPD_TIMESTAMP</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">1 filter expression using COLUMN_ENGINE: ZZ_UPD_TIMESTAMP >= CAL_UPD_TIMESTAMP_FROM AND ZZ_UPD_TIMESTAMP <= CAL_UPD_TIMESTAMP_TO</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single-layer calculation view with 1 node, 2 input parameters (IP_UPD_TIMESTAMP_FROM with default '19000101000000', IP_UPD_TIMESTAMP_TO with default '99991231125959')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE filter for timestamp-based delta extraction, CUBE data category with Aggregation output type for optimized analytical processing, checkAnalyticPrivileges disabled, executionSemantic set to UNDEFINED, enforceSqlExecution disabled to leverage HANA Calculation Engine</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Configurable delta load via timestamp parameters to control data volume, no explicit record count specified in metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Direct dependency on CVS_FRIP.FLASH_SALES_VT_CAR table, no external ABAP routines, function modules, BW variables, or SDA connections</td>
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
<li>The calculation view outputs an aggregated data set containing 5 dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, ZZ_UPD_TIMESTAMP, TRANSCURRENCY) and 14 measures covering flash sales amounts, prescription sales amounts, discount amounts, unit counts, and prescription counts by retail store and business day.</li>
<li>The output supports financial reporting and analysis of retail store performance, enabling business users to track front store sales, prescription sales, discount trends, and employee discount impacts across the retail network.</li>
<li>The view is configured with reportingEnabled visibility and CUBE data category, making it consumable by SAP BusinessObjects, SAP Analytics Cloud, BEx Analyzer, Analysis for Office, and direct SQL/MDX queries from external BI tools.</li>
<li>The timestamp-based filtering mechanism via input parameters enables incremental data extraction for ETL processes and delta reporting scenarios, reducing query execution time and system load.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
