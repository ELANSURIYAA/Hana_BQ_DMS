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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-03</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Base View for Flash Sales from CAR</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_FIN_FLASH_SALES_CAR is a HANA Calculation View designed to provide aggregated flash sales data from the CAR system for financial reporting purposes. The view filters data based on update timestamp parameters and exposes key sales metrics including front-store sales amounts, prescription sales amounts, discount amounts, unit counts, and prescription counts across retail stores and business days.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple tree-based structure with a single Projection node that reads from the base table FLASH_SALES_VT_CAR in the CVS_FRIP schema, applies timestamp-based filtering using input parameters, and outputs aggregated measures to the logical model. The view is configured as a CUBE data category with aggregation output type, enabling analytical consumption.

<b>Key Components:</b> The asset consists of one Data Source (FLASH_SALES_VT_CAR table), one Projection View node (Projection_1) with filter logic, two input parameters (IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO), two calculated attributes for parameter mapping, five dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, ZZ_UPD_TIMESTAMP, TRANSCURRENCY), and fourteen base measures with SUM and MAX aggregation types.

<b>Dependencies & Performance:</b> The view depends on the CVS_FRIP schema table FLASH_SALES_VT_CAR and uses COLUMN_ENGINE for filter expression evaluation. Performance is optimized through timestamp-based filtering that allows delta extraction by specifying update timestamp ranges, with default values spanning from 19000101000000 to 99991231125959. The view leverages HANA's Calculation Engine for aggregation processing and is configured for cross-client reporting with translation relevance enabled.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: FLASH_SALES_VT_CAR Table
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Read Source Data from CVS_FRIP Schema
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Map Input Parameters to Calculated Attributes
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Timestamp Filter (ZZ_UPD_TIMESTAMP)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Project Attributes and Measures
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregate Measures (SUM, MAX)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Output Aggregated Result Set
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Store ID</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Business Day Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - FS Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - FS Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - RX Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - FS Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - Employee Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - RX Count GE84 NS</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - RX Count GE84 Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - RX Count NS</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - RX Count Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with MAX aggregation - Rx Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with MAX aggregation - FS Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with MAX aggregation - Scripts Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Update Timestamp used in filter condition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transaction Currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - CVD Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_SALES_VT_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with SUM aggregation - CVD Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_UPD_TIMESTAMP_FROM</td>
<td style="padding:8px;border:1px solid #ddd;">Input Parameter</td>
<td style="padding:8px;border:1px solid #ddd;">IP_UPD_TIMESTAMP_FROM</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: '$$IP_UPD_TIMESTAMP_FROM$$' (default: 19000101000000)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_UPD_TIMESTAMP_TO</td>
<td style="padding:8px;border:1px solid #ddd;">Input Parameter</td>
<td style="padding:8px;border:1px solid #ddd;">IP_UPD_TIMESTAMP_TO</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: '$$IP_UPD_TIMESTAMP_TO$$' (default: 99991231125959)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 (FLASH_SALES_VT_CAR table from CVS_FRIP schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No join operations present</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No intermediate result sets or temp tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">14 measures (11 SUM aggregations, 3 MAX aggregations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 Projection node with 2 calculated attributes and 1 filter condition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">1 filter condition (ZZ_UPD_TIMESTAMP range check using >= and <= operators)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple linear flow - 1 data source → 1 projection → 1 aggregation output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE filter execution, timestamp-based delta extraction support, CUBE data category with aggregation optimization, cross-client configuration enabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in asset metadata - depends on FLASH_SALES_VT_CAR table volume and timestamp filter range</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 external dependency (CVS_FRIP.FLASH_SALES_VT_CAR table), 2 input parameters for runtime filtering</td>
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
<li>The calculation view outputs an aggregated result set containing 5 dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, ZZ_UPD_TIMESTAMP, TRANSCURRENCY) and 14 key measures covering flash sales amounts, prescription sales amounts, discount amounts, unit counts, and prescription counts.</li>
<li>The output supports financial flash sales reporting and analysis by retail store and business day, enabling business users to monitor daily sales performance, discount trends, prescription volumes, and employee discount impacts across the retail network.</li>
<li>The view is configured for reporting consumption (outputViewType="Aggregation", visibility="reportingEnabled") and can be consumed through SAP Analytics Cloud, BEx Analyzer, Analysis for Office, BusinessObjects, or direct SQL queries from HANA-based reporting tools.</li>
<li>The timestamp-based filtering mechanism enables incremental data extraction and delta reporting scenarios, supporting efficient data refresh processes in downstream analytical applications.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
