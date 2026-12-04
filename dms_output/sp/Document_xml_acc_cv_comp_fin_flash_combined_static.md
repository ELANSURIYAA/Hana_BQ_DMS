<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP HANA Calculation View Documentation: CV_COMP_FIN_FLASH_COMBINED_STATIC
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
            <td style="padding:8px;border:1px solid #ddd;">Weekly Flash Static Report Combined Composite View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This SAP HANA Calculation View consolidates weekly financial and pharmacy flash reporting data from multiple sources including actuals, budgets, forecasts, and topside adjustments to provide a comprehensive view of Front Store (FS) and Pharmacy (RX) sales performance across retail stores. The view supports variance analysis by combining transactional sales data with budget allocations, last year comparisons, and forecast data, enabling business users to analyze store-level performance metrics including script volumes, sales amounts, and comp store indicators.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view employs a complex multi-layered architecture with 23 calculation nodes organized in a hierarchical flow. Data originates from 9 source calculation views representing flash actuals, budget data (FS and SKF), forecast/MJE data, last year actuals (FIN and SKF), and topside adjustments (FS and RX). These sources are unified through a union node (COMBINED), aggregated, enriched with calculated variance measures, and subjected to budget allocation logic that adjusts RX budgets for stores without pre-allocated amounts using average selling price (ASP) calculations.

<b>Key Components:</b> The view contains 9 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, CONV_DRUG, ADJUSTED_ASP, BUDGET_ALLOCATION, EXCLUDE_PREALLOCATED, DIFFERENCE_ADJUSTMENT, VARIANCES), 1 Union node (COMBINED), 3 Aggregation nodes (Aggregation_1, TOTAL_ASP, COMP_LEVEL_ALLOCATED_BUDGET, STORE_FLASH), and 3 Join nodes (Join_4, Join_5, Join_6). The view defines 2 input variables (IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO) with derivation rules calling scalar function SFN_PRIOR_FISCAL_WEEK. The final output layer exposes 117 attributes and 51 measures including 14 calculated measures for variance analysis.

<b>Dependencies & Performance:</b> The view depends on 6 upstream calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) and a scalar function (SFN_PRIOR_FISCAL_WEEK) for default variable values. Performance optimization is achieved through union pruning using CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 fields, filter pushdown on FS_RX_FLAG and SEGMENT attributes, and aggregation at multiple levels to reduce data volume. The view uses the HANA Calculation Engine with enforceSqlExecution set to true, ensuring SQL-based execution for optimal performance. The budget allocation logic includes complex conditional calculations that adjust RX budget amounts based on ASP variance analysis for stores in the conventional drug segment.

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
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection VARIANCES</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection CONV_DRUG</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation STORE_FLASH</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Join_4 (Left Outer)</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection ADJUSTED_ASP</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Join_5 (Left Outer)</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection BUDGET_ALLOCATION</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection EXCLUDE_PREALLOCATED</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Aggregation COMP_LEVEL_ALLOCATED_BUDGET</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Join_6 (Left Outer)</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Projection DIFFERENCE_ADJUSTMENT</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">Output</div>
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store sales amount from flash data</td>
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS budget amount, filtered by FS_RX_FLAG = 'FS'</td>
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Financial forecast amount including manual journal entries</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - Last year financial actuals, filtered by FS_RX_FLAG IN ('FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Last year script quantity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - RX budget amount, filtered by _BIC_ZWWPC_PA1 = 'RXGENRL' and _B631_S_AMOUNT <> 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS topside budget adjustment, filtered by TYPE = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - RX topside budget adjustment, filtered by TYPE <> 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Values</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'Flash', 'Budget', 'Forecast', 'LY', or 'Topside' based on source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG or Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant or Direct Assignment - 'FS' or 'RX' to distinguish front store vs pharmacy data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT + CAL_FS_SALES_MJE + SBT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - RX_SALESAMOUNT + CAL_RX_SALES_MJE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_SCRIPTS_90AS3_CAR + SKF_MJE_QTY</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - FS_SALESAMOUNT - FIN_BUDGET_AMOUNT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_RX_SALES - CAL_RX_BUDGET</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(SKF_BUDGET_QTY=0, 0, round(CAL_RX_BUDGET/SKF_BUDGET_QTY, 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_TOTAL_BUDGET_ASP=0, 0, round((CAL_TOTAL_FLASH_ASP/CAL_TOTAL_BUDGET_ASP)-1, 4))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_FLASH Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2)), filtered by CAL_RX_BUDGET=0 or null</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - if(CAL_ASP_CHANGE_PERCT=-1, 0, round(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT), 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(RX_BUDGET=0 OR ISNULL(RX_BUDGET), round(SKF_BUDGET_QTY * CAL_ASP_ADJ_AMOUNT, 2), RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(BUDGET_COMP_FLAG='1', '0000502656', '0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(IN(PRCTR,'0000502656','0000502657') AND IN(BUDGET_COMP_FLAG,'0','1'), RX_BUDGET - CAL_RX_BUDGET_COMP_LEVEL, CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - format(date(ZRWSTRTDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - format(date(ZRWENDDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - max(coalesce(COMP_FLAG,'0'), coalesce(BUDGET_COMP_FLAG,'0'))</td>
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
<td style="padding:8px;border:1px solid #ddd;">23 calculation view nodes (9 Projection, 1 Union, 4 Aggregation, 3 Join nodes, plus intermediate processing nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">9 distinct source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS referenced 3 times)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Left Outer Joins (Join_4: STORE_FLASH to TOTAL_ASP on PRCTR and _BIC_ZIO_SWEEK; Join_5: VARIANCES to ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK; Join_6: BUDGET_ALLOCATION to COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets across 23 nodes including aggregated data at TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET, and Aggregation_1 levels</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">51 base measures with SUM aggregation (RX_SALESAMOUNT, FS_SALESAMOUNT, CAL_SCRIPTS_90AS3, FIN_BUDGET_AMOUNT, SKF_BUDGET_QTY, FIN_FCST_AMOUNT, SKF_FCST_QTY, FIN_LY_AMOUNT, SKF_LY_QTY, CAL_RX_BUDGET, variance measures, comp measures, MJE amounts, topside adjustments, CVD amounts); 3 MAX aggregations (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">25 calculated view attributes across multiple nodes including variance calculations (CAL_FS_SALES, CAL_RX_SALES, CAL_SCRIPTS_90AS3, CAL_FS_BUD_VAR, CAL_RX_BUD_VAR, CAL_SKF_FORECAST_VAR, CAL_SKF_BUD_VAR, CAL_SKF_LY_VAR, CAL_FS_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_FORECAST_VAR, CAL_RX_LY_VAR, CAL_FS_BUD_CORP_VAR, CAL_FS_FORECAST_CORP_VAR, CAL_FS_LY_CORP_VAR), comp measures (CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_CORPFS_SALES_AMOUNT, CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_FORECAST_90AS3, CAL_COMP_LY_AMOUNT, CAL_COMP_LY_90AS3), ASP calculations (CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP, CAL_ASP_CHANGE_PERCT, CAL_STORE_FLASH_ASP, CAL_ASP_ADJ_AMOUNT), budget allocation logic (CAL_RX_BUDGET, CAL_PROFIT_CENTER, CAL_RX_BUDGET_FINAL, CAL_COMP_RX_BUDGET_AMOUNT); 14 calculated measures at output level for additional variance analysis</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple IF/CASE conditions including: variance calculations with FS_RX_FLAG checks, ASP calculations with zero-division protection, budget allocation logic with null checks, comp flag derivation using max/coalesce, profit center assignment based on BUDGET_COMP_FLAG, final budget adjustment for specific profit centers; Filter conditions on FS_RX_FLAG (FS, RX, FS/RX), _BIC_ZWWPC_PA1 (RXGENRL), _B631_S_AMOUNT (non-zero), TYPE (FS, non-FS), SEGMENT (null or CONVDRUG), CAL_RX_BUDGET (zero or null)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">23-node hierarchical processing flow with 10 input branches (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ feeding into COMBINED union), followed by aggregation, variance calculation, ASP analysis (parallel branches for STORE_FLASH and TOTAL_ASP), budget allocation logic with comp-level adjustments, and final difference adjustment; Variable mappings propagate IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO to 6 source views</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Union pruning enabled via CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 fields (keepFlag=false); Filter pushdown on FS_RX_FLAG, SEGMENT, TYPE, _BIC_ZWWPC_PA1; Aggregation at multiple levels (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET) to reduce data volume before joins; enforceSqlExecution=true ensures SQL-based execution; Left Outer Joins used to preserve all records from main data flow while enriching with ASP and comp-level budget data; No explicit partitioning or indexing defined at calculation view level (inherited from underlying tables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified; volume depends on weekly retail store transaction data across multiple fiscal weeks filtered by IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO variables; Union combines 10 data streams before aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">6 upstream calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS); 1 scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation; No external ABAP routines, function modules, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">82/100 - High complexity due to 23-node architecture, 10-way union, complex budget allocation logic with ASP-based adjustments, extensive variance calculations (18 variance measures), multi-level aggregations, conditional logic across multiple nodes, and intricate comp-level budget redistribution mechanism</td>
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
<td style="padding:8px;border:1px solid #ddd;">Location Data - City name associated with retail store location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Location Data - State associated with retail store location</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>Consolidated weekly flash report combining Front Store (FS) and Pharmacy (RX) sales actuals, budgets, forecasts, last year comparisons, and topside adjustments across all retail stores, enabling comprehensive variance analysis at store, district, region, division, and area levels.</li>
<li>Calculated variance measures (18 total) including FS Budget Variance, FS Forecast Variance, FS LY Variance, RX Budget Variance, RX Forecast Variance, RX LY Variance, SKF Budget Variance, SKF Forecast Variance, SKF LY Variance, and corresponding comp store variances, supporting performance tracking against multiple benchmarks.</li>
<li>Automated RX budget allocation for stores without pre-allocated budgets using average selling price (ASP) methodology, calculating store-level budgets by applying ASP change percentages from comp-level aggregations to script quantity budgets, with difference adjustments to ensure total budget integrity.</li>
<li>Comp store analysis measures isolating performance for comparable stores (COMP_FLAG='1') across all metrics including sales amounts, script volumes, budget amounts, forecast amounts, and last year amounts for both FS and RX channels.</li>
<li>Script volume metrics normalized to 90-day supply (CAL_SCRIPTS_90AS3) with separate tracking of 90as1 scripts, manual journal entry adjustments (SKF_MJE_QTY), and COVID-related volumes (CAL_CVD_UNITS, CVD_AMOUNT).</li>
<li>Timestamp tracking for data freshness including FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, and SCRIPTS_UPD_TIMESTAMP to monitor data load currency and support operational decision-making.</li>
<li>Multi-dimensional organizational hierarchy support with Division, Area, Region, and District codes and descriptions, plus RX-specific hierarchy (RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE) for pharmacy-specific reporting.</li>
<li>Output consumed by SAP Analytics Cloud dashboards, BEx Analyzer reports, and Analysis for Office workbooks for executive flash reporting, operational performance monitoring, and financial planning and analysis (FP&A) activities; supports weekly business review meetings and monthly financial close processes.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
