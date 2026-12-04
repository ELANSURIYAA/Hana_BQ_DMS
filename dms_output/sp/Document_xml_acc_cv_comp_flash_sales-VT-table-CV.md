<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
    SAP BW HANA Calculation View Documentation - CV_COMP_FLASH_SALES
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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Flash Sales Extract from CAR</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FLASH_SALES is a HANA Calculation View designed to extract and consolidate flash sales data from the CAR retail system. This view integrates multiple data streams including front store sales, prescription sales, discount information, script counts, and COVID-related sales metrics to provide a comprehensive daily retail performance snapshot by store and business day. The view serves as a reporting-enabled aggregation layer that combines transactional data with parameter-driven filters to deliver key performance indicators for retail analytics.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture with 13 data sources feeding into a series of Projection, Join, Union, and Aggregation nodes. The flow begins with base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) that are filtered and projected into specific business contexts (FS_SALES, RX_SALES, FS_DISCOUNT, EMP_DISCOUNT, SCRIPTS, COVID_SALES). These projections are joined with parameter-driven retail type and discount type filters, then unified into a single dataset, aggregated by store and business day, and finally merged with the NAVIX base data to produce the output.

<b>Key Components:</b> The view contains 27 calculation nodes including 11 Projection nodes (NAVIX, FS_SALES, FS_DISCOUNT, RX_SALES, SCRIPTS, NAVIX_2, EMP_DISCOUNT, FS_RETAIL_TYPES, EMP_DISC_TYPES, RX_RETAIL_TYPES, FS_DISC_TYPES, COVID_SALES, RX_RETAIL_TYPES_COVID, SCRIPT_KPIs), 7 Join nodes (Join_1 through Join_6, and MERGED), 1 Union node (Union_1), and 1 Aggregation node (COMBINE_DATA). The view leverages 13 source calculation views from the SAPCAR.CVS_FRIP.Base package, including CV_BASE_NAVIX for store master data, CV_BASE_TLOGF for transaction log data, CV_BASE_TLOGF_X for extended script information, CV_BASE_TLOGF_COVID for COVID-specific sales, and CV_BASE_PARAMETERS for configuration-driven filtering. Six calculated attributes are defined in the SCRIPT_KPIs projection node using COLUMN_ENGINE expressions to derive business metrics such as CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, and CAL_CVD_UNITS.

<b>Dependencies & Performance:</b> The view depends on five base calculation views from the SAPCAR.CVS_FRIP.Base package and uses parameter-driven filtering through CV_BASE_PARAMETERS to dynamically control retail type and discount type inclusion. All joins are inner joins with cardinality CN_1 or C1_N, ensuring referential integrity between transaction data and master data. The view uses COLUMN_ENGINE expression language for calculated attributes, leveraging HANA's Calculation Engine for in-memory processing. The COMBINE_DATA aggregation node performs SUM and COUNT aggregations on measures grouped by MANDT, RETAILSTOREID, and BUSINESSDAYDATE, optimizing query performance by pre-aggregating data before the final merge. The view is configured with checkAnalyticPrivileges set to false and executionSemantic set to UNDEFINED, indicating no row-level security and standard execution behavior.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - Base Views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS)
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection NAVIX (Filter Store Master Data)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection FS_SALES (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection FS_RETAIL_TYPES (Filter PARAM_NAME='FS_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_2 (FS_SALES INNER JOIN FS_RETAIL_TYPES on RETAILTYPECODE)
</div>
<div style="grid-column:9; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection RX_SALES (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection RX_RETAIL_TYPES (Filter PARAM_NAME='RX_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (RX_SALES INNER JOIN RX_RETAIL_TYPES on RETAILTYPECODE)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection FS_DISCOUNT (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection FS_DISC_TYPES (Filter PARAM_NAME='FS_DISC_TYPE_CODE')
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (FS_DISCOUNT INNER JOIN FS_DISC_TYPES on DISCTYPECODE)
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection EMP_DISCOUNT (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection EMP_DISC_TYPES (Filter PARAM_NAME='EMP_DISC_TYPE_CODE')
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 (EMP_DISCOUNT INNER JOIN EMP_DISC_TYPES on DISCTYPECODE)
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection SCRIPTS (Extract Script Counts from CV_BASE_TLOGF_X)
</div>
<div style="grid-column:9; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:9; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection NAVIX_2 (Extract Currency from CV_BASE_NAVIX)
</div>
<div style="grid-column:8; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_1 (SCRIPTS INNER JOIN NAVIX_2 on MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection SCRIPT_KPIs (Calculate CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection COVID_SALES (Extract COVID Sales from CV_BASE_TLOGF_COVID)
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection RX_RETAIL_TYPES_COVID (Filter PARAM_NAME='RX_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (COVID_SALES INNER JOIN RX_RETAIL_TYPES_COVID on RETAILTYPECODE)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (Combine SCRIPT_KPIs, Join_2, Join_3, Join_4, Join_5, Join_6)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation COMBINE_DATA (SUM/COUNT by MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join MERGED (NAVIX INNER JOIN COMBINE_DATA on MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:8; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Output Aggregation View with 4 Attributes and 15 Measures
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
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Client identifier from NAVIX base view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Store ID from NAVIX base view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business Day Date from NAVIX base view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction Currency from aggregated data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX timestamp across all source records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_2)</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Front Store Sales Amount where RECORDQUALIFIER=5 and RETAILTYPECODE matches FS_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_5)</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Front Store Discount Amount where RECORDQUALIFIER=6 and DISCTYPECODE matches FS_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_4)</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Prescription Sales Amount where RECORDQUALIFIER=5 and RETAILTYPECODE matches RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_3)</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Employee Discount Amount where RECORDQUALIFIER=6 and DISCTYPECODE matches EMP_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_COVID (via Join_6)</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of COVID Sales Amount where RETAILTYPECODE matches RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(IN(ZZ_CUSTTYPE,'F','M','R'),1,IF(IN(ZZ_CUSTTYPE,'X','Y','Z'),-1,0)) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(WORKSTATIONID='0000000555',IF(IN(ZZ_CUSTTYPE,'C'),1,IF(IN(ZZ_CUSTTYPE,'W'),-1,0)),0) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_NS='',0,int(ZZ_RX_CNT_GE84_NS)) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_RE='',0,int(ZZ_RX_CNT_GE84_RE)) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_NS='',0,int(ZZ_RX_CNT_NS)) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs (Calculated)</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_REFILL='',0,int(ZZ_RX_CNT_REFILL)) then SUM aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Prescription New Script records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Prescription Refill records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Prescription GE84 New Script records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Prescription GE84 Refill records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Medicare Prescription GE84 New Script records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Medicare Prescription GE84 Refill records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_2)</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX timestamp for Front Store Sales updates</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF (via Join_4)</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX timestamp for Prescription Sales updates</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX timestamp for Script updates</td>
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
<td style="padding:8px;border:1px solid #ddd;">27 calculation nodes (11 Projection, 7 Join, 1 Union, 1 Aggregation, 7 intermediate views)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">5 distinct base calculation views: CV_BASE_NAVIX, CV_BASE_TLOGF (used 4 times), CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS (used 4 times)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">7 Join nodes - All Inner Joins: Join_1 (SCRIPTS + NAVIX_2 on MANDT, RETAILSTOREID, BUSINESSDAYDATE), Join_2 (FS_SALES + FS_RETAIL_TYPES on RETAILTYPECODE), Join_3 (EMP_DISCOUNT + EMP_DISC_TYPES on DISCTYPECODE), Join_4 (RX_SALES + RX_RETAIL_TYPES on RETAILTYPECODE), Join_5 (FS_DISCOUNT + FS_DISC_TYPES on DISCTYPECODE), Join_6 (COVID_SALES + RX_RETAIL_TYPES_COVID on RETAILTYPECODE), MERGED (NAVIX + COMBINE_DATA on MANDT, RETAILSTOREID, BUSINESSDAYDATE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">7 intermediate result sets: SCRIPT_KPIs, Join_2, Join_3, Join_4, Join_5, Join_6 outputs fed into Union_1; Union_1 output fed into COMBINE_DATA aggregation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregation measures in COMBINE_DATA node: 10 SUM (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, EMP_REDUCTIONAMOUNT, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS), 6 COUNT (ZZ_RX_CNT_NS, ZZ_RX_CNT_REFILL, ZZ_RX_CNT_GE84_NS, ZZ_RX_CNT_GE84_RE, ZZ_RX_MCRX_GE84_NS, ZZ_RX_MCRX_GE84_RE), 4 MAX (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, ZZ_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">11 Projection nodes with filters: NAVIX, FS_SALES (RECORDQUALIFIER=5), FS_DISCOUNT (RECORDQUALIFIER=6), RX_SALES (RECORDQUALIFIER=5), SCRIPTS, NAVIX_2, EMP_DISCOUNT (RECORDQUALIFIER=6), FS_RETAIL_TYPES (PARAM_NAME='FS_RETAIL_TYPE_CODE'), EMP_DISC_TYPES (PARAM_NAME='EMP_DISC_TYPE_CODE'), RX_RETAIL_TYPES (PARAM_NAME='RX_RETAIL_TYPE_CODE'), FS_DISC_TYPES (PARAM_NAME='FS_DISC_TYPE_CODE'), COVID_SALES, RX_RETAIL_TYPES_COVID (PARAM_NAME='RX_RETAIL_TYPE_CODE')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 calculated attributes with conditional expressions in SCRIPT_KPIs node: CAL_FS_UNITS (IF/IN logic on ZZ_CUSTTYPE), CAL_RX_CNT_GE84_NS (if/int conversion), CAL_RX_CNT_GE84_RE (if/int conversion), CAL_RX_CNT_NS (if/int conversion), CAL_RX_CNT_RE (if/int conversion), CAL_CVD_UNITS (nested IF/IN logic on WORKSTATIONID and ZZ_CUSTTYPE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-stage processing: 13 source views → 11 projections with filters → 7 joins with parameter-driven filtering → 1 union combining 6 data streams → 1 aggregation by store/day → 1 final merge with master data → output with 4 attributes and 15 measures</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE expression language used for calculated attributes leveraging HANA Calculation Engine; Pre-aggregation at COMBINE_DATA node reduces data volume before final merge; All joins use inner join type ensuring only matching records are processed; Parameter-driven filtering (CV_BASE_PARAMETERS) applied early in projection nodes to reduce data volume; No partitioning or indexing configuration evident in view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in view definition - depends on source table volumes and date range queried</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">5 base calculation view dependencies from SAPCAR.CVS_FRIP.Base package; Parameter-driven configuration through CV_BASE_PARAMETERS for retail type and discount type filtering; No ABAP routines, function modules, or external schema dependencies evident</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">78</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs an aggregated dataset with 4 key attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, TRANSCURRENCY) and 15 measures covering flash sales metrics, prescription sales, discount amounts, script counts, and COVID-related sales.</li>
<li>Primary measures include FS_SALESAMOUNT (front store sales), RX_SALESAMOUNT (prescription sales), REDUCTIONAMOUNT (flash sale discounts), EMP_REDUCTIONAMOUNT (employee discounts), CVD_AMOUNT (COVID sales), and calculated KPIs such as CAL_FS_UNITS, CAL_CVD_UNITS, and prescription counts (CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE).</li>
<li>The view supports daily retail performance analysis by store, enabling business users to track sales trends, discount effectiveness, prescription volume, and COVID-related sales impact for operational and strategic decision-making.</li>
<li>Output is consumed through reporting-enabled access (visibility="reportingEnabled"), suitable for SAP Analytics Cloud, BEx Analyzer, Analysis for Office, or direct SQL/OData queries from consuming applications.</li>
<li>Timestamp fields (ZZ_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP) provide data freshness indicators for each metric category, supporting incremental load monitoring and data quality validation.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.5847 USD
