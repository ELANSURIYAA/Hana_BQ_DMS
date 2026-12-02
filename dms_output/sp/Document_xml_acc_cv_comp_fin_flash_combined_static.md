<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Calculation View Documentation - CV_COMP_FIN_FLASH_COMBINED_STATIC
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
            <td style="padding:8px;border:1px solid #ddd;">Weekly Flash Static Report Combined Composite View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This SAP HANA Calculation View consolidates weekly flash reporting data for financial and pharmacy operations, combining actual sales, budget, forecast, last year actuals, and topside adjustments across front store and pharmacy divisions. The view supports comprehensive variance analysis and comparative reporting by integrating multiple data sources including flash sales, financial budgets, script quantities, and manual journal entries to provide a unified reporting layer for business performance monitoring.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view is organized as a tree-based aggregation model with 25 calculation nodes that progressively transform and combine data from 9 source calculation views. The flow begins with separate projection nodes for flash actuals, financial budgets, script budgets, forecasts, last year actuals, and topside adjustments, which are then unified through a union node, aggregated, enriched with variance calculations, and finally adjusted for budget allocation logic before final output.

<b>Key Components:</b> The view contains 9 source Calculation Views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS), 10 Projection nodes with filters, 1 Union node combining 10 input branches, 2 Aggregation nodes, 3 Join nodes (left outer), and extensive calculated columns implementing business logic for sales adjustments, variance calculations, and budget allocations. The view includes 2 input variables (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with scalar function derivation rules.

<b>Dependencies & Performance:</b> The view depends on a scalar function (SFN_PRIOR_FISCAL_WEEK) for default variable values and references multiple upstream calculation views within the CVS_FRIP.Composite.FI package. Performance optimization is achieved through union pruning using CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 fields, transparent filter flags on specific attributes (SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE), aggregation at intermediate stages, and left outer joins to minimize data volume. The view enforces SQL execution and uses column engine expressions for all calculated attributes and measures.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_FLASH_STATIC
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection FLASH
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union COMBINED (10 branches)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation_1
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection VARIANCES (Variance Calculations)
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection CONV_DRUG (Filter)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation TOTAL_ASP
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (Left Outer with STORE_FLASH)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection ADJUSTED_ASP
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (Left Outer VARIANCES + ASP)
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection BUDGET_ALLOCATION
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection EXCLUDE_PREALLOCATED (Filter)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation COMP_LEVEL_ALLOCATED_BUDGET
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (Left Outer Budget Allocation)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection DIFFERENCE_ADJUSTMENT
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output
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
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script Count 90 day supply as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter FS_RX_FLAG = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script Budget Quantity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FORECAST_MJE_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Financial Forecast Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter FS_RX_FLAG IN ('FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Last Year Script Quantity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filters: _BIC_ZWWPC_PA1='RXGENRL' AND _B631_S_AMOUNT<>0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter TYPE='FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter TYPE<>'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Values</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - 'Flash', 'Budget', 'LY', 'Forecast', 'Topside' based on source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT + CAL_FS_SALES_MJE + SBT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: RX_SALESAMOUNT + CAL_RX_SALES_MJE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: CAL_SCRIPTS_90AS3_CAR + SKF_MJE_QTY</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: FS_SALESAMOUNT - FIN_BUDGET_AMOUNT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: CAL_RX_SALES - CAL_RX_BUDGET</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(SKF_BUDGET_QTY=0,0,ROUND(CAL_RX_BUDGET/SKF_BUDGET_QTY,2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(CAL_SCRIPTS_90AS3=0,0,ROUND(CAL_RX_SALES/CAL_SCRIPTS_90AS3,2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(CAL_TOTAL_BUDGET_ASP=0,0,ROUND((CAL_TOTAL_FLASH_ASP/CAL_TOTAL_BUDGET_ASP)-1,4))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(CAL_ASP_CHANGE_PERCT=-1,0,ROUND(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT),2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(RX_BUDGET=0 OR ISNULL(RX_BUDGET),ROUND(SKF_BUDGET_QTY*CAL_ASP_ADJ_AMOUNT,2),RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(BUDGET_COMP_FLAG='1','0000502656','0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: IF(IN(PRCTR,'0000502656','0000502657') AND IN(BUDGET_COMP_FLAG,'0','1'),RX_BUDGET-CAL_RX_BUDGET_COMP_LEVEL,CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: FORMAT(DATE(ZRWSTRTDATE_SAP),'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: FORMAT(DATE(ZRWENDDATE_SAP),'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: MAX(COALESCE(COMP_FLAG,'0'),COALESCE(BUDGET_COMP_FLAG,'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Measure</td>
<td style="padding:8px;border:1px solid #ddd;">Formula: CAL_COMP_FS_SALESAMOUNT - CAL_COMP_FS_BUDGET_AMOUNT</td>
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
<td style="padding:8px;border:1px solid #ddd;">25 calculation nodes (10 Projection, 1 Union with 10 branches, 2 Aggregation, 3 Join, 9 source Calculation Views)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">9 distinct source Calculation Views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS referenced 3 times)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Left Outer Joins - Join_4 (STORE_FLASH + TOTAL_ASP on _BIC_ZIO_SWEEK), Join_5 (VARIANCES + ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_6 (BUDGET_ALLOCATION + COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate persistent objects; all processing is in-memory through calculation view nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">2 Aggregation nodes with SUM aggregation on 52 measures and MAX aggregation on 3 timestamp fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">10 Projection nodes with filters and transformations; 26 calculated view attributes in intermediate nodes; 2 calculated attributes in output (date formatting, timestamp conversion); 11 calculated measures in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">35+ IF/CASE conditional expressions across calculated columns including variance calculations, ASP adjustments, budget allocations, comp flag logic, and null handling; 8 filter conditions across projection nodes (FS_RX_FLAG filters, SEGMENT filters, budget exclusion filters)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-stage processing: 10-branch union → aggregation → variance calculation → ASP calculation path (3 nodes) → join with main flow → budget allocation logic → comp-level aggregation path (2 nodes) → final join and adjustment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Union pruning enabled via CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 fields; transparent filters on SEGMENT, DESCRIPTION, FIN_BUD_CUBE, SKF_BUD_CUBE attributes; enforceSqlExecution="true"; Column Engine expressions for all calculations; keepFlag="false" on category fields to optimize aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Weekly granularity data filtered by IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO variables; store-level detail (PRCTR/STRNUM) aggregated at multiple stages; specific volume not evident from metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Scalar function dependency: CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK for variable default values; 9 upstream Calculation View dependencies within CVS_FRIP.Composite.FI package; variable mappings propagated to 6 source views (4 views receive both variables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">78/100 - High complexity due to 25-node multi-stage processing, 10-branch union with extensive constant mappings, complex budget allocation logic with ASP calculation and comp-level adjustments, 35+ conditional expressions, 3-level join hierarchy, and intricate variance calculation patterns across multiple business scenarios</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a comprehensive weekly flash reporting dataset combining front store and pharmacy financial and operational metrics, including actual sales amounts (FS_SALESAMOUNT, RX_SALESAMOUNT, CAL_FS_SALES, CAL_RX_SALES), script quantities (CAL_SCRIPTS_90AS3, SKF_BUDGET_QTY, SKF_FCST_QTY, SKF_LY_QTY), budget amounts (FIN_BUDGET_AMOUNT, CAL_RX_BUDGET), forecast amounts (FIN_FCST_AMOUNT, SKF_FCST_QTY), and last year actuals (FIN_LY_AMOUNT, SKF_LY_QTY) at store, district, region, division, and area levels.</li>
<li>The view delivers extensive variance analysis through 14 calculated variance measures comparing actuals against budget, forecast, and last year across both front store and pharmacy divisions, supporting both store-level and corporate-adjusted views (e.g., CAL_FS_BUD_VAR, CAL_FS_BUD_CORP_VAR, CAL_RX_BUD_VAR, CAL_SKF_BUD_VAR, CAL_SKF_FORECAST_VAR, CAL_SKF_LY_VAR), enabling business users to identify performance gaps and trends.</li>
<li>Comparable store analysis is enabled through comp flag indicators (COMP_FLAG, BUDGET_COMP_FLAG, CAL_COMP_FLAG) and dedicated comp-level measures (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_FLASH_90AS3, CAL_COMP_BUDGET_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_LY_AMOUNT) that isolate performance for stores open during comparable periods, supporting like-for-like growth analysis.</li>
<li>The output supports weekly flash reporting consumption through BEx queries, Analysis for Office workbooks, and SAP Analytics Cloud dashboards, providing business stakeholders with timely visibility into sales performance, budget attainment, forecast accuracy, and year-over-year trends across the retail pharmacy network, filtered by week range via IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO input variables.</li>
<li>Advanced budget allocation logic is implemented for pharmacy budgets, calculating adjusted average selling prices (ASP) for stores without pre-allocated budgets and distributing comp-level budget amounts to individual stores, ensuring complete budget coverage across the organization while maintaining accuracy through topside adjustments (SEGMENT, DESCRIPTION fields) and manual journal entries (CAL_FS_SALES_MJE, CAL_RX_SALES_MJE, SKF_MJE_QTY).</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
