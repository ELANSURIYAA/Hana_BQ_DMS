<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
    SAP BW HANA Calculation View Documentation - CV_COMP_FIN_FLASH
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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Flash Sales (CAR) - Aggregates front store and pharmacy sales data with retail calendar, store attributes, profit center hierarchy, and comp/non-comp flags for weekly flash reporting.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_FLASH is a composite HANA Calculation View designed to deliver weekly flash sales reporting for retail stores, integrating front store sales, pharmacy sales, employee discounts, and COVID-related amounts with retail calendar dimensions, store attributes, profit center hierarchies, and comparability flags. The view supports parameterized filtering by version, week ending date range, and update timestamps, enabling flexible reporting for business and technical stakeholders to analyze sales performance across divisions, regions, districts, and stores.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view orchestrates a multi-stage data flow beginning with the base flash sales fact table (CV_BASE_FIN_FLASH_SALES_CAR), which is filtered by retail store ID range and business day date, then joined with retail calendar master data (CV_BASE_MD_RCALWEEK_S4) to derive week-ending dates. The enriched dataset is subsequently joined with store attributes (CV_BASE_MD_SRPACT_S4), filtered through a profit center hierarchy (CV_BASE_MD_HRRP_NODE_S4) to include only core retail nodes, and augmented with comparability flags (CV_BASE_MD_COMPFL_S4) based on version and week. A parallel branch aggregates employee discount amounts and maps them to synthetic comp/non-comp profit centers (0000562075, 0000562076), which are then unioned with the main sales stream. Finally, profit center text descriptions (CV_BASE_MD_CEPCT_S4) are left-joined to produce the output aggregation layer.

<b>Key Components:</b> The view comprises 7 base Calculation Views (CV_BASE_FIN_FLASH_SALES_CAR for transactional sales, CV_BASE_MD_RCALWEEK_S4 for retail calendar, CV_BASE_MD_COMPFL_S4 for comparability flags, CV_BASE_MD_HRRP_NODE_S4 for profit center hierarchy, CV_BASE_MD_SRPACT_S4 for store attributes, CV_BASE_MD_CEPCT_S4 for profit center text), 5 input variables (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO) with scalar function derivation rules, 16 intermediate calculation nodes (Projection, Join, Union, Aggregation), 3 calculated view attributes (CAL_WEEK_ENDING_DATE, CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER, CAL_PRCTR), and 15 base measures including sales amounts, discount amounts, unit counts, and script counts.

<b>Dependencies & Performance:</b> The view depends on 2 scalar functions (SFN_ACTUALS_COMP_FLAG, SFN_CURRENT_WEEK_START_DATE, SFN_CURRENT_WEEK_END_DATE) from the CVS_FRIP.Composite.Master package for variable derivation, applies column-engine filter expressions on multiple projection nodes, leverages left outer joins to preserve transactional records when master data is missing, and enforces SQL execution mode (enforceSqlExecution="true") to optimize performance. The hierarchical filter on PARNODE using pattern matching ('*CORE_RET*') and the store ID range filter (excluding 20000-24999) reduce data volume early in the processing chain. The union operation combines actual store-level sales with aggregated employee discount records mapped to synthetic profit centers, ensuring complete coverage for reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - CV_BASE_FIN_FLASH_SALES_CAR
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLASH Projection - Filter Store ID & Date Range
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RETAIL_CALENDAR Projection - CV_BASE_MD_RCALWEEK_S4
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK Left Outer Join - Flash + Calendar
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
STORE_ATTR Projection - CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 Left Outer Join - Week + Store Attr
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
HIERARCHY Projection - CV_BASE_MD_HRRP_NODE_S4
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 Inner Join - Hierarchy + Join_6
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLAG Projection - CV_BASE_MD_COMPFL_S4
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_FLG Left Outer Join - Join_3 + Comp Flag
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CALCULATIONS Projection - Derive Metrics
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMPLOYEE_DISCOUNT Aggregation - Sum by Week
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMP_NONCOMP_STORE_ATTR Projection
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 Left Outer Join - Emp Disc + Store
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 - Combine Calculations + Join_4
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
PROFIT_CENTER_TEXT Projection
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 Left Outer Join - Union + PC Text
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Output Aggregation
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1:1 mapping from Union result</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Store ID from CALCULATIONS (RETAILSTOREID) or Join_4 (STRNUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit Center from store attributes or calculated synthetic PC (0000562075/0000562076)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business day date from flash sales source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail week number from calendar master</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail year from calendar master</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail period from calendar master</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail year/period concatenation from calendar master</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">FLASH Projection</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - REPLACE(TO_CHAR(add_days(TO_DATE(BUSINESSDAYDATE),5-replace(weekday(TO_DATE(BUSINESSDAYDATE)),6,-1))),'-','') - Calculates week ending Saturday</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store comparability flag filtered by IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy comparability flag filtered by IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Emerging market indicator from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Reporting market code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Reporting market description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS Projection</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK, RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - IF(ISNULL(MAX(FS_COMP_WK,RX_COMP_WK)),'0',MAX(FS_COMP_WK,RX_COMP_WK)) - Returns highest comp flag or 0</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - City from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - State from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store sales amount (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store discount amount (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy sales amount (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store units (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy count greater/equal 84 days new script (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy count greater/equal 84 days refill (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CAL_RX_CNT_NS+CAL_RX_CNT_RE+(CAL_RX_CNT_GE84_NS+CAL_RX_CNT_GE84_RE)*2 - Weighted script count (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy count new script (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy count refill (SUM aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Employee discount amount (SUM aggregation in output, NULL for CALCULATIONS branch, populated for Join_4 branch)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit center long text description via left outer join on PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store open date from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy open date from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy update timestamp (MAX aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front store update timestamp (MAX aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Scripts update timestamp (MAX aggregation in output)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - General update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area description from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - COVID amount (SUM aggregation in output, NULL for Join_4 branch)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_FLASH_SALES_CAR</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - COVID units (SUM aggregation in output, NULL for Join_4 branch)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy division code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy area code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy region code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy district code from store attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5 (Output)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS Projection</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - RIGHTSTR(ZZWEEK,2) - Extracts last 2 characters of week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">EMPLOYEE_DISCOUNT Aggregation</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CALCULATIONS Projection</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - CASE(CAL_COMP_FLAG,'1','0000562075','0','0000562076',string(null)) - Maps comp flag to synthetic profit center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">WEEK Join</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join - FLASH.CAL_WEEK_ENDING_DATE = RETAIL_CALENDAR.ZRWENDDATE</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join - WEEK.RETAILSTOREID_CAR = STORE_ATTR.STRNUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">NODEVALUE</td>
<td style="padding:8px;border:1px solid #ddd;">Inner Join - HIERARCHY.NODEVALUE = Join_6.PRCTR, filters to PARNODE matching '*CORE_RET*' and HRYVALTO='99991231'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COMP_FLG Join</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR, ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join - Join_3.PRCTR = COMP_FLAG.PRCTR AND Join_3.ZZWEEK = COMP_FLAG.ZWEEK, filtered by COMP_VER=IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_NONCOMP_STORE_ATTR</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join - EMPLOYEE_DISCOUNT.CAL_PRCTR = COMP_NONCOMP_STORE_ATTR.PRCTR, filtered to PRCTR IN ('0000562075','0000562076')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Left Outer Join - Union_1.PRCTR = PROFIT_CENTER_TEXT.PRCTR</td>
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
<td style="padding:8px;border:1px solid #ddd;">16 calculation nodes (7 Projection, 6 Join, 1 Union, 1 Aggregation, 1 final output Aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">7 distinct base calculation views (CV_BASE_FIN_FLASH_SALES_CAR, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4 referenced twice, CV_BASE_MD_CEPCT_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">6 joins total - 4 Left Outer Joins (WEEK, Join_6, COMP_FLG, Join_4, Join_5), 1 Inner Join (Join_3). Join types: Left Outer (cardinality CN_1) for dimension enrichment preserving fact records, Inner Join for hierarchical filtering to core retail profit centers only.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 explicit intermediate ADSOs or temp tables. All intermediate results are calculation view nodes processed in-memory by HANA Calculation Engine.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 base measures with aggregation - 12 SUM aggregations (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_SCRIPTS_90AS3, CAL_RX_CNT_NS, CAL_RX_CNT_RE, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_CVD_UNITS), 3 MAX aggregations (RX_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">4 calculated view attributes using column-engine expressions - CAL_WEEK_ENDING_DATE (date arithmetic formula with REPLACE, TO_CHAR, add_days, weekday functions), CAL_SCRIPTS_90AS3 (arithmetic formula summing script counts with weighting), CAL_COMP_FLAG (IF/ISNULL/MAX conditional logic), CAL_WEEK_NUMBER (RIGHTSTR string function), CAL_PRCTR (CASE statement for profit center mapping). 7 filter conditions across projection nodes (FLASH store ID range and date filter, COMP_FLAG version filter, HIERARCHY pattern and date filter, COMP_NONCOMP_STORE_ATTR profit center IN filter).</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">3 conditional expressions - IF/ISNULL/MAX in CAL_COMP_FLAG calculation, CASE statement in CAL_PRCTR calculation, pattern matching filter (match function) in HIERARCHY projection. 7 filter expressions with comparison operators (less than, greater than, IN, equals, AND/OR logic).</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-branch processing with 2 parallel streams (main sales flow through CALCULATIONS, employee discount aggregation through EMPLOYEE_DISCOUNT) converging at Union_1. 5 input variables with scalar function derivation rules (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO). Variable mapping to base view CV_BASE_FIN_FLASH_SALES_CAR for timestamp filtering. 16-node calculation graph with maximum depth of 9 levels from source to output.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">enforceSqlExecution="true" pushes processing to SQL engine. Column-engine filter expressions applied at projection nodes reduce data volume early. Left outer joins preserve transactional records when master data missing. Inner join on hierarchy filters to core retail profit centers only, significantly reducing dataset. Union operation combines two branches with different granularity (store-level vs. aggregated employee discount). No explicit partitioning or indexing defined at calculation view level (inherited from base tables/views). Calculation Engine processes in-memory intermediate results.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in the calculation view metadata. Volume depends on date range parameters (IP_WEEK_ENDING_FROM to IP_WEEK_ENDING_TO) and store ID filter (excluding 20000-24999 range). Weekly aggregation in EMPLOYEE_DISCOUNT node reduces granularity for one branch. Final output aggregates by 26 dimension attributes and 15 measures.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 scalar functions from CVS_FRIP.Composite.Master package (SFN_ACTUALS_COMP_FLAG for IP_VERSION default, SFN_CURRENT_WEEK_START_DATE for IP_WEEK_ENDING_FROM default, SFN_CURRENT_WEEK_END_DATE for IP_WEEK_ENDING_TO default). 7 base calculation views from 3 packages (CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Base.Text). Variable mapping dependency on CV_BASE_FIN_FLASH_SALES_CAR input variables. No ABAP routines, function modules, or SDA connections. Cross-client defaultClient="crossClient" configuration.</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">72 - High complexity due to 16 calculation nodes, 6 joins with mixed cardinality, 7 base view dependencies, 5 parameterized variables with scalar function derivation, multi-branch union logic, 4 calculated attributes with column-engine expressions, hierarchical filtering, and comprehensive dimension/measure set (26 attributes + 15 measures). Moderate performance optimization through early filtering and SQL execution enforcement.</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location Identifier (City level location data can be combined with other attributes to identify individuals or specific store locations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location Identifier (State level location data, less sensitive than city but still part of address information)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces a weekly flash sales aggregation dataset with 26 dimensional attributes (client, store ID, profit center, business day date, retail calendar fields, comparability flags, geographic hierarchy from division to district, city/state, store open dates, timestamps, currency) and 15 measures (front store sales amount/units/discount, pharmacy sales amount/script counts by type, employee discount amount, COVID amount/units, update timestamps).</li>
<li>Outputs align with business goals of weekly sales performance monitoring across retail and pharmacy channels, enabling comparative analysis of comp vs. non-comp stores, emerging market tracking, and hierarchical reporting from division through region/district to individual stores, supporting executive flash reporting and operational decision-making.</li>
<li>The view is consumption-enabled (visibility="reportingEnabled") for direct querying via SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or OData/SQL clients, with parameterized filtering by version (actuals vs. plan), week ending date range, and update timestamps to support incremental refresh and historical analysis.</li>
<li>The union structure combines actual store-level transactional sales with aggregated employee discount amounts mapped to synthetic profit centers (0000562075 for comp stores, 0000562076 for non-comp stores), ensuring complete financial reporting coverage including employee-related adjustments.</li>
<li>Calculated metrics such as CAL_SCRIPTS_90AS3 (weighted script count treating 84+ day scripts as 2x), CAL_COMP_FLAG (consolidated comparability indicator), and CAL_WEEK_ENDING_DATE (derived Saturday week ending) provide business-relevant KPIs not available in source systems, enhancing analytical value for stakeholders.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.1875 USD
