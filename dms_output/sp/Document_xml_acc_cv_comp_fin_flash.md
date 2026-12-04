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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-04</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - Aggregates front store and pharmacy sales data with retail calendar, store attributes, hierarchy, and comparability flags to support weekly flash reporting for retail operations.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a HANA Calculation View designed to consolidate weekly flash sales data for retail stores, combining front store (FS) and pharmacy (RX) sales metrics with retail calendar dimensions, store attributes, hierarchical filtering, and comparability flags. The view supports weekly flash reporting by filtering stores based on hierarchy membership, applying date range parameters, and enriching sales data with organizational dimensions including division, region, district, and profit center descriptive text.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a tree-based aggregation pattern with multiple projection and join nodes. The flow begins with the FLASH projection node sourcing from CV_BASE_FIN_FLASH_SALES_CAR, joins with RETAIL_CALENDAR to derive week-ending dates, enriches with STORE_ATTR for organizational dimensions, filters through HIERARCHY to include only CORE_RET stores, joins with COMP_FLAG to add comparability indicators, performs calculated field derivations in CALCULATIONS, aggregates employee discount data in EMPLOYEE_DISCOUNT, unions both datasets, and finally joins with PROFIT_CENTER_TEXT to add profit center descriptions.

<b>Key Components:</b> The view consists of 15 calculation nodes including 7 Projection nodes (FLASH, RETAIL_CALENDAR, COMP_FLAG, HIERARCHY, STORE_ATTR, COMP_NONCOMP_STORE_ATTR, PROFIT_CENTER_TEXT), 5 Join nodes (WEEK as left outer join, Join_6 as left outer join, Join_3 as inner join, COMP_FLG as left outer join, Join_4 as left outer join, Join_5 as left outer join), 1 Aggregation node (EMPLOYEE_DISCOUNT), 1 Union node (Union_1), and 1 Calculation node (CALCULATIONS) for derived fields. Source calculation views include CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4, and CV_BASE_MD_CEPCT_S4. The view exposes 52 attributes and 15 measures in the logical model.

<b>Dependencies & Performance:</b> The view depends on two scalar functions (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) for input variable derivation. Five input parameters control execution: IP_VERSION (derived from SFN_ACTUALS_COMP_FLAG), IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO (derived from scalar functions with input-enabled overrides), IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO (with default values for timestamp filtering). Performance optimization includes filter pushdown in FLASH node excluding store range 0000020000-0000024999 and date range filtering, hierarchy filtering with pattern matching on PARNODE containing CORE_RET and HRYVALTO = 99991231, and aggregation at the employee discount level before union. The enforceSqlExecution attribute is set to true, forcing SQL engine execution.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection Filter by Store Range and Date
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_RCALWEEK_S4
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RETAIL_CALENDAR Projection
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Left Outer Join on Week Ending Date
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_ATTR Projection
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer Join on Store ID
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_HRRP_NODE_S4
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
HIERARCHY Projection Filter CORE_RET
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 Inner Join on Profit Center
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_COMPFL_S4
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLAG Projection Filter by Version
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG Left Outer Join on Profit Center and Week
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection with Derived Fields
</div>
<div style="grid-column:5; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:5; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation Node
</div>
<div style="grid-column:4; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4 Comp NonComp Store
</div>
<div style="grid-column:2; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_NONCOMP_STORE_ATTR Projection
</div>
<div style="grid-column:1; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer Join on Profit Center
</div>
<div style="grid-column:2; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 Combine Sales and Employee Discount
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_CEPCT_S4
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
PROFIT_CENTER_TEXT Projection
</div>
<div style="grid-column:7; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer Join on Profit Center
</div>
<div style="grid-column:6; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1 / PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field using SQL formula: REPLACE(TO_CHAR(add_days(TO_DATE(BUSINESSDAYDATE),5-replace(weekday(TO_DATE(BUSINESSDAYDATE)),6,-1))),'-','')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK / RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field using formula: IF(ISNULL(MAX(FS_COMP_WK,RX_COMP_WK)),'0',MAX(FS_COMP_WK,RX_COMP_WK))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field using formula: RIGHTSTR(ZZWEEK,2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS / CAL_RX_CNT_RE / CAL_RX_CNT_GE84_NS / CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field using formula: CAL_RX_CNT_NS+CAL_RX_CNT_RE+(CAL_RX_CNT_GE84_NS+CAL_RX_CNT_GE84_RE)*2</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with MAX aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping with SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated field using CASE formula: CASE(CAL_COMP_FLAG,'1','0000562075','0','0000562076',string(null))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH / RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE / ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on CAL_WEEK_ENDING_DATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">WEEK / STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID_CAR / STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on RETAILSTOREID</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">HIERARCHY / Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE / PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Inner join on PRCTR (NODEVALUE = PRCTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK / RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 / COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR / ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on PRCTR and ZZWEEK (ZWEEK)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT / COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR / PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Left outer join on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS / Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">All Fields</td>
<td style="padding:8px;border:1px solid #ddd;">Union of sales data from CALCULATIONS and employee discount data from Join_4; null values for non-matching fields in each branch</td>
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
<td style="padding:8px;border:1px solid #ddd;">15 calculation nodes (7 Projection, 5 Join, 1 Aggregation, 1 Union, 1 Calculation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct source calculation views: CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 (used twice), CV_BASE_MD_CEPCT_S4</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">6 joins total: 5 Left Outer joins (WEEK on CAL_WEEK_ENDING_DATE, Join_6 on RETAILSTOREID, COMP_FLG on PRCTR and ZZWEEK, Join_4 on PRCTR, Join_5 on PRCTR) and 1 Inner join (Join_3 on PRCTR/NODEVALUE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate ADSOs or temp tables; intermediate result sets exist at each calculation node but are not persisted</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 measures with aggregation: 12 SUM aggregations (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_CVD_UNITS) and 3 MAX aggregations (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">7 projection nodes with field selection; 4 calculated fields (CAL_WEEK_ENDING_DATE, CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER, CAL_PRCTR); 3 filter conditions in projection nodes (FLASH: store range and date filter, COMP_FLAG: version filter, HIERARCHY: PARNODE pattern and HRYVALTO filter, COMP_NONCOMP_STORE_ATTR: PRCTR IN filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">3 conditional expressions: CAL_COMP_FLAG uses IF with ISNULL and MAX functions, CAL_PRCTR uses CASE with 3 conditions, CAL_WEEK_ENDING_DATE uses date manipulation with weekday replacement logic</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-branch workflow with 2 parallel processing paths (sales data and employee discount) merged via union; 6 dependent calculation views; 3 scalar functions for variable derivation; 5 input parameters with 2 variable mappings to child views</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">enforceSqlExecution=true forces SQL engine; filter pushdown at FLASH node (store range and date); hierarchy filter with pattern matching; inner join for mandatory hierarchy membership; aggregation before union reduces data volume; no explicit partitioning or indexing defined; relies on underlying base view optimization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly defined; volume depends on date range parameters (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) and timestamp filters (IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO); store range filter excludes 5000 stores (20000-24999)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 scalar function dependencies (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) for variable derivation; 6 calculation view dependencies across 4 functional areas (FI, Master, Text); no ABAP routines or external function modules; no SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">72</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Sensitive Classification</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Store Identifier - may be considered sensitive in combination with sales data for competitive intelligence purposes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Geographic Location - PII when combined with other identifiers</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Geographic Location - PII when combined with other identifiers</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a consolidated weekly flash sales dataset with 52 attributes and 15 measures, including front store sales amounts, pharmacy sales amounts, discount amounts (regular and employee), unit counts, prescription counts (new and refill, including 84-day scripts), and calculated 90-day-as-3 script metrics.</li>
<li>Outputs support weekly flash reporting for retail operations by providing store-level and aggregated sales performance metrics enriched with organizational dimensions (division, area, region, district), comparability flags (FS_COMP_WK, RX_COMP_WK, CAL_COMP_FLAG), retail calendar attributes (week, year, period), and profit center descriptive text.</li>
<li>The view is enabled for reporting consumption (visibility="reportingEnabled") and can be consumed via SAP Analytics Cloud, BEx Analyzer, Analysis for Office, BusinessObjects, or direct SQL queries from HANA-based reporting tools; the aggregation view type supports drill-down analysis across hierarchical dimensions.</li>
<li>Key business alignment includes tracking comparable store sales performance, monitoring front store and pharmacy sales separately, analyzing employee discount impact, and supporting weekly flash reporting cycles with parameterized date ranges and version control for actuals vs. plan comparisons.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.1234 USD
