<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - STP_WSS_SRP_ATTRIBUTES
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
            <td style="padding:8px;border:1px solid #ddd;">SQLScript procedure to insert store attribute and comparison flag data from calculation views into target tables for CVS FRIP Weekly Store Scorecard reporting.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

The STP_WSS_SRP_ATTRIBUTES procedure is designed to populate two target tables (TBL_WSS_SRP_ATTR_ACT and TBL_WSS_SRP_COMPFLAG) with store attribute and comparison flag data sourced from two calculation views (CV_BASE_MD_SRPACT_S4 and CV_BASE_MD_COMPFL_S4). This procedure supports the CVS FRIP Weekly Store Scorecard by refreshing store master data and weekly comparison flags, enabling accurate reporting and analysis of store performance metrics. The procedure executes a delete-and-reload pattern, ensuring that the target tables contain the most current snapshot of store attributes and comparison indicators for the prior fiscal week.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure follows a sequential delete-and-reload pattern: it first retrieves the prior fiscal week using a scalar function (SFN_PRIOR_FISCAL_WEEK), then deletes all existing records from both target tables (TBL_WSS_SRP_ATTR_ACT and TBL_WSS_SRP_COMPFLAG), and finally inserts fresh data from two calculation views (CV_BASE_MD_SRPACT_S4 and CV_BASE_MD_COMPFL_S4), appending snapshot timestamp and session user metadata.

<b>Key Components:</b> The procedure includes two HANA Calculation Views (CV_BASE_MD_SRPACT_S4 for store attributes and CV_BASE_MD_COMPFL_S4 for comparison flags), two target HANA tables (TBL_WSS_SRP_ATTR_ACT and TBL_WSS_SRP_COMPFLAG), one scalar function (SFN_PRIOR_FISCAL_WEEK), two local variables (V_WEEK and V_LY_WEEK), DELETE statements to truncate target tables, and INSERT-SELECT statements to load data with runtime metadata (CURRENT_TIMESTAMP and SESSION_USER).

<b>Dependencies & Performance:</b> The procedure depends on the scalar function CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK to determine the prior fiscal week dynamically, and on the _SYS_BIC schema calculation views for source data. Performance is optimized through a full truncate-and-reload approach rather than incremental updates, suitable for master data refresh scenarios where the data volume is manageable and complete refresh ensures data consistency. The WHERE clause filter on ZWEEK = :V_WEEK in the second INSERT ensures only the relevant week's comparison flags are loaded, reducing unnecessary data movement.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Retrieve Prior Fiscal Week (SFN_PRIOR_FISCAL_WEEK)
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete All Records from TBL_WSS_SRP_ATTR_ACT
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete All Records from TBL_WSS_SRP_COMPFLAG
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Store Attributes from CV_BASE_MD_SRPACT_S4
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Comparison Flags from CV_BASE_MD_COMPFL_S4 (Filtered by V_WEEK)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Append Snapshot Metadata (CURRENT_TIMESTAMP, SESSION_USER)
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END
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
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client ID</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">KOKRS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">KOKRS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Controlling Area</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">KOSTL</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">KOSTL</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Cost Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Close Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Operating Hours</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Close Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Operating Hours</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting Market Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting Market Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ADDRESS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ADDRESS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Address</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - City</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - State</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Zip Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Manager</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Manager</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Manager</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Manager</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Zone Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Zone Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Major Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Major Region</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Type</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Type Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Store Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Store Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Distribution Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Distribution Center Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_24_HR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_24_HR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - 24 Hour Store Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_CLOSED_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_CLOSED_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Closed Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_RELOC_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_RELOC_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Relocation Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Construction Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Construction Close Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_RELO_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_RELO_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Construction Relocation Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RELOCATION_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RELOCATION_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Relocation Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Emerging Market Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Budget Emerging Market Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Company Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Company Code Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Original Front Store Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Original Pharmacy Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_ONE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_ONE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Group One</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_TWO</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_TWO</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Group Two</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ARD_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ARD_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - ARD Sort Key</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Cost Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGIION_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">REGIION_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Cost Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - County Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - County Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Square Feet Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Total Square Feet Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_BRACKET_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_BRACKET_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Square Feet Bracket Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Square Feet Sort Key</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Acquisition Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Acquisition Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_ADD_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_ADD_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Photo Lab Add Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Photo Lab Close Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MIN_HRS_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MIN_HRS_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Minimum Hours Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CREATEDBY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CREATEDBY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Created By</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_ON</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_SRPACT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_ON</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Created On</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System Function</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current timestamp at load execution</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">System Function</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current session user executing the procedure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client ID</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">COMP_VER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Comparison Version</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with Filter - Week (filtered by V_WEEK parameter)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZMONTH</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZMONTH</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Month</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">ZYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Comparison Previous</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_PRE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Comparison Previous</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Comparison Month</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_MON</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Comparison Month</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Comparison Week</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_COMPFL_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Comparison Week</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System Function</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current timestamp at load execution</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_COMPFLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">System Function</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current session user executing the procedure</td>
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
<td style="padding:8px;border:1px solid #ddd;">4 (2 Calculation Views, 2 Target Tables, 1 Scalar Function)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">2 (CV_BASE_MD_SRPACT_S4, CV_BASE_MD_COMPFL_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No joins in procedure logic; joins may exist within source calculation views)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (Direct insert from calculation views to target tables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No aggregation in procedure; aggregation may exist within source calculation views)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">4 (2 DELETE statements, 2 INSERT-SELECT statements, 1 SELECT for fiscal week retrieval)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">1 (WHERE clause filter on ZWEEK = :V_WEEK for comparison flag load)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Sequential 5-step workflow: retrieve prior week, delete table 1, delete table 2, insert into table 1, insert into table 2</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Full truncate-and-reload pattern suitable for master data refresh; no incremental load logic; WHERE clause filtering on ZWEEK reduces data volume for comparison flag table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in procedure; depends on store master data volume (typically thousands of stores)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 external dependencies: 1 scalar function (SFN_PRIOR_FISCAL_WEEK), 2 calculation views in _SYS_BIC schema (CV_BASE_MD_SRPACT_S4, CV_BASE_MD_COMPFL_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">35</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Sensitive Classification</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ADDRESS</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Store Physical Address</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Store City Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Store State Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Store Zip Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - County Geographic Identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">PII - County Description</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>TBL_WSS_SRP_ATTR_ACT: A comprehensive store attribute table containing 70 fields of store master data including store identifiers, organizational hierarchy (division, area, region, district, zone), geographic information, operational dates and hours, store characteristics, and financial attributes for all active stores in the CVS FRIP system.</li>
<li>TBL_WSS_SRP_COMPFLAG: A comparison flag table containing 13 fields that track store comparability indicators (front store and pharmacy) across different time periods (previous, month, week) for the prior fiscal week, enabling accurate year-over-year and period-over-period performance analysis.</li>
<li>Both tables include snapshot metadata (SNAPSHOT_TIMESTAMP and CREATED_BY/SESSION_USER) to track data lineage and audit the timing and source of each data load execution.</li>
<li>The outputs support the CVS FRIP Weekly Store Scorecard reporting framework, enabling business users to analyze store performance metrics with accurate store attributes and valid comparison flags for trend analysis and benchmarking.</li>
<li>Data is consumed by downstream reporting tools and analytics applications that require current store master data and weekly comparison indicators for operational and financial reporting purposes.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
