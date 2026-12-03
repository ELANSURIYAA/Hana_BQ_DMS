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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-03</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Flash Sales Extract from CAR</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FLASH_SALES is a HANA Calculation View designed to consolidate and aggregate flash sales data from multiple retail transaction sources. The view integrates front store sales, prescription sales, discount transactions, script counts, and COVID-related sales metrics to provide a comprehensive daily retail performance dataset by store and business day. It supports reporting and analytics for retail operations by combining transactional data with parameter-driven filtering and calculated KPIs.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture with 26 calculation nodes organized into Projection, Join, Union, and Aggregation layers. The flow begins with base data extraction from CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, and CV_BASE_PARAMETERS, applies filters and transformations through projection nodes, joins data streams with parameter-driven retail type and discount type filters, unions six distinct data branches (script KPIs, FS sales, employee discounts, RX sales, FS discounts, and COVID sales), aggregates the combined data by store and business day, and finally merges with the NAVIX base to ensure complete store-day coverage.

<b>Key Components:</b> The view comprises 7 Projection nodes (NAVIX, FS_SALES, FS_DISCOUNT, RX_SALES, SCRIPTS, NAVIX_2, EMP_DISCOUNT, FS_RETAIL_TYPES, EMP_DISC_TYPES, RX_RETAIL_TYPES, FS_DISC_TYPES, COVID_SALES, RX_RETAIL_TYPES_COVID), 7 Join nodes (Join_1 through Join_6, and MERGED), 1 Union node (Union_1), and 2 intermediate transformation nodes (SCRIPT_KPIs with 6 calculated columns, COMBINE_DATA aggregation). Each projection node applies record qualifier filters (value 5 for sales, value 6 for discounts) and parameter-based retail type filtering. The SCRIPT_KPIs node contains complex COLUMN_ENGINE expressions for calculating FS units, RX counts, and COVID units based on customer type and workstation ID logic.

<b>Dependencies & Performance:</b> The view depends on four base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) from the SAPCAR.CVS_FRIP.Base package. Performance is optimized through the use of COLUMN_ENGINE expressions for calculated attributes, aggregation at the COMBINE_DATA node to reduce data volume before the final join, and parameter-driven filtering at the projection layer to minimize data scanned. The view uses inner joins with cardinality CN_1 and C1_N, ensuring referential integrity between transaction data and parameter tables. No external ABAP routines, function modules, or SDA connections are present.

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
FS_SALES Projection (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_RETAIL_TYPES Projection (Filter PARAM_NAME='FS_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_2 (FS_SALES + FS_RETAIL_TYPES on RETAILTYPECODE)
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_SALES Projection (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES Projection (Filter PARAM_NAME='RX_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:7; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 (RX_SALES + RX_RETAIL_TYPES on RETAILTYPECODE)
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISCOUNT Projection (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISC_TYPES Projection (Filter PARAM_NAME='FS_DISC_TYPE_CODE')
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 (FS_DISCOUNT + FS_DISC_TYPES on DISCTYPECODE)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISCOUNT Projection (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:6; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISC_TYPES Projection (Filter PARAM_NAME='EMP_DISC_TYPE_CODE')
</div>
<div style="grid-column:4; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:11; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 (EMP_DISCOUNT + EMP_DISC_TYPES on DISCTYPECODE)
</div>
<div style="grid-column:3; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_X
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPTS Projection
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
NAVIX_2 Projection
</div>
<div style="grid-column:7; grid-row:14; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_1 (SCRIPTS + NAVIX_2 on MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:6; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPT_KPIs Projection (6 Calculated Columns)
</div>
<div style="grid-column:4; grid-row:15; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:15; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_COVID
</div>
<div style="grid-column:3; grid-row:16; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COVID_SALES Projection
</div>
<div style="grid-column:4; grid-row:17; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES_COVID Projection (Filter PARAM_NAME='RX_RETAIL_TYPE_CODE')
</div>
<div style="grid-column:6; grid-row:17; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:17; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 (COVID_SALES + RX_RETAIL_TYPES_COVID on RETAILTYPECODE)
</div>
<div style="grid-column:7; grid-row:18; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:19; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 (6 Branches Combined)
</div>
<div style="grid-column:6; grid-row:19; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:19; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINE_DATA Aggregation (Group by MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:4; grid-row:19; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:19; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
MERGED Join (NAVIX + COMBINE_DATA on MANDT, RETAILSTOREID, BUSINESSDAYDATE)
</div>
<div style="grid-column:3; grid-row:20; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:21; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output (Final Aggregation View)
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
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Client identifier from NAVIX projection</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Retail Store ID from NAVIX projection</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Business Day Date from NAVIX projection</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Transaction Currency from aggregated data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Front Store Sales Amount filtered by RECORDQUALIFIER=5 and FS retail types</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Front Store Discount Amount filtered by RECORDQUALIFIER=6 and FS discount types</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Prescription Sales Amount filtered by RECORDQUALIFIER=5 and RX retail types</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Employee Discount Amount filtered by RECORDQUALIFIER=6 and employee discount types</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - COVID Sales Amount from CV_BASE_TLOGF_COVID filtered by RX retail types</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: IF(IN(ZZ_CUSTTYPE,'F','M','R'),1,IF(IN(ZZ_CUSTTYPE,'X','Y','Z'),-1,0))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: IF(WORKSTATIONID='0000000555',IF(IN(ZZ_CUSTTYPE,'C'),1,IF(IN(ZZ_CUSTTYPE,'W'),-1,0)),0)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: if(ZZ_RX_CNT_NS='',0,int(ZZ_RX_CNT_NS))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: if(ZZ_RX_CNT_REFILL='',0,int(ZZ_RX_CNT_REFILL))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: if(ZZ_RX_CNT_GE84_NS='',0,int(ZZ_RX_CNT_GE84_NS))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SUM aggregation - Calculated column: if(ZZ_RX_CNT_GE84_RE='',0,int(ZZ_RX_CNT_GE84_RE))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Prescription count new scripts from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Prescription count refills from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Prescription count GE84 new scripts from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Prescription count GE84 refills from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Medicare prescription GE84 new scripts from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">COUNT aggregation - Medicare prescription GE84 refills from transaction extension table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">MAX aggregation - Latest update timestamp for Front Store sales</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">MAX aggregation - Latest update timestamp for Prescription sales</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">MAX aggregation - Latest update timestamp for Scripts data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - Overall update timestamp from union of all data sources</td>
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
<td style="padding:8px;border:1px solid #ddd;">26 calculation nodes (13 Projection, 7 Join, 1 Union, 2 Aggregation, 3 intermediate transformation nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">5 distinct base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">7 Join nodes - Join_1 (Inner, CN_1), Join_2 (Inner, CN_1), Join_3 (Inner, CN_1), Join_4 (Inner, CN_1), Join_5 (Inner, CN_1), Join_6 (Inner, CN_1), MERGED (Inner, C1_N)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">2 intermediate result sets (Union_1 combines 6 branches, COMBINE_DATA aggregates before final merge)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregation measures in COMBINE_DATA node (SUM: FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, EMP_REDUCTIONAMOUNT, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS; COUNT: ZZ_RX_CNT_NS, ZZ_RX_CNT_REFILL, ZZ_RX_CNT_GE84_NS, ZZ_RX_CNT_GE84_RE, ZZ_RX_MCRX_GE84_NS, ZZ_RX_MCRX_GE84_RE; MAX: FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, ZZ_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">13 Projection nodes with filter conditions, 6 calculated columns in SCRIPT_KPIs node (CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">12 filter conditions (4 RECORDQUALIFIER filters, 4 PARAM_NAME filters for retail types, 4 PARAM_NAME filters for discount types), 6 COLUMN_ENGINE calculated column expressions with IF/IN logic</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-branch architecture with 6 parallel data streams (FS Sales, RX Sales, FS Discount, Employee Discount, Script KPIs, COVID Sales) converging through Union_1, followed by aggregation and final merge with NAVIX base</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE expressions for calculated columns, early filtering at projection layer, aggregation before final join to reduce data volume, inner joins with defined cardinality (CN_1, C1_N) for optimization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Daily transactional data aggregated by MANDT, RETAILSTOREID, BUSINESSDAYDATE - volume dependent on number of stores and transaction types per day</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Depends on 5 base calculation views from SAPCAR.CVS_FRIP.Base package, parameter-driven filtering through CV_BASE_PARAMETERS for retail type and discount type codes, no external ABAP routines or function modules</td>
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
<li>The calculation view outputs a comprehensive daily flash sales dataset with 19 measures and 4 dimensions (MANDT, RETAILSTOREID, BUSINESSDAYDATE, TRANSCURRENCY), aggregated at the store-day level for retail performance analysis.</li>
<li>Key measures include FS_SALESAMOUNT (front store sales), RX_SALESAMOUNT (prescription sales), REDUCTIONAMOUNT (front store discounts), EMP_REDUCTIONAMOUNT (employee discounts), CVD_AMOUNT (COVID sales), calculated unit counts (CAL_FS_UNITS, CAL_CVD_UNITS), prescription script counts (CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE), and update timestamps for data lineage tracking.</li>
<li>The output supports business intelligence reporting for retail operations management, enabling daily sales performance monitoring, discount analysis, prescription volume tracking, and COVID-related sales impact assessment across retail store networks.</li>
<li>The view is consumed through SAP HANA SQL queries, SAP Analytics Cloud dashboards, or BEx/Analysis for Office tools, providing real-time access to aggregated flash sales metrics for operational and strategic decision-making.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2358 USD
