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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - Aggregates front store and pharmacy sales data with retail calendar, store attributes, profit center hierarchy, and comp/non-comp store flags for weekly flash reporting</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a HANA Calculation View that consolidates weekly flash sales data for retail stores by integrating front store sales, pharmacy sales, prescription counts, and employee discounts with retail calendar dimensions, store attributes, profit center hierarchies, and comp/non-comp flags. The view supports weekly flash reporting for CAR (retail stores) by filtering out specific store ID ranges, joining multiple master data sources, calculating derived metrics such as scripts 90as3 and comp flags, and unioning actual store data with aggregated employee discount records assigned to special profit centers.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture starting with a Projection node (FLASH) that filters and calculates week ending dates from the base flash sales view, followed by a left outer join (WEEK) with retail calendar master data, then an inner join (Join_3) with profit center hierarchy to restrict to CORE_RET nodes, a left outer join (COMP_FLG) with comp flag master data, a Projection node (CALCULATIONS) that derives scripts 90as3 and comp flag logic, an Aggregation node (EMPLOYEE_DISCOUNT) that summarizes employee discounts and assigns them to special profit centers based on comp flag, a Union node (Union_1) that combines actual store transactions with aggregated employee discount records, and finally a left outer join (Join_5) with profit center text to enrich the output.

<b>Key Components:</b> The view references seven base calculation views: CV_BASE_FIN_FLASH_SALES_CAR (transactional flash sales data), CV_BASE_MD_RCALWEEK_S4 (retail calendar week master data), CV_BASE_MD_COMPFL_S4 (comp/non-comp flag master data), CV_BASE_MD_HRRP_NODE_S4 (profit center hierarchy nodes), CV_BASE_MD_SRPACT_S4 (store attributes master data used twice with different filters), and CV_BASE_MD_CEPCT_S4 (profit center text descriptions). Key calculation nodes include FLASH (Projection with filter and calculated week ending date), WEEK (left outer join on week ending date), Join_3 (inner join on profit center to hierarchy), COMP_FLG (left outer join on profit center and week), CALCULATIONS (Projection with three calculated attributes: CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER), EMPLOYEE_DISCOUNT (Aggregation with calculated CAL_PRCTR using CASE logic), COMP_NONCOMP_STORE_ATTR (Projection filtering profit centers 0000562075 and 0000562076), Join_4 (left outer join between employee discount aggregation and comp/non-comp store attributes), Union_1 (union of CALCULATIONS and Join_4 with constant null mappings for non-matching measures), PROFIT_CENTER_TEXT (Projection), and Join_5 (final left outer join on profit center).

<b>Dependencies & Performance:</b> The view depends on five input parameters (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO) with three using scalar function derivation rules (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE). Variable mappings pass IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO to the base flash sales view. Performance considerations include the filter on RETAILSTOREID_CAR excluding range 0000020000 to 0000024999, the filter on BUSINESSDAYDATE using input parameters, the inner join with hierarchy restricting to PARNODE matching '*CORE_RET*' and HRYVALTO='99991231', the left outer joins minimizing data loss while enriching dimensions, the union operation combining two distinct data flows with different cardinalities, and the aggregation node summarizing employee discounts by multiple dimensions before assignment to special profit centers. The view enforces SQL execution and uses cross-client mode.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection (Filter & Calculate Week Ending Date)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_RCALWEEK_S4 (Retail Calendar)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Left Outer Join (on Week Ending Date)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4 (Store Attributes)
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer Join (on Store ID)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_HRRP_NODE_S4 (Hierarchy Filter CORE_RET)
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 Inner Join (on Profit Center to Hierarchy)
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_COMPFL_S4 (Comp Flag Filter by Version)
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG Left Outer Join (on Profit Center & Week)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection (Derive Scripts 90as3, Comp Flag, Week Number)
</div>
<div style="grid-column:5; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation (Assign Special Profit Centers)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4 (Comp/Non-Comp Store Filter)
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer Join (on Profit Center)
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (Combine Store Transactions & Employee Discounts)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_CEPCT_S4 (Profit Center Text)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer Join (on Profit Center)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping from union output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping from union output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping from union output, used as join key to PROFIT_CENTER_TEXT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR - enriches output with profit center description from CV_BASE_MD_CEPCT_S4</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated View Attribute - Formula: REPLACE(TO_CHAR(add_days(TO_DATE("BUSINESSDAYDATE"),5-replace(weekday(TO_DATE("BUSINESSDAYDATE")),6,-1))),'-','') - Derives week ending date by calculating the Saturday following the business day date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK Join</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE - enriches flash data with retail calendar week attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK Join</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK Join</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK Join</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM - enriches with store attributes including division, region, district, city, state, area, and RX hierarchy codes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">All Attributes</td>
<td style="padding:8px;border:1px solid #ddd;">HIERARCHY & Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE & PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Inner Join on NODEVALUE = PRCTR - filters to only profit centers in CORE_RET hierarchy where PARNODE matches '*CORE_RET*' and HRYVALTO='99991231'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG Join</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and ZZWEEK = ZWEEK - enriches with comp/non-comp flags filtered by COMP_VER = IP_VERSION parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG Join</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and ZZWEEK = ZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated View Attribute - Formula: "CAL_RX_CNT_NS"+"CAL_RX_CNT_RE"+("CAL_RX_CNT_GE84_NS"+"CAL_RX_CNT_GE84_RE")*2 - Derives scripts 90as3 metric by summing new and refill counts plus double-weighted 84+ day counts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated View Attribute - Formula: IF(ISNULL(MAX("FS_COMP_WK","RX_COMP_WK")),'0',MAX("FS_COMP_WK","RX_COMP_WK")) - Derives overall comp flag by taking maximum of FS and RX comp flags, defaulting to '0' if both are null</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated View Attribute - Formula: RIGHTSTR("ZZWEEK",2) - Extracts last 2 characters of week identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated View Attribute - Formula: CASE("CAL_COMP_FLAG",'1','0000562075','0','0000562076',string(null)) - Assigns special profit center 0000562075 for comp stores (flag='1') and 0000562076 for non-comp stores (flag='0') in aggregated employee discount records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM aggregation type applied to employee discount amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX aggregation type applied to RX update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX aggregation type applied to FS update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX aggregation type applied to scripts update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR - enriches aggregated employee discount records with store attributes for special profit centers 0000562075 and 0000562076</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR - mapped to RETAILSTOREID in union output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value - combines actual store sales with employee discount records that have null sales amounts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input: direct mapping from CALCULATIONS; Second input (Join_4): constant null value</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Union - First input (CALCULATIONS): constant null value; Second input: direct mapping from Join_4 - employee discount amount only present in aggregated records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - SUM aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - MAX aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - MAX aggregation type applied in final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Base Measure - MAX aggregation type applied in final output</td>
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
<td style="padding:8px;border:1px solid #ddd;">15 calculation view nodes (FLASH, RETAIL_CALENDAR, WEEK, COMP_FLAG, HIERARCHY, STORE_ATTR, Join_6, Join_3, COMP_FLG, CALCULATIONS, EMPLOYEE_DISCOUNT, COMP_NONCOMP_STORE_ATTR, Join_4, Union_1, PROFIT_CENTER_TEXT, Join_5)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">7 distinct base calculation views (CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 used twice with different filters, CV_BASE_MD_CEPCT_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">6 join nodes - WEEK (Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE), Join_6 (Left Outer Join on RETAILSTOREID = STRNUM), Join_3 (Inner Join on NODEVALUE = PRCTR), COMP_FLG (Left Outer Join on PRCTR and ZZWEEK = ZWEEK), Join_4 (Left Outer Join on PRCTR), Join_5 (Left Outer Join on PRCTR). Join types: 5 Left Outer Joins, 1 Inner Join</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 explicit intermediate ADSOs or temp tables; calculation view uses in-memory intermediate result sets between nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">1 aggregation node (EMPLOYEE_DISCOUNT) with 4 aggregated measures: EMP_REDUCTIONAMOUNT (SUM), RX_UPD_TIMESTAMP (MAX), FS_UPD_TIMESTAMP (MAX), SCRIPTS_UPD_TIMESTAMP (MAX). Final output applies SUM aggregation to 12 measures and MAX aggregation to 3 timestamp measures</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">10 projection nodes with filters and calculated attributes: FLASH (1 calculated attribute CAL_WEEK_ENDING_DATE, filter on RETAILSTOREID_CAR and BUSINESSDAYDATE), RETAIL_CALENDAR (no filter), COMP_FLAG (filter on COMP_VER), HIERARCHY (filter on PARNODE and HRYVALTO), STORE_ATTR (no filter), CALCULATIONS (3 calculated attributes: CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER), EMPLOYEE_DISCOUNT (1 calculated attribute CAL_PRCTR), COMP_NONCOMP_STORE_ATTR (filter on PRCTR IN 0000562075, 0000562076), PROFIT_CENTER_TEXT (no filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">3 conditional expressions: CAL_COMP_FLAG uses IF/ISNULL/MAX logic to determine comp flag, CAL_PRCTR uses CASE statement with 3 conditions to assign special profit centers based on comp flag value, FLASH filter uses compound OR/AND logic for store ID range exclusion and date range inclusion</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 union operation combining 2 distinct data flows (actual store transactions from CALCULATIONS and aggregated employee discount records from Join_4), 6 join operations cascading through multiple enrichment layers, 1 aggregation layer, 5 input parameters with 3 using scalar function derivation rules, 2 variable mappings to base view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforces SQL execution (enforceSqlExecution="true"), uses cross-client mode (defaultClient="crossClient"), no explicit partitioning or indexing defined in view metadata, filters applied early at FLASH projection level to reduce data volume (store ID range exclusion and date range filter using input parameters), inner join with hierarchy restricts dataset to CORE_RET profit centers, left outer joins preserve all records from left side while enriching with master data, aggregation node reduces cardinality before union operation, HANA Calculation Engine processes view logic</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in view metadata; volume controlled by input parameters IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO filtering BUSINESSDAYDATE range, and IP_UPD_TIMESTAMP_FROM/TO filtering update timestamps in base view; store ID filter excludes range 0000020000 to 0000024999</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 scalar function dependencies (CVS_FRIP.Composite.Master::SFN_ACTUALS_COMP_FLAG for IP_VERSION derivation, CVS_FRIP.Composite.Master::SFN_CURRENT_WEEK_START_DATE for IP_WEEK_ENDING_FROM derivation, CVS_FRIP.Composite.Master::SFN_CURRENT_WEEK_END_DATE for IP_WEEK_ENDING_TO derivation), 7 calculation view dependencies across 4 HANA schemas (CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Base.Text), 2 variable mappings passing parameters to base flash sales view, no ABAP routines or function modules, no SDA connections evident</td>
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
<li>The final output is an aggregation view exposing 52 attributes and 15 measures for weekly flash sales reporting, including store identifiers (RETAILSTOREID, PRCTR), retail calendar dimensions (ZZWEEK, ZRYEAR, ZRPERIOD, ZRYRP, CAL_WEEK_ENDING_DATE, CAL_WEEK_NUMBER), store hierarchy attributes (DIVISION_CODE, REGION_CODE, DISTRICT_CODE, AREA_CODE, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE), geographic attributes (CITY, STATE), comp/non-comp flags (FS_COMP_WK, RX_COMP_WK, CAL_COMP_FLAG), and measures for front store sales (FS_SALESAMOUNT, REDUCTIONAMOUNT, CAL_FS_UNITS), pharmacy sales (RX_SALESAMOUNT, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3), employee discounts (EMP_REDUCTIONAMOUNT), CVD metrics (CVD_AMOUNT, CAL_CVD_UNITS), and update timestamps (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP).</li>
<li>The view supports weekly flash sales analysis for retail stores by providing a unified dataset that combines actual store-level transactions with aggregated employee discount records assigned to special comp/non-comp profit centers, enabling business users to analyze front store and pharmacy performance trends across multiple organizational hierarchies (division, region, district, area) and compare comp vs. non-comp store performance.</li>
<li>The output is designed for consumption by SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or direct SQL queries against the HANA calculation view, supporting weekly flash reporting dashboards and ad-hoc analysis with drill-down capabilities by store, time period, geography, and organizational hierarchy.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2437 USD
