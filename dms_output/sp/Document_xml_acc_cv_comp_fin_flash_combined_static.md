<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_COMP_FIN_FLASH_COMBINED_STATIC - Weekly Flash Static Report Combined Composite View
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
            <td style="padding:8px;border:1px solid #ddd;">Weekly Flash Static Report Combined Composite View that consolidates financial and pharmacy sales data including flash actuals, budget, forecast, and last year comparisons with topside adjustments and variance calculations for Front Store (FS) and Pharmacy (RX) operations.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This HANA Calculation View consolidates weekly financial flash reporting data for retail pharmacy operations, combining Front Store (FS) and Pharmacy (RX) sales actuals, budgets, forecasts, and last year actuals with topside adjustments and manual journal entries. The view supports comprehensive variance analysis by calculating differences between actual performance and planned targets (budget, forecast, last year), includes comparable store metrics, and allocates RX budget amounts for stores without pre-allocated budgets using average selling price (ASP) adjustments.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a complex multi-layer aggregation and union pattern. It begins with 10 projection nodes that filter and prepare data from 6 source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS). These projections are combined through a union node (COMBINED) that merges Flash, FS Budget, SKF Budget, Forecast/MJE, FIN LY, SKF LY, RX Budget, FS Topside Adjustments, and RX Topside Adjustments. The union output flows through an aggregation node, then a variance calculation projection, followed by a specialized budget allocation logic that calculates adjusted ASP for stores without budget, and finally applies difference adjustments to produce the final output.

<b>Key Components:</b> The view contains 24 calculation nodes including 10 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, CONV_DRUG, ADJUSTED_ASP, BUDGET_ALLOCATION, EXCLUDE_PREALLOCATED, DIFFERENCE_ADJUSTMENT), 1 Union node (COMBINED), 4 Aggregation nodes (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET), and 3 Join nodes (Join_4, Join_5, Join_6). The view uses 2 input variables (IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO) with scalar function derivation rules (SFN_PRIOR_FISCAL_WEEK) that are mapped to 4 underlying source views. It includes 25 calculated view attributes for date formatting, flag descriptions, and timestamp conversions, plus 26 calculated measures for variance calculations and comparable store metrics. The final output exposes 117 attributes and measures including sales amounts, script quantities, budget figures, forecast values, last year actuals, variances, comparable store metrics, and topside adjustments.

<b>Dependencies & Performance:</b> The view depends on 6 external HANA Calculation Views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) and 1 scalar function (SFN_PRIOR_FISCAL_WEEK) for variable derivation. The view enforces SQL execution (enforceSqlExecution="true") and uses the HANA Calculation Engine. Performance optimization includes union pruning through CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes (keepFlag="false"), aggregation at multiple levels to reduce data volume, and left outer joins to preserve all records from the main data stream. The view includes complex budget allocation logic that filters conventional drug segment data, calculates total ASP at the week level, computes store-level ASP adjustments, and allocates budget to stores without pre-allocated amounts. Filter conditions are applied at projection nodes to reduce data early in the execution path, including segment filters (CONVDRUG), FS_RX_FLAG filters (FS, RX), and zero/null budget filters.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">CV_COMP_FIN_FLASH_STATIC</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection FLASH</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Union COMBINED</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation_1</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection VARIANCES</div>
<div style="grid-column:9; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection CONV_DRUG</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation TOTAL_ASP</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation STORE_FLASH</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Left Join Join_4</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection ADJUSTED_ASP</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Left Join Join_5</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection BUDGET_ALLOCATION</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection EXCLUDE_PREALLOCATED</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation COMP_LEVEL_ALLOCATED_BUDGET</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Left Join Join_6</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection DIFFERENCE_ADJUSTMENT</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Final Output</div>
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
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy sales amount from flash data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store sales amount from flash data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script count normalized to 90-day supply</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS budget amount where FS_RX_FLAG = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script quantity budget</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FORECAST_MJE_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Financial forecast amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Last year amount where FS_RX_FLAG IN ('FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - RX budget where _BIC_ZWWPC_PA1 = 'RXGENRL' AND _B631_S_AMOUNT <> 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS topside budget adjustment where TYPE = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - RX topside budget adjustment where TYPE <> 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG or Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Union Mapping - Combines 10 input streams with constant value assignment for Flash ('FS'), FS_BUDGET ('FS'), SKF_BUDGET ('RX'), etc.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Values</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'Flash', 'Budget', 'LY', 'Topside' based on source stream</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT, REDUCTIONAMOUNT, EMP_REDUCTIONAMOUNT, CAL_FS_SALES_MJE, SBT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT + CAL_FS_SALES_MJE + SBT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT, FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: FS_SALESAMOUNT - FIN_BUDGET_AMOUNT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT, CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: RX_SALESAMOUNT + CAL_RX_SALES_MJE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3_CAR, SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: CAL_SCRIPTS_90AS3_CAR + SKF_MJE_QTY</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET, SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(SKF_BUDGET_QTY=0,0,ROUND(CAL_RX_BUDGET/SKF_BUDGET_QTY,2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(CAL_SCRIPTS_90AS3=0,0,ROUND(CAL_RX_SALES/CAL_SCRIPTS_90AS3,2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP, CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(CAL_TOTAL_BUDGET_ASP=0,0,ROUND((CAL_TOTAL_FLASH_ASP/CAL_TOTAL_BUDGET_ASP)-1,4))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_FLASH Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field with Filter - Formula: IF(CAL_SCRIPTS_90AS3=0,0,ROUND(CAL_RX_SALES/CAL_SCRIPTS_90AS3,2)) WHERE CAL_RX_BUDGET=0 OR ISNULL(CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP, CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(CAL_ASP_CHANGE_PERCT=-1,0,ROUND(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT),2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET, SKF_BUDGET_QTY, CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(RX_BUDGET=0 OR ISNULL(RX_BUDGET),ROUND(SKF_BUDGET_QTY*CAL_ASP_ADJ_AMOUNT,2),RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(BUDGET_COMP_FLAG='1','0000502656','0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET, CAL_RX_BUDGET_COMP_LEVEL, PRCTR, BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(IN(PRCTR,'0000502656','0000502657') AND IN(BUDGET_COMP_FLAG,'0','1'),RX_BUDGET-CAL_RX_BUDGET_COMP_LEVEL,CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG, BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: MAX(COALESCE(COMP_FLAG,'0'),COALESCE(BUDGET_COMP_FLAG,'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: FORMAT(DATE(ZRWSTRTDATE_SAP),'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: FORMAT(DATE(ZRWENDDATE_SAP),'MM/DD/YYYY')</td>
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
<td style="padding:8px;border:1px solid #ddd;">24 calculation nodes (10 Projection, 1 Union, 4 Aggregation, 3 Join, 6 additional projection/filter nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) with 1 scalar function (SFN_PRIOR_FISCAL_WEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Join nodes - Join_4 (Left Outer Join between STORE_FLASH and TOTAL_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_5 (Left Outer Join between VARIANCES and ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_6 (Left Outer Join between BUDGET_ALLOCATION and COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK). All joins use Left Outer type with cardinality CN_1</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets: COMBINED union output, Aggregation_1 aggregated data, VARIANCES calculated metrics, CONV_DRUG filtered subset, TOTAL_ASP and STORE_FLASH aggregated ASP calculations, ADJUSTED_ASP computed values, BUDGET_ALLOCATION allocated budgets, EXCLUDE_PREALLOCATED filtered records, COMP_LEVEL_ALLOCATED_BUDGET aggregated allocations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1 node: 28 SUM aggregations (RX_SALESAMOUNT, CAL_SCRIPTS_90AS3, EMP_REDUCTIONAMOUNT, FIN_BUDGET_AMOUNT, SKF_BUDGET_QTY, FIN_FCST_AMOUNT, SKF_FCST_QTY, FIN_LY_AMOUNT, SKF_LY_QTY, CAL_RX_BUDGET, FS_SALESAMOUNT, SKF_MJE_QTY, CAL_FS_SALES_MJE, CAL_RX_SALES_MJE, SBT, REDUCTIONAMOUNT, SC_90AS1_BUD, SC_90AS1_FCT, SC_90AS1_FLASH, SC_90AS1_LY, CVD_AMOUNT, CAL_CVD_UNITS) and 2 MAX aggregations (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP). TOTAL_ASP node: 4 SUM aggregations. STORE_FLASH node: 3 SUM aggregations. COMP_LEVEL_ALLOCATED_BUDGET node: 3 SUM aggregations. Total: 40 aggregate functions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">10 Projection nodes with field mappings and filters. VARIANCES projection: 25 calculated view attributes including variance calculations (CAL_FS_SALES, CAL_FS_BUD_VAR, CAL_FS_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_BUD_VAR, CAL_SKF_FORECAST_VAR, CAL_SKF_BUD_VAR, CAL_SKF_LY_VAR, CAL_FS_BUD_CORP_VAR, CAL_FS_FORECAST_CORP_VAR, CAL_FS_LY_CORP_VAR, CAL_RX_FORECAST_VAR, CAL_RX_LY_VAR, CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_CORPFS_SALES_AMOUNT, CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_FORECAST_90AS3, CAL_COMP_LY_AMOUNT, CAL_COMP_LY_90AS3, CAL_RX_SALES, CAL_SCRIPTS_90AS3). TOTAL_ASP: 3 calculated attributes (CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP, CAL_ASP_CHANGE_PERCT). STORE_FLASH: 1 calculated attribute (CAL_STORE_FLASH_ASP). ADJUSTED_ASP: 1 calculated attribute (CAL_ASP_ADJ_AMOUNT). BUDGET_ALLOCATION: 1 calculated attribute (CAL_RX_BUDGET). COMP_LEVEL_ALLOCATED_BUDGET: 1 calculated attribute (CAL_PROFIT_CENTER). DIFFERENCE_ADJUSTMENT: 2 calculated attributes (CAL_RX_BUDGET_FINAL, CAL_COMP_RX_BUDGET_AMOUNT). Output: 25 calculated attributes for formatting and business logic. Total: 60+ calculated fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple IF/CASE conditions: VARIANCES node (13 IF conditions in calculated fields), TOTAL_ASP node (3 IF conditions), STORE_FLASH filter condition (1 OR/ISNULL condition), ADJUSTED_ASP node (1 IF condition), BUDGET_ALLOCATION node (1 IF/OR/ISNULL condition), COMP_LEVEL_ALLOCATED_BUDGET node (1 IF condition), DIFFERENCE_ADJUSTMENT node (2 IF/IN conditions). Filter conditions: FS_BUDGET (FS_RX_FLAG = 'FS'), FIN_LY (FS_RX_FLAG IN ('FS','RX')), RX_BUDGET (_BIC_ZWWPC_PA1 = 'RXGENRL' AND _B631_S_AMOUNT <> 0), FS_TOPSIDE_ADJ (TYPE = 'FS'), RX_TOPSIDE_ADJ (TYPE <> 'FS'), CONV_DRUG (ISNULL(SEGMENT) OR UPPER(SEGMENT)='CONVDRUG'), STORE_FLASH (CAL_RX_BUDGET=0 OR ISNULL(CAL_RX_BUDGET)), EXCLUDE_PREALLOCATED (NOT ISNULL(BUDGET_COMP_FLAG) AND (RX_BUDGET=0 OR ISNULL(RX_BUDGET))). Total: 30+ conditional logic constructs</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Complex multi-layer workflow: 10 parallel projection streams → 1 union consolidation → 1 aggregation → variance calculations → parallel ASP calculation branches (CONV_DRUG filter → TOTAL_ASP aggregation and STORE_FLASH aggregation) → join for ASP adjustment → budget allocation logic → filter for preallocated exclusion → aggregation for comp-level allocation → join for difference adjustment → final output. The workflow includes 2 input variables with derivation rules mapped to 4 source views. Total workflow depth: 7-9 layers depending on branch</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforced SQL execution (enforceSqlExecution="true") pushes processing to HANA database. Union pruning enabled through CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes with keepFlag="false" to eliminate unnecessary union branches. Aggregation at multiple levels (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET) reduces data volume early. Left Outer joins preserve all records from main stream while optionally enriching with ASP adjustments and comp-level allocations. Filter conditions applied at projection level reduce data volume before union and aggregation. No explicit partitioning or indexing hints visible in the view definition. View uses HANA Calculation Engine (calculationScenarioType="TREE_BASED") with CUBE data category for optimized aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">No explicit data volume metrics provided in the view definition. The view processes weekly retail data across multiple stores, divisions, regions, and districts. Union combines 10 data streams (Flash, FS Budget, SKF Budget, Forecast/MJE, FIN LY, SKF LY, RX Budget, FS Topside, RX Topside) which could result in significant data volume. Aggregation nodes reduce granularity by grouping on store, week, and other dimensions. Filter conditions (FS_RX_FLAG, SEGMENT, BUDGET_COMP_FLAG, zero/null checks) help reduce processed volume</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">External dependencies: 6 HANA Calculation Views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) located in CVS_FRIP.Composite.FI package. 1 Scalar Function (SFN_PRIOR_FISCAL_WEEK) in CVS_FRIP.Composite.Master package used for variable derivation. 2 input variables (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with variable mappings to 4 source views (CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC). Cross-client data access (defaultClient="crossClient"). No ABAP routines, function modules, or SDA connections evident</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">85/100 - Very High Complexity. The view demonstrates sophisticated data integration combining 10 parallel data streams through union, multiple aggregation layers, complex variance calculations, specialized budget allocation logic using ASP adjustments, conditional logic for comparable store metrics, and multi-level joins. The workflow includes 24 calculation nodes with 60+ calculated fields, 40+ aggregate functions, and 30+ conditional constructs. Dependencies span 6 external calculation views and 1 scalar function. The business logic is intricate, involving flash actuals, budgets, forecasts, last year comparisons, topside adjustments, manual journal entries, and dynamic budget allocation for stores without pre-allocated budgets</td>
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
<td style="padding:8px;border:1px solid #ddd;">Geographic Location - Indirect PII (can be used in combination with other fields to identify individuals)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Geographic Location - Indirect PII (can be used in combination with other fields to identify individuals)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>Consolidated weekly flash reporting data combining Front Store and Pharmacy sales actuals, budgets, forecasts, and last year comparisons at store, district, region, division, and area levels with organizational hierarchy attributes (STRNUM, PRCTR, DISTRICT_CODE, REGION_CODE, DIVISION_CODE, AREA_CODE) and descriptive fields.</li>
<li>Comprehensive variance analysis metrics including FS Budget Variance (CAL_FS_BUD_VAR, CAL_FS_BUD_CORP_VAR), FS Forecast Variance (CAL_FS_FORECAST_VAR, CAL_FS_FORECAST_CORP_VAR), FS LY Variance (CAL_FS_LY_VAR, CAL_FS_LY_CORP_VAR), RX Budget Variance (CAL_RX_BUD_VAR), RX Forecast Variance (CAL_RX_FORECAST_VAR), RX LY Variance (CAL_RX_LY_VAR), SKF Budget Variance (CAL_SKF_BUD_VAR), SKF Forecast Variance (CAL_SKF_FORECAST_VAR), and SKF LY Variance (CAL_SKF_LY_VAR) supporting performance tracking against targets.</li>
<li>Comparable store metrics (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_CORPFS_SALES_AMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_RX_BUDGET_AMOUNT, CAL_COMP_FLASH_90AS3, CAL_COMP_BUDGET_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_FORECAST_90AS3, CAL_COMP_LY_AMOUNT, CAL_COMP_LY_90AS3) and corresponding comparable variances (CAL_COMP_FS_BUD_VAR, CAL_COMP_FS_BUD_CORP_VAR, CAL_COMP_FS_FORECAST_VAR, CAL_COMP_FS_FORECAST_CORP_VAR, CAL_COMP_FS_LY_VAR, CAL_COMP_FS_LY_CORP_VAR, CAL_COMP_RX_BUD_VAR, CAL_COMP_RX_FORECAST_VAR, CAL_COMP_RX_LY_VAR, CAL_COMP_SKF_BUD_VAR, CAL_COMP_SKF_FORECAST_VAR, CAL_COMP_SKF_LY_VAR) enabling like-for-like store performance analysis.</li>
<li>Adjusted sales figures incorporating manual journal entries and topside adjustments (CAL_FS_SALES includes REDUCTIONAMOUNT, EMP_REDUCTIONAMOUNT, CAL_FS_SALES_MJE, SBT; CAL_RX_SALES includes CAL_RX_SALES_MJE; CAL_SCRIPTS_90AS3 includes SKF_MJE_QTY) providing corporate-level adjusted views alongside store-level transactional sales.</li>
<li>Dynamically allocated RX budget amounts (CAL_RX_BUDGET) for stores without pre-allocated budgets using average selling price (ASP) adjustments calculated from conventional drug segment performance, with comp-level allocation tracking (CAL_RX_BUDGET_COMP_LEVEL) and final difference adjustments (CAL_RX_BUDGET_FINAL) ensuring budget completeness across all stores.</li>
<li>Detailed source and category tracking (CAL_SOURCE: Flash/Budget/LY/Topside/Forecast, CAL_DATA_CATEGORY1, CAL_DATA_CATEGORY2, SALES_SOURCE: Transactional Sales/Topside Adjustments, FS_RX_FLAG, FS_RX_FLAG_EXT, SEGMENT, DESCRIPTION) enabling drill-down analysis and data lineage understanding.</li>
<li>Time-based attributes including retail week identifiers (_BIC_ZIO_SWEEK), formatted week start/end dates (ZRWSTRTDATE, ZRWENDDATE), week numbers (CAL_WEEK_NUMBER), and update timestamps (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP) supporting temporal analysis and data freshness monitoring.</li>
<li>The output supports consumption by SAP Analytics Cloud, BEx Analyzer, Analysis for Office, and BusinessObjects for executive flash reporting dashboards, weekly performance reviews, variance analysis reports, and comparable store trend analysis across the retail pharmacy network.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
