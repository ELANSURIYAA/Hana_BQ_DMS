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

This HANA Calculation View consolidates weekly flash reporting data by combining financial and pharmacy sales actuals, budgets, forecasts, and last-year comparisons from multiple source calculation views. The view supports retail pharmacy operations reporting by integrating front store (FS) and pharmacy (RX) sales data with script counts, topside adjustments, and budget allocations across store, district, region, division, and area hierarchies. It enables variance analysis and comparative reporting for both comparable and non-comparable stores with automatic budget allocation logic for stores without pre-allocated RX budgets.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a tree-based design with 23 calculation nodes organized in a hierarchical flow. Data originates from six source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) which are filtered and projected through multiple layers, then combined via a union node. The combined data flows through aggregation, variance calculation, ASP adjustment logic, budget allocation, and final difference adjustment nodes before output.

<b>Key Components:</b> The view contains 10 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, CONV_DRUG, EXCLUDE_PREALLOCATED, ADJUSTED_ASP, BUDGET_ALLOCATION, DIFFERENCE_ADJUSTMENT, VARIANCES), 1 Union node (COMBINED) with 10 input branches, 4 Aggregation nodes (Aggregation_1, TOTAL_ASP, COMP_LEVEL_ALLOCATED_BUDGET, STORE_FLASH), and 3 Join nodes (Join_4, Join_5, Join_6). The view includes 2 input variables (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with scalar function derivation rules (SFN_PRIOR_FISCAL_WEEK) that are mapped to source views. The final output contains 116 attributes and 51 base measures with 14 calculated measures for variance analysis.

<b>Dependencies & Performance:</b> The view depends on the scalar function CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK for variable default values and six source calculation views from the CVS_FRIP.Composite.FI package. The design enforces SQL execution (enforceSqlExecution="true") and uses an Aggregation output view type for optimal query performance. Filter conditions are applied at multiple projection nodes to prune data early (e.g., FS_RX_FLAG filters, SEGMENT filters for CONVDRUG, zero/null budget filters). The view implements complex calculated columns using COLUMN_ENGINE expressions for sales adjustments, variance calculations, ASP allocations, and comp flag derivations. Join operations use left outer joins to preserve all records while enriching with ASP adjustment factors and comp-level budget allocations.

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
  FS_BUDGET Projection (FS Filter)
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CV_COMP_SKF_BUDGET_STATIC
</div>
<div style="grid-column:10; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  SKF_BUDGET Projection
</div>
<div style="grid-column:11; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CV_COMP_FORECAST_MJE_STATIC
</div>
<div style="grid-column:10; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  FORECAST_MJE Projection
</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CV_COMP_FIN_ACTUAL_STATIC
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  FIN_LY Projection (FS/RX Filter)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CV_COMP_SKF_ACTUAL_STATIC
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  SKF_LY Projection
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  RX_BUDGET Projection (RXGENRL Filter)
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CV_COMP_TOPSIDE_ADJUSTMENTS
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  FS_TOPSIDE_ADJ Projection (FS Filter)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  RX_TOPSIDE_ADJ Projection (Not FS Filter)
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  COMBINED Union (10 Branches)
</div>
<div style="grid-column:10; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  Aggregation_1
</div>
<div style="grid-column:11; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  VARIANCES Projection (Calculated Measures)
</div>
<div style="grid-column:10; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  CONV_DRUG Projection (CONVDRUG Filter)
</div>
<div style="grid-column:8; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  TOTAL_ASP Aggregation (ASP Calculation)
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  STORE_FLASH Aggregation (Zero Budget Filter)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  Join_4 Left Outer (STORE_FLASH + TOTAL_ASP)
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  ADJUSTED_ASP Projection (ASP Adjustment)
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  Join_5 Left Outer (VARIANCES + ADJUSTED_ASP)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  BUDGET_ALLOCATION Projection (RX Budget Logic)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  EXCLUDE_PREALLOCATED Projection (Non-zero Budget Filter)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  COMP_LEVEL_ALLOCATED_BUDGET Aggregation
</div>
<div style="grid-column:8; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  Join_6 Left Outer (BUDGET_ALLOCATION + COMP_LEVEL)
</div>
<div style="grid-column:10; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  DIFFERENCE_ADJUSTMENT Projection (Final Budget Calculation)
</div>
<div style="grid-column:11; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
  Output Aggregation View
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script count 90-day adjusted</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS_RX_FLAG = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Script budget quantity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FORECAST_MJE_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Financial forecast amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - FS_RX_FLAG IN ('FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_LY_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_SKF_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SKFQ</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Last year script quantity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - _BIC_ZWWPC_PA1 = 'RXGENRL' AND _B631_S_AMOUNT <> 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - TYPE = 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">RX_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with Filter - TYPE <> 'FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Assignment - 'Flash', 'Budget', 'LY', 'Forecast', 'Topside' based on source branch</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">Constant/Source Mapping</td>
<td style="padding:8px;border:1px solid #ddd;">Constant 'FS' or 'RX' or source field based on branch</td>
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
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(COMP_FLAG='1', FS_SALESAMOUNT, 0)</td>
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
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(CAL_SCRIPTS_90AS3=0, 0, round(CAL_RX_SALES/CAL_SCRIPTS_90AS3, 2)) with Filter CAL_RX_BUDGET=0 or null</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - if(CAL_ASP_CHANGE_PERCT=-1, 0, round(CAL_STORE_FLASH_ASP/(1+CAL_ASP_CHANGE_PERCT), 2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 Left Outer</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES + ADJUSTED_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">Join Keys</td>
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
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(BUDGET_COMP_FLAG='1', '0000502656', '0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6 Left Outer</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_COMP_LEVEL</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION + COMP_LEVEL</td>
<td style="padding:8px;border:1px solid #ddd;">Join Keys</td>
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
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - max(coalesce(COMP_FLAG,'0'), coalesce(BUDGET_COMP_FLAG,'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - format(date(ZRWSTRTDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - format(date(ZRWENDDATE_SAP), 'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Measure</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_COMP_FS_SALESAMOUNT - CAL_COMP_FS_BUDGET_AMOUNT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Measure</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_COMP_RX_SALESAMOUNT - CAL_COMP_RX_BUDGET_AMOUNT</td>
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
<td style="padding:8px;border:1px solid #ddd;">23 calculation view nodes (10 Projection, 1 Union, 4 Aggregation, 3 Join, 5 intermediate processing nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">9 distinct source calculation views (6 unique base views, 3 reused with different filters)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Join nodes - All Left Outer joins on keys (PRCTR, _BIC_ZIO_SWEEK). Join_4 combines STORE_FLASH and TOTAL_ASP; Join_5 combines VARIANCES and ADJUSTED_ASP; Join_6 combines BUDGET_ALLOCATION and COMP_LEVEL_ALLOCATED_BUDGET</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">No explicit temporary tables; 23 intermediate calculation view nodes with materialized result sets during query execution</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">4 Aggregation nodes with SUM aggregation on 51 measures and MAX aggregation on 3 timestamp fields. Final output uses SUM for all key figures</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">35+ calculated view attributes across projection nodes using COLUMN_ENGINE expressions. Key calculations include CAL_FS_SALES (5-field formula), CAL_RX_SALES (2-field formula), CAL_SCRIPTS_90AS3 (2-field formula), 12 variance calculations, ASP calculations (division, rounding), budget allocation logic (conditional IF statements), and 7 date/timestamp formatting expressions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">25+ conditional constructs - IF/CASE logic in calculated columns for variance calculations (8 variance formulas with IF conditions), comp flag filtering (6 comp-related calculated fields), ASP adjustment logic (2 IF statements with division-by-zero checks), budget allocation logic (3-level nested IF with ISNULL checks), and constant mappings in union branches (10 branches with conditional constant assignments)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-stage processing workflow: Stage 1 - Data extraction and filtering (10 projection nodes); Stage 2 - Union consolidation (10-branch union); Stage 3 - Aggregation and variance calculation; Stage 4 - ASP calculation and adjustment (parallel aggregation paths); Stage 5 - Budget allocation with comp-level adjustment; Stage 6 - Final difference adjustment and output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforced SQL execution mode (enforceSqlExecution="true") pushes processing to HANA SQL engine. Early filtering at projection nodes reduces data volume (FS_RX_FLAG filters, SEGMENT='CONVDRUG' filter, zero-budget filters). Aggregation output view type enables query optimizer to push aggregations down. No explicit partitioning or indexing defined at view level (relies on underlying source view optimization). Union pruning enabled via CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Weekly granularity data with store-level detail. Volume depends on number of stores (estimated 9,000-10,000 stores) × weeks × data categories (Flash, Budget, Forecast, LY, Topside) = approximately 50,000-100,000 records per week before aggregation. Union combines 10 data streams. Final aggregation reduces output volume based on query filters</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">External dependencies: Scalar function CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK for variable derivation. Source calculation view dependencies: CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS. Variable mappings propagate IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO to 4 source views. Cross-client data access (defaultClient="crossClient"). No SDA or external schema dependencies evident</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">78/100 - High complexity due to 23-node hierarchical structure, 10-branch union, complex calculated logic with 35+ formulas, multi-stage processing workflow, ASP allocation algorithm, comp-level budget adjustment logic, and extensive variance calculations. Moderate performance optimization through early filtering and enforced SQL execution</td>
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
<td style="padding:8px;border:1px solid #ddd;">Location Data - City name may be considered PII when combined with other identifiers</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Location Data - State information may be considered PII when combined with other identifiers</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs a comprehensive weekly flash report dataset combining actual sales, budgets, forecasts, and last-year comparisons for both front store (FS) and pharmacy (RX) operations at store, district, region, division, and area levels.</li>
<li>Key financial measures include FS sales amounts (raw and adjusted with reductions/MJE/SBT), RX sales amounts (with MJE adjustments), script counts (90AS3 and 90AS1), budget amounts (FS and RX with automatic allocation for stores without pre-allocated budgets), forecast amounts, and last-year actuals.</li>
<li>Variance analysis outputs include 12 variance measures comparing actuals vs budget, actuals vs forecast, and actuals vs last year for both FS and RX, with separate calculations for store-level and corporate-adjusted FS sales.</li>
<li>Comparable store analysis is supported through comp flag indicators and dedicated comp-level measures (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, etc.) enabling like-for-like performance comparison.</li>
<li>The view supports retail pharmacy business goals by enabling weekly performance tracking, budget variance analysis, forecast accuracy assessment, year-over-year growth analysis, and store/market/region/division performance benchmarking for both front store and pharmacy operations.</li>
<li>Output is consumed through SAP Analytics Cloud, BEx Analyzer, Analysis for Office, or BusinessObjects reporting tools via MDX/SQL queries against the HANA calculation view, with drill-down capabilities across organizational hierarchies (Division → Area → Region → District → Store).</li>
<li>The view includes topside adjustment integration allowing corporate-level manual adjustments to be reflected in consolidated reporting, and automatic RX budget allocation logic for stores without pre-allocated budgets based on script quantity and average selling price (ASP) calculations.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
