<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation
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
            <td style="padding:8px;border:1px solid #ddd;">This SQLScript procedure takes a weekly snapshot of CAR data every Monday at 5am, capturing Flash Sales data for the prior week from the composite calculation view and storing it in a static table for reporting purposes.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

The STP_WSS_FLASH_SALES procedure is designed to capture a weekly snapshot of CVS Flash Sales data by extracting Front Store and Pharmacy sales metrics from a composite calculation view and loading them into a persistent table. This procedure runs every Monday at 5am to consolidate the prior week's business data, supporting weekly financial reporting and analysis across CVS retail stores. The process handles timezone conversions, business week calculations, and includes COVID-related sales metrics for comprehensive flash reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure follows a sequential logic flow that calculates date ranges and timestamp boundaries, deletes existing data from the target table, and then performs a single INSERT operation from the source calculation view using input parameters. The procedure uses SQLScript with SQL SECURITY DEFINER mode and operates under the CVS_FRIP schema.

<b>Key Components:</b> The primary components include the SQLScript Procedure STP_WSS_FLASH_SALES, the source Composite Calculation View CV_COMP_FIN_FLASH from the _SYS_BIC schema, and the target table TBL_WSS_FLASH_SALES. The procedure declares and initializes multiple variables for date calculations (V_CURRENT_DATE, V_ADJ, V_WEEK_ENDING_FROM_DATE, V_WEEK_ENDING_TO_DATE) and timestamp filtering (V_UPDATE_TIMESTAMP_FROM, V_UPDATE_TIMESTAMP_TO). The calculation view is invoked with four placeholder parameters (IP_WEEK_ENDING_TO, IP_WEEK_ENDING_FROM, IP_UPD_TIMESTAMP_FROM, IP_UPD_TIMESTAMP_TO) to filter the appropriate weekly data.

<b>Dependencies & Performance:</b> The procedure depends on the HANA calculation view CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH which itself references the underlying CAR data source view CV_COMP_FLASH_SALES. Performance is optimized through parameterized filtering at the calculation view level, restricting data to a specific business week range and timestamp window. The DELETE-then-INSERT pattern ensures data consistency by truncating the target table before loading fresh weekly snapshots. Timezone handling logic accounts for GMT-to-local time conversion (UTC-5 for Eastern Time) to ensure all validation timestamps are correctly captured, addressing historical data loss issues where rows with GMT timestamps outside the local time boundary were previously excluded.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Declare and Initialize Variables
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate Current Date and Weekday Adjustment
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Compute Week Ending Date Range
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Compute Update Timestamp Range with GMT Conversion
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Delete Existing Data from TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Query CV_COMP_FIN_FLASH with Placeholder Parameters
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Insert Weekly Snapshot into TBL_WSS_FLASH_SALES
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Log Execution Parameters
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
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RETAILSTOREID</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">BUSINESSDAYDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Business day date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Fiscal year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRPERIOD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Fiscal period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRYRP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Year period combination</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_ENDING_DATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar week ending date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store comparable week flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy comparable week flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Emerging market indicator</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting market code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reporting market description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar comparable flag</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Division description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Region description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - District description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy division code for ARD realignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy area code for ARD realignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy region code for ARD realignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy district code for ARD realignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Fiscal week end date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Fiscal week start date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calendar week number</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store city</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Store state</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store sales amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Reduction amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_SALESAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy sales amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Front Store units</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy count greater than or equal to 84 days new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_GE84_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy count greater than or equal to 84 days refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_SCRIPTS_90AS3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated 90-day scripts as 3</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_NS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy count new scripts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_RX_CNT_RE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated Pharmacy count refills</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">EMP_REDUCTIONAMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Employee reduction amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Profit center description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store open date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy open date</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">RX_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Pharmacy update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">FS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Front Store update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">SCRIPTS_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Scripts update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">ZZ_UPD_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - General update timestamp</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">SNAPSHOT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENT_TIMESTAMP</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current timestamp at execution</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_BY</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">SESSION_USER</td>
<td style="padding:8px;border:1px solid #ddd;">System-generated - Current session user</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">TRANSCURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Transaction currency</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Area description</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CVD_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - COVID amount from TLOGF summary</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_FLASH_SALES</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_FIN_FLASH</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_CVD_UNITS</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment - Calculated COVID units from TLOGF summary</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 SQLScript Procedure, 1 Composite Calculation View (CV_COMP_FIN_FLASH), 1 Target Table (TBL_WSS_FLASH_SALES)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 source calculation view (CV_COMP_FIN_FLASH) which references underlying view CV_COMP_FLASH_SALES</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 joins in the procedure itself; joins are handled within the source calculation view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 temporary tables; uses 6 declared variables for date and timestamp calculations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">0 aggregate functions in the procedure; aggregation is pre-calculated in the source calculation view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">1 DELETE operation, 1 INSERT operation, 5 date/timestamp calculation expressions using ADD_DAYS, REPLACE, TO_CHAR, TO_DECIMAL, WEEKDAY functions</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 IF/CASE statements; logic is linear with no branching</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple sequential workflow: variable declaration → date calculation → data deletion → data insertion → log output</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Parameterized filtering at calculation view level reduces data volume; DELETE-then-INSERT pattern ensures data consistency; timestamp range expanded to avoid data loss from GMT/local time conversion issues; scheduled execution at 5am Monday aligns with validation job timing</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Processes one week of data (7 days) per store across all CVS retail locations; volume depends on number of active stores</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Depends on HANA calculation view CV_COMP_FIN_FLASH with 4 input parameters; indirect dependency on CAR system view CV_COMP_FLASH_SALES; relies on TLOGF and TLOGF_X tables for COVID data; no external ABAP routines or function modules</td>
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
<li>The procedure outputs a weekly snapshot of Flash Sales data stored in the TBL_WSS_FLASH_SALES table, containing 53 columns covering store identification, organizational hierarchy, sales metrics, pharmacy script counts, and COVID-related amounts.</li>
<li>The output supports weekly financial flash reporting for CVS retail operations, enabling business users to analyze Front Store and Pharmacy performance across divisions, regions, districts, and areas with comparable week indicators.</li>
<li>Data is consumed by downstream reporting tools and legacy file extracts that run at 5:15am Monday, providing executive leadership with timely visibility into prior week sales performance.</li>
<li>The procedure generates a log output displaying the week ending date, week starting date, and update timestamp range used for the data extraction, supporting operational monitoring and troubleshooting.</li>
<li>The snapshot includes COVID-specific metrics (CVD_AMOUNT and CAL_CVD_UNITS) added to match legacy file requirements and support pandemic-related business analysis.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
