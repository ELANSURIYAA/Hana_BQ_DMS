<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_COMP_FLASH_SALES - Calculation View Documentation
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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Flash Sales Extract from CAR</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FLASH_SALES is a HANA Calculation View designed to consolidate and aggregate flash sales data from multiple retail transaction sources including front store sales, pharmacy sales, prescription scripts, employee discounts, and COVID-related sales. The view combines data from base transaction logs (TLOGF) and navigation index (NAVIX) sources, applies business rules through calculated attributes and filters, and produces a comprehensive daily sales summary by retail store for reporting and analytics purposes.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered architecture starting with 13 data sources (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) that flow through 24 calculation nodes organized in a hierarchical pattern: initial Projection nodes filter and rename source fields, Join nodes combine data with parameter-driven retail type and discount type filters, a Union node consolidates all transaction streams, an Aggregation node summarizes measures by store and date, and a final Join node merges the aggregated data with the NAVIX base to ensure complete store-day coverage.

<b>Key Components:</b> The view contains 9 Projection nodes (NAVIX, FS_SALES, FS_DISCOUNT, RX_SALES, SCRIPTS, NAVIX_2, EMP_DISCOUNT, FS_RETAIL_TYPES, EMP_DISC_TYPES, RX_RETAIL_TYPES, FS_DISC_TYPES, COVID_SALES, RX_RETAIL_TYPES_COVID, SCRIPT_KPIs), 7 Join nodes (Join_1 through Join_6, MERGED), 1 Union node (Union_1), and 1 Aggregation node (COMBINE_DATA). SCRIPT_KPIs includes 6 calculated attributes using COLUMN_ENGINE expressions for conditional logic (CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS). Parameter-driven filters are applied via CV_BASE_PARAMETERS to restrict retail type codes and discount type codes.

<b>Dependencies & Performance:</b> The view depends on four base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS) from the SAPCAR.CVS_FRIP.Base package. All joins use inner join type with cardinality CN_1 or C1_N, optimized for HANA Calculation Engine execution. The view employs filter pushdown on RECORDQUALIFIER fields (values 5 and 6) and PARAM_NAME fields to reduce data volume early in the processing chain. Aggregation is performed at the MANDT, RETAILSTOREID, BUSINESSDAYDATE level with SUM, COUNT, and MAX functions applied to 24 measures, enabling efficient summarization of transaction-level data into daily store-level KPIs.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_NAVIX
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
NAVIX Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_SALES Projection Filter RECORDQUALIFIER=5
</div>
<div style="grid-column:8; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:10; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:1; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_RETAIL_TYPES Filter PARAM_NAME
</div>
<div style="grid-column:11; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:3; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_2 FS_SALES with FS_RETAIL_TYPES
</div>
<div style="grid-column:10; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:3; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:8; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:3; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_SALES Projection Filter RECORDQUALIFIER=5
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES Filter PARAM_NAME
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 RX_SALES with RX_RETAIL_TYPES
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISCOUNT Projection Filter RECORDQUALIFIER=6
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:10; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:5; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FS_DISC_TYPES Filter PARAM_NAME
</div>
<div style="grid-column:11; grid-row:6; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:7; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 FS_DISCOUNT with FS_DISC_TYPES
</div>
<div style="grid-column:10; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:7; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF
</div>
<div style="grid-column:8; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:7; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISCOUNT Projection Filter RECORDQUALIFIER=6
</div>
<div style="grid-column:6; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:7; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:4; grid-row:7; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:7; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
EMP_DISC_TYPES Filter PARAM_NAME
</div>
<div style="grid-column:3; grid-row:8; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:9; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 EMP_DISCOUNT with EMP_DISC_TYPES
</div>
<div style="grid-column:4; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:9; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_X
</div>
<div style="grid-column:6; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:9; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPTS Projection
</div>
<div style="grid-column:8; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:9; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_NAVIX
</div>
<div style="grid-column:10; grid-row:9; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:9; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
NAVIX_2 Projection
</div>
<div style="grid-column:11; grid-row:10; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:11; grid-row:11; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_1 SCRIPTS with NAVIX_2
</div>
<div style="grid-column:10; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:9; grid-row:11; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
SCRIPT_KPIs Projection with Calculated Attributes
</div>
<div style="grid-column:8; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:7; grid-row:11; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_TLOGF_COVID
</div>
<div style="grid-column:6; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:11; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COVID_SALES Projection
</div>
<div style="grid-column:4; grid-row:11; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:11; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_PARAMETERS
</div>
<div style="grid-column:3; grid-row:12; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:13; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
RX_RETAIL_TYPES_COVID Filter PARAM_NAME
</div>
<div style="grid-column:4; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:13; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_6 COVID_SALES with RX_RETAIL_TYPES_COVID
</div>
<div style="grid-column:6; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:13; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 Combine All Streams
</div>
<div style="grid-column:8; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:13; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
COMBINE_DATA Aggregation
</div>
<div style="grid-column:10; grid-row:13; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:11; grid-row:13; width:110px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
MERGED Join with NAVIX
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
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Client identifier from NAVIX base</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Retail Store ID from NAVIX base</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_NAVIX</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business Day Date from NAVIX base</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">COMBINE_DATA</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction Currency from aggregated data</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation SUM - Front Store Sales Amount filtered by RECORDQUALIFIER=5 and FS_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation SUM - Flash Sale Discount Amount filtered by RECORDQUALIFIER=6 and FS_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation SUM - Pharmacy Sales Amount filtered by RECORDQUALIFIER=5 and RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation SUM - Employee Discount Amount filtered by RECORDQUALIFIER=6 and EMP_DISC_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_COVID</td>
<td style="padding:8px;border:1px solid #ddd;">SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation SUM - COVID Sales Amount filtered by RX_RETAIL_TYPE_CODE parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(IN(ZZ_CUSTTYPE,'F','M','R'),1,IF(IN(ZZ_CUSTTYPE,'X','Y','Z'),-1,0)) - Flash Sale Units based on customer type</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_CUSTTYPE, WORKSTATIONID</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - IF(WORKSTATIONID='0000000555',IF(IN(ZZ_CUSTTYPE,'C'),1,IF(IN(ZZ_CUSTTYPE,'W'),-1,0)),0) - COVID Units based on workstation and customer type</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_NS='',0,int(ZZ_RX_CNT_NS)) - Convert empty string to 0, otherwise cast to integer</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_REFILL='',0,int(ZZ_RX_CNT_REFILL)) - Convert empty string to 0, otherwise cast to integer</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_NS='',0,int(ZZ_RX_CNT_GE84_NS)) - Convert empty string to 0, otherwise cast to integer</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated Attribute - if(ZZ_RX_CNT_GE84_RE='',0,int(ZZ_RX_CNT_GE84_RE)) - Convert empty string to 0, otherwise cast to integer</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Prescription Count New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_REFILL</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Prescription Count Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Prescription Count GE84 New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Prescription Count GE84 Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Medicare Prescription Count GE84 New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_RX_MCRX_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation COUNT - Medicare Prescription Count GE84 Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation MAX - Maximum update timestamp across all source streams</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation MAX - Maximum update timestamp for Front Store Sales</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation MAX - Maximum update timestamp for Pharmacy Sales</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">MERGED</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_TLOGF_X</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregation MAX - Maximum update timestamp for Scripts</td>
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
<td style="padding:8px;border:1px solid #ddd;">24 calculation nodes (9 Projection, 7 Join, 1 Union, 1 Aggregation, 6 parameter filter projections)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">5 distinct base calculation views (CV_BASE_NAVIX, CV_BASE_TLOGF, CV_BASE_TLOGF_X, CV_BASE_TLOGF_COVID, CV_BASE_PARAMETERS)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">7 joins total - Join_1 (SCRIPTS with NAVIX_2, Inner Join, CN_1), Join_2 (FS_SALES with FS_RETAIL_TYPES, Inner Join, CN_1), Join_3 (EMP_DISCOUNT with EMP_DISC_TYPES, Inner Join, CN_1), Join_4 (RX_SALES with RX_RETAIL_TYPES, Inner Join, CN_1), Join_5 (FS_DISCOUNT with FS_DISC_TYPES, Inner Join, CN_1), Join_6 (COVID_SALES with RX_RETAIL_TYPES_COVID, Inner Join, CN_1), MERGED (NAVIX with COMBINE_DATA, Inner Join, C1_N)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">1 intermediate aggregation node (COMBINE_DATA) that aggregates union results before final merge</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">15 aggregation measures - 10 SUM (FS_SALESAMOUNT, REDUCTIONAMOUNT, RX_SALESAMOUNT, EMP_REDUCTIONAMOUNT, CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CVD_AMOUNT, CAL_CVD_UNITS), 6 COUNT (ZZ_RX_CNT_NS, ZZ_RX_CNT_REFILL, ZZ_RX_CNT_GE84_NS, ZZ_RX_CNT_GE84_RE, ZZ_RX_MCRX_GE84_NS, ZZ_RX_MCRX_GE84_RE), 4 MAX (ZZ_UPD_TIMESTAMP, FS_UPD_TIMESTAMP, RX_UPD_TIMESTAMP, SCRIPTS_UPD_TIMESTAMP)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">13 projection nodes with field renaming and aliasing, 6 calculated attributes in SCRIPT_KPIs node using COLUMN_ENGINE expressions, 8 filter conditions on RECORDQUALIFIER and PARAM_NAME fields</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">6 calculated attributes with conditional IF/IN logic - CAL_FS_UNITS (customer type classification), CAL_CVD_UNITS (workstation and customer type classification), CAL_RX_CNT_GE84_NS (empty string handling), CAL_RX_CNT_GE84_RE (empty string handling), CAL_RX_CNT_NS (empty string handling), CAL_RX_CNT_RE (empty string handling)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">6 parallel data streams (FS_SALES, RX_SALES, FS_DISCOUNT, EMP_DISCOUNT, SCRIPTS, COVID_SALES) that are filtered by parameter-driven retail/discount types, then unified and aggregated before final merge with NAVIX base</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Filter pushdown applied early via RECORDQUALIFIER and PARAM_NAME filters to reduce data volume, COLUMN_ENGINE expressions for calculated attributes enable native HANA optimization, aggregation performed at store-day level reduces result set size, inner joins ensure only matching records are processed</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Daily transaction-level data aggregated to store-day summary level, union of 6 transaction streams before aggregation, final output contains one record per store per business day</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Dependencies on 5 base calculation views from SAPCAR.CVS_FRIP.Base package, parameter-driven filtering via CV_BASE_PARAMETERS for retail type codes and discount type codes, no external ABAP routines or function modules</td>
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
<li>The calculation view outputs a daily aggregated dataset containing 4 dimension attributes (MANDT, RETAILSTOREID, BUSINESSDAYDATE, TRANSCURRENCY) and 19 measures covering front store sales, pharmacy sales, prescription script counts, discount amounts, COVID-related sales, and update timestamps.</li>
<li>Key business metrics include FS_SALESAMOUNT (front store sales), RX_SALESAMOUNT (pharmacy sales), REDUCTIONAMOUNT (flash sale discounts), EMP_REDUCTIONAMOUNT (employee discounts), CVD_AMOUNT (COVID sales), CAL_FS_UNITS and CAL_CVD_UNITS (transaction unit counts), and various prescription script counts (new scripts, refills, GE84 scripts, Medicare scripts).</li>
<li>The output supports flash sales reporting and analytics by consolidating multiple transaction types into a single daily store-level summary, enabling business users to analyze sales performance, discount effectiveness, prescription volumes, and COVID-related impacts across retail stores.</li>
<li>The view is enabled for reporting consumption (visibility="reportingEnabled") and can be consumed directly by SAP Analytics Cloud, BEx Analyzer, Analysis for Office, BusinessObjects, or any HANA SQL client through direct SQL queries or OData services.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.2847 USD
