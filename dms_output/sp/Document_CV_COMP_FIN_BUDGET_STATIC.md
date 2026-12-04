<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        CV_COMP_FIN_BUDGET_STATIC - Composite View for Weekly Static Financial Budget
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
            <td style="padding:8px;border:1px solid #ddd;">Composite View for Weekly Static Financial Budget</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

CV_COMP_FIN_BUDGET_STATIC is a HANA Calculation View designed to provide weekly static financial budget data for retail operations, integrating budget amounts with store attributes, profit center hierarchies, and calendar week information. The view supports financial reporting and analysis by combining budget data from S/4HANA with master data dimensions including store hierarchies, profit centers, and fiscal calendar structures, enabling business users to analyze budget performance across organizational units and time periods.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The calculation view follows a multi-layered aggregation pattern with 13 calculation nodes organized in a tree structure, starting from six base calculation views as data sources, flowing through projection nodes for filtering, join nodes for enrichment with master data, and culminating in a final aggregation node that exposes measures and dimensions for reporting.

<b>Key Components:</b> The view comprises six base calculation views (CV_BASE_FIN_WEEKLY_BUDGET_S4 for budget data, CV_BASE_MD_HRRP_NODE_S4 for profit center hierarchy, CV_COMP_MD_SRPACT_STATIC for store attributes, CV_COMP_MD_COMPFL_STATIC for comp flag data, CV_BASE_MD_RCALWEEK_S4 for calendar week, CV_BASE_MD_CEPCT_S4 for profit center text), five projection nodes (WEEKLY_SNAPSHOT_DS05, HIER_NODE, STORE_ATTR_ACTUAL, COMP_FLAG_BUDGET, CAL_WEEK, PROFIT_CENTER_TEXT, WEEK_NUMBER, FLAGS), five join nodes (Join_1 through Join_5 with inner and left outer join types), and one final projection node (ONLY_CORE_RET_DATA). The view includes three input variables (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO) with two utilizing scalar function derivation rules (SFN_PRIOR_FISCAL_WEEK).

<b>Dependencies & Performance:</b> The view depends on multiple schemas including CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Composite.Master, and CVS_FRIP.Base.Text, and references a scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation. Performance is optimized through filter pushdown in projection nodes (filtering on FISCVARNT='K4', version parameter, audit trail values 1 and 10, week range), strategic use of left outer joins to preserve budget records without master data matches, and calculated attributes defined using Column Engine expressions for runtime computation of flags and week numbers.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
CV_BASE_FIN_WEEKLY_BUDGET_S4
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEKLY_SNAPSHOT_DS05 Projection
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_1 with HIER_NODE
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
ONLY_CORE_RET_DATA Projection
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_2 with STORE_ATTR_ACTUAL
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
WEEK_NUMBER Projection
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_3 with COMP_FLAG_BUDGET
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_4 with CAL_WEEK
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Join_5 with PROFIT_CENTER_TEXT
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
FLAGS Projection
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Output Aggregation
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
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">MANDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Client identifier</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Fiscal year/period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FISCVARNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCVARNT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping with filter - FISCVARNT='K4'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FISCYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCYEAR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Fiscal year</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER3</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">FISCPER3</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Posting period</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping with range filter - Between IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CHRTACCT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CHRTACCT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Chart of Accounts</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CO_AREA</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_CO_AREA</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Controlling Area</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_CMPCD</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_CMPCD</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Store Company Code</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_PROFTCTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Profit Center, used in multiple inner and left outer joins</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_COSTCNTR</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_COSTCNTR</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Cost Center</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_FUNCAREA</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_FUNCAREA</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Functional Area</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_VER</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_VER</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping with filter - Version equals IP_VERSION parameter</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SAUDT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SAUDT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping with filter - Audit trail IN (1, 10)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_GL_ACCT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_GL_ACCT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - G/L Account</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Product Class</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWSC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWSC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Sales Channel</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_B631_S_AMOUNT</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated attribute - Formula: _B631_S_AMOUNT_NEGATIVE * -1</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">CURRENCY</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Currency key</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_FIN_WEEKLY_BUDGET_S4</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_AMT</td>
<td style="padding:8px;border:1px solid #ddd;">Direct mapping - Annual Amount</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_HRRP_NODE_S4</td>
<td style="padding:8px;border:1px solid #ddd;">PARNODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_1 inner join on _B631_S_PROFTCTR = NODEVALUE, filtered by PARNODE matching '*CORE_RET' and HRYVALTO='99991231'</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REP_MKT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">EMERG_MKT_IND</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DIVISION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">AREA_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">DISTRICT_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">REGION_DESC</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">CITY</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STATE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">STRNUM</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_OPEN_DAT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DIVISION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_AREA_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_REGION_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_SRPACT_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_DISTRICT_CODE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_2 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_STORE_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated attribute - Formula: RIGHTSTR(_BIC_ZIO_SWEEK, 2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 left outer join on _B631_S_PROFTCTR = PRCTR and _BIC_ZIO_SWEEK = ZWEEK, filtered by COMP_VER = IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">CV_COMP_MD_COMPFL_STATIC</td>
<td style="padding:8px;border:1px solid #ddd;">RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Join_3 left outer join on _B631_S_PROFTCTR = PRCTR and _BIC_ZIO_SWEEK = ZWEEK, filtered by COMP_VER = IP_VERSION</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWSTRTDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4 left outer join on _BIC_ZIO_SWEEK = ZZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_RCALWEEK_S4</td>
<td style="padding:8px;border:1px solid #ddd;">ZRWENDDATE</td>
<td style="padding:8px;border:1px solid #ddd;">Join_4 left outer join on _BIC_ZIO_SWEEK = ZZWEEK</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">PROFIT_CENTER_TEXT</td>
<td style="padding:8px;border:1px solid #ddd;">CV_BASE_MD_CEPCT_S4</td>
<td style="padding:8px;border:1px solid #ddd;">LTEXT</td>
<td style="padding:8px;border:1px solid #ddd;">Join_5 left outer join on _B631_S_PROFTCTR = PRCTR</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_FS_RX_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZWWPC_PA1</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated attribute - Formula: CASE(LEFTSTR(_BIC_ZWWPC_PA1,2),'FS','FS','RX','RX','')</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_COMP_FLAG</td>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">FS_COMP_WK / RX_COMP_WK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated attribute - Formula: if(isnull(CASE(CAL_FS_RX_FLAG,'FS',FS_COMP_WK,'RX',RX_COMP_WK,FS_COMP_WK)),'0',CASE(CAL_FS_RX_FLAG,'FS',FS_COMP_WK,'RX',RX_COMP_WK,FS_COMP_WK))</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">CAL_WEEK_NUMBER</td>
<td style="padding:8px;border:1px solid #ddd;">FLAGS</td>
<td style="padding:8px;border:1px solid #ddd;">_BIC_ZIO_SWEEK</td>
<td style="padding:8px;border:1px solid #ddd;">Calculated attribute - Formula: RIGHTSTR(_BIC_ZIO_SWEEK,2)</td>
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
<td style="padding:8px;border:1px solid #ddd;">13 calculation nodes (7 Projection nodes, 5 Join nodes, 1 final Aggregation node)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">6 distinct base calculation views (CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC, CV_BASE_MD_RCALWEEK_S4, CV_BASE_MD_CEPCT_S4)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">5 joins total - 1 Inner Join (Join_1 on _B631_S_PROFTCTR = NODEVALUE), 4 Left Outer Joins (Join_2 on _B631_S_PROFTCTR = PRCTR, Join_3 on _B631_S_PROFTCTR = PRCTR and _BIC_ZIO_SWEEK = ZWEEK, Join_4 on _BIC_ZIO_SWEEK = ZZWEEK, Join_5 on _B631_S_PROFTCTR = PRCTR)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">0 - No intermediate ADSOs or persistent temp tables; all processing occurs in-memory through calculation view nodes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">3 measures with SUM aggregation (_B631_S_AMOUNT_NEGATIVE, _BIC_ZIO_AMT, _B631_S_AMOUNT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">7 projection nodes with filters and 4 calculated attributes (CAL_STORE_WEEK_NUMBER using RIGHTSTR, CAL_FS_RX_FLAG using CASE and LEFTSTR, CAL_COMP_FLAG using nested CASE and IF, CAL_WEEK_NUMBER using RIGHTSTR, _B631_S_AMOUNT using multiplication)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">5 filter conditions (FISCVARNT='K4', _BIC_ZIO_VER=IP_VERSION, _BIC_ZIO_SAUDT IN (1,10), _BIC_ZIO_SWEEK BETWEEN parameters, PARNODE match '*CORE_RET' AND HRYVALTO='99991231', COMP_VER=IP_VERSION) and 3 CASE/IF expressions in calculated attributes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Multi-layer processing with 5 sequential join operations, 3 input parameters (IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO), and 1 variable mapping to nested calculation view</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">Filter pushdown optimization in projection nodes, Column Engine expressions for calculated attributes, Left Outer Joins to preserve budget records without master data, no explicit partitioning or indexing defined at view level (inherited from base tables)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Not explicitly specified in the view definition; depends on week range parameter and underlying base table volumes</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">High - Dependencies on 6 base calculation views across 4 schemas (CVS_FRIP.Base.FI, CVS_FRIP.Base.Master, CVS_FRIP.Composite.Master, CVS_FRIP.Base.Text), 1 scalar function (CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK) for variable derivation, no ABAP routines or SDA connections</td>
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
<li>The calculation view outputs weekly financial budget data with 50 attributes and 3 measures (_B631_S_AMOUNT, _B631_S_AMOUNT_NEGATIVE, _BIC_ZIO_AMT) aggregated at the store, profit center, G/L account, product class, and fiscal period levels.</li>
<li>Outputs support financial budget analysis and variance reporting by providing enriched budget data with organizational hierarchies (division, area, district, region), store attributes (store number, city, state, open dates), profit center descriptions, calendar week information (start/end dates), and comp store flags for Front Store (FS) and Pharmacy (RX) channels.</li>
<li>The view is enabled for reporting consumption (visibility="reportingEnabled") and can be consumed through SAP Analytics Cloud, Analysis for Office, BusinessObjects, or direct SQL queries from HANA-based applications for budget planning, forecasting, and performance monitoring use cases.</li>
<li>Key business dimensions include fiscal calendar (FISCPER, FISCYEAR, FISCPER3), organizational structure (profit center, cost center, functional area, controlling area), store hierarchy (report market, division, area, district, region), and product/channel classification (_BIC_ZWWPC_PA1, _BIC_ZWWSC_PA1), enabling multi-dimensional budget analysis.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.1876 USD
