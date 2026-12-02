<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
    CV_COMP_FIN_FLASH - Composite View for Weekly Flash Sales (CAR)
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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - Aggregates retail flash sales data including front store (FS) and pharmacy (RX) sales, scripts, and employee discounts with retail calendar, store attributes, hierarchy filtering, and comparability flags for weekly reporting.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a HANA Calculation View designed to deliver weekly flash sales reporting for retail stores, combining front store sales, pharmacy sales, prescription counts, and employee discounts with retail calendar dimensions, store attributes, and comparability flags. The view filters stores by hierarchy membership, enriches data with geographic and organizational attributes, and produces aggregated measures for business day, week, and period-level analysis to support operational and financial reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-stage aggregation and enrichment pattern: it begins with a Projection node (FLASH) that sources flash sales data from CV_BASE_FIN_FLASH_SALES_CAR, calculates week ending dates, and filters by date range and store ID range; it then joins with retail calendar (RETAIL_CALENDAR), store attributes (STORE_ATTR), hierarchy nodes (HIERARCHY), and comparability flags (COMP_FLAG) through a series of left outer and inner joins (WEEK, Join_6, Join_3, COMP_FLG); calculated fields for scripts, comp flags, and week numbers are added in CALCULATIONS; employee discount data is aggregated separately (EMPLOYEE_DISCOUNT) and joined with comp/non-comp store attributes (COMP_NONCOMP_STORE_ATTR) in Join_4; both branches are merged via Union_1; finally, profit center text is joined (Join_5) before the Aggregation output.

<b>Key Components:</b> The view includes 7 base Calculation Views as data sources (CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 used twice, CV_BASE_MD_CEPCT_S4), 15 calculation nodes (6 Projection nodes: FLASH, RETAIL_CALENDAR, COMP_FLAG, HIERARCHY, STORE_ATTR, COMP_NONCOMP_STORE_ATTR, PROFIT_CENTER_TEXT; 5 Join nodes: WEEK, Join_6, Join_3, COMP_FLG, Join_4, Join_5; 1 Projection with calculated attributes: CALCULATIONS; 1 Aggregation node: EMPLOYEE_DISCOUNT; 1 Union node: Union_1), 5 input variables (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO), 3 calculated view attributes (CAL_WEEK_ENDING_DATE, CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER, CAL_PRCTR), and 15 base measures aggregated at the output level.

<b>Dependencies & Performance:</b> The view depends on 2 scalar functions for variable derivation (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE), filters on hierarchy node patterns (PARNODE matching '*CORE_RET*'), date range filters controlled by input variables, store ID range exclusion logic (RETAILSTOREID_CAR < '0000020000' or > '0000024999'), and profit center filters (IN '0000562075', '0000562076'); performance is optimized through enforceSqlExecution="true", left outer joins to preserve all flash sales records, aggregation of employee discounts before union to reduce row counts, and variable-driven timestamp filtering (IP_UPD_TIMESTAMP_FROM/TO) mapped to the base flash sales view.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection (Calculate Week Ending Date, Filter Store Range & Date Range)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_RCALWEEK_S4
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RETAIL_CALENDAR Projection
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Join (Left Outer on Week Ending Date)
</div>
<div style="grid-column:9; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_ATTR Projection
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (Left Outer on Store ID)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_HRRP_NODE_S4
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
HIERARCHY Projection (Filter CORE_RET)
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 (Inner Join on Profit Center)
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_COMPFL_S4
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLAG Projection (Filter by IP_VERSION)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG Join (Left Outer on Profit Center & Week)
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection (Calculate Scripts 90as3, Comp Flag, Week Number)
</div>
<div style="grid-column:9; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation (Calculate CAL_PRCTR)
</div>
<div style="grid-column:8; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_NONCOMP_STORE_ATTR Projection (Filter Profit Center IN 0000562075, 0000562076)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (Left Outer on Profit Center)
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (Merge CALCULATIONS & Join_4)
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_CEPCT_S4
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
PROFIT_CENTER_TEXT Projection
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (Left Outer on Profit Center)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field: REPLACE(TO_CHAR(add_days(TO_DATE(BUSINESSDAYDATE),5-replace(weekday(TO_DATE(BUSINESSDAYDATE)),6,-1))),'-','') - Derives week ending date from business day date by calculating the Saturday of the week</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment with filter: (RETAILSTOREID_CAR < '0000020000' or RETAILSTOREID_CAR > '0000024999') AND (BUSINESSDAYDATE >= IP_WEEK_ENDING_FROM AND BUSINESSDAYDATE <= IP_WEEK_ENDING_TO)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Front Store Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Front Store Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Pharmacy Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Front Store Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Employee Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Count GE84 New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Count GE84 Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Count New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Count Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - CVD Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - CVD Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Period/Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Week End Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Week Start Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH + RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE - Enriches flash sales with retail calendar attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment with filter: COMP_VER = IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment with filter: COMP_VER = IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">HIERARCHY</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment with filter: match(PARNODE,'*CORE_RET*') AND HRYVALTO = '99991231'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Store Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Profit Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Emerging Market Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Report Market Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Division Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - District Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - City</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - State</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Front Store Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Pharmacy Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Area Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Division Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Area Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - RX District Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">WEEK + STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM - Enriches flash sales with store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">HIERARCHY + Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Inner Join on NODEVALUE = PRCTR - Filters stores by hierarchy membership (CORE_RET)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 + COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR = PRCTR AND ZZWEEK = ZWEEK - Adds comparability flags</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 + COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR = PRCTR AND ZZWEEK = ZWEEK - Adds comparability flags</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field: CAL_RX_CNT_NS + CAL_RX_CNT_RE + (CAL_RX_CNT_GE84_NS + CAL_RX_CNT_GE84_RE) * 2 - Scripts 90 as 3 calculation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field: IF(ISNULL(MAX(FS_COMP_WK, RX_COMP_WK)), '0', MAX(FS_COMP_WK, RX_COMP_WK)) - Derives final comparability flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field: RIGHTSTR(ZZWEEK, 2) - Extracts 2-digit week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field: CASE(CAL_COMP_FLAG, '1', '0000562075', '0', '0000562076', string(null)) - Assigns profit center based on comparability flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(EMP_REDUCTIONAMOUNT) grouped by dimensions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment with filter: PRCTR IN ('0000562075', '0000562076')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT + COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR = PRCTR - Enriches employee discount with store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS + Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Union - Merges flash sales data with employee discount data; null values for measures not present in each branch</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Profit Center Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1 + PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR = PRCTR - Adds profit center text description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(FS_SALESAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(REDUCTIONAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(RX_SALESAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_FS_UNITS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_RX_CNT_GE84_NS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_RX_CNT_GE84_RE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_SCRIPTS_90AS3)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_RX_CNT_NS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_RX_CNT_RE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(EMP_REDUCTIONAMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: MAX(RX_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: MAX(FS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: MAX(SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CVD_AMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation: SUM(CAL_CVD_UNITS)</td>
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
<td style="padding:8px;border:1px solid #ddd;">15 calculation nodes (6 Projection, 5 Join, 1 Aggregation, 1 Union, 1 Projection with calculated attributes, 1 final Aggregation output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">7 distinct base calculation views (CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 used twice, CV_BASE_MD_CEPCT_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">6 joins total: 4 Left Outer Joins (WEEK on CAL_WEEK_ENDING_DATE = ZRWENDDATE; Join_6 on RETAILSTOREID = STRNUM; COMP_FLG on PRCTR = PRCTR AND ZZWEEK = ZWEEK; Join_4 on PRCTR = PRCTR; Join_5 on PRCTR = PRCTR), 1 Inner Join (Join_3 on NODEVALUE = PRCTR), 1 Union (Union_1 merging CALCULATIONS and Join_4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">15 intermediate calculation view nodes; no explicit HANA temp tables or cached result sets; intermediate results flow through calculation nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregation expressions in output: 12 SUM (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_CVD_UNITS), 3 MAX (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP); 1 intermediate aggregation node (EMPLOYEE_DISCOUNT) with SUM and MAX aggregations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">4 calculated view attributes (CAL_WEEK_ENDING_DATE using date arithmetic and string functions, CAL_SCRIPTS_90AS3 using arithmetic operations, CAL_COMP_FLAG using conditional logic, CAL_WEEK_NUMBER using string extraction, CAL_PRCTR using CASE statement); 5 filter conditions (FLASH: store ID range and date range; COMP_FLAG: version filter; HIERARCHY: pattern match and date filter; COMP_NONCOMP_STORE_ATTR: profit center IN list)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">3 conditional expressions (CAL_COMP_FLAG: IF/ISNULL/MAX logic; CAL_PRCTR: CASE statement with 3 branches; HIERARCHY filter: match pattern condition); 5 filter predicates across projection nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-branch workflow with 2 parallel processing paths (main flash sales path through CALCULATIONS and employee discount path through EMPLOYEE_DISCOUNT) merging via Union_1; 15 sequential/parallel calculation nodes; 5 input variables controlling execution (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO); 3 scalar function dependencies for variable derivation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">enforceSqlExecution="true" pushes execution to SQL engine; left outer joins preserve all flash sales records; inner join on hierarchy filters early in pipeline; aggregation of employee discounts before union reduces row count; variable-driven timestamp and date range filtering at source; no explicit partitioning or indexing visible in view definition; calculation engine used for calculated attributes; join engine used for join operations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in view definition; volume controlled by date range variables (IP_WEEK_ENDING_FROM to IP_WEEK_ENDING_TO) and store ID range filter; timestamp filters (IP_UPD_TIMESTAMP_FROM to IP_UPD_TIMESTAMP_TO) enable incremental/delta processing</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">7 base calculation view dependencies (CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Base.Text schemas); 3 scalar function dependencies (CVS_FRIP.Composite.Master::SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) for variable derivation; 2 variable mappings to base view (IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO mapped to CV_BASE_FIN_FLASH_SALES_CAR); no ABAP routines, function modules, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">72</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs 52 fields including 26 attributes (MANDT, RETAILSTOREID, PRCTR, BUSINESSDAYDATE, ZZWEEK, ZRYEAR, ZRPERIOD, ZRYRP, CAL_WEEK_ENDING_DATE, FS_COMP_WK, RX_COMP_WK, EMERG_MKT_IND, REP_MKT_CODE, REP_MKT_DESC, CAL_COMP_FLAG, DIVISION_CODE, DIVISION_DESC, REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, ZRWENDDATE, ZRWSTRTDATE, CAL_WEEK_NUMBER, CITY, STATE, PROFIT_CENTER_TEXT, FS_OPEN_DAT, RX_OPEN_DAT, ZZ_UPD_TIMESTAMP, TRANSCURRENCY, AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE) and 15 measures (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, CVD_AMOUNT, CAL_CVD_UNITS).</li>
<li>The view supports weekly flash sales reporting by aggregating front store sales, pharmacy sales, prescription counts, employee discounts, and CVD metrics with retail calendar dimensions (week, period, year), store geographic attributes (division, region, district, area, city, state), and comparability flags (FS_COMP_WK, RX_COMP_WK, CAL_COMP_FLAG) to enable period-over-period and store-level performance analysis.</li>
<li>Business goals served include operational monitoring of retail store performance, financial reporting of sales and discounts, pharmacy script tracking (90-day-as-3 calculations), and comparability analysis for like-for-like store comparisons; the view filters to core retail hierarchy (CORE_RET) and excludes specific store ID ranges to focus on relevant retail locations.</li>
<li>The output is consumed as a HANA Calculation View with reportingEnabled visibility, accessible via SQL queries, SAP Analytics Cloud, BusinessObjects, BEx Analyzer/Analysis for Office, or OData/CDS views for embedded analytics and dashboards.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.3984 USD
