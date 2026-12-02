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
            <td style="padding:8px;border:1px solid #ddd;">2026-12-02</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">This SQLScript procedure takes a weekly snapshot of CVS Front Store and Pharmacy sales data every Monday at 5am, capturing financial flash metrics including sales amounts, units, prescription counts, and COVID-related data for reporting and analysis purposes.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

The STP_WSS_FLASH_SALES stored procedure is designed to capture weekly snapshot data of CVS Front Store (FS) and Pharmacy (RX) sales metrics for financial flash reporting. It executes every Monday at 5am to extract, transform, and load data from the composite calculation view CV_COMP_FIN_FLASH into the persistent table TBL_WSS_FLASH_SALES, covering the prior business week's performance across retail stores with comprehensive sales, prescription, and organizational hierarchy information.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure follows a sequential ETL pattern: it first declares and initializes date and timestamp variables based on the current execution date, calculates the prior business week's date range (8 days back to 2 days back from current date), deletes existing data from the target table, and then inserts fresh data from the source calculation view using dynamically computed input parameters for week ending dates and update timestamps. The logic includes extensive inline comments documenting historical modifications related to GMT/local time conversion issues, validation timing adjustments, and COVID-19 column additions.

<b>Key Components:</b> The procedure utilizes a HANA Composite Calculation View (CV_COMP_FIN_FLASH) as the source, which itself references CV_COMP_FLASH_SALES from the SAPCAR schema. The target is a persistent HANA table (TBL_WSS_FLASH_SALES) in the CVS_FRIP schema. Key variables include V_CURRENT_DATE for execution date, V_ADJ for weekday adjustment, V_WEEK_ENDING_FROM_DATE and V_WEEK_ENDING_TO_DATE for date range filtering, and V_UPDATE_TIMESTAMP_FROM and V_UPDATE_TIMESTAMP_TO for timestamp-based filtering. The procedure uses four input placeholders ($$IP_WEEK_ENDING_TO$$, $$IP_WEEK_ENDING_FROM$$, $$IP_UPD_TIMESTAMP_FROM$$, $$IP_UPD_TIMESTAMP_TO$$) to parameterize the calculation view query. A final SELECT statement outputs execution parameters to the log.

<b>Dependencies & Performance:</b> The procedure depends on the _SYS_BIC schema calculation view CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH and has a dependency chain to SAPCAR.CVS_FRIP.Composite/CV_COMP_FLASH_SALES. It uses SQL SECURITY DEFINER mode, executing with the privileges of the procedure owner rather than the caller. Performance is optimized through parameterized filtering on week ending dates and update timestamps, though comments indicate historical challenges with timestamp filtering logic due to GMT/local time conversion issues. The procedure performs a full DELETE before INSERT rather than using MERGE/UPSERT, which may impact performance for large datasets but ensures data consistency. The timestamp filtering was intentionally widened (from 09:14:00 to 23:00:00) to avoid missing transactions that arrive after the 5am validation run, trading precision for completeness.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - CV_COMP_FIN_FLASH Calculation View
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Declare and Initialize Variables
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate Weekday Adjustment (V_ADJ)
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Compute Week Ending Date Range
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Compute Update Timestamp Range
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete Existing Data from TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Query CV_COMP_FIN_FLASH with Placeholders
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Data into TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Log Execution Parameters
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - TBL_WSS_FLASH_SALES Table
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - SAP Client</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store Identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Business Day Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Year Period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar Week Ending Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Comp Week Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Comp Week Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Emerging Market Indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting Market Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting Market Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar Comp Flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Division Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Area Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Region Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy District Code (Added for Rx ARD Realignment)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Week End Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Retail Week Start Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar Week Number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store City</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store State</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reduction Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Sales Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Front Store Units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy Count Greater/Equal 84 New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy Count Greater/Equal 84 Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Scripts 90 as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy Count New Scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy Count Refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Employee Reduction Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit Center Text Description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Open Date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Scripts Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - General Update Timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">Derived</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System-Generated - Current execution timestamp at insert time</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">Derived</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System-Generated - Database session user executing the procedure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transaction Currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Code (Added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area Description (Added 5/21/2020)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - COVID Amount (Added 2/9/2022 for COVID AB)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated COVID Units (Added 2/9/2022 for COVID AB)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 SQLScript Procedure with 1 source Calculation View and 1 target table</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 (CV_COMP_FIN_FLASH Calculation View from _SYS_BIC schema)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No explicit joins in the procedure; joins are encapsulated within the source Calculation View)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 (Direct INSERT from source view to target table with no intermediate staging)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 (Aggregation logic is pre-computed in the source Calculation View; procedure performs direct field mapping)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">7 (Variable declarations, weekday calculation using WEEKDAY function, date arithmetic using ADD_DAYS function, string manipulation using REPLACE and TO_CHAR functions, decimal conversion using TO_DECIMAL, DELETE operation, INSERT operation with 4 placeholder parameters)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 (No IF/CASE statements or conditional branches; linear execution flow)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">3 steps (Variable initialization and calculation, DELETE existing data, INSERT new data with parameterized view query)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Full DELETE before INSERT strategy (no incremental load); parameterized filtering on week ending dates and update timestamps passed to Calculation View; timestamp filtering range intentionally widened to 23:00:00 to capture late-arriving transactions; scheduled execution at 5am Monday to align with validation job completion; no explicit indexing or partitioning defined in procedure</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Weekly snapshot covering 7 days of data per store (one row per business day per store); volume depends on number of active retail stores in the CVS network</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Medium - Depends on _SYS_BIC Calculation View (CV_COMP_FIN_FLASH) which references SAPCAR schema view (CV_COMP_FLASH_SALES); relies on HANA system functions (CURRENT_DATE, CURRENT_TIMESTAMP, SESSION_USER, WEEKDAY, ADD_DAYS, TO_CHAR, REPLACE, TO_DECIMAL); uses SQL SECURITY DEFINER requiring specific schema privileges; no external ABAP routines or function modules</td>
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
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Location Data - Store city information that could be combined with other fields to identify specific retail locations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Location Data - Store state information that could be combined with other fields to identify specific retail locations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">Business Identifier - Unique store identifier that could be used to track specific retail location performance</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The procedure produces a weekly snapshot table (TBL_WSS_FLASH_SALES) containing comprehensive CVS retail store performance metrics including Front Store sales amounts and units, Pharmacy sales amounts and prescription counts (new scripts, refills, 90-day scripts), COVID-related sales and units, reduction amounts, and organizational hierarchy dimensions (Division, Region, District, Area) for the prior business week.</li>
<li>The output supports executive flash reporting and weekly sales analysis by providing a consistent historical snapshot of store-level financial and operational metrics, enabling week-over-week comparisons, comp store analysis, and performance tracking across the CVS retail network.</li>
<li>Data is consumed by downstream reporting tools and analytics platforms that query the TBL_WSS_FLASH_SALES table directly via SQL, supporting business intelligence dashboards, executive reporting, and financial analysis workflows for CVS FRIP (Financial Reporting and Insights Platform).</li>
<li>The procedure also outputs an execution log displaying the calculated week ending date, week starting date, and update timestamp range parameters used for the current run, facilitating operational monitoring and troubleshooting.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
