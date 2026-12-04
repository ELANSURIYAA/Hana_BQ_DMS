<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
    SAP BW HANA Calculation View Documentation: CV_COMP_FLASH_SALES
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

CV_COMP_FLASH_SALES is a HANA Calculation View designed to consolidate and aggregate flash sales data from multiple retail transaction sources. The view combines front store sales, prescription sales, discounts, script counts, and COVID-related sales metrics into a unified reporting structure for business day analysis by retail store. It enables comprehensive daily sales performance tracking and reporting across multiple sales channels and transaction types.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture with 28 calculation nodes organized into Projection, Join, Union, and Aggregation layers. The data flow begins with base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) that feed into filtered projection nodes, which are then joined with parameter-driven retail type filters, unified through a union node, aggregated, and finally merged with the NAVIX base data to produce the output.

<b>Key Components:</b> The view contains 28 calculation nodes including 13 Projection nodes (NAVIX, FS_SALES, FS_DISCOUNT, RX_SALES, SCRIPTS, NAVIX_2, EMP_DISCOUNT, FS_RETAIL_TYPES, EMP_DISC_TYPES, RX_RETAIL_TYPES, FS_DISC_TYPES, COVID_SALES, RX_RETAIL_TYPES_COVID), 7 Join nodes (Join_1 through Join_6, and MERGED), 1 Union node (Union_1), 2 Aggregation nodes (SCRIPT_KPIs with 6 calculated attributes, COMBINE_DATA), and references to 5 base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS). The view implements complex business logic through calculated columns including CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, and CAL_CVD_UNITS.

<b>Dependencies & Performance:</b> The view depends on five external calculation views from the SAPCAR.CVS_FRIP.Base package and uses parameter-driven filtering through CV_BASE_PARAMETERS for retail type code validation. Performance is optimized through the use of inner joins with cardinality specifications (CN_1, C1_N), aggregation at the COMBINE_DATA node to reduce data volume before the final merge, and filter pushdown on RECORDQUALIFIER fields. The view leverages HANA's Column Engine for aggregation operations (SUM, COUNT, MAX) and calculated column expressions using IF and IN operators for conditional logic.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_NAVIX
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
NAVIX Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_SALES Projection (RECORDQUALIFIER=5)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_RETAIL_TYPES Projection
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_2 (FS_SALES + FS_RETAIL_TYPES)
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_SALES Projection (RECORDQUALIFIER=5)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES Projection
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (RX_SALES + RX_RETAIL_TYPES)
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISCOUNT Projection (RECORDQUALIFIER=6)
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISC_TYPES Projection
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (FS_DISCOUNT + FS_DISC_TYPES)
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISCOUNT Projection (RECORDQUALIFIER=6)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISC_TYPES Projection
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 (EMP_DISCOUNT + EMP_DISC_TYPES)
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_X
</div>
<div style="grid-column:6; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPTS Projection
</div>
<div style="grid-column:4; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
NAVIX_2 Projection
</div>
<div style="grid-column:3; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_1 (SCRIPTS + NAVIX_2)
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPT_KPIs with Calculated Columns
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_COVID
</div>
<div style="grid-column:7; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COVID_SALES Projection
</div>
<div style="grid-column:6; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES_COVID Projection
</div>
<div style="grid-column:4; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (COVID_SALES + RX_RETAIL_TYPES_COVID)
</div>
<div style="grid-column:3; grid-row:16; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (Combine all data streams)
</div>
<div style="grid-column:4; grid-row:17; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINE_DATA Aggregation
</div>
<div style="grid-column:6; grid-row:17; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
MERGED Join (NAVIX + COMBINE_DATA)
</div>
<div style="grid-column:7; grid-row:18; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:19; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output (CV_COMP_FLASH_SALES)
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
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF / CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY / CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction Currency from TLOGF or CURRENCY from NAVIX</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (SUM) - Flash Sales amount filtered by RECORDQUALIFIER=5 and FS_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (SUM) - Flash Sales discount amount filtered by RECORDQUALIFIER=6 and FS_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (SUM) - Prescription Sales amount filtered by RECORDQUALIFIER=5 and RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (SUM) - Employee discount amount filtered by RECORDQUALIFIER=6 and EMP_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_COVID</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (SUM) - COVID-related sales amount filtered by RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription count new scripts from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription count refills from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription count GE84 new scripts from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription count GE84 refills from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription MCRX GE84 new scripts from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (COUNT) - Prescription MCRX GE84 refills from TLOGF_X extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - IF(IN(ZZ_CUSTTYPE,'F','M','R'),1,IF(IN(ZZ_CUSTTYPE,'X','Y','Z'),-1,0)) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - if(ZZ_RX_CNT_GE84_NS='',0,int(ZZ_RX_CNT_GE84_NS)) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - if(ZZ_RX_CNT_GE84_RE='',0,int(ZZ_RX_CNT_GE84_RE)) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - if(ZZ_RX_CNT_NS='',0,int(ZZ_RX_CNT_NS)) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - if(ZZ_RX_CNT_REFILL='',0,int(ZZ_RX_CNT_REFILL)) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID, ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Column - IF(WORKSTATIONID='0000000555',IF(IN(ZZ_CUSTTYPE,'C'),1,IF(IN(ZZ_CUSTTYPE,'W'),-1,0)),0) - Aggregation (SUM)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (MAX) - Latest update timestamp for Flash Sales transactions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (MAX) - Latest update timestamp for Prescription Sales transactions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation (MAX) - Latest update timestamp for Scripts transactions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple Sources</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Update timestamp from respective source (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, EMP_DISC_UPD_TIMESTAMP, FS_DISC_UPD_TIMESTAMP, CVD_UPD_TIMESTAMP)</td>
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
<td style="padding:8px;border:1px solid #ddd;">28 calculation nodes (13 Projection, 7 Join, 1 Union, 2 Aggregation nodes including 1 with calculated attributes, 5 base calculation view references)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">5 distinct base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">7 Join nodes - All Inner Joins on keys (MANDT, RETAILSTOREID, BUSINESSDAYDATE) or filter attributes (RETAILTYPECODE, DISCTYPECODE). Join types: Join_1 (CN_1), Join_2 (CN_1), Join_3 (CN_1), Join_4 (CN_1), Join_5 (CN_1), Join_6 (CN_1), MERGED (C1_N)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple intermediate result sets at each calculation node level - no explicit temp tables, relies on HANA in-memory intermediate results</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregated measures in COMBINE_DATA node - SUM (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, EMP_REDUCTIONAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS), COUNT (ZZ_RX_CNT_NS, ZZ_RX_CNT_REFILL, ZZ_RX_CNT_GE84_NS, ZZ_RX_CNT_GE84_RE, ZZ_RX_MCRX_GE84_NS, ZZ_RX_MCRX_GE84_RE), MAX (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">13 Projection nodes with field selection and filtering, 6 calculated columns in SCRIPT_KPIs node (CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS), 1 Union node combining 6 data streams, multiple filter conditions on RECORDQUALIFIER and PARAM_NAME fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 calculated column expressions using IF/IN operators - CAL_FS_UNITS (IF-IN logic for customer type), CAL_RX_CNT_GE84_NS (IF-empty check), CAL_RX_CNT_GE84_RE (IF-empty check), CAL_RX_CNT_NS (IF-empty check), CAL_RX_CNT_RE (IF-empty check), CAL_CVD_UNITS (nested IF-IN logic for workstation and customer type). Multiple SingleValueFilter conditions on RECORDQUALIFIER (values 5, 6) and PARAM_NAME fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Complex multi-branch workflow with 6 parallel data streams (FS_SALES, RX_SALES, FS_DISCOUNT, EMP_DISCOUNT, SCRIPTS, COVID_SALES) that are filtered, joined with parameter tables, unified, aggregated, and merged with base NAVIX data. Dependency chain depth of 5-6 levels from base views to final output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Uses HANA Column Engine for aggregations and calculated columns (expressionLanguage="COLUMN_ENGINE"). Inner joins with cardinality specifications optimize join execution. Filter pushdown on RECORDQUALIFIER and PARAM_NAME reduces data volume early in the pipeline. Aggregation at COMBINE_DATA node before final MERGED join reduces join data volume. No explicit partitioning or indexing visible in the view definition</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in the view definition. Volume depends on base table sizes and business day date range. Aggregation by MANDT, RETAILSTOREID, BUSINESSDAYDATE reduces granularity to daily store-level summaries</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">5 external calculation view dependencies (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) from SAPCAR.CVS_FRIP.Base package. Parameter-driven filtering requires CV_BASE_PARAMETERS for retail type and discount type code validation. No ABAP routines, function modules, or SDA connections evident</td>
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
<li>The calculation view produces a daily aggregated dataset at the retail store level containing flash sales revenue, prescription sales revenue, discount amounts (flash sales and employee), script counts (new and refill), GE84 script metrics, and COVID-related sales amounts along with calculated unit measures.</li>
<li>Output supports business reporting and analysis for retail pharmacy operations, enabling daily performance tracking across multiple sales channels (front store, prescription), discount program effectiveness monitoring, and script volume analysis for operational and compliance reporting.</li>
<li>The view is enabled for reporting consumption (visibility="reportingEnabled") and can be accessed through SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or direct SQL queries from HANA-based applications for dashboard and analytical reporting purposes.</li>
<li>Key output measures include FS_SALESAMOUNT, RX_SALESAMOUNT, REDUCTIONAMOUNT, EMP_REDUCTIONAMOUNT, CVD_AMOUNT, CAL_FS_UNITS, CAL_CVD_UNITS, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, and timestamp fields (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, ZZ_UPD_TIMESTAMP) for data freshness tracking.</li>
<li>The output structure facilitates drill-down analysis by client (MANDT), retail store (RETAILSTOREID), and business day date (BUSINESSDAYDATE) with transaction currency (TRANSCURRENCY) context for multi-currency reporting scenarios.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2847 USD
