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
            <td style="padding:8px;border:1px solid #ddd;">Weekly Flash Static Report Combined Composite View</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This SAP HANA Calculation View consolidates weekly financial flash reporting data by combining Front Store (FS) and Pharmacy (RX) sales actuals, budgets, forecasts, and last year comparisons across multiple data sources including flash transactions, financial budgets, SKF budgets, forecast/MJE adjustments, and topside adjustments. The view supports comprehensive variance analysis and comparative store performance reporting by integrating transactional sales data with planning data and applying complex budget allocation logic for stores without pre-allocated RX budgets using average selling price (ASP) adjustments.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered tree-based architecture with 24 calculation nodes organized in a hierarchical flow. Data originates from 6 source calculation views (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) which are projected, filtered, and unioned in the COMBINED node, then aggregated and enriched through variance calculations, ASP adjustments, and budget allocation logic before final output.

<b>Key Components:</b> The view consists of 10 Projection nodes (FLASH, FS_BUDGET, SKF_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, RX_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, and multiple intermediate projections), 1 Union node (COMBINED) that merges all data sources with constant value mappings to standardize structure, 4 Aggregation nodes (Aggregation_1, TOTAL_ASP, STORE_FLASH, COMP_LEVEL_ALLOCATED_BUDGET) for summarizing measures, 3 Join nodes (Join_4, Join_5, Join_6) performing left outer joins to enrich data with ASP adjustments and allocated budgets, and extensive calculated view attributes (25+ calculations) for variance analysis, comparative metrics, and date formatting.

<b>Dependencies & Performance:</b> The view depends on 6 upstream HANA Calculation Views from the CVS_FRIP.Composite.FI package and 1 scalar function (SFN_PRIOR_FISCAL_WEEK) for default variable derivation. Two input variables (IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO) are mapped to 6 source views to enable week-based filtering. Performance optimization is achieved through union pruning using CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes (keepFlag=false), transparent filtering on SEGMENT field, filter pushdown on FS_RX_FLAG and TYPE fields at projection level, and enforced SQL execution (enforceSqlExecution="true"). The view uses column engine expression language for all calculated attributes and measures, and applies complex conditional logic for budget allocation when RX_BUDGET is null or zero by calculating ASP adjustments at profit center and week level.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_FLASH_STATIC
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_BUDGET_STATIC
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_BUDGET Projection (Filter: FS_RX_FLAG='FS')
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_SKF_BUDGET_STATIC
</div>
<div style="grid-column:5; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SKF_BUDGET Projection
</div>
<div style="grid-column:3; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FORECAST_MJE_STATIC
</div>
<div style="grid-column:1; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:0; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FORECAST_MJE Projection
</div>
<div style="grid-column:0; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:0; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:1; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_FIN_ACTUAL_STATIC
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FIN_LY Projection (Filter: FS_RX_FLAG IN ('FS','RX'))
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_SKF_ACTUAL_STATIC
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SKF_LY Projection
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_BUDGET Projection (Filter: _BIC_ZWWPC_PA1='RXGENRL', _B631_S_AMOUNT<>0)
</div>
<div style="grid-column:5; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_COMP_TOPSIDE_ADJUSTMENTS
</div>
<div style="grid-column:3; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_TOPSIDE_ADJ Projection (Filter: TYPE='FS')
</div>
<div style="grid-column:1; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:0; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_TOPSIDE_ADJ Projection (Filter: TYPE<>'FS')
</div>
<div style="grid-column:0; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:0; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:1; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINED Union (10 inputs with constant mappings)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation_1 (Sum all measures by dimensions)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
VARIANCES Projection (Calculate 25+ variance and comp metrics)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CONV_DRUG Projection (Filter: SEGMENT IS NULL OR 'CONVDRUG')
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
TOTAL_ASP Aggregation (Calculate total budget and flash ASP)
</div>
<div style="grid-column:5; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_FLASH Aggregation (Filter: RX_BUDGET=0 or NULL)
</div>
<div style="grid-column:3; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer (Enrich with ASP change percentage)
</div>
<div style="grid-column:1; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:0; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
ADJUSTED_ASP Projection (Calculate ASP adjusted amount)
</div>
<div style="grid-column:0; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:0; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:1; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer (Enrich VARIANCES with ASP adjustments)
</div>
<div style="grid-column:2; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
BUDGET_ALLOCATION Projection (Allocate RX budget using ASP)
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EXCLUDE_PREALLOCATED Projection (Filter: BUDGET_COMP_FLAG NOT NULL AND RX_BUDGET=0)
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_LEVEL_ALLOCATED_BUDGET Aggregation (Sum by comp flag and week)
</div>
<div style="grid-column:7; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:15; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer (Enrich with comp-level allocated budget)
</div>
<div style="grid-column:5; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:15; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
DIFFERENCE_ADJUSTMENT Projection (Final RX budget calculation)
</div>
<div style="grid-column:3; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:15; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - SingleValueFilter including='true' value='FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Renamed to distinguish budget comp flag from actuals</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - SingleValueFilter including='true' value='RXGENRL'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_BUDGET_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - SingleValueFilter including='false' value='0' (excludes zero amounts)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - ListValueFilter operator='IN' including='true' values ('FS','RX')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_ACTUAL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Mapped from calculated week field to standard week field</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - SingleValueFilter including='true' value='FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RX_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_TOPSIDE_ADJUSTMENTS</td>
<td style="padding:8px;border:1px solid #ddd;">TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Filter Condition - SingleValueFilter including='false' value='FS' (excludes FS type)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='FS'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='Flash'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY1</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='FLASH' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='Transactional Sales'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_DATA_CATEGORY2</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='FS_BUD' for union pruning</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">SKF_BUDGET Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='Budget'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FORECAST_MJE Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Source field passed through from upstream view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FIN_LY Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='LY'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">SALES_SOURCE</td>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='Topside Adjustments'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMBINED Union</td>
<td style="padding:8px;border:1px solid #ddd;">FS_BUDGET_CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">FS_TOPSIDE_ADJ Projection</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant Mapping - ConstantAttributeMapping null='false' value='USD'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT, REDUCTIONAMOUNT, EMP_REDUCTIONAMOUNT, CAL_FS_SALES_MJE, SBT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: "FS_SALESAMOUNT"-"REDUCTIONAMOUNT"-"EMP_REDUCTIONAMOUNT"+"CAL_FS_SALES_MJE"+"SBT"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT, CAL_RX_SALES_MJE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: "RX_SALESAMOUNT"+"CAL_RX_SALES_MJE"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3_CAR, SKF_MJE_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: "CAL_SCRIPTS_90AS3_CAR"+"SKF_MJE_QTY"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT, FIN_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: "FS_SALESAMOUNT"-"FIN_BUDGET_AMOUNT"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: "CAL_RX_SALES"-"CAL_RX_BUDGET"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG, FS_SALESAMOUNT, FIN_FCST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("FS_RX_FLAG"='FS',"FS_SALESAMOUNT"-"FIN_FCST_AMOUNT",0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">VARIANCES Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation_1</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG, FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("COMP_FLAG"='1',"FS_SALESAMOUNT",0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET, SKF_BUDGET_QTY</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("SKF_BUDGET_QTY"=0,0,round("CAL_RX_BUDGET"/"SKF_BUDGET_QTY",2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("CAL_SCRIPTS_90AS3"=0,0,round("CAL_RX_SALES"/"CAL_SCRIPTS_90AS3",2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_ASP Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("CAL_TOTAL_BUDGET_ASP"=0,0,round(("CAL_TOTAL_FLASH_ASP"/"CAL_TOTAL_BUDGET_ASP")-1,4))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_FLASH Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP</td>
<td style="padding:8px;border:1px solid #ddd;">CONV_DRUG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_SALES, CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("CAL_SCRIPTS_90AS3"=0,0,round("CAL_RX_SALES"/"CAL_SCRIPTS_90AS3",2)) with Filter: ("CAL_RX_BUDGET"=0) or isnull("CAL_RX_BUDGET")</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADJUSTED_ASP Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_FLASH_ASP, CAL_ASP_CHANGE_PERCT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: if("CAL_ASP_CHANGE_PERCT"=-1,0,round("CAL_STORE_FLASH_ASP"/(1+"CAL_ASP_CHANGE_PERCT"),2))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_ALLOCATION Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_BUDGET, SKF_BUDGET_QTY, CAL_ASP_ADJ_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("RX_BUDGET"=0 OR ISNULL("RX_BUDGET"),round("SKF_BUDGET_QTY"*"CAL_ASP_ADJ_AMOUNT",2),"RX_BUDGET")</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_LEVEL_ALLOCATED_BUDGET Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PROFIT_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">EXCLUDE_PREALLOCATED</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("BUDGET_COMP_FLAG"='1','0000502656','0000502657')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, BUDGET_COMP_FLAG, RX_BUDGET, CAL_RX_BUDGET_COMP_LEVEL, CAL_RX_BUDGET</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(IN("PRCTR",'0000502656','0000502657') AND IN("BUDGET_COMP_FLAG",'0','1'),"RX_BUDGET"-"CAL_RX_BUDGET_COMP_LEVEL","CAL_RX_BUDGET")</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_COMP_FLAG, CAL_RX_BUDGET_FINAL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF("BUDGET_COMP_FLAG"='1',"CAL_RX_BUDGET_FINAL",0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG, BUDGET_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: max(coalesce("COMP_FLAG",'0'),coalesce("BUDGET_COMP_FLAG",'0'))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: format(date("ZRWSTRTDATE_SAP"),'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: format(date("ZRWENDDATE_SAP"),'MM/DD/YYYY')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP_SAP</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - Formula: Complex string manipulation to format timestamp as MM/DD/YYYY HH:MM:SS</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_BUD_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FS_SALESAMOUNT, CAL_COMP_FS_BUDGET_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Measure - Formula: "CAL_COMP_FS_SALESAMOUNT"-"CAL_COMP_FS_BUDGET_AMOUNT"</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output Logical Model</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_RX_FORECAST_VAR</td>
<td style="padding:8px;border:1px solid #ddd;">DIFFERENCE_ADJUSTMENT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_RX_FLAG_EXT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_FORECAST_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Measure - Formula: IF("FS_RX_FLAG_EXT"='RX',"CAL_COMP_RX_SALESAMOUNT"-"CAL_COMP_FORECAST_AMOUNT",0)</td>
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
<td style="padding:8px;border:1px solid #ddd;">24 calculation view nodes (10 Projection, 1 Union, 4 Aggregation, 3 Join, 6 intermediate processing nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct source calculation views: CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS (with multiple references to some views)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">3 Left Outer Joins: Join_4 (STORE_FLASH + TOTAL_ASP on _BIC_ZIO_SWEEK), Join_5 (VARIANCES + ADJUSTED_ASP on PRCTR and _BIC_ZIO_SWEEK), Join_6 (BUDGET_ALLOCATION + COMP_LEVEL_ALLOCATED_BUDGET on PRCTR and _BIC_ZIO_SWEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets through 24 calculation nodes with aggregation and projection layers; no explicit temp tables but extensive in-memory processing</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">4 Aggregation nodes with SUM aggregation on 40+ measures (RX_SALESAMOUNT, CAL_SCRIPTS_90AS3, FIN_BUDGET_AMOUNT, SKF_BUDGET_QTY, FIN_FCST_AMOUNT, SKF_FCST_QTY, FIN_LY_AMOUNT, SKF_LY_QTY, CAL_RX_BUDGET, FS_SALESAMOUNT, etc.) and MAX aggregation on timestamp fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">10 Projection nodes with extensive filtering (SingleValueFilter on FS_RX_FLAG, TYPE, _BIC_ZWWPC_PA1, _B631_S_AMOUNT; ListValueFilter on FS_RX_FLAG; complex filter expressions on SEGMENT, BUDGET_COMP_FLAG, RX_BUDGET); 1 Union node with 10 inputs and constant value mappings for standardization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">25+ calculated view attributes using IF/CASE logic: variance calculations (CAL_FS_BUD_VAR, CAL_RX_BUD_VAR, CAL_FS_FORECAST_VAR, CAL_RX_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_LY_VAR, CAL_SKF_FORECAST_VAR, CAL_SKF_BUD_VAR, CAL_SKF_LY_VAR), comp store calculations (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, etc.), ASP calculations (CAL_TOTAL_BUDGET_ASP, CAL_TOTAL_FLASH_ASP, CAL_ASP_CHANGE_PERCT, CAL_STORE_FLASH_ASP, CAL_ASP_ADJ_AMOUNT), budget allocation logic (CAL_RX_BUDGET, CAL_PROFIT_CENTER, CAL_RX_BUDGET_FINAL, CAL_COMP_RX_BUDGET_AMOUNT), and 12 calculated measures in output logical model</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-stage workflow: 6 source views → 10 projection/filter nodes → 1 union (10 inputs) → aggregation → variance calculation → ASP calculation branch (filter → 2 aggregations → join → projection) → join with main flow → budget allocation → filter → aggregation → join → final adjustment → output; 2 input variables (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with 6 variable mappings to source views</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforced SQL execution (enforceSqlExecution="true"); union pruning enabled via CAL_DATA_CATEGORY1 and CAL_DATA_CATEGORY2 attributes (keepFlag="false"); transparent filtering on SEGMENT field (transparentFilter="false"); filter pushdown at projection level on FS_RX_FLAG, TYPE, _BIC_ZWWPC_PA1, _B631_S_AMOUNT; column engine expression language for all calculations; left outer joins to preserve all records from main flow; aggregation before joins to reduce data volume</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Weekly aggregated data filtered by IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO variables; volume depends on number of stores, weeks, and data categories (Flash, Budget, Forecast, LY, Topside); no explicit record count indicators in metadata</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">External dependencies: 6 upstream calculation views from CVS_FRIP.Composite.FI package (CV_COMP_FIN_FLASH_STATIC, CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS); 1 scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation; cross-client data access (defaultClient="crossClient"); no ABAP routines, function modules, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">85/100 - Very High complexity due to: 24 calculation nodes in multi-layered hierarchy, 6 source view dependencies, 10-input union with extensive constant mappings, 25+ calculated attributes with complex conditional logic, sophisticated budget allocation algorithm using ASP adjustments, 3 left outer joins with aggregated data, extensive variance and comparative analysis calculations, union pruning and transparent filtering optimization, cross-client data access, and intricate business logic for comp store analysis and budget distribution</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location (City level)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location (State level)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a comprehensive weekly financial flash report dataset with 116 output fields including sales actuals (FS_SALESAMOUNT, RX_SALESAMOUNT, CAL_FS_SALES, CAL_RX_SALES), budget amounts (FIN_BUDGET_AMOUNT, SKF_BUDGET_QTY, CAL_RX_BUDGET), forecast amounts (FIN_FCST_AMOUNT, SKF_FCST_QTY), last year comparisons (FIN_LY_AMOUNT, SKF_LY_QTY), and topside adjustments across Front Store and Pharmacy business segments.</li>
<li>The view delivers extensive variance analysis metrics for budget, forecast, and last year comparisons at both store and corporate levels (CAL_FS_BUD_VAR, CAL_RX_BUD_VAR, CAL_FS_FORECAST_VAR, CAL_RX_FORECAST_VAR, CAL_FS_LY_VAR, CAL_RX_LY_VAR, CAL_FS_BUD_CORP_VAR, CAL_FS_FORECAST_CORP_VAR, CAL_FS_LY_CORP_VAR) and comparable store metrics (CAL_COMP_FS_SALESAMOUNT, CAL_COMP_RX_SALESAMOUNT, CAL_COMP_BUDGET_90AS3, CAL_COMP_FLASH_90AS3, etc.) to support performance monitoring and decision-making.</li>
<li>The output supports hierarchical reporting and drill-down analysis across organizational dimensions (Division, Area, Region, District, Store) and market classifications (Report Market, Emerging Market Indicator, Comp Flag) with detailed dimensional attributes including profit center, store number, week identifiers, geographic location (City, State), and multiple calculated attributes for user-friendly display (CAL_COMP_FLAG_DESC, CAL_EMERG_MKT_IND, formatted dates and timestamps).</li>
<li>The view implements sophisticated RX budget allocation logic for stores without pre-allocated budgets by calculating average selling price (ASP) adjustments at the profit center and week level, then distributing comp-level budgets proportionally, ensuring complete budget coverage across all stores while maintaining accuracy in variance analysis.</li>
<li>The output is designed for consumption through SAP Analytics Cloud, BEx Analyzer, Analysis for Office, and BusinessObjects reporting tools, with optimized performance through union pruning, transparent filtering, and enforced SQL execution, enabling real-time or near-real-time weekly flash reporting for executive dashboards and operational performance monitoring.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
