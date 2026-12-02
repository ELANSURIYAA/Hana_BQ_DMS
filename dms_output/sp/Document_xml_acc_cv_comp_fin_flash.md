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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - Aggregates front store and pharmacy sales data with retail calendar, store attributes, comp flags, and hierarchy filters for weekly flash reporting.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a HANA Calculation View that consolidates weekly flash sales data for retail stores, integrating front store sales, pharmacy sales, prescription counts, and employee discounts with retail calendar dimensions, store attributes, comp flags, and organizational hierarchy filters. The view supports weekly flash reporting by combining transactional sales data with master data to provide comprehensive sales metrics across divisions, regions, districts, and stores, filtered by version and date range parameters.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a tree-based aggregation pattern with 16 calculation nodes organized in a multi-branch flow. The primary branch processes flash sales data through projection, calendar join, store attribute join, hierarchy filter, and comp flag join before calculating derived metrics. A secondary branch handles employee discount aggregation separately, and both branches merge via union before final profit center text enrichment and output aggregation.

<b>Key Components:</b> The view consists of 7 Projection nodes (FLASH, RETAIL_CALENDAR, COMP_FLAG, HIERARCHY, STORE_ATTR, COMP_NONCOMP_STORE_ATTR, PROFIT_CENTER_TEXT, CALCULATIONS), 5 Join nodes (WEEK, Join_6, Join_3, COMP_FLG, Join_4, Join_5), 1 Union node (Union_1), and 1 Aggregation node (EMPLOYEE_DISCOUNT). Source calculation views include CV_BASE_FIN_FLASH_SALES_CAR for transactional data, CV_BASE_MD_RCALWEEK_S4 for retail calendar, CV_BASE_MD_COMPFL_S4 for comp flags, CV_BASE_MD_HRRP_NODE_S4 for hierarchy, CV_BASE_MD_SRPACT_S4 for store attributes, and CV_BASE_MD_CEPCT_S4 for profit center text. Five input parameters control execution: IP_VERSION (version filter with scalar function derivation), IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO (date range with scalar function defaults), and IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO (timestamp filters).

<b>Dependencies & Performance:</b> The view depends on scalar functions SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, and SFN_CURRENT_WEEK_END_DATE for parameter derivation. Performance is optimized through filter pushdown in projection nodes (FLASH filters on RETAILSTOREID range and BUSINESSDAYDATE, COMP_FLAG filters on COMP_VER, HIERARCHY filters on PARNODE pattern and HRYVALTO, COMP_NONCOMP_STORE_ATTR filters on PRCTR values), left outer joins to preserve primary data when master data is missing, and aggregation at the EMPLOYEE_DISCOUNT node to pre-summarize discount amounts before union. The view uses COLUMN_ENGINE expression language for calculated attributes and supports cross-client execution with enforceSqlExecution enabled.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Left Outer Join
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer Join
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 Inner Join
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
HIERARCHY Projection
</div>
<div style="grid-column:5; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG Left Outer Join
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1
</div>
<div style="grid-column:10; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer Join
</div>
<div style="grid-column:11; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output Aggregation
</div>
<div style="grid-column:10; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_RCALWEEK_S4
</div>
<div style="grid-column:9; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RETAIL_CALENDAR Projection
</div>
<div style="grid-column:10; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:11; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_ATTR Projection
</div>
<div style="grid-column:10; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_COMPFL_S4
</div>
<div style="grid-column:9; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLAG Projection
</div>
<div style="grid-column:10; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_HRRP_NODE_S4
</div>
<div style="grid-column:11; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation
</div>
<div style="grid-column:10; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer Join
</div>
<div style="grid-column:9; grid-row:16; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_NONCOMP_STORE_ATTR Projection
</div>
<div style="grid-column:10; grid-row:17; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_MD_CEPCT_S4
</div>
<div style="grid-column:11; grid-row:18; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:19; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
PROFIT_CENTER_TEXT Projection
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Join key with PROFIT_CENTER_TEXT</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Left Outer Join on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: REPLACE(TO_CHAR(add_days(TO_DATE(BUSINESSDAYDATE),5-replace(weekday(TO_DATE(BUSINESSDAYDATE)),6,-1))),'-','')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: CAL_RX_CNT_NS+CAL_RX_CNT_RE+(CAL_RX_CNT_GE84_NS+CAL_RX_CNT_GE84_RE)*2</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: IF(ISNULL(MAX(FS_COMP_WK,RX_COMP_WK)),'0',MAX(FS_COMP_WK,RX_COMP_WK))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: RIGHTSTR(ZZWEEK,2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Field - Formula: CASE(CAL_COMP_FLAG,'1','0000562075','0','0000562076',string(null))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK, ZRYEAR, ZRPERIOD, ZRYRP, ZRWENDDATE, ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_CALENDAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK, ZRYEAR, ZRPERIOD, ZRYRP, ZRWENDDATE, ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on CAL_WEEK_ENDING_DATE = ZRWENDDATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, EMERG_MKT_IND, REP_MKT_CODE, REP_MKT_DESC, DIVISION_CODE, DIVISION_DESC, REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, CITY, STATE, FS_OPEN_DAT, RX_OPEN_DAT, AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, EMERG_MKT_IND, REP_MKT_CODE, REP_MKT_DESC, DIVISION_CODE, DIVISION_DESC, REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, CITY, STATE, FS_OPEN_DAT, RX_OPEN_DAT, AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on RETAILSTOREID = STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">All fields from Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6, HIERARCHY</td>
<td style="padding:8px;border:1px solid #ddd;">All fields</td>
<td style="padding:8px;border:1px solid #ddd;">Inner Join on PRCTR = NODEVALUE (filters to CORE_RET hierarchy nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR and ZZWEEK = ZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND, REP_MKT_CODE, REP_MKT_DESC, DIVISION_CODE, DIVISION_DESC, REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, CITY, STATE, STRNUM, AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND, REP_MKT_CODE, REP_MKT_DESC, DIVISION_CODE, DIVISION_DESC, REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, CITY, STATE, STRNUM, AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join on PRCTR (filtered to 0000562075 and 0000562076)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">All fields</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS, Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">All fields</td>
<td style="padding:8px;border:1px solid #ddd;">Union - CALCULATIONS branch has NULL EMP_REDUCTIONAMOUNT and actual sales measures; Join_4 branch has actual EMP_REDUCTIONAMOUNT and NULL sales measures</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Front Store Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Front Store Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Pharmacy Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Front Store Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Pharmacy Count GE84 New Script</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Pharmacy Count GE84 Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Pharmacy Count New Script</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Pharmacy Count Refill</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - Employee Discount Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - CVD Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: SUM - CVD Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: MAX - Pharmacy Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: MAX - Front Store Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation Type: MAX - Scripts Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with filter: (RETAILSTOREID&lt;'0000020000' or RETAILSTOREID > '0000024999') AND (BUSINESSDAYDATE>= IP_WEEK_ENDING_FROM AND BUSINESSDAYDATE &lt;= IP_WEEK_ENDING_TO)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER, FS_COMP_WK, RX_COMP_WK, ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER, FS_COMP_WK, RX_COMP_WK, ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with filter: COMP_VER = IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">HIERARCHY</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE, HRYVALTO, NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE, HRYVALTO, NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with filter: match(PARNODE,'*CORE_RET*') AND HRYVALTO ='99991231'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment with filter: PRCTR IN ('0000562075','0000562076')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit Center Description</td>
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
<td style="padding:8px;border:1px solid #ddd;">16 calculation nodes (7 Projection, 5 Join, 1 Union, 1 Aggregation, 1 Output Aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">7 distinct source calculation views (CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 referenced twice, CV_BASE_MD_CEPCT_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">6 joins total - 4 Left Outer Joins (WEEK on CAL_WEEK_ENDING_DATE, Join_6 on RETAILSTOREID, COMP_FLG on PRCTR and ZZWEEK, Join_4 on PRCTR, Join_5 on PRCTR), 1 Inner Join (Join_3 on PRCTR = NODEVALUE), 1 Referential Join (implicit in hierarchy filter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">1 intermediate aggregation result set (EMPLOYEE_DISCOUNT node) before union with main branch</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">14 aggregation expressions - 11 SUM (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_CVD_UNITS), 3 MAX (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">7 projection nodes with field selection and filtering, 4 calculated attributes (CAL_WEEK_ENDING_DATE with date formula, CAL_SCRIPTS_90AS3 with arithmetic expression, CAL_COMP_FLAG with conditional logic, CAL_WEEK_NUMBER with string function, CAL_PRCTR with CASE statement)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 conditional constructs - 4 filter conditions (FLASH: RETAILSTOREID range and BUSINESSDAYDATE range, COMP_FLAG: COMP_VER equality, HIERARCHY: PARNODE pattern match and HRYVALTO equality, COMP_NONCOMP_STORE_ATTR: PRCTR IN list), 2 calculated field conditions (CAL_COMP_FLAG: IF/ISNULL/MAX logic, CAL_PRCTR: CASE statement with 3 branches)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">2 parallel processing branches (main sales branch with 10 nodes, employee discount branch with 6 nodes) converging at Union_1, followed by profit center text enrichment and final aggregation - total 16 nodes in sequence</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Filter pushdown enabled in 4 projection nodes, Left Outer Joins preserve primary data while enriching with master data, EMPLOYEE_DISCOUNT aggregation pre-summarizes before union to reduce data volume, enforceSqlExecution=true forces SQL engine execution, COLUMN_ENGINE expression language for calculated attributes, cross-client execution enabled</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Parameterized date range filtering (IP_WEEK_ENDING_FROM to IP_WEEK_ENDING_TO) and timestamp filtering (IP_UPD_TIMESTAMP_FROM to IP_UPD_TIMESTAMP_TO) to control data volume, store ID range exclusion (20000-24999) to filter test stores</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 scalar function dependencies for parameter derivation (SFN_ACTUALS_COMP_FLAG for IP_VERSION, SFN_CURRENT_WEEK_START_DATE for IP_WEEK_ENDING_FROM, SFN_CURRENT_WEEK_END_DATE for IP_WEEK_ENDING_TO), 7 calculation view dependencies, variable mapping to 2 source view parameters (IP_UPD_TIMESTAMP_FROM and IP_UPD_TIMESTAMP_TO mapped to CV_BASE_FIN_FLASH_SALES_CAR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">78</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs a comprehensive weekly flash sales dataset with 52 fields including 26 attributes (client, store ID, profit center, business day date, retail calendar dimensions, comp flags, geographic hierarchy, store attributes) and 15 measures (front store sales amount, discount amount, pharmacy sales amount, front store units, pharmacy prescription counts by type, scripts 90as3, employee discount amount, CVD amount and units, update timestamps).</li>
<li>The output supports weekly flash reporting for retail operations by providing aggregated sales and pharmacy metrics at store, district, region, division, and market levels, enabling performance analysis across organizational hierarchies and time periods with comp store identification for year-over-year comparisons.</li>
<li>The view is consumed through SAP HANA SQL queries, BEx Analyzer, Analysis for Office, SAP Analytics Cloud, or BusinessObjects reports, with parameterized execution allowing users to specify version, date range, and timestamp filters for flexible reporting scenarios.</li>
<li>The dual-branch architecture separately handles regular store sales and employee discount allocations to virtual comp/non-comp stores (profit centers 0000562075 and 0000562076), then combines them via union to provide a complete picture of weekly flash performance including both actual store transactions and aggregated employee discount impacts.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.9876 USD
