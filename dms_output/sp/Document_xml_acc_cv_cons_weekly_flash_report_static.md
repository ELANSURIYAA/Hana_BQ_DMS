<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_CONS_WEEKLY_FLASH_REPORT_STATIC - Documentation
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
            <td style="padding:8px;border:1px solid #ddd;">Static Flash Report Report Consumption View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_CONS_WEEKLY_FLASH_REPORT_STATIC is a HANA Calculation View designed to serve as a consumption layer for weekly flash reporting, providing aggregated financial and operational metrics across retail stores and pharmacy divisions. The view consolidates data from CV_COMP_FIN_FLASH_COMBINED_STATIC to support business intelligence reporting on sales performance, budget variance, forecast analysis, and year-over-year comparisons for both front store and pharmacy operations.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple two-layer architecture consisting of a Projection node (WEEKLY_FLASH) that reads from the source calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC, followed by an Aggregation output layer that exposes 82 attributes and 44 base measures for consumption. The view is configured as a CUBE data category with tree-based calculation scenario type, enabling multi-dimensional analysis.

<b>Key Components:</b> The view contains one Projection node that performs direct attribute mapping from the source view CV_COMP_FIN_FLASH_COMBINED_STATIC located in the CVS_FRIP.Composite.FI package. The logical model defines 34 dimensional attributes (including division, region, district, store, market, date fields, and currency attributes), 44 base measures covering sales amounts, budget figures, forecast values, variance calculations, and script counts, and 2 local dimension hierarchies (HIER_REGION with 4 levels and HIER_MARKET with 2 levels) for hierarchical navigation.

<b>Dependencies & Performance:</b> The view depends on the upstream calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC as its sole data source. Performance is optimized through the use of HANA's Calculation Engine with aggregation type set to SUM for all measures, enabling efficient aggregation at query runtime. The view is configured with checkAnalyticPrivileges set to false and defaultClient set to crossClient for cross-client reporting scenarios. Three attributes (CAL_DATA_CATEGORY1, CAL_DATA_CATEGORY2, and several filter attributes) are marked with keepFlag=false or transparentFilter=false to control filter pushdown behavior.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - CV_COMP_FIN_FLASH_COMBINED_STATIC
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection Node - WEEKLY_FLASH
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation Output Layer
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Reporting Output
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Flag attribute</td>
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Sales Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Flash Scripts 90as3 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Employee Reduction Amount attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Amount measure with SUM aggregation and currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Quantity measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Amount measure with SUM aggregation and currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Quantity measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Last Year Amount measure with SUM aggregation and currency attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Last Year Quantity measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Budget Amount measure with SUM aggregation and currency attribute</td>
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - RX LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS LY Variance measure with SUM aggregation</td>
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Budget Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Sales Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Sales Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Sales Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Budget Scripts 90as3 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Flash Scripts 90as3 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Forecast Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Forecast Scripts 90as3 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp LY Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp LY Scripts 90as3 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Rx LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp SKF LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Budget Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS Forecast Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp FS LY Variance measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comp Flag attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF MJE Quantity attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - FS Sales MJE attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Sales MJE attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Sales Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SBT attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Segment attribute with transparentFilter=false</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Description attribute with transparentFilter=false</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Scripts 90as1 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Forecast Scripts 90as1 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Flash Scripts 90as1 measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - LY Scripts 90as1 measure with SUM aggregation</td>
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Finance Budget Cube attribute with transparentFilter=false</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SKF Budget Cube attribute with transparentFilter=false</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - CVD Units measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - CVD Amount measure with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Division Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Area Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx Region Code attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Rx District Code attribute</td>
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
<td style="padding:8px;border:1px solid #ddd;">2 nodes (1 Projection node + 1 Aggregation output layer)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source calculation view (CV_COMP_FIN_FLASH_COMBINED_STATIC)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 joins (simple projection with no join operations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate result sets (direct pass-through from source to aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">44 measures with SUM aggregation type applied at the output aggregation layer</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 field mapping transformation (EMERG_MKT_IND mapped from CAL_EMERG_MKT_IND), 3 attributes with keepFlag=false (CAL_DATA_CATEGORY1, CAL_DATA_CATEGORY2), 5 attributes with transparentFilter=false (SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 conditional expressions (no filters, calculated columns, or control-flow logic)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple linear flow with 1 dependency on upstream calculation view, 2 local dimension hierarchies (HIER_REGION with 4 levels, HIER_MARKET with 2 levels)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Calculation Engine optimized for aggregation, no partitioning or indexing defined at view level, cross-client enabled (defaultClient=crossClient), analytic privileges disabled (checkAnalyticPrivileges=false), filter pushdown controlled via transparentFilter flags</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the view definition (dependent on source view data volume)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 external dependency on CV_COMP_FIN_FLASH_COMBINED_STATIC calculation view in CVS_FRIP.Composite.FI package, no ABAP routines, function modules, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">25 (Low complexity - simple projection view with direct field mapping, no complex transformations, joins, or calculated fields)</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Location Data (City)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Location Data (State)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The view outputs a comprehensive dataset containing 82 fields (34 attributes and 44 measures plus 4 hierarchy-specific attributes) for weekly flash reporting across retail stores and pharmacy operations.</li>
<li>Key output measures include front store sales amounts (CAL_FS_SALES), pharmacy sales amounts (CAL_RX_SALES), prescription script counts (CAL_SCRIPTS_90AS3, SC_90AS1_FLASH), budget amounts (FIN_BUDGET_AMOUNT, CAL_RX_BUDGET), forecast amounts (FIN_FCST_AMOUNT), last year comparison amounts (FIN_LY_AMOUNT), and variance calculations comparing actuals to budget, forecast, and last year across both front store and pharmacy segments.</li>
<li>The view supports hierarchical analysis through two local dimensions: HIER_REGION (Division → Region → District → Store) and HIER_MARKET (Market → Store), enabling drill-down reporting from corporate to individual store level.</li>
<li>Outputs align with business goals of weekly flash reporting for executive dashboards, enabling rapid performance monitoring, variance analysis, and comparison of actual sales against budget, forecast, and prior year across organizational hierarchies and market segments.</li>
<li>The view is designed for consumption via SAP Analytics Cloud, BEx Analyzer, Analysis for Office, or direct SQL/MDX queries, with reportingEnabled visibility and cross-client data access for enterprise-wide reporting scenarios.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2847 USD
