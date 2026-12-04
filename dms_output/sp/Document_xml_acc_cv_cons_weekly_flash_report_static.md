<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_CONS_WEEKLY_FLASH_REPORT_STATIC - Calculation View Documentation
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
            <td style="padding:8px;border:1px solid #ddd;">Static FLash Report Report Consumption View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_CONS_WEEKLY_FLASH_REPORT_STATIC is a HANA Calculation View designed to serve as a reporting consumption layer for weekly flash financial and pharmacy sales analysis. The view aggregates and presents comprehensive sales metrics including Front Store (FS) and Pharmacy (Rx) performance data, budget comparisons, forecast variances, and last-year comparisons across organizational hierarchies (Division, Region, District, Store) to support executive flash reporting and business performance monitoring.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple two-layer architecture consisting of a single Projection node (WEEKLY_FLASH) that consumes data from the source calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC, followed by an Aggregation output layer that defines the final measure aggregations and dimensional attributes. The view is configured as a CUBE data category with tree-based calculation scenario type, enabling multi-dimensional analytical queries.

<b>Key Components:</b> The primary components include one Projection node that performs direct field mapping from the source composite calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC, an Aggregation output layer defining 48 base measures (including sales amounts, budget figures, forecast values, variance calculations, and script quantities), 38 dimensional attributes (covering organizational hierarchy, temporal dimensions, flags, and currency fields), and two local dimension hierarchies (HIER_REGION for Division-Region-District-Store drill-down and HIER_MARKET for Market-Store relationships).

<b>Dependencies & Performance:</b> The view depends on the upstream calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC located in the CVS_FRIP.Composite.FI package, which serves as the single data source. Performance is optimized through the use of HANA's native Calculation Engine with aggregation pushdown enabled at the output layer, supporting SUM aggregations across all measures. The view is configured for cross-client access (defaultClient="crossClient") and includes transparent filtering disabled on specific attributes (SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE) to ensure consistent query performance.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: CV_COMP_FIN_FLASH_COMBINED_STATIC
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection Node: WEEKLY_FLASH
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Map All Source Attributes (98 fields)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation Output Layer
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Define 48 Base Measures with SUM Aggregation
</div>
<div style="grid-column:10; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Define 38 Dimensional Attributes
</div>
<div style="grid-column:11; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Create Local Dimension: HIER_REGION
</div>
<div style="grid-column:10; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Create Local Dimension: HIER_MARKET
</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Output View with Aggregation Enabled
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
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Number attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Report Market Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Report Market Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Flag attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Week attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Sales Amount measure (SUM aggregation, fixed currency USD)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Flash Scripts 90as3 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Employee Reduction Amount (not exposed as measure in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Amount measure (SUM aggregation, currency from FS_BUDGET_CURRENCY)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Quantity measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Amount measure (SUM aggregation, currency from FIN_FORECAST_CURRENCY)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Quantity measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - LY Amount measure (SUM aggregation, currency from FIN_LY_CURRENCY)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - LY Quantity measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Budget Amount measure (SUM aggregation, currency from RX_BUDGET_CURRENCY)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG_EXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG_EXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Flag attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Emerging Market Indicator attribute (source field name differs)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Week Start Date attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Week End Date attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Week Number attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - City attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - State attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Budget Currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Finance LY Currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FORECAST_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FORECAST_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Finance Forecast Currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Budget Currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Budget Variance measure (not exposed in output, CAL_FS_BUD_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Forecast Variance measure (not exposed in output, CAL_FS_FORECAST_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS LY Variance measure (not exposed in output, CAL_FS_LY_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Data Category 1 (keepFlag=false, not exposed in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Data Category 2 (keepFlag=false, not exposed in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Open Date attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Open Date attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Budget Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Sales Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Sales Amount (alternate field, not exposed in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Sales Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Budget Scripts 90as3 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Flash Scripts 90as3 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Forecast Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Forecast Scripts 90as3 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp LY Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp LY Scripts 90as3 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Variance measure (not exposed in output, CAL_COMP_FS_BUD_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Forecast Variance measure (not exposed in output, CAL_COMP_FS_FORECAST_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS LY Variance measure (not exposed in output, CAL_COMP_FS_LY_CORP_VAR used instead)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Forecast Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS LY Variance measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Flag attribute (renamed to COMP_FLAG in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF MJE Quantity (not exposed as measure in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Sales MJE (not exposed as measure in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Sales MJE (not exposed as measure in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Sales Amount measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SBT attribute (not exposed in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Segment attribute (transparentFilter=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Description attribute (transparentFilter=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Scripts 90as1 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Scripts 90as1 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Flash Scripts 90as1 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - LY Scripts 90as1 measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Source of Sales attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Description attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FIN_BUD_CUBE attribute (transparentFilter=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF_BUD_CUBE attribute (transparentFilter=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - CAL_CVD_UNITS measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - CVD_AMOUNT measure (SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX_DIVISION_CODE attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX_AREA_CODE attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX_REGION_CODE attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX_DISTRICT_CODE attribute</td>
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
<td style="padding:8px;border:1px solid #ddd;">2 nodes (1 Projection node, 1 Aggregation output layer)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source calculation view (CV_COMP_FIN_FLASH_COMBINED_STATIC)</td>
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
<td style="padding:8px;border:1px solid #ddd;">48 measures with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 Projection node with 98 direct field mappings, 2 fields with keepFlag=false filtering</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 conditional expressions or filter conditions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple linear flow: Source View → Projection → Aggregation → Output, with 2 local dimension hierarchies (HIER_REGION with 4 levels, HIER_MARKET with 2 levels)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">HANA Calculation Engine optimized with aggregation pushdown enabled, cross-client access configured, transparent filtering disabled on 4 attributes (SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE) for consistent performance, analytic privileges disabled (checkAnalyticPrivileges=false)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on CV_COMP_FIN_FLASH_COMBINED_STATIC calculation view in CVS_FRIP.Composite.FI package, no ABAP routines, no external function modules, no SDA connections</td>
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
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Potentially Identifiable Information - Geographic Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Potentially Identifiable Information - Geographic Location</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a comprehensive weekly flash report dataset containing 48 aggregated measures and 38 dimensional attributes, supporting multi-dimensional analysis of Front Store and Pharmacy sales performance across organizational hierarchies.</li>
<li>Key output measures include FS Sales Amount (CAL_FS_SALES in USD), Rx Sales Amount (CAL_RX_SALES), Budget Amounts (FIN_BUDGET_AMOUNT, CAL_RX_BUDGET), Forecast Amounts (FIN_FCST_AMOUNT), Last Year Amounts (FIN_LY_AMOUNT), Script Quantities (CAL_SCRIPTS_90AS3, SKF_BUDGET_QTY, SKF_FCST_QTY, SKF_LY_QTY), and multiple variance calculations comparing actuals against budget, forecast, and last year for both FS and Rx channels.</li>
<li>The view supports hierarchical drill-down analysis through two local dimensions: HIER_REGION (Division → Region → District → Store) and HIER_MARKET (Market → Store), enabling executives to analyze performance at various organizational levels.</li>
<li>Comp store analysis is enabled through dedicated comp measures (CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_FLASH_90AS3, etc.) and the COMP_FLAG attribute, allowing comparison of comparable store performance excluding new store openings.</li>
<li>The output aligns with business goals of weekly executive flash reporting, providing timely visibility into sales performance, budget adherence, forecast accuracy, and year-over-year trends to support rapid decision-making and performance management.</li>
<li>The view is configured for reporting consumption (visibility="reportingEnabled") and can be consumed through SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or direct SQL/MDX queries from HANA-enabled reporting tools.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2847 USD
