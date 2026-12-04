<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
    SAP BW HANA Asset Documentation - CV_COMP_MD_SRPACT_STATIC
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
            <td style="padding:8px;border:1px solid #ddd;">Wrapper View on Snapshot Table for Store Profile - Attributes Actuals</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_MD_SRPACT_STATIC is a HANA Calculation View that serves as a wrapper view on the snapshot table TBL_WSS_SRP_ATTR_ACT, providing store profile attributes and actuals data for reporting purposes. This view exposes comprehensive store-level master data including organizational hierarchies, operational dates, geographic information, and store characteristics to support retail analytics and business intelligence reporting.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a simple single-layer projection architecture, directly mapping all columns from the source CDS artifact TBL_WSS_SRP_ATTR_ACT to the output without transformations. The view is configured as a CUBE data category with aggregation output type, enabling analytical consumption with measures and attributes clearly separated.

<b>Key Components:</b> The view contains one Projection node (Projection_1) that sources data from the CDS artifact CVS_FRIP.Table::TBL_WSS_SRP_ATTR_ACT. The logical model defines 70 attributes covering store identification, organizational hierarchies, dates, geographic details, and operational characteristics, along with 5 base measures for hours of operation and square footage metrics. All attributes use direct 1-to-1 mapping with no calculated attributes or restricted measures defined.

<b>Dependencies & Performance:</b> The view has a direct dependency on the HANA table TBL_WSS_SRP_ATTR_ACT in the CVS_FRIP schema, accessed as a CDS artifact. The calculation scenario is configured with checkAnalyticPrivileges set to false and defaultClient set to crossClient, allowing cross-client data access. The view is optimized for reporting with translationRelevant set to true and visibility set to reportingEnabled, making it consumable by analytical tools and queries.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START - Source CDS Artifact TBL_WSS_SRP_ATTR_ACT
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Projection_1 - Map all 75 columns from source
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Logical Model - Define 70 attributes and 5 measures
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:78px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END - Output Aggregation View for Reporting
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
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PRCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">KOKRS</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">KOKRS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">KOSTL</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">KOSTL</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Measure with SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">FS_HRS_OPER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Measure with SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ADDRESS</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ADDRESS</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ZONE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MAJOR_REGION</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_TYPE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Measure with SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_STORE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRIBUTION_CNTR_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_24_HR</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">STORE_24_HR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_CLOSED_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_CLOSED_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_RELOC_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_RELOC_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_RELO_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CONST_RELO_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RELOCATION_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RELOCATION_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">BUDGET_EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COMPANY_CODE_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ORIGINAL_RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_ONE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_ONE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_TWO</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">GROUP_TWO</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ARD_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ARD_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGIION_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">REGIION_COST_CENTER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">COUNTY_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RETAIL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Measure with SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">TOTAL_SQFT_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Measure with SUM aggregation)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_BRACKET_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_BRACKET_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">SQFT_SORT_KEY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">ACQUISITION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_ADD_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_ADD_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">PHOTO_LAB_CLOSE_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">MIN_HRS_IND</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">MIN_HRS_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CREATEDBY</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CREATEDBY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_ON</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">CREATED_ON</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">TBL_WSS_SRP_ATTR_ACT</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Direct Assignment - 1 to 1 mapping (Attribute)</td>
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
<td style="padding:8px;border:1px solid #ddd;">1 Projection Node</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">1 CDS Artifact (TBL_WSS_SRP_ATTR_ACT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No joins present</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No intermediate result sets or temp tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">5 Base Measures with SUM aggregation (RX_HRS_OPER, FS_HRS_OPER, RX_STORE, RETAIL_SQFT_AMT, TOTAL_SQFT_AMT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No transformations, filters, or calculated fields; direct 1-to-1 mapping only</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No conditional logic, filters, or control-flow constructs</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Simple single-layer projection with no nested views or chained dependencies</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">View configured for Calculation Engine with aggregation output type; no explicit partitioning or indexing defined; relies on underlying table TBL_WSS_SRP_ATTR_ACT performance characteristics</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not specified in the view definition; depends on source table volume</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Single dependency on CVS_FRIP.Table::TBL_WSS_SRP_ATTR_ACT CDS artifact; no external ABAP routines, function modules, BW variables, or SDA connections</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">15 - Low complexity; simple pass-through view with direct mapping and minimal transformation logic</td>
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
<td style="padding:8px;border:1px solid #ddd;">PII - Physical Address</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">ZIPCODE</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Geographic Location</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Employee/Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">AREA_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Employee/Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">REGION_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Employee/Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_MGR</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Employee/Manager Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">CREATEDBY</td>
<td style="padding:8px;border:1px solid #ddd;">PII - User/Employee Identifier</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view outputs 75 fields comprising 70 attributes and 5 measures, providing comprehensive store profile master data including organizational hierarchies (Division, Area, Region, District, Zone), geographic information (Address, City, State, Zipcode, County), operational dates (RX/FS Open/Close dates, Budget dates, Construction dates), and store characteristics (Store Type, Distribution Center, 24-hour indicator, Square Footage metrics).</li>
<li>The view supports retail analytics and business intelligence reporting by enabling analysis of store performance, operational metrics, and organizational hierarchies across the retail network, facilitating store-level profitability analysis, geographic market analysis, and operational planning.</li>
<li>The output is consumable through SAP Analytics Cloud, BusinessObjects, BEx Analyzer, Analysis for Office, or direct SQL queries against the HANA database, with the view configured as reportingEnabled and exposing an aggregation-capable CUBE data category for multidimensional analysis.</li>
<li>Key measures include Pharmacy Hours of Operation (RX_HRS_OPER), Front Store Hours of Operation (FS_HRS_OPER), Pharmacy Store indicator (RX_STORE), Retail Square Footage Amount (RETAIL_SQFT_AMT), and Total Square Footage Amount (TOTAL_SQFT_AMT), all configured with SUM aggregation for analytical consumption.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
