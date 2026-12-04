<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation - STP_WSS_FLASH_SALES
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
            <td style="padding:8px;border:1px solid #ddd;">This procedure takes a weekly snapshot of CAR data every Monday at 5am, capturing Front Store and Pharmacy sales data for the prior business week from the composite calculation view and loading it into a persistent table for reporting and analysis purposes.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

The STP_WSS_FLASH_SALES SQLScript procedure is designed to capture weekly snapshots of consolidated Front Store and Pharmacy sales data from CVS stores. It executes every Monday at 5am to extract the prior week's business data from a composite calculation view, applying date and timestamp filters to ensure accurate weekly data capture, and loads the results into a persistent target table for downstream reporting and business intelligence consumption.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure follows a sequential SQLScript logic flow that begins with variable declarations for date calculations, computes the prior business week boundaries based on the current date and weekday adjustment, sets update timestamp ranges to filter validation data, deletes existing data from the target table, and executes a single INSERT statement that reads from the source calculation view with placeholder parameters before logging execution details.

<b>Key Components:</b> The primary components include the SQLScript stored procedure STP_WSS_FLASH_SALES, the source composite calculation view CV_COMP_FIN_FLASH located in the _SYS_BIC schema under CVS_FRIP.Composite.FI, the target persistent table TBL_WSS_FLASH_SALES in the CVS_FRIP schema, four input placeholders for the calculation view (IP_WEEK_ENDING_TO, IP_WEEK_ENDING_FROM, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO), date manipulation functions (TO_DATE, ADD_DAYS, WEEKDAY, REPLACE, TO_CHAR), and session variables (CURRENT_DATE, CURRENT_TIMESTAMP, SESSION_USER).

<b>Dependencies & Performance:</b> The procedure depends on the HANA calculation view CV_COMP_FIN_FLASH which consolidates data from underlying CAR validation processes and TLOGF transaction logs, relies on precise timing coordination with upstream validation jobs that run at 4:05am and 5:15am to avoid data duplication, uses a full delete-and-reload pattern rather than delta processing which may impact performance for large datasets, and includes timestamp range logic that was adjusted multiple times to handle GMT/UTC timezone conversions and capture all relevant validation records while excluding subsequent validation runs.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Declare Variables and Get Current Date
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate Weekday Adjustment
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Compute Week Ending Date Range
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Set Update Timestamp From and To
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete Existing Data from Target Table
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Read from CV_COMP_FIN_FLASH with Placeholders
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Data into TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Log Execution Details
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - SAP Client</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Store Identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Business Day Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Fiscal Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Fiscal Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Fiscal Year Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calendar Week Ending Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store Comp Week Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Comp Week Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Emerging Market Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Reporting Market Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Reporting Market Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Comparable Store Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Division Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Region Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - District Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Division Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Area Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Region Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy District Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Fiscal Week End Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Fiscal Week Start Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calendar Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Store City</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Store State</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Reduction Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calculated Front Store Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Count Greater or Equal 84 New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Count Greater or Equal 84 Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calculated Scripts 90 as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calculated Pharmacy Count New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calculated Pharmacy Count Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Employee Reduction Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Profit Center Text Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Pharmacy Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Front Store Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Scripts Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - General Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System Function - Captures procedure execution timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System Function - Captures executing user session</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Transaction Currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area Code (Added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Area Description (Added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - COVID Amount (Added 2/9/2022 for COVID AB)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - Calculated COVID Units (Added 2/9/2022 for COVID AB)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 SQLScript Procedure, 1 Calculation View (CV_COMP_FIN_FLASH), 1 Target Table (TBL_WSS_FLASH_SALES)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source (Composite Calculation View CV_COMP_FIN_FLASH)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 joins in procedure logic (joins are embedded within the source calculation view)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 temporary tables (direct insert from calculation view to target table)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 aggregations in procedure (aggregations are pre-calculated in source calculation view)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">7 date manipulation functions (TO_DATE, WEEKDAY, ADD_DAYS, TO_CHAR, REPLACE, TO_DECIMAL), 1 DELETE statement, 1 INSERT statement</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 conditional statements (logic is deterministic based on date calculations)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Sequential workflow with 6 main steps: variable declaration, weekday adjustment calculation, date range computation, timestamp range setting, delete operation, insert operation with 4 placeholder parameters</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Full delete-and-reload pattern (no delta processing), scheduled execution at 5am Monday to align with upstream validation jobs, timestamp filtering adjusted to handle GMT/UTC timezone differences and avoid duplicate data from subsequent validation runs, relies on calculation view optimization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Weekly snapshot processing covering 7 days of data per store across all CVS retail locations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Dependencies on calculation view CV_COMP_FIN_FLASH with 4 input placeholders, coordination with upstream CAR validation jobs (4:05am and 5:15am), reliance on TLOGF and TLOGF_X transaction log tables via calculation view</td>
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
<td style="padding:8px;border:1px solid #ddd;" colspan="2">No sensitive data found</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The primary output is the TBL_WSS_FLASH_SALES persistent table containing a weekly snapshot of consolidated Front Store and Pharmacy sales metrics for all CVS retail stores, including 54 columns covering sales amounts, transaction units, prescription counts, organizational hierarchy dimensions, and audit timestamps.</li>
<li>The output supports executive flash reporting and weekly sales performance analysis by providing a stable historical snapshot that captures one complete business week of data per store, enabling week-over-week comparisons and trend analysis across divisions, regions, districts, and areas.</li>
<li>The data is consumed by downstream business intelligence tools and reporting applications that query the TBL_WSS_FLASH_SALES table directly via SQL or through SAP BusinessObjects reports and dashboards, supporting CVS FRIP (Financial Reporting and Integrated Planning) team's weekly sales review processes.</li>
<li>The snapshot includes COVID-related metrics (CVD_AMOUNT and CAL_CVD_UNITS) added in 2022 to track pandemic-related business impacts, and Pharmacy ARD realignment dimensions (RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, RX_DISTRICT_CODE) to support organizational restructuring analysis.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
