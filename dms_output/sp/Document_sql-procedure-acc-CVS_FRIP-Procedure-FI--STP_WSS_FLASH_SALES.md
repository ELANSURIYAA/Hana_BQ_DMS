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
            <td style="padding:8px;border:1px solid #ddd;">This procedure takes a weekly snapshot of CAR financial flash sales data every Monday at 5am, extracting data from the composite calculation view and loading it into a static table for weekly reporting and analysis.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

The STP_WSS_FLASH_SALES SQLScript procedure is designed to capture weekly snapshot data of CVS Front Store (FS) and Pharmacy (RX) sales metrics for financial flash reporting. It executes every Monday at 5am, extracting the prior week's business data from the CV_COMP_FIN_FLASH composite calculation view and loading it into the TBL_WSS_FLASH_SALES target table, supporting weekly financial performance analysis across stores, districts, regions, and divisions.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure follows a sequential SQLScript logic flow that begins with date variable initialization, calculates dynamic week-ending date ranges and update timestamp boundaries based on the current execution date, deletes existing data from the target table, and performs a single INSERT-SELECT operation from the source calculation view using input parameters. The procedure concludes with a diagnostic log output displaying the calculated date and timestamp parameters used for the extraction.

<b>Key Components:</b> The primary components include the SQLScript stored procedure STP_WSS_FLASH_SALES, the source HANA Composite Calculation View CV_COMP_FIN_FLASH (located in _SYS_BIC schema under CVS_FRIP.Composite.FI), the target table TBL_WSS_FLASH_SALES (located in CVS_FRIP schema), four input placeholders (IP_WEEK_ENDING_TO, IP_WEEK_ENDING_FROM, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO) passed to the calculation view, and session-level variables (V_CURRENT_DATE, V_ADJ, V_WEEK_ENDING_FROM_DATE, V_WEEK_ENDING_TO_DATE, V_UPDATE_TIMESTAMP_FROM, V_UPDATE_TIMESTAMP_TO) for dynamic date and timestamp calculation.

<b>Dependencies & Performance:</b> The procedure depends on the HANA Calculation View CV_COMP_FIN_FLASH which aggregates data from underlying CAR (Corporate Analytical Repository) sources including TLOGF and TLOGF_X tables for COVID-related metrics. Performance is optimized through the use of calculation view input parameters that push down filter predicates (week-ending date range and update timestamp range) directly to the calculation engine, eliminating the need for post-query filtering. The procedure uses SQL SECURITY DEFINER mode and operates under the default CVS_FRIP schema. The update timestamp logic has been adjusted multiple times to handle GMT/UTC timezone conversions and ensure complete data capture, with the current implementation using a wide timestamp window (091401 to 230000) to avoid missing transactions that arrive with delayed posting dates.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Declare and Initialize Date Variables
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Get Current Date and Weekday Adjustment
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate Week Ending Date Range
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate Update Timestamp Range
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete Existing Data from TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Query CV_COMP_FIN_FLASH with Parameters
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Data into TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Add Snapshot Timestamp and Created By
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output Diagnostic Log
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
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
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - SAP Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Store identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Profit Center code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Business day date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Fiscal year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Fiscal period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Fiscal year period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calendar week ending date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Front Store comparable week flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy comparable week flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Emerging market indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Reporting market code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Reporting market description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calendar comparable flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Division code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Division description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Region code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Region description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - District code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - District description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy Division code (added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy Area code (added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy Region code (added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy District code (added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Fiscal week ending date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Fiscal week starting date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calendar week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Store city</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Store state</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Front Store sales amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Reduction amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy sales amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated Front Store units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated Pharmacy count greater than or equal to 84 days new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated Pharmacy count greater than or equal to 84 days refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated 90-day scripts as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated Pharmacy new scripts count</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated Pharmacy refills count</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Employee reduction amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Profit Center description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Front Store open date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy open date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Pharmacy update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Front Store update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Scripts update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - General update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System Generated</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated timestamp at procedure execution time using CURRENT_TIMESTAMP function</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">System Generated</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated user identifier from SESSION_USER function</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Transaction currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Area code (added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Area description (added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - COVID amount (added 2/9/2022 for COVID AB)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct 1:1 mapping - Calculated COVID units (added 2/9/2022 for COVID AB)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 SQLScript procedure, 1 source calculation view (CV_COMP_FIN_FLASH), 1 target table (TBL_WSS_FLASH_SALES)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source calculation view (CV_COMP_FIN_FLASH) which aggregates data from underlying TLOGF and TLOGF_X tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 explicit joins in procedure; joins are encapsulated within the source calculation view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 temporary tables; 6 local variables used for date and timestamp calculations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 aggregate functions in procedure; aggregation logic is pre-computed in the source calculation view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 DELETE operation, 1 INSERT-SELECT operation, 6 variable assignments with date/timestamp calculations using TO_DATE, ADD_DAYS, REPLACE, TO_CHAR, TO_DECIMAL, and WEEKDAY functions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 explicit IF/CASE statements; conditional filtering is handled via calculation view input parameters</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Linear workflow with 5 main steps: variable initialization, weekday adjustment calculation, date range calculation, timestamp range calculation, data deletion, and data insertion</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Uses HANA Calculation Engine for source view processing; input parameters enable predicate pushdown to minimize data transfer; full table truncate-and-load pattern (DELETE followed by INSERT) for weekly snapshot; scheduled execution at 5am Monday to align with validation job completion</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Processes 7 days of data per store (one business week) for all CVS retail stores; exact volume not specified but designed for enterprise-scale weekly flash reporting</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Depends on _SYS_BIC schema calculation view CV_COMP_FIN_FLASH; uses 4 input placeholders (IP_WEEK_ENDING_TO, IP_WEEK_ENDING_FROM, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO); requires CVS_FRIP schema access; no external ABAP routines or function modules</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">35/100 - Medium-low complexity. The procedure has straightforward logic with minimal branching, but requires careful date/timestamp calculation and timezone handling. The complexity lies primarily in understanding the business timing requirements and ensuring correct week-ending date range and update timestamp boundaries to capture complete weekly data without duplication.</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location (Store City)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location (Store State)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The primary output is the TBL_WSS_FLASH_SALES table containing a weekly snapshot of Front Store and Pharmacy sales metrics, including sales amounts, units, prescription counts, and organizational hierarchy attributes for all CVS retail stores.</li>
<li>The table supports weekly financial flash reporting by capturing 7 days of business data per store (Monday through Sunday) with 54 columns covering sales performance, comparable store flags, geographic and organizational dimensions, and COVID-related metrics.</li>
<li>The output aligns with CVS FRIP (Financial Reporting and Insights Platform) business goals by providing consistent weekly snapshots for trend analysis, variance reporting, and executive dashboards comparing Front Store versus Pharmacy performance across divisions, regions, districts, and areas.</li>
<li>The data is consumed by downstream reporting tools and legacy file extracts that run at 5:15am Monday, immediately after the snapshot procedure completes, ensuring timely availability of weekly performance data for business stakeholders.</li>
<li>A diagnostic log output displays the calculated week-ending date range and update timestamp boundaries used for each execution, supporting operational monitoring and troubleshooting of the snapshot process.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.4750 USD
