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

This HANA Calculation View consolidates weekly financial flash reporting data by combining actual sales, budget, forecast, and last year data from both Front Store (FS) and Pharmacy (RX) operations across multiple source calculation views. The view performs complex budget allocation logic for stores without pre-allocated RX budgets by calculating average selling prices (ASP) at the comparable store level and applying topside adjustments, ultimately producing a unified dataset for variance analysis and reporting purposes.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a tree-based aggregation pattern with 22 interconnected calculation nodes organized in a hierarchical flow. Data originates from six source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) that are filtered, projected, and unified through multiple Union nodes before aggregation and variance calculation. The view implements sophisticated budget allocation logic through a series of joins and projections that calculate ASP adjustments for stores missing RX budget allocations.

<b>Key Components:</b> The view contains 10 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, CONV_DRUG, EXCLUDE_PREALLOCATED, ADJUSTED_ASP, BUDGET_ALLOCATION, DIFFERENCE_ADJUSTMENT, VARIANCES), 1 Union node (COMBINED), 3 Aggregation nodes (Aggregation_1, TOTAL_ASP, COMP_LEVEL_ALLOCATED_BUDGET, STORE_FLASH), and 3 Join nodes (Join_4, Join_5, Join_6). The view utilizes two input variables (IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO) with default derivation rules calling scalar function SFN_PRIOR_FISCAL_WEEK. It includes 25 calculated view attributes performing complex formulas for sales adjustments, variance calculations, and comparative metrics.

<b>Dependencies & Performance:</b> The view depends on six upstream calculation views and one scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation. Performance optimization is achieved through union pruning using CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes, filter pushdown on FS_RX_FLAG and SEGMENT fields, and strategic aggregation at multiple levels. The view enforces SQL execution (enforceSqlExecution="true") and uses left outer joins to preserve all records while enriching with ASP adjustment data. Variable mappings propagate week filters to all source views ensuring consistent time period selection across the data flow.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_FLASH_STATIC
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINED Union
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation_1
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
VARIANCES Projection
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CONV_DRUG Filter
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_FLASH Aggregation
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
TOTAL_ASP Aggregation
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (ASP Join)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
ADJUSTED_ASP Projection
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (Variance + ASP)
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
BUDGET_ALLOCATION Projection
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EXCLUDE_PREALLOCATED Filter
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_LEVEL_ALLOCATED_BUDGET
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (Budget Adjustment)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
DIFFERENCE_ADJUSTMENT
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy sales amount from flash reporting</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction currency renamed for clarity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Only FS records (FS_RX_FLAG = 'FS')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Renamed to distinguish budget comp flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Only RXGENRL records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Exclude zero amounts (_B631_S_AMOUNT != 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FORECAST_MJE_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit center renamed for consistency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Only FS and RX records (IN 'FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Week field renamed for union compatibility</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Only FS type (TYPE = 'FS')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Exclude FS type (TYPE != 'FS')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'FS' assigned for Flash data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'Flash' source identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'FLASH' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'Transactional Sales'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'Budget' source identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'FS_BUD' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Source field passed through</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Mapped from CAL_SOURCE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'LY' source identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Week field from CAL_WEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'FIN_LY' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'RX' for SKF data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Comp flag from RX_COMP_WK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'SKF_LY' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'SKF_BUD' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Budget comp flag from RX_COMP_WK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'USD' currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'FS_TOPSIDE' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'Topside Adjustments'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'RX_TOPSIDE' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'USD' currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Constant</td>
<td style="padding:8px;border:1px solid #ddd;">Constant mapping - 'RX_BUD' for union pruning</td>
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
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - FS_SALESAMOUNT - FIN_BUDGET_AMOUNT</td>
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
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_RX_SALES - CAL_RX_BUDGET</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(BUDGET_COMP_FLAG='1', FIN_BUDGET_AMOUNT, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG Projection</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - (isNull(SEGMENT)) OR UPPER(SEGMENT)='CONVDRUG'</td>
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
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2)) with filter (CAL_RX_BUDGET=0 OR isNull(CAL_RX_BUDGET))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_FLASH + TOTAL_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and _BIC_ZIO_SWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_ASP_CHANGE_PERCT=-1, 0, round(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT), 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES + ADJUSTED_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and _BIC_ZIO_SWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(RX_BUDGET=0 OR ISNULL(RX_BUDGET), round(SKF_BUDGET_QTY*CAL_ASP_ADJ_AMOUNT, 2), RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED Projection</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - (NOT isNull(BUDGET_COMP_FLAG)) AND ((RX_BUDGET=0) OR isNull(RX_BUDGET))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(BUDGET_COMP_FLAG='1', '0000502656', '0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION + COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and _BIC_ZIO_SWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(IN(PRCTR,'0000502656','0000502657') AND IN(BUDGET_COMP_FLAG,'0','1'), RX_BUDGET-CAL_RX_BUDGET_COMP_LEVEL, CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(BUDGET_COMP_FLAG='1', CAL_RX_BUDGET_FINAL, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - max(coalesce(COMP_FLAG,'0'), coalesce(BUDGET_COMP_FLAG,'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - format(date(ZRWSTRTDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Measure mapping - Final RX budget after all adjustments</td>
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
<td style="padding:8px;border:1px solid #ddd;">22 calculation nodes (10 Projection, 1 Union, 4 Aggregation, 3 Join, 4 intermediate processing nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC) and 2 instances of CV_COMP_TOPSIDE_ADJUSTMENTS (filtered differently), plus 1 scalar function for variable derivation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Join nodes - Join_4 (Left Outer Join between STORE_FLASH and TOTAL_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_5 (Left Outer Join between VARIANCES and ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_6 (Left Outer Join between BUDGET_ALLOCATION and COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK). All joins use Left Outer type to preserve all records from the left input.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets created through projection and aggregation nodes: CONV_DRUG (filtered subset), TOTAL_ASP (aggregated ASP calculations), STORE_FLASH (store-level aggregations), COMP_LEVEL_ALLOCATED_BUDGET (aggregated budget allocations), ADJUSTED_ASP (ASP adjustments), VARIANCES (variance calculations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">4 Aggregation nodes with multiple aggregate functions - Aggregation_1 (SUM on 17 measures, MAX on 2 timestamp fields), TOTAL_ASP (SUM on 4 measures), STORE_FLASH (SUM on 3 measures), COMP_LEVEL_ALLOCATED_BUDGET (SUM on 3 measures). Total of 29 aggregate function applications across all nodes.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">25 calculated view attributes performing complex transformations: 15 variance calculations (CAL_FS_SALES, CAL_FS_BUD_VAR, CAL_RX_SALES, CAL_SCRIPTS_90AS3, CAL_RX_BUD_VAR, etc.), 5 ASP calculations (CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP, CAL_ASP_CHANGE_PERCT, CAL_STORE_FLASH_ASP, CAL_ASP_ADJ_AMOUNT), 5 budget allocation calculations (CAL_RX_BUDGET, CAL_PROFIT_CENTER, CAL_RX_BUDGET_FINAL, CAL_COMP_RX_BUDGET_AMOUNT). Additional 10 calculated attributes in output for formatting and derived values (CAL_COMP_FLAG, ZRWSTRTDATE, ZRWENDDATE, FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, FS_OPEN_DAT, RX_OPEN_DAT, CAL_COMP_FLAG_DESC, CAL_EMERG_MKT_IND). Multiple filter conditions applied across 5 projection nodes.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">Extensive conditional logic with 35+ IF/CASE constructs: Filter conditions on FS_RX_FLAG (3 instances), _BIC_ZWWPC_PA1 (1 instance), _B631_S_AMOUNT (1 instance), TYPE (2 instances), SEGMENT (1 instance), BUDGET_COMP_FLAG (2 instances). Calculated field IF statements for variance calculations (8 formulas), ASP calculations (5 formulas), budget allocation logic (4 formulas), comp flag determination (9 formulas), date formatting (2 formulas), timestamp formatting (2 formulas). Complex nested IF logic in CAL_RX_BUDGET_FINAL and CAL_COMP_RX_BUDGET_AMOUNT.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">22-step hierarchical workflow with 4 distinct processing phases: (1) Source data projection and filtering (10 nodes), (2) Union and initial aggregation (2 nodes), (3) ASP calculation and adjustment (6 nodes), (4) Budget allocation and final adjustment (4 nodes). Variable mapping propagates 2 input parameters (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) to 4 source views with 8 total mappings. Union node combines 10 distinct input branches with custom constant mappings for each branch.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforced SQL execution (enforceSqlExecution="true") ensures calculation engine optimization. Union pruning enabled through CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes to eliminate unnecessary branch evaluation. Filter pushdown on FS_RX_FLAG, TYPE, SEGMENT, and BUDGET_COMP_FLAG fields reduces data volume early in processing. Strategic aggregation at multiple levels (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET) minimizes data transfer between nodes. Left outer joins preserve all records while enriching data. No explicit partitioning or indexing defined at view level (inherited from source tables).</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Data volume not explicitly specified in view definition. Processing handles weekly financial data across multiple stores, divisions, regions, and districts. Union combines 10 data streams (Flash, FS Budget, SKF Budget, Forecast/MJE, FIN LY, SKF LY, FS Topside Adj, RX Topside Adj, RX Budget - 2 branches). Aggregation nodes reduce granularity from store-week-product level to various summary levels. Variable filtering on week range constrains data volume to specified time period.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">External dependencies: 6 upstream calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS), 1 scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation. No ABAP routines, function modules, or SDA connections. All processing logic contained within calculation view expressions. Variable dependencies propagate through 8 variable mappings to source views. Schema dependency on CVS_FRIP.Composite.FI for all source calculation views.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">87/100 - Very High Complexity. This calculation view demonstrates sophisticated financial reporting logic with extensive data integration (10 union branches), complex budget allocation algorithms (ASP-based allocation for stores without budgets), multi-level aggregation (4 aggregation nodes), advanced variance calculations (25+ calculated attributes), conditional processing (35+ IF/CASE constructs), and hierarchical workflow orchestration (22 interconnected nodes across 4 processing phases). The view requires deep business knowledge to maintain and modify.</td>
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
<td style="padding:8px;border:1px solid #ddd;">Location Data - City level geographic information that could be used to identify store locations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Location Data - State level geographic information that could be used to identify store locations</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a comprehensive weekly flash reporting dataset combining actual sales (FS and RX), budget, forecast, and last year data at store, district, region, division, and area levels with 116 output fields including financial amounts, script quantities, and organizational hierarchies.</li>
<li>Key financial measures include FS Sales Amount (CAL_FS_SALES with corporate adjustments), RX Sales Amount (CAL_RX_SALES), RX Budget Amount (CAL_RX_BUDGET with ASP-based allocation), Scripts 90as3 (CAL_SCRIPTS_90AS3), Budget/Forecast/LY amounts for both FS and RX, and comprehensive variance calculations (CAL_FS_BUD_VAR, CAL_RX_BUD_VAR, CAL_SKF_BUD_VAR, etc.) supporting performance analysis against targets.</li>
<li>The view supports comparable store analysis through comp flag indicators (CAL_COMP_FLAG, BUDGET_COMP_FLAG) and provides separate comp-level measures (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, etc.) enabling like-for-like performance comparisons.</li>
<li>Topside adjustment integration (SEGMENT, DESCRIPTION fields) allows corporate-level manual adjustments to be incorporated into flash reporting, with separate tracking of transactional sales versus topside adjustments through SALES_SOURCE field.</li>
<li>The output aligns with business goals of weekly financial performance monitoring, variance analysis, budget tracking, and executive flash reporting by consolidating multiple data sources into a single unified view with consistent week-based time dimensions and organizational hierarchies.</li>
<li>The view is consumed through SAP Analytics Cloud, BEx Analyzer, Analysis for Office, and BusinessObjects reports for weekly flash reporting, executive dashboards, variance analysis, and store performance monitoring, with direct SQL consumption also supported for custom reporting applications.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
