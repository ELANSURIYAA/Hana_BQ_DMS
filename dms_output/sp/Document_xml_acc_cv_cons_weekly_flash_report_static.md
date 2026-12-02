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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-02</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Static Flash Report Report Consumption View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_CONS_WEEKLY_FLASH_REPORT_STATIC is a HANA Calculation View designed to provide a comprehensive weekly flash reporting solution for retail financial and pharmacy operations. The view consolidates front store and pharmacy sales data, budget, forecast, and last-year metrics across organizational hierarchies including division, region, district, and store levels, enabling business teams to analyze performance variances and comparable store metrics for strategic decision-making.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view is a tree-based aggregation model consisting of a single Projection node (WEEKLY_FLASH) that directly consumes data from the source calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC and exposes all attributes and measures to the output aggregation layer. The view implements two leveled hierarchies (HIER_REGION and HIER_MARKET) to enable drill-down reporting capabilities across organizational and market dimensions.

<b>Key Components:</b> The asset contains one Projection calculation view node (WEEKLY_FLASH), one source Calculation View (CV_COMP_FIN_FLASH_COMBINED_STATIC from package CVS_FRIP.Composite.FI), 82 output attributes including organizational dimensions (Division, Region, District, Store, Profit Center), temporal dimensions (Week, Retail Week Start/End Dates), and descriptive attributes, 44 base measures covering sales amounts, script quantities, budget/forecast/last-year metrics, and variance calculations, and 2 local dimension hierarchies for regional and market-based reporting structures.

<b>Dependencies & Performance:</b> The view depends on the composite calculation view CV_COMP_FIN_FLASH_COMBINED_STATIC as its single data source, uses cross-client data access (defaultClient="crossClient"), and is configured with checkAnalyticPrivileges set to false and enforceSqlExecution set to false, allowing the HANA Calculation Engine to optimize query execution. The aggregation output view type ensures efficient summarization of measures at query runtime, and the transparent filter settings on specific attributes (SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE) enable optimized filter pushdown to the underlying source view.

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
Map All Attributes and Measures
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Apply Hierarchies: HIER_REGION, HIER_MARKET
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation Layer Output
</div>
<div style="grid-column:10; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Reporting Output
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_FCST_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG_EXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG_EXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Source field name differs</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FORECAST_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FORECAST_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_CORPFS_SALES_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_BUDGET_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLASH_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FORECAST_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_LY_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_SKF_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_FORECAST_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_LY_CORP_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SBT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transparent filter disabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DESCRIPTION</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transparent filter disabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FCT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SC_90AS1_LY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transparent filter disabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUD_CUBE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transparent filter disabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Measure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEKLY_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_COMBINED_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 Projection Node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 Source Calculation View (CV_COMP_FIN_FLASH_COMBINED_STATIC)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 Joins</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 Intermediate Result Sets</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">44 Base Measures with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 Projection Node with 95 field mappings, 4 attributes with transparent filter disabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 Conditional Expressions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single-layer aggregation view with 2 leveled hierarchies (HIER_REGION with 4 levels, HIER_MARKET with 2 levels)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Calculation Engine optimization enabled, cross-client data access, transparent filter optimization on 4 attributes, aggregation output view type for efficient runtime summarization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on CV_COMP_FIN_FLASH_COMBINED_STATIC from package CVS_FRIP.Composite.FI</td>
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
<li>The calculation view outputs a comprehensive dataset with 82 attributes and 44 measures covering retail financial and pharmacy performance metrics across organizational hierarchies (Division, Area, Region, District, Store).</li>
<li>Key output measures include front store sales amounts, pharmacy sales amounts, script quantities (90as3 and 90as1), budget amounts, forecast amounts, last-year amounts, and variance calculations comparing actual performance against budget, forecast, and prior year benchmarks.</li>
<li>The view supports comparable store analysis through dedicated COMP measures and flags, enabling business users to isolate performance of stores open for comparable periods.</li>
<li>Two leveled hierarchies (HIER_REGION and HIER_MARKET) enable drill-down reporting from Division to Store level and from Market to Store level, supporting multi-dimensional analysis.</li>
<li>The output aligns with weekly flash reporting business goals by providing timely performance visibility across front store and pharmacy operations, supporting executive decision-making and operational management.</li>
<li>The view is configured for reporting consumption (visibility="reportingEnabled") and can be consumed through SAP Analytics Cloud, Analysis for Office, BEx Analyzer, BusinessObjects, or direct SQL/OData access from HANA-based reporting tools.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2847 USD
