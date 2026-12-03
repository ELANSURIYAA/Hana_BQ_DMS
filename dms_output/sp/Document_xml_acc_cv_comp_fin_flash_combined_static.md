<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Calculation View Documentation: CV_COMP_FIN_FLASH_COMBINED_STATIC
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
            <td style="padding:8px;border:1px solid #ddd;">Weekly Flash Static Report Combined Composite View that integrates flash sales, budget, forecast, and last year actuals data for both Front Store (FS) and Pharmacy (RX) operations, providing comprehensive variance analysis and comparative reporting capabilities.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This HANA Calculation View (CV_COMP_FIN_FLASH_COMBINED_STATIC) serves as a comprehensive weekly flash reporting solution that consolidates financial and operational data across multiple dimensions including flash sales, budget, forecast, last year actuals, and topside adjustments for both Front Store and Pharmacy business segments. The view combines data from multiple source calculation views through a series of unions, joins, and aggregations to deliver variance analysis, comparative store performance metrics, and budget allocation calculations with automated ASP (Average Selling Price) adjustments for stores without pre-allocated budgets.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view employs a complex multi-layered tree-based structure with 20 calculation nodes organized in a hierarchical flow. Data originates from six source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) which are projected, filtered, and unified through a COMBINED union node. The data flows through aggregation layers, variance calculation nodes, ASP adjustment logic, budget allocation computations, and finally through difference adjustment calculations before reaching the output aggregation layer.

<b>Key Components:</b> The view contains 10 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, CONV_DRUG, ADJUSTED_ASP, BUDGET_ALLOCATION, EXCLUDE_PREALLOCATED, VARIANCES, DIFFERENCE_ADJUSTMENT), 1 Union node (COMBINED) with 9 input branches, 4 Aggregation nodes (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET), and 3 Join nodes (Join_4, Join_5, Join_6). The view includes 2 input variables (IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO) with scalar function derivation rules (SFN_PRIOR_FISCAL_WEEK) that are mapped to multiple source views. The final output contains 116 attributes and 51 measures with extensive calculated fields for variance analysis and comparative metrics.

<b>Dependencies & Performance:</b> The view depends on 6 external calculation views from the CVS_FRIP.Composite.FI package and utilizes a scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation. Performance optimization is achieved through strategic filter pushdown at projection nodes (FS_RX_FLAG filters, SEGMENT filters, BUDGET exclusion filters), aggregation at multiple levels to reduce data volume, and left outer joins to preserve all records from the primary dataset. The view employs Column Engine expression language for all calculated attributes and measures, ensuring efficient in-memory processing. Union pruning is enabled through CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes with keepFlag set to false, allowing the HANA optimizer to eliminate unnecessary union branches based on query filters.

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
CV_COMP_FIN_BUDGET_STATIC
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_BUDGET Projection (Filter FS_RX_FLAG='FS')
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_SKF_BUDGET_STATIC
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SKF_BUDGET Projection
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FORECAST_MJE_STATIC
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FORECAST_MJE Projection
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_ACTUAL_STATIC
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FIN_LY Projection (Filter FS_RX_FLAG IN ('FS','RX'))
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_SKF_ACTUAL_STATIC
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SKF_LY Projection
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_BUDGET Projection (Filter _BIC_ZWWPC_PA1='RXGENRL')
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_TOPSIDE_ADJUSTMENTS
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_TOPSIDE_ADJ Projection (Filter TYPE='FS')
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_TOPSIDE_ADJ Projection (Filter TYPE<>'FS')
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINED Union (9 inputs)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation_1 (SUM measures by dimensions)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
VARIANCES Projection (Calculate variance measures)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CONV_DRUG Projection (Filter SEGMENT='CONVDRUG' or NULL)
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
TOTAL_ASP Aggregation (Calculate total ASP)
</div>
<div style="grid-column:6; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_FLASH Aggregation (Store-level ASP)
</div>
<div style="grid-column:4; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer (Join STORE_FLASH + TOTAL_ASP)
</div>
<div style="grid-column:2; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
ADJUSTED_ASP Projection (Calculate adjusted ASP)
</div>
<div style="grid-column:1; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer (Join VARIANCES + ADJUSTED_ASP)
</div>
<div style="grid-column:2; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
BUDGET_ALLOCATION Projection (Allocate RX budget)
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EXCLUDE_PREALLOCATED Projection (Filter unallocated)
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_LEVEL_ALLOCATED_BUDGET Aggregation
</div>
<div style="grid-column:7; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer (Join BUDGET_ALLOCATION + COMP_LEVEL)
</div>
<div style="grid-column:6; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
DIFFERENCE_ADJUSTMENT Projection (Final budget calculation)
</div>
<div style="grid-column:4; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output Aggregation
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy sales amount from flash source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script count 90 days as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH_TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction currency renamed</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - FS_RX_FLAG='FS' to extract Front Store budget only</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Renamed from COMP_FLAG to BUDGET_COMP_FLAG</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - _BIC_ZWWPC_PA1='RXGENRL' to extract RX General budget</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - Exclude zero amounts (_B631_S_AMOUNT<>0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - FS_RX_FLAG IN ('FS','RX') to include both Front Store and Pharmacy</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Renamed from CAL_WEEK to _BIC_ZIO_SWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - TYPE='FS' to extract Front Store topside adjustments</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - TYPE<>'FS' to extract RX topside adjustments</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'Flash', 'Budget', 'LY', 'Forecast', 'Topside' based on source branch</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'FLASH', 'FIN', 'SKF', 'FS_TOPSIDE', 'RX_TOPSIDE' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'FLASH', 'FS_BUD', 'RX_BUD', 'SKF_BUD', 'FIN_LY', 'SKF_LY', 'FS_TOPSIDE', 'RX_TOPSIDE' for union pruning</td>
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
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT, FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: FS_SALESAMOUNT - FIN_BUDGET_AMOUNT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: CAL_RX_SALES - CAL_RX_BUDGET</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG, FS_SALESAMOUNT, FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field with Condition - IF(FS_RX_FLAG='FS', FS_SALESAMOUNT - FIN_FCST_AMOUNT, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_LY_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG, FS_SALESAMOUNT, FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field with Condition - IF(FS_RX_FLAG='FS', FS_SALESAMOUNT - FIN_LY_AMOUNT, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG, FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field with Condition - IF(BUDGET_COMP_FLAG='1', FIN_BUDGET_AMOUNT, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG Projection</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES</td>
<td style="padding:8px;border:1px solid #ddd;">SEGMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - (isNull(SEGMENT)) OR UPPER(SEGMENT)='CONVDRUG'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET, SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(SKF_BUDGET_QTY=0, 0, round(CAL_RX_BUDGET/SKF_BUDGET_QTY, 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(CAL_TOTAL_BUDGET_ASP=0, 0, round((CAL_TOTAL_FLASH_ASP/CAL_TOTAL_BUDGET_ASP)-1, 4))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_FLASH Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field with Filter - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2)) where CAL_RX_BUDGET=0 or NULL</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP, CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - if(CAL_ASP_CHANGE_PERCT=-1, 0, round(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT), 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET, SKF_BUDGET_QTY, CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(RX_BUDGET=0 OR ISNULL(RX_BUDGET), round(SKF_BUDGET_QTY * CAL_ASP_ADJ_AMOUNT, 2), RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED Projection</td>
<td style="padding:8px;border:1px solid #ddd;">Records</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG, RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Filter condition - (not isNull(BUDGET_COMP_FLAG)) AND ((RX_BUDGET=0) or isnull(RX_BUDGET))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(BUDGET_COMP_FLAG='1', '0000502656', '0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, BUDGET_COMP_FLAG, RX_BUDGET, CAL_RX_BUDGET_COMP_LEVEL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(IN(PRCTR,'0000502656','0000502657') AND IN(BUDGET_COMP_FLAG,'0','1'), RX_BUDGET - CAL_RX_BUDGET_COMP_LEVEL, CAL_RX_BUDGET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG, CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - IF(BUDGET_COMP_FLAG='1', CAL_RX_BUDGET_FINAL, 0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - format(date(ZRWSTRTDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - format(date(ZRWENDDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG, BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - max(coalesce(COMP_FLAG,'0'), coalesce(BUDGET_COMP_FLAG,'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - case(CAL_COMP_FLAG,'1','Comp','0','Non-Comp','')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(EMERG_MKT_IND='Y','Yes',if(EMERG_MKT_IND='N','No',''))</td>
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
<td style="padding:8px;border:1px solid #ddd;">20 calculation nodes (10 Projection, 1 Union with 9 branches, 4 Aggregation, 3 Join, 2 final output layers)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct source calculation views: CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC (used twice), CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS (used twice)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Left Outer Joins: Join_4 (STORE_FLASH + TOTAL_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_5 (VARIANCES + ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_6 (BUDGET_ALLOCATION + COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets: COMBINED union output, Aggregation_1 aggregated data, VARIANCES calculated measures, CONV_DRUG filtered subset, TOTAL_ASP and STORE_FLASH aggregated ASP calculations, ADJUSTED_ASP computed values, BUDGET_ALLOCATION intermediate budget, EXCLUDE_PREALLOCATED filtered records, COMP_LEVEL_ALLOCATED_BUDGET aggregated allocation, DIFFERENCE_ADJUSTMENT final calculations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple aggregation operations: Aggregation_1 (SUM for 31 measures, MAX for 2 timestamp fields), TOTAL_ASP (SUM for 4 measures with 3 calculated measures), STORE_FLASH (SUM for 3 measures with 1 calculated measure and filter), COMP_LEVEL_ALLOCATED_BUDGET (SUM for 3 measures with 1 calculated attribute), Output layer (SUM for 51 base measures with 11 calculated measures)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">Extensive data manipulation: 10 Projection nodes with field renaming and constant assignments, 9 union branches with constant value mappings for CAL_SOURCE, CAL_DATA_CATEGORY1, CAL_DATA_CATEGORY2, FS_RX_FLAG_EXT, SALES_SOURCE, multiple filter conditions (FS_RX_FLAG, TYPE, SEGMENT, _BIC_ZWWPC_PA1, _B631_S_AMOUNT, BUDGET_COMP_FLAG, RX_BUDGET), 25+ calculated view attributes across VARIANCES, TOTAL_ASP, STORE_FLASH, ADJUSTED_ASP, BUDGET_ALLOCATION, COMP_LEVEL_ALLOCATED_BUDGET, DIFFERENCE_ADJUSTMENT nodes, 6 calculated attributes at output layer (ZRWSTRTDATE, ZRWENDDATE, CAL_COMP_FLAG, CAL_COMP_FLAG_DESC, CAL_EMERG_MKT_IND, FS_OPEN_DAT, RX_OPEN_DAT, FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">Extensive conditional logic: 20+ IF/CASE statements in calculated fields including variance calculations (CAL_FS_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_FORECAST_VAR, CAL_RX_LY_VAR), comp flag calculations (CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_CORPFS_SALES_AMOUNT, CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_FORECAST_90AS3, CAL_COMP_LY_AMOUNT, CAL_COMP_LY_90AS3), ASP calculations (CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP, CAL_ASP_CHANGE_PERCT, CAL_STORE_FLASH_ASP, CAL_ASP_ADJ_AMOUNT), budget allocation logic (CAL_RX_BUDGET, CAL_PROFIT_CENTER, CAL_RX_BUDGET_FINAL, CAL_COMP_RX_BUDGET_AMOUNT), 8 filter conditions across projection nodes, union pruning logic through CAL_DATA_CATEGORY attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">High workflow complexity with 20-node hierarchical structure: 6 source view references with variable mappings, 9-branch union consolidation, 3-level aggregation hierarchy (Aggregation_1, TOTAL_ASP/STORE_FLASH parallel aggregations, COMP_LEVEL_ALLOCATED_BUDGET, final output aggregation), 3 sequential left outer joins, parallel processing branches for ASP calculation (CONV_DRUG splits into TOTAL_ASP and STORE_FLASH), budget allocation logic flow (BUDGET_ALLOCATION → EXCLUDE_PREALLOCATED → COMP_LEVEL_ALLOCATED_BUDGET → Join_6 → DIFFERENCE_ADJUSTMENT), 2 input variables with scalar function derivation and 8 variable mappings to source views</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Performance optimization strategies: Union pruning enabled through CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes (keepFlag=false), filter pushdown at projection nodes (FS_RX_FLAG, TYPE, SEGMENT, _BIC_ZWWPC_PA1, _B631_S_AMOUNT filters applied early), aggregation at multiple levels to reduce data volume, left outer joins preserve all records while minimizing data loss, Column Engine expression language used for all calculated fields ensuring in-memory processing, enforceSqlExecution=true forces SQL execution for better performance, transparentFilter=false on specific attributes (SEGMENT, DESCRIPTION, SKF_MJE_QTY, CAL_FS_SALES_MJE, CAL_RX_SALES_MJE, SC_90AS1 fields, FIN_BUD_CUBE, SKF_BUD_CUBE) to control filter propagation, strategic use of keepFlag on PRCTR and CAL_DATA_CATEGORY attributes to optimize query execution</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Designed for large-scale weekly flash reporting across multiple stores and time periods. Handles data from 6 source calculation views covering flash sales, budget, forecast, last year actuals, and topside adjustments. Aggregation at multiple levels reduces data volume progressively. Union of 9 branches consolidates diverse data sources. Filter conditions reduce data early in the flow. No explicit record count indicators in metadata.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">External dependencies: 6 calculation views from CVS_FRIP.Composite.FI package (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS), 1 scalar function from CVS_FRIP.Composite.Master package (SFN_PRIOR_FISCAL_WEEK) used for variable derivation, 2 input variables (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with 8 variable mappings to source views, cross-client data access (defaultClient="crossClient"), no ABAP routines or function modules, no SDA connections evident</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">85/100 - Very High Complexity. This calculation view exhibits very high complexity due to: (1) 20-node hierarchical structure with multiple calculation layers, (2) 9-branch union consolidating diverse data sources, (3) 25+ calculated fields with complex conditional logic, (4) 3 sequential left outer joins with parallel processing branches, (5) Multi-level aggregation hierarchy, (6) Sophisticated budget allocation algorithm with ASP adjustment logic, (7) Union pruning and filter pushdown optimization strategies, (8) 6 external calculation view dependencies with variable mappings, (9) Extensive variance analysis calculations across multiple dimensions, (10) Complex business logic for comp/non-comp store handling and topside adjustments</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Sensitive Classification</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;" colspan="2">No sensitive data found</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs a comprehensive weekly flash reporting dataset with 116 attributes and 51 measures, providing detailed financial and operational metrics for both Front Store (FS) and Pharmacy (RX) business segments across multiple organizational hierarchies (Division, Area, Region, District, Store).</li>
<li>Key output measures include flash sales amounts (RX_SALESAMOUNT, FS_SALESAMOUNT, CAL_RX_SALES, CAL_FS_SALES), script counts (CAL_SCRIPTS_90AS3, CAL_SCRIPTS_90AS3_CAR, SKF_MJE_QTY), budget amounts (FIN_BUDGET_AMOUNT, SKF_BUDGET_QTY, CAL_RX_BUDGET, CAL_COMP_RX_BUDGET_AMOUNT, CAL_COMP_FS_BUDGET_AMOUNT), forecast amounts (FIN_FCST_AMOUNT, SKF_FCST_QTY), last year amounts (FIN_LY_AMOUNT, SKF_LY_QTY), and comprehensive variance calculations (CAL_FS_BUD_VAR, CAL_RX_BUD_VAR, CAL_SKF_BUD_VAR, CAL_FS_FORECAST_VAR, CAL_RX_FORECAST_VAR, CAL_SKF_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_LY_VAR, CAL_SKF_LY_VAR) enabling detailed performance analysis against budget, forecast, and prior year.</li>
<li>The view supports comparative store analysis through comp/non-comp flag indicators (CAL_COMP_FLAG, CAL_COMP_FLAG_DESC, BUDGET_COMP_FLAG) and provides comp-specific measures (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_CORPFS_SALES_AMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, CAL_COMP_FORECAST_AMOUNT, CAL_COMP_FORECAST_90AS3, CAL_COMP_LY_AMOUNT, CAL_COMP_LY_90AS3, CAL_COMP_FS_BUDGET_AMOUNT, CAL_COMP_RX_BUDGET_AMOUNT) along with comp-specific variance calculations (CAL_COMP_FS_BUD_VAR, CAL_COMP_RX_BUD_VAR, CAL_COMP_SKF_BUD_VAR, CAL_COMP_FS_FORECAST_VAR, CAL_COMP_RX_FORECAST_VAR, CAL_COMP_SKF_FORECAST_VAR, CAL_COMP_FS_LY_VAR, CAL_COMP_RX_LY_VAR, CAL_COMP_SKF_LY_VAR, CAL_COMP_FS_BUD_CORP_VAR, CAL_COMP_FS_FORECAST_CORP_VAR, CAL_COMP_FS_LY_CORP_VAR).</li>
<li>The output includes topside adjustment data (SEGMENT, DESCRIPTION, SC_90AS1_BUD, SC_90AS1_FCT, SC_90AS1_FLASH, SC_90AS1_LY) and manual journal entry amounts (CAL_FS_SALES_MJE, CAL_RX_SALES_MJE, SKF_MJE_QTY, SBT) allowing finance teams to track adjustments and reconcile reported figures with transactional data.</li>
<li>The view provides detailed dimensional attributes including organizational hierarchy (DIVISION_CODE/DESC, AREA_CODE/DESC, REGION_CODE/DESC, DISTRICT_CODE/DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE), store information (STRNUM, PRCTR, PROFIT_CENTER_TEXT, CITY, STATE, RETAILSTOREID), time dimensions (_BIC_ZIO_SWEEK, CAL_WEEK_NUMBER, ZRWSTRTDATE, ZRWENDDATE, ZRWSTRTDATE_SAP, ZRWENDDATE_SAP), market indicators (REP_MKT_CODE, REP_MKT_DESC, EMERG_MKT_IND, CAL_EMERG_MKT_IND), and operational flags (FS_RX_FLAG, FS_RX_FLAG_EXT, CAL_SOURCE, SALES_SOURCE, CAL_DATA_CATEGORY1, CAL_DATA_CATEGORY2) enabling multi-dimensional analysis and flexible reporting.</li>
<li>The view aligns with business goals by providing a single source of truth for weekly flash reporting, enabling timely performance monitoring against budget and forecast targets, supporting variance analysis to identify performance gaps, facilitating comp store analysis for like-for-like comparisons, and providing transparency into topside adjustments and manual journal entries for financial reconciliation.</li>
<li>The output is consumed through SAP BusinessObjects, SAP Analytics Cloud, BEx Analyzer, Analysis for Office, and direct SQL queries from reporting applications, supporting executive dashboards, operational reports, variance analysis reports, and ad-hoc analytical queries for finance, operations, and executive management teams.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
