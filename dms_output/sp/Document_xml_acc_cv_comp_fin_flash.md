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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - aggregates front store and pharmacy sales data with retail calendar, store attributes, hierarchy, comp flags, and profit center text for weekly flash reporting.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a HANA Calculation View that consolidates weekly flash sales data for retail stores, combining front store (FS) and pharmacy (RX) sales metrics with retail calendar dimensions, store attributes, hierarchy filters, comparability flags, and profit center descriptions. The view supports weekly flash reporting for both comparable and non-comparable stores, calculating derived metrics such as scripts 90as3, week ending dates, and comp flags while filtering for core retail stores and applying parameterized date ranges and version controls.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a tree-based design with 17 calculation nodes organized in a hierarchical flow: starting from base projection nodes (FLASH, RETAIL_CALENDAR, COMP_FLAG, HIERARCHY, STORE_ATTR, COMP_NONCOMP_STORE_ATTR, PROFIT_CENTER_TEXT), progressing through multiple join operations (WEEK, Join_6, Join_3, COMP_FLG, Join_4, Join_5), an aggregation node (EMPLOYEE_DISCOUNT), a union node (Union_1), and a final projection node (CALCULATIONS) before reaching the aggregation output layer. The flow enriches flash sales data with calendar, store, hierarchy, and text attributes through left outer and inner joins, aggregates employee discount data separately, unions the two streams, and joins with profit center text to produce the final result set.

<b>Key Components:</b> The view references 7 base calculation views: CV_BASE_FIN_FLASH_SALES_CAR (source flash sales data), CV_BASE_MD_RCALWEEK_S4 (retail calendar), CV_BASE_MD_COMPFL_S4 (comp flags), CV_BASE_MD_HRRP_NODE_S4 (hierarchy nodes), CV_BASE_MD_SRPACT_S4 (store attributes, used twice with different filters), and CV_BASE_MD_CEPCT_S4 (profit center text). The view contains 5 input variables: IP_VERSION (scalar function-derived version), IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO (scalar function-derived date range), IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO (update timestamp filters). Key nodes include 7 projection views with filters and calculated columns, 5 join views (4 left outer, 1 inner), 1 aggregation view with CASE-based calculated column, and 1 union view combining main sales data with aggregated employee discount data.

<b>Dependencies & Performance:</b> The view depends on 2 scalar functions (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) for variable derivation and 7 base calculation views across CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, and CVS_FRIP.Base.Text schemas. Performance optimizations include filter pushdown at projection nodes (FLASH filters by store ID range and business day date, COMP_FLAG filters by version, HIERARCHY filters by parent node pattern and validity date, COMP_NONCOMP_STORE_ATTR filters by specific profit centers), calculated columns for week ending date derivation and comp flag logic, aggregation with MAX functions for timestamp fields, and a union operation to combine transactional sales with aggregated employee discount data. The view enforces SQL execution and uses Column Engine expression language for calculated attributes.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection (Filter & Calculate Week Ending)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Join (Left Outer with RETAIL_CALENDAR)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (Left Outer with STORE_ATTR)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 (Inner Join with HIERARCHY)
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG (Left Outer Join with COMP_FLAG)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection (Derive Metrics)
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (Union Main Sales & Employee Discount)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (Left Outer with PROFIT_CENTER_TEXT)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation Output
</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Client field propagated through all joins</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Store ID from flash sales, renamed from RETAILSTOREID_CAR in FLASH projection, used for joins with STORE_ATTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit Center from store attributes, used for join with HIERARCHY and PROFIT_CENTER_TEXT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business day date filtered by IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO parameters</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - Calculated as REPLACE(TO_CHAR(add_days(TO_DATE(BUSINESSDAYDATE),5-replace(weekday(TO_DATE(BUSINESSDAYDATE)),6,-1))),'-','') to derive week ending date, used for join with RETAIL_CALENDAR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail week number from calendar, used for join with COMP_FLAG</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail year from calendar</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail period from calendar</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail year/period from calendar</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail week end date from calendar</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail week start date from calendar</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store comp flag filtered by IP_VERSION parameter, joined on PRCTR and ZZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy comp flag filtered by IP_VERSION parameter, joined on PRCTR and ZZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(ISNULL(MAX(FS_COMP_WK,RX_COMP_WK)),'0',MAX(FS_COMP_WK,RX_COMP_WK)) to derive overall comp flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - RIGHTSTR(ZZWEEK,2) to extract 2-digit week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Emerging market indicator from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Report market code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Report market description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX division code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX area code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX region code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX district code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - City from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - State from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store open date from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy open date from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store sales amount, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store discount amount, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy sales amount, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store units, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX count GE84 new scripts, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX count GE84 refill, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX count new scripts, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX count refill, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_RX_CNT_NS+CAL_RX_CNT_RE+(CAL_RX_CNT_GE84_NS+CAL_RX_CNT_GE84_RE)*2 to calculate scripts 90as3, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Employee discount amount, aggregated separately in EMPLOYEE_DISCOUNT node with SUM and unioned with main sales data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - CVD amount, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - CVD units, aggregated with SUM in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - RX update timestamp filtered by IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO, aggregated with MAX in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - FS update timestamp filtered by IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO, aggregated with MAX in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Scripts update timestamp filtered by IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO, aggregated with MAX in output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit center description from text view, joined on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CASE(CAL_COMP_FLAG,'1','0000562075','0','0000562076',string(null)) to derive profit center for employee discount based on comp flag</td>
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
<td style="padding:8px;border:1px solid #ddd;">17 calculation view nodes (7 Projection, 5 Join, 1 Aggregation, 1 Union, 1 final Projection with calculations, 1 Aggregation output, 1 logical model)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">7 distinct base calculation views: CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 (used twice with different filters), CV_BASE_MD_CEPCT_S4</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">5 joins total: 4 Left Outer joins (WEEK with RETAIL_CALENDAR on CAL_WEEK_ENDING_DATE, Join_6 with STORE_ATTR on RETAILSTOREID, COMP_FLG with COMP_FLAG on PRCTR and ZZWEEK, Join_4 with COMP_NONCOMP_STORE_ATTR on PRCTR, Join_5 with PROFIT_CENTER_TEXT on PRCTR), 1 Inner join (Join_3 with HIERARCHY on PRCTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate ADSOs or temp tables; all processing occurs in-memory through calculation view nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">13 aggregation measures in output: 10 SUM aggregations (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_CVD_UNITS), 3 MAX aggregations (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP); 1 aggregation node (EMPLOYEE_DISCOUNT) with SUM and MAX functions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">5 calculated view attributes: CAL_WEEK_ENDING_DATE (date calculation with add_days, weekday, replace functions), CAL_SCRIPTS_90AS3 (arithmetic formula), CAL_COMP_FLAG (IF/ISNULL/MAX logic), CAL_WEEK_NUMBER (RIGHTSTR function), CAL_PRCTR (CASE statement); 4 filter conditions in projection nodes (FLASH filters by store ID range and date parameters, COMP_FLAG filters by version parameter, HIERARCHY filters by parent node pattern and validity date, COMP_NONCOMP_STORE_ATTR filters by profit center values)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 conditional constructs: 4 filter expressions (FLASH: (RETAILSTOREID_CAR<'0000020000' or RETAILSTOREID_CAR>'0000024999') AND (BUSINESSDAYDATE>=IP_WEEK_ENDING_FROM AND BUSINESSDAYDATE<=IP_WEEK_ENDING_TO); COMP_FLAG: COMP_VER=IP_VERSION; HIERARCHY: match(PARNODE,'*CORE_RET*') AND HRYVALTO='99991231'; COMP_NONCOMP_STORE_ATTR: PRCTR IN ('0000562075','0000562076')), 1 IF/ISNULL conditional (CAL_COMP_FLAG), 1 CASE statement (CAL_PRCTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Complex multi-branch workflow: main sales branch (FLASH → WEEK → Join_6 → Join_3 → COMP_FLG → CALCULATIONS) and employee discount branch (CALCULATIONS → EMPLOYEE_DISCOUNT → Join_4) converge at Union_1, then join with PROFIT_CENTER_TEXT at Join_5 before final aggregation output; 5 input variables with 2 scalar function derivations; 2 variable mappings to base view CV_BASE_FIN_FLASH_SALES_CAR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Enforces SQL execution (enforceSqlExecution="true"); uses Column Engine expression language for calculated attributes; filter pushdown at projection nodes reduces data volume early; left outer joins preserve main sales data while enriching with dimensional attributes; inner join with HIERARCHY enforces core retail store filter; aggregation node pre-aggregates employee discount data before union; cardinality hints specified on joins (CN_1, C1_N) guide optimizer; no explicit partitioning or indexing defined at view level</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified; volume controlled by input parameters (IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO) and filters (store ID range, hierarchy parent node, comp version, profit center values)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 scalar function dependencies (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) in CVS_FRIP.Composite.Master schema for variable derivation; 7 base calculation view dependencies across 3 schemas (CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Base.Text); no ABAP routines, BW variables, or SDA connections; cross-client mode enabled (defaultClient="crossClient")</td>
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
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location Data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location Data</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs a comprehensive weekly flash sales dataset with 52 fields including 26 dimensional attributes (client, store ID, profit center, business day date, retail calendar dimensions, comp flags, store hierarchy attributes, geographic location, open dates, timestamps, currency) and 13 aggregated measures (front store sales amount and units, pharmacy sales amount and script counts, employee discount amount, CVD amount and units, update timestamps).</li>
<li>The output supports weekly flash reporting for retail stores by providing both comparable and non-comparable store data with derived metrics such as scripts 90as3 calculation and comp flag determination, enabling business users to analyze front store and pharmacy performance across division, region, district, and area hierarchies filtered by core retail stores and parameterized date ranges.</li>
<li>The view is consumed through SAP HANA SQL queries, BEx Analyzer, Analysis for Office, or SAP Analytics Cloud dashboards, with the aggregation output layer enabling drill-down analysis by store, profit center, retail calendar dimensions, and organizational hierarchies while supporting real-time reporting through enforced SQL execution and Column Engine optimization.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.8324 USD
