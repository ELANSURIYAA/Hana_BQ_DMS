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

CV_COMP_FLASH_SALES is a HANA Calculation View designed to consolidate and aggregate flash sales data from multiple retail transaction sources including front-store sales, prescription sales, employee discounts, flash sales discounts, and COVID-19 related sales. The view combines data from base transaction logs (TLOGF), extended transaction logs (TLOGF_X), navigation data (NAVIX), and parameterized retail type configurations to produce a comprehensive daily sales and prescription metrics dataset aggregated by retail store and business day. This composite view enables reporting and analysis of key performance indicators such as sales amounts, discount amounts, prescription counts, and specialized metrics for generic equivalent prescriptions and COVID-19 vaccinations.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture with 28 calculation nodes organized into projection layers for data filtering, join layers for parameter-based filtering and data enrichment, a union layer for combining heterogeneous data streams, an aggregation layer for summarizing metrics, and a final join layer to ensure all records align with the base navigation dataset. The flow begins with multiple projection nodes extracting filtered subsets from CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_NAVIX, and CV_BASE_PARAMETERS, then proceeds through inner joins to apply retail type and discount type filters, unions all data streams into a single dataset, aggregates measures by store and date, and finally merges with the NAVIX base to produce the output.

<b>Key Components:</b> The view contains 7 Projection nodes (NAVIX, FS_SALES, FS_DISCOUNT, RX_SALES, SCRIPTS, NAVIX_2, EMP_DISCOUNT, FS_RETAIL_TYPES, EMP_DISC_TYPES, RX_RETAIL_TYPES, FS_DISC_TYPES, COVID_SALES, RX_RETAIL_TYPES_COVID), 7 Join nodes (Join_1 through Join_6, and MERGED), 1 Union node (Union_1), 1 Aggregation node (COMBINE_DATA), and 1 Projection node with calculated attributes (SCRIPT_KPIs). Source calculation views include CV_BASE_NAVIX for navigation/store data, CV_BASE_TLOGF for transaction logs with record qualifier filters (5 for sales, 6 for discounts), CV_BASE_TLOGF_X for extended script/prescription data, CV_BASE_TLOGF_COVID for COVID-19 sales, and CV_BASE_PARAMETERS for retail type and discount type configuration filters. The view defines 6 calculated attributes in the SCRIPT_KPIs projection node using COLUMN_ENGINE expressions: CAL_FS_UNITS (flash sale unit logic based on customer type), CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE (converting string prescription counts to integers), and CAL_CVD_UNITS (COVID-19 unit logic based on workstation and customer type).

<b>Dependencies & Performance:</b> The view depends on four base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) from the SAPCAR.CVS_FRIP.Base package, creating a layered dependency structure. Performance is optimized through single-value filters applied at the projection layer (RECORDQUALIFIER = '5' for sales, '6' for discounts; PARAM_NAME filters for retail and discount type parameters), inner join cardinality settings (CN_1 for most joins, C1_N for the final MERGED join), and aggregation with SUM and COUNT functions in the COMBINE_DATA node. The view uses COLUMN_ENGINE expression language for all calculated attributes, leveraging HANA's Calculation Engine for efficient in-memory processing. The Union_1 node employs NO_ROW empty union behavior to exclude empty result sets, and the final MERGED join ensures referential integrity by joining aggregated data back to the base NAVIX dataset on MANDT, RETAILSTOREID, and BUSINESSDAYDATE.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: NAVIX (Base Navigation Data)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: FS_SALES (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: RX_SALES (Filter RECORDQUALIFIER=5)
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: FS_DISCOUNT (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:5; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: EMP_DISCOUNT (Filter RECORDQUALIFIER=6)
</div>
<div style="grid-column:3; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:3; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: SCRIPTS (Extended Transaction Data)
</div>
<div style="grid-column:2; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:2; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: NAVIX_2 (Currency Data)
</div>
<div style="grid-column:3; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:4; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_1 (SCRIPTS + NAVIX_2 on Store/Date)
</div>
<div style="grid-column:5; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:6; grid-row:5; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: SCRIPT_KPIs (Calculate 6 Measures)
</div>
<div style="grid-column:6; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: FS_RETAIL_TYPES (Filter Parameters)
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_2 (FS_SALES + FS_RETAIL_TYPES)
</div>
<div style="grid-column:2; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:7; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: EMP_DISC_TYPES (Filter Parameters)
</div>
<div style="grid-column:1; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_3 (EMP_DISCOUNT + EMP_DISC_TYPES)
</div>
<div style="grid-column:2; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: RX_RETAIL_TYPES (Filter Parameters)
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_4 (RX_SALES + RX_RETAIL_TYPES)
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: FS_DISC_TYPES (Filter Parameters)
</div>
<div style="grid-column:7; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:6; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_5 (FS_DISCOUNT + FS_DISC_TYPES)
</div>
<div style="grid-column:5; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:4; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: COVID_SALES (COVID Transaction Data)
</div>
<div style="grid-column:3; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:2; grid-row:11; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection: RX_RETAIL_TYPES_COVID (Filter Parameters)
</div>
<div style="grid-column:2; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:2; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: Join_6 (COVID_SALES + RX_RETAIL_TYPES_COVID)
</div>
<div style="grid-column:3; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:4; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union: Union_1 (Combine 6 Data Streams)
</div>
<div style="grid-column:5; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:6; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation: COMBINE_DATA (SUM/COUNT by Store/Date)
</div>
<div style="grid-column:7; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:8; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join: MERGED (Aggregated Data + NAVIX Base)
</div>
<div style="grid-column:9; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:10; grid-row:13; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Output Aggregation View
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
<td style="padding:8px;border:1px solid #ddd;">MERGED Join / CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Client identifier from base navigation data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">MERGED Join / CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Store ID from base navigation data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">MERGED Join / CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business Day Date from base navigation data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA Aggregation / Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction Currency from multiple sources (CV_BASE_TLOGF.TRANSCURRENCY or CV_BASE_NAVIX.CURRENCY)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA Aggregation / Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX function applied to update timestamps from FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, EMP_DISC_UPD_TIMESTAMP, FS_DISC_UPD_TIMESTAMP, CVD_UPD_TIMESTAMP</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Flash Sales Amount filtered by RECORDQUALIFIER='5' and joined with FS_RETAIL_TYPES parameter filter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Flash Sales Discount Amount filtered by RECORDQUALIFIER='6' and joined with FS_DISC_TYPES parameter filter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Prescription Sales Amount filtered by RECORDQUALIFIER='5' and joined with RX_RETAIL_TYPES parameter filter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(IN(ZZ_CUSTTYPE,'F','M','R'),1,IF(IN(ZZ_CUSTTYPE,'X','Y','Z'),-1,0)) - Flash Sale Units based on customer type logic, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of Employee Discount Amount filtered by RECORDQUALIFIER='6' and joined with EMP_DISC_TYPES parameter filter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_NS='',0,int(ZZ_RX_CNT_GE84_NS)) - Convert string to integer for Generic Equivalent 84-day New Script count, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_RE='',0,int(ZZ_RX_CNT_GE84_RE)) - Convert string to integer for Generic Equivalent 84-day Refill count, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_NS='',0,int(ZZ_RX_CNT_NS)) - Convert string to integer for New Script count, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_REFILL='',0,int(ZZ_RX_CNT_REFILL)) - Convert string to integer for Refill count, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX of RX Sales Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 / CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX of Flash Sales Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - MAX of Scripts Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_6 / CV_BASE_TLOGF_COVID</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - SUM of COVID-19 Sales Amount joined with RX_RETAIL_TYPES_COVID parameter filter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">WORKSTATIONID, ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(WORKSTATIONID='0000000555',IF(IN(ZZ_CUSTTYPE,'C'),1,IF(IN(ZZ_CUSTTYPE,'W'),-1,0)),0) - COVID-19 Units based on workstation and customer type logic, aggregated with SUM</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of New Script records (raw string field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Refill records (raw string field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Generic Equivalent 84-day New Script records (raw string field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Generic Equivalent 84-day Refill records (raw string field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Medicare RX Generic Equivalent 84-day New Script records (raw string field)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPT_KPIs Projection / CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation - COUNT of Medicare RX Generic Equivalent 84-day Refill records (raw string field)</td>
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
<td style="padding:8px;border:1px solid #ddd;">28 calculation nodes (13 Projection nodes, 7 Join nodes, 1 Union node, 1 Aggregation node, 1 Projection node with calculated attributes, 1 final Join node, 4 Attribute definitions in logical model)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">5 distinct base calculation views: CV_BASE_NAVIX (referenced 2 times), CV_BASE_TLOGF (referenced 7 times with different aliases), CV_BASE_TLOGF_X (referenced 1 time), CV_BASE_TLOGF_COVID (referenced 1 time), CV_BASE_PARAMETERS (referenced 4 times with different aliases)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">7 Join nodes - Join_1 (Inner, CN_1 cardinality, SCRIPTS + NAVIX_2 on MANDT/RETAILSTOREID/BUSINESSDAYDATE), Join_2 (Inner, CN_1, FS_SALES + FS_RETAIL_TYPES on RETAILTYPECODE), Join_3 (Inner, CN_1, EMP_DISCOUNT + EMP_DISC_TYPES on DISCTYPECODE), Join_4 (Inner, CN_1, RX_SALES + RX_RETAIL_TYPES on RETAILTYPECODE), Join_5 (Inner, CN_1, FS_DISCOUNT + FS_DISC_TYPES on DISCTYPECODE), Join_6 (Inner, CN_1, COVID_SALES + RX_RETAIL_TYPES_COVID on RETAILTYPECODE), MERGED (Inner, C1_N, NAVIX + COMBINE_DATA on MANDT/RETAILSTOREID/BUSINESSDAYDATE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 explicit temporary tables or intermediate ADSOs; the view uses in-memory intermediate result sets at each calculation node level (28 intermediate result sets total across all nodes)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregation measures in COMBINE_DATA node: 10 SUM aggregations (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, CAL_FS_UNITS, EMP_REDUCTIONAMOUNT, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS), 5 COUNT aggregations (ZZ_RX_CNT_NS, ZZ_RX_CNT_REFILL, ZZ_RX_CNT_GE84_NS, ZZ_RX_CNT_GE84_RE, ZZ_RX_MCRX_GE84_NS, ZZ_RX_MCRX_GE84_RE), 4 MAX aggregations (FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP, ZZ_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">13 Projection nodes with field selection and aliasing; 6 calculated attributes in SCRIPT_KPIs node using COLUMN_ENGINE expressions; 9 single-value filters applied at projection level (RECORDQUALIFIER='5' in FS_SALES and RX_SALES, RECORDQUALIFIER='6' in FS_DISCOUNT and EMP_DISCOUNT, PARAM_NAME filters in 5 parameter projection nodes); 1 filter expression in RX_RETAIL_TYPES_COVID node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 conditional expressions in calculated attributes: CAL_FS_UNITS uses nested IF with IN operator (3 conditions), CAL_RX_CNT_GE84_NS uses IF for null handling, CAL_RX_CNT_GE84_RE uses IF for null handling, CAL_RX_CNT_NS uses IF for null handling, CAL_RX_CNT_RE uses IF for null handling, CAL_CVD_UNITS uses nested IF with IN operator (3 conditions); 9 filter conditions applied at projection level</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-layered workflow with 5 distinct processing stages: (1) Projection/Filtering layer with 13 nodes, (2) Join/Enrichment layer with 6 parameter-based joins, (3) Calculated Attributes layer with 6 expressions, (4) Union layer combining 6 heterogeneous data streams, (5) Aggregation and Final Join layer producing output; 28 total nodes with complex dependency graph requiring specific execution order</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE expression language used for all calculated attributes to leverage HANA Calculation Engine; single-value filters applied early at projection layer to reduce data volume; inner joins with CN_1 and C1_N cardinality optimization; NO_ROW empty union behavior to exclude empty result sets; aggregation performed on pre-filtered and joined data to minimize processing overhead; no explicit partitioning or indexing configuration visible in view definition (relies on underlying base table/view optimization)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in view definition; volume depends on underlying base calculation views (CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_NAVIX) and date range queried; aggregation by MANDT/RETAILSTOREID/BUSINESSDAYDATE reduces output cardinality to daily store-level granularity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">High dependency complexity: 5 external base calculation views from SAPCAR.CVS_FRIP.Base package (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS); multiple references to same base view with different filter contexts (CV_BASE_TLOGF referenced 7 times, CV_BASE_PARAMETERS referenced 4 times, CV_BASE_NAVIX referenced 2 times); no ABAP routines, function modules, or BW variables; no SDA connections evident; all dependencies are HANA-native calculation views</td>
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
<li>The calculation view produces a daily aggregated dataset at retail store level containing 4 dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, TRANSCURRENCY) and 15 measure fields including flash sales amounts, prescription sales amounts, discount amounts, prescription counts (new scripts, refills, generic equivalent 84-day scripts), COVID-19 sales amounts and units, and update timestamps for data lineage tracking.</li>
<li>Key business metrics support retail pharmacy performance analysis including front-store flash sales revenue (FS_SALESAMOUNT, REDUCTIONAMOUNT, CAL_FS_UNITS), prescription sales revenue (RX_SALESAMOUNT), employee discount tracking (EMP_REDUCTIONAMOUNT), prescription volume and mix analysis (CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE), and COVID-19 vaccination revenue and units (CVD_AMOUNT, CAL_CVD_UNITS), enabling daily store performance monitoring, promotional campaign effectiveness measurement, and prescription fulfillment KPI tracking.</li>
<li>The output view is configured as an Aggregation type calculation view with reportingEnabled visibility, designed for consumption by SAP Analytics Cloud, SAP BusinessObjects, BEx Analyzer/Analysis for Office, or direct SQL/OData queries from external BI tools, supporting ad-hoc reporting, dashboard visualization, and operational reporting for retail pharmacy management and finance teams.</li>
<li>The view includes specialized calculated measures for business rule implementation such as flash sale unit logic based on customer type classification (F/M/R for positive units, X/Y/Z for negative/return units) and COVID-19 unit logic based on workstation ID and customer type (C for positive units, W for negative/wastage units), enabling accurate inventory and revenue reconciliation aligned with retail pharmacy business processes.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
