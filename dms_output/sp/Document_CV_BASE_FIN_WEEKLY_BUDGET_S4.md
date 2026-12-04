<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_BASE_FIN_WEEKLY_BUDGET_S4 - Documentation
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
            <td style="padding:8px;border:1px solid #ddd;">Base view for Store Reporting Financials Budget frozen DSO - DS05 (Weekly Snapshot)</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_BASE_FIN_WEEKLY_BUDGET_S4 is a HANA Calculation View that provides weekly financial budget data for store reporting by intelligently selecting between frozen snapshot data (DS05) and live cube data (DS04) based on version parameters. The view uses a scalar function to determine whether to source from the frozen historical budget cube or the current live budget cube, enabling flexible reporting across different budget versions and time periods.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a three-layer architecture consisting of two parallel Projection nodes (Frozen_Cube and Live_Cube) that filter and project data from their respective source tables, followed by a Union node that merges the results based on a derived flag parameter, and culminates in an Aggregation output layer with calculated and restricted measures. <b>Key Components:</b> The view contains two input data sources (AZSRP_DS052_VT_S4 for frozen data and AZSRP_DS041_VT_S4 for live data), two Projection nodes with client and flag-based filtering, one Union node that adds a FLAG attribute to distinguish data sources, two input variables (IP_VERSION for store version selection and IP_FC_COUNT derived via scalar function SFN_FC_FLAG), three measure types (base measures _B631_S_AMOUNT_DUMMY and _BIC_ZIO_AMT, restricted measures RES_AMOUNT_LC and RES_AMOUNT_FC, and calculated measure _B631_S_AMOUNT), and 19 dimensional attributes covering fiscal periods, organizational units, and financial dimensions. <b>Dependencies & Performance:</b> The view depends on the external scalar function CVS_FRIP.Composite.Master::SFN_FC_FLAG to derive the IP_FC_COUNT variable that controls source selection, uses COLUMN_ENGINE filter expressions for optimal HANA performance, applies client filtering (MANDT in 110, 200) at the Projection layer to reduce data volume early, and leverages the Union node's constant attribute mapping to tag records with their source origin for downstream conditional aggregation logic.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
AZSRP_DS052_VT_S4 (Frozen Source Table)
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Frozen_Cube Projection Node
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: MANDT in (110,200) AND IP_FC_COUNT != 0
</div>
<div style="grid-column:5; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
AZSRP_DS041_VT_S4 (Live Source Table)
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Live_Cube Projection Node
</div>
<div style="grid-column:2; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:1; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Filter: MANDT in (110,200) AND IP_FC_COUNT = 0
</div>
<div style="grid-column:1; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:1; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Union_1 Node
</div>
<div style="grid-column:2; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Add FLAG attribute (FC or LC)
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Create Restricted Measures (RES_AMOUNT_LC, RES_AMOUNT_FC)
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Calculate _B631_S_AMOUNT using IF(isnull(FC), LC, FC)
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Aggregation Output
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
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FISCVARNT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCVARNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FISCYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER3</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER3</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CHRTACCT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CHRTACCT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_GL_ACCT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_GL_ACCT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CO_AREA</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CO_AREA</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_CMPCD</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_CMPCD</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from frozen source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_PCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Field mapping transformation - source field name differs (_BIC_ZIO_PCTR mapped to _B631_S_PROFTCTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_COSTCNTR</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_COSTCNTR</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from frozen source</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_COSTCNTR</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_CCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Field mapping transformation - source field name differs (_BIC_ZIO_CCTR mapped to _B631_S_COSTCNTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_FUNCAREA</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_FUNCAREA</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_VER</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_VER</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SAUDT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SAUDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment with filter condition: MANDT in (110, 200)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWSC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWSC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDMODE</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">RECORDMODE</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment to base measure _B631_S_AMOUNT_DUMMY</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">AZSRP_DS052_VT_S4 / AZSRP_DS041_VT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">1:1 Direct Assignment from both source tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Frozen_Cube</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant attribute mapping - value 'FC' assigned to frozen cube records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">Live_Cube</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Constant attribute mapping - value 'LC' assigned to live cube records</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RES_AMOUNT_LC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT_DUMMY</td>
<td style="padding:8px;border:1px solid #ddd;">Restricted measure with filter FLAG = 'LC'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">RES_AMOUNT_FC</td>
<td style="padding:8px;border:1px solid #ddd;">Union_1</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT_DUMMY</td>
<td style="padding:8px;border:1px solid #ddd;">Restricted measure with filter FLAG = 'FC'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Output</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">RES_AMOUNT_FC / RES_AMOUNT_LC</td>
<td style="padding:8px;border:1px solid #ddd;">N/A</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated measure using COLUMN_ENGINE formula: IF(isnull(RES_AMOUNT_FC), RES_AMOUNT_LC, RES_AMOUNT_FC) - prioritizes frozen cube amount, falls back to live cube if frozen is null</td>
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
<td style="padding:8px;border:1px solid #ddd;">3 calculation view nodes (2 Projection nodes: Frozen_Cube and Live_Cube; 1 Union node: Union_1)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">2 distinct source tables (AZSRP_DS052_VT_S4 for frozen budget data, AZSRP_DS041_VT_S4 for live budget data)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">0 joins - the view uses Union logic instead of join operations</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 intermediate cached structures - direct projection and union without intermediate persistence</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">2 base measures with SUM aggregation (_B631_S_AMOUNT_DUMMY, _BIC_ZIO_AMT), 2 restricted measures with SUM aggregation (RES_AMOUNT_LC, RES_AMOUNT_FC), 1 calculated measure (_B631_S_AMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">2 Projection nodes with filter conditions, 1 Union node with constant attribute mapping for FLAG field, 2 field name transformations in Live_Cube (_BIC_ZIO_PCTR to _B631_S_PROFTCTR, _BIC_ZIO_CCTR to _B631_S_COSTCNTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">2 filter conditions in Projection nodes (MANDT in (110,200) AND IP_FC_COUNT != 0 for Frozen_Cube; MANDT in (110,200) AND IP_FC_COUNT = 0 for Live_Cube), 1 calculated measure with IF/ISNULL logic, 2 restricted measure filters based on FLAG attribute</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">2 input variables (IP_VERSION parameter and IP_FC_COUNT derived variable), 1 scalar function dependency (SFN_FC_FLAG) for variable derivation, parallel processing of two data paths merged via Union</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">COLUMN_ENGINE filter expressions for optimal HANA Calculation Engine execution, client filtering (MANDT) applied early at Projection layer to reduce data volume, Union node with NO_ROW empty behavior, aggregation type set to SUM with engine aggregation enabled for push-down optimization</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in the calculation view definition - volume depends on source table sizes and filter selectivity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">1 external scalar function dependency (CVS_FRIP.Composite.Master::SFN_FC_FLAG) for frozen cube flag derivation, 2 HANA schema table dependencies (CVS_FRIP.AZSRP_DS052_VT_S4 and CVS_FRIP.AZSRP_DS041_VT_S4), cross-client data access enabled (defaultClient="crossClient")</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">52</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

No sensitive data found

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The calculation view produces an aggregated financial budget dataset with 19 dimensional attributes (fiscal periods, organizational units including chart of accounts, GL account, controlling area, company code, profit center, cost center, functional area, version, and client) and 3 measures (_B631_S_AMOUNT as the primary calculated amount, _BIC_ZIO_AMT as an alternative amount field, and _B631_S_AMOUNT_DUMMY as the base measure).</li>
<li>The primary output measure _B631_S_AMOUNT intelligently selects between frozen historical budget snapshots and live current budget data based on the IP_VERSION input parameter, enabling consistent reporting across different budget versions and time periods while maintaining historical accuracy for frozen periods and real-time accuracy for current periods.</li>
<li>The view is enabled for reporting consumption (visibility="reportingEnabled") and can be consumed through SAP Analytics Cloud, BEx Analyzer, Analysis for Office, BusinessObjects, or any HANA SQL/OData/CDS client that can query HANA Calculation Views, supporting store-level financial budget analysis and variance reporting.</li>
<li>The FLAG attribute in the output allows consumers to identify whether a specific record originated from the frozen cube (FC) or live cube (LC), providing transparency for audit and reconciliation purposes.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD
