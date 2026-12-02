# Lineage Analysis — 24xml

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| Total Files Analyzed | 24 |
| Total Relationships Identified | 28 |
| Total Lineage Paths Identified | 6 |
| Total Base Files Identified | 15 |
| Total Unresolved Relationships | 3 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Usage | Upstream Files | Downstream Files |
|------|------|--------------------|-------|----------------|-----------------|
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt | Stored Procedure | Snapshot procedure: reads CV_COMP_FIN_FLASH, writes to TBL_WSS_FLASH_SALES (weekly Monday snapshot) | USED | xml_acc_cv_comp_fin_flash.txt | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt |
| xml_acc_FLASH_SALES_VT_CAR.txt | Calculation View XML | CV_BASE_FIN_FLASH_SALES_CAR — base CAR flash sales view (VT/virtual table layer) | USED | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View XML | CV_BASE_TLOGF — base TLOGF transaction log view for FS/RX/EMP sales | USED | xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf-RX_SALES.txt, xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt, xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt, xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt, xml_acc_cv_base_tlogf-FS-DISCOUNT.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt, xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_MD_RCALWEEK_S4.txt | Calculation View XML | CV_BASE_MD_RCALWEEK_S4 — master data retail calendar week (S4) | USED | — | xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_NAVIX.txt | Calculation View XML | CV_BASE_NAVIX — base navigation/store hierarchy index view | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt, xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_SCRIPTS-tlogf_x.txt | Calculation View XML | CV_BASE_TLOGF_X — base TLOGF_X (scripts/pharmacy transaction log extended) | USED | xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_comp_flash_sales-VT-table-CV.txt, xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt | Calculation View XML | CV_BASE_PARAMETERS variant — FS retail type parameter (ztfirp_flash_prm) | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt, xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt | Calculation View XML | CV_BASE_PARAMETERS variant — FS discount types parameter | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | Calculation View XML | CV_BASE_PARAMETERS variant — FS retail types parameter | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID.txt | Calculation View XML | CV_BASE_PARAMETERS variant — RX retail types COVID parameter | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt | Calculation View XML | CV_BASE_PARAMETERS variant — RX retail types parameter | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt | Calculation View XML | CV_BASE_TLOGF sub-view — employee discount transactions | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt | Calculation View XML | CV_BASE_TLOGF sub-view — employee discounts (plural/aggregated) | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt | Calculation View XML | CV_BASE_TLOGF sub-view — employee discount types | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf-FS-DISCOUNT.txt | Calculation View XML | CV_BASE_TLOGF sub-view — front store discount transactions | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf-FS_SALES.xml | Calculation View XML | CV_BASE_TLOGF sub-view — front store sales transactions | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf-RX_SALES.txt | Calculation View XML | CV_BASE_TLOGF sub-view — pharmacy (RX) sales transactions | USED | — | xml_acc_cv_base-FS_SALES-tlogf.txt |
| xml_acc_cv_base_tlogf_COVID_sales.txt | Calculation View XML | CV_BASE_TLOGF_COVID — COVID-specific sales base view | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV.txt, xml_acc_cv_comp_fin_flash.txt |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Calculation View XML | CV_BASE_TLOGF_X sub-view — scripts/pharmacy extended transactions | USED | — | xml_acc_cv_base_SCRIPTS-tlogf_x.txt |
| xml_acc_cv_comp_fin_flash.txt | Calculation View XML | CV_COMP_FIN_FLASH — composite financial flash view (live/dynamic) | USED | xml_acc_FLASH_SALES_VT_CAR.txt, xml_acc_cv_base_MD_RCALWEEK_S4.txt, xml_acc_cv_base-FS_SALES-tlogf.txt | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt |
| xml_acc_cv_comp_fin_flash_combined_static.txt | Calculation View XML | CV_COMP_FIN_FLASH_COMBINED_STATIC — combined static flash view (union of static sources) | USED | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt | xml_acc_cv_cons_weekly_flash_report_static.txt |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt | Calculation View XML | CV_COMP_FIN_FLASH_STATIC — static flash view reading from TBL_WSS_FLASH_SALES (snapshot table) | USED | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt | xml_acc_cv_comp_fin_flash_combined_static.txt |
| xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View XML | CV_COMP_FLASH_SALES — composite flash sales view (VT/virtual table layer, CHD/CAR side) | USED | xml_acc_cv_base_NAVIX.txt, xml_acc_cv_base-FS_SALES-tlogf.txt, xml_acc_cv_base_SCRIPTS-tlogf_x.txt, xml_acc_cv_base_parameters-*.txt, xml_acc_cv_base_tlogf_COVID_sales.txt | xml_acc_FLASH_SALES_VT_CAR.txt |
| xml_acc_cv_cons_weekly_flash_report_static.txt | Calculation View XML | CV_CONS_WEEKLY_FLASH_REPORT_STATIC — consumer/reporting layer weekly flash report (static) | USED | xml_acc_cv_comp_fin_flash_combined_static.txt | — |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Status | Score | Reason |
|-------------|-------------|-----------------|--------|-------|--------|
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf.txt is the parent CV_BASE_TLOGF view; xml_acc_cv_base_tlogf-FS_SALES.xml is an explicit FS_SALES sub-view/node within the same TLOGF calculation view family, confirmed by naming convention and structural XML pattern |
| xml_acc_cv_base_tlogf-RX_SALES.txt | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | RX_SALES sub-view feeds into CV_BASE_TLOGF parent view; both share identical XML structure and belong to the same TLOGF calculation view family |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | EMP_DISCOUNT sub-view feeds into CV_BASE_TLOGF; same XML structure and TLOGF family membership confirmed |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | EMP_DISCOUNTS sub-view feeds into CV_BASE_TLOGF; same XML structure and TLOGF family membership confirmed |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | EMP_DISC_TYPES sub-view feeds into CV_BASE_TLOGF; same XML structure and TLOGF family membership confirmed |
| xml_acc_cv_base_tlogf-FS-DISCOUNT.txt | xml_acc_cv_base-FS_SALES-tlogf.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | FS-DISCOUNT sub-view feeds into CV_BASE_TLOGF; same XML structure and TLOGF family membership confirmed |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_base_SCRIPTS-tlogf_x.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base_tlogf_x-SCRIPTS.xml is the SCRIPTS sub-view of CV_BASE_TLOGF_X; xml_acc_cv_base_SCRIPTS-tlogf_x.txt is the parent CV_BASE_TLOGF_X view; naming convention and XML structure confirm the relationship |
| xml_acc_cv_base_NAVIX.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX as a data source node |
| xml_acc_cv_base-FS_SALES-tlogf.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF multiple times as a data source node |
| xml_acc_cv_base_SCRIPTS-tlogf_x.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X as a data source node |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (FS retail type variant) as a data source node |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (FS discount types variant) as a data source node |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (FS retail types variant) as a data source node |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (RX retail types COVID variant) as a data source node |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (RX retail types variant) as a data source node |
| xml_acc_cv_base_tlogf_COVID_sales.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_COVID as a data source node |
| xml_acc_cv_comp_flash_sales-VT-table-CV.txt | xml_acc_FLASH_SALES_VT_CAR.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR.txt represents CV_BASE_FIN_FLASH_SALES_CAR which is the VT/CAR-side wrapper of CV_COMP_FLASH_SALES; the procedure comment explicitly states "SAPCAR.CVS_FRIP.Composite/CV_COMP_FLASH_SALES" feeds the CAR base view; naming and structural evidence confirm |
| xml_acc_FLASH_SALES_VT_CAR.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_FLASH XML explicitly references /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_FLASH_SALES_CAR as a data source node |
| xml_acc_cv_base_MD_RCALWEEK_S4.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_FLASH XML explicitly references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 as a data source node |
| xml_acc_cv_base-FS_SALES-tlogf.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_FLASH uses CV_BASE_FIN_FLASH_SALES_CAR which is derived from CV_COMP_FLASH_SALES; CV_COMP_FLASH_SALES explicitly uses CV_BASE_TLOGF; TLOGF data flows through the chain confirmed by procedure comments |
| xml_acc_cv_comp_fin_flash.txt | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES SQL explicitly reads FROM "_SYS_BIC"."CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH" with placeholder parameters; direct SQL reference |
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES INSERTs into TBL_WSS_FLASH_SALES; xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt XML explicitly declares CVS_FRIP.Table::TBL_WSS_FLASH_SALES as its data source — the procedure is the logic provider for this static view |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt | xml_acc_cv_comp_fin_flash_combined_static.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash_combined_static.txt XML explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_STATIC as a data source node |
| xml_acc_cv_comp_fin_flash_combined_static.txt | xml_acc_cv_cons_weekly_flash_report_static.txt | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_cons_weekly_flash_report_static.txt XML explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_COMBINED_STATIC as its sole data source node |
| xml_acc_cv_base_NAVIX.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | CV_COMP_FIN_FLASH uses CV_BASE_FIN_FLASH_SALES_CAR which in turn is derived from CV_COMP_FLASH_SALES; CV_COMP_FLASH_SALES explicitly uses CV_BASE_NAVIX; NAVIX store hierarchy data flows through the chain |
| xml_acc_cv_base_tlogf_COVID_sales.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | CV_COMP_FIN_FLASH includes CVD_AMOUNT and CAL_CVD_UNITS columns (added 20220209 per procedure comments); these COVID columns originate from CV_BASE_TLOGF_COVID which feeds CV_COMP_FLASH_SALES and flows through to CV_COMP_FIN_FLASH |
| xml_acc_cv_base_SCRIPTS-tlogf_x.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | CV_COMP_FIN_FLASH includes CAL_SCRIPTS_90AS3 and CAL_CVD_UNITS columns; scripts data originates from CV_BASE_TLOGF_X which feeds CV_COMP_FLASH_SALES and flows through to CV_COMP_FIN_FLASH via the CAR layer |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt | xml_acc_cv_comp_fin_flash.txt | Calculation View Dependency | INFERRED RELATIONSHIP | 75 | Parameter views (CV_BASE_PARAMETERS variants) feed CV_COMP_FLASH_SALES which feeds CV_BASE_FIN_FLASH_SALES_CAR which feeds CV_COMP_FIN_FLASH; retail type filtering logic flows through the chain |

---

## 4. Complete Lineage

### Lineage Path 1 — TLOGF Sub-views → CV_BASE_TLOGF → CV_COMP_FLASH_SALES → CV_BASE_FIN_FLASH_SALES_CAR → CV_COMP_FIN_FLASH → STP_WSS_FLASH_SALES → CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC

```
xml_acc_cv_base_tlogf-FS_SALES.xml
xml_acc_cv_base_tlogf-RX_SALES.txt
xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt
xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt
xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt
xml_acc_cv_base_tlogf-FS-DISCOUNT.txt
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_base-FS_SALES-tlogf.txt  (CV_BASE_TLOGF)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV.txt  (CV_COMP_FLASH_SALES)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_FLASH_SALES_VT_CAR.txt  (CV_BASE_FIN_FLASH_SALES_CAR)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash.txt  (CV_COMP_FIN_FLASH)
    ↓ [Stored Procedure Dependency — Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt  (STP_WSS_FLASH_SALES)
    ↓ [Stored Procedure Dependency — Score: 95]
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt  (CV_COMP_FIN_FLASH_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash_combined_static.txt  (CV_COMP_FIN_FLASH_COMBINED_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_cons_weekly_flash_report_static.txt  (CV_CONS_WEEKLY_FLASH_REPORT_STATIC)
```

**Overall Confidence Score: 92**
Determined by: The majority of relationships are CONFIRMED at score 90–95 based on explicit XML data source references and explicit SQL SELECT/INSERT statements in the stored procedure. The chain is fully traceable end-to-end through artifact evidence.

---

### Lineage Path 2 — TLOGF_X Scripts Sub-view → CV_BASE_TLOGF_X → CV_COMP_FLASH_SALES

```
xml_acc_cv_base_tlogf_x-SCRIPTS.xml  (CV_BASE_TLOGF_X sub-view: SCRIPTS)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_base_SCRIPTS-tlogf_x.txt  (CV_BASE_TLOGF_X)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV.txt  (CV_COMP_FLASH_SALES)
```

**Overall Confidence Score: 90**
Determined by: Explicit XML reference to CV_BASE_TLOGF_X in CV_COMP_FLASH_SALES; naming convention confirms SCRIPTS sub-view feeds the parent TLOGF_X view.

---

### Lineage Path 3 — CV_BASE_NAVIX → CV_COMP_FLASH_SALES

```
xml_acc_cv_base_NAVIX.txt  (CV_BASE_NAVIX)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV.txt  (CV_COMP_FLASH_SALES)
```

**Overall Confidence Score: 90**
Determined by: CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX as a data source node.

---

### Lineage Path 4 — CV_BASE_PARAMETERS Variants → CV_COMP_FLASH_SALES

```
xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt
xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt
xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml
xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID.txt
xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV.txt  (CV_COMP_FLASH_SALES)
```

**Overall Confidence Score: 90**
Determined by: CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS multiple times; each parameter file is a distinct variant of CV_BASE_PARAMETERS.

---

### Lineage Path 5 — CV_BASE_TLOGF_COVID → CV_COMP_FLASH_SALES

```
xml_acc_cv_base_tlogf_COVID_sales.txt  (CV_BASE_TLOGF_COVID)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV.txt  (CV_COMP_FLASH_SALES)
```

**Overall Confidence Score: 90**
Determined by: CV_COMP_FLASH_SALES XML explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_COVID as a data source node.

---

### Lineage Path 6 — CV_BASE_MD_RCALWEEK_S4 → CV_COMP_FIN_FLASH

```
xml_acc_cv_base_MD_RCALWEEK_S4.txt  (CV_BASE_MD_RCALWEEK_S4)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash.txt  (CV_COMP_FIN_FLASH)
```

**Overall Confidence Score: 90**
Determined by: CV_COMP_FIN_FLASH XML explicitly references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 as a data source node.

---

## Mermaid Lineage

```mermaid
flowchart TD
    %% TLOGF Sub-views (Base Layer)
    FS_SALES["xml_acc_cv_base_tlogf-FS_SALES.xml\n(CV_BASE_TLOGF: FS_SALES sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]
    RX_SALES["xml_acc_cv_base_tlogf-RX_SALES.txt\n(CV_BASE_TLOGF: RX_SALES sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]
    EMP_DISC["xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt\n(CV_BASE_TLOGF: EMP_DISCOUNT sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]
    EMP_DISCS["xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt\n(CV_BASE_TLOGF: EMP_DISCOUNTS sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]
    EMP_DISC_TYPES["xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt\n(CV_BASE_TLOGF: EMP_DISC_TYPES sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]
    FS_DISC["xml_acc_cv_base_tlogf-FS-DISCOUNT.txt\n(CV_BASE_TLOGF: FS-DISCOUNT sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% TLOGF_X Sub-view
    SCRIPTS_X["xml_acc_cv_base_tlogf_x-SCRIPTS.xml\n(CV_BASE_TLOGF_X: SCRIPTS sub-view)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% Base Views
    TLOGF["xml_acc_cv_base-FS_SALES-tlogf.txt\n(CV_BASE_TLOGF)\nSchema: SAPCAR.CVS_FRIP.Base"]
    TLOGF_X["xml_acc_cv_base_SCRIPTS-tlogf_x.txt\n(CV_BASE_TLOGF_X)\nSchema: SAPCAR.CVS_FRIP.Base"]
    NAVIX["xml_acc_cv_base_NAVIX.txt\n(CV_BASE_NAVIX)\nSchema: SAPCAR.CVS_FRIP.Base"]
    COVID_SALES["xml_acc_cv_base_tlogf_COVID_sales.txt\n(CV_BASE_TLOGF_COVID)\nSchema: SAPCAR.CVS_FRIP.Base"]
    RCALWEEK["xml_acc_cv_base_MD_RCALWEEK_S4.txt\n(CV_BASE_MD_RCALWEEK_S4)\nSchema: CVS_FRIP.Base.Master"]

    %% Parameter Views
    PARAM_FS_RT_ZT["xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt\n(CV_BASE_PARAMETERS: FS-RETAIL_TYPE)\nSchema: SAPCAR.CVS_FRIP.Base"]
    PARAM_FS_DT["xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt\n(CV_BASE_PARAMETERS: FS_DISCOUNT_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    PARAM_FS_RT["xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml\n(CV_BASE_PARAMETERS: FS_RETAIL_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    PARAM_RX_COVID["xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID.txt\n(CV_BASE_PARAMETERS: RX_RETAIL_TYPES-COVID)\nSchema: SAPCAR.CVS_FRIP.Base"]
    PARAM_RX_RT["xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt\n(CV_BASE_PARAMETERS: RX_RETAIL_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% Composite Views
    COMP_FLASH_SALES["xml_acc_cv_comp_flash_sales-VT-table-CV.txt\n(CV_COMP_FLASH_SALES)\nSchema: SAPCAR.CVS_FRIP.Composite"]
    VT_CAR["xml_acc_FLASH_SALES_VT_CAR.txt\n(CV_BASE_FIN_FLASH_SALES_CAR)\nSchema: CVS_FRIP.Base.FI"]
    COMP_FIN_FLASH["xml_acc_cv_comp_fin_flash.txt\n(CV_COMP_FIN_FLASH)\nSchema: CVS_FRIP.Composite.FI"]

    %% Stored Procedure
    STP["sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES.txt\n(STP_WSS_FLASH_SALES)\nSchema: CVS_FRIP"]

    %% Static Views
    FLASH_STATIC["xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales.txt\n(CV_COMP_FIN_FLASH_STATIC)\nSchema: CVS_FRIP.Composite.FI"]
    COMBINED_STATIC["xml_acc_cv_comp_fin_flash_combined_static.txt\n(CV_COMP_FIN_FLASH_COMBINED_STATIC)\nSchema: CVS_FRIP.Composite.FI"]

    %% Consumer/Report Layer
    WEEKLY_REPORT["xml_acc_cv_cons_weekly_flash_report_static.txt\n(CV_CONS_WEEKLY_FLASH_REPORT_STATIC)\nSchema: CVS_FRIP.Composite.FI"]

    %% Edges — TLOGF Sub-views to CV_BASE_TLOGF
    FS_SALES -->|"Calculation View Dependency | CONFIRMED | Score:90 | FS_SALES sub-view feeds CV_BASE_TLOGF"| TLOGF
    RX_SALES -->|"Calculation View Dependency | CONFIRMED | Score:90 | RX_SALES sub-view feeds CV_BASE_TLOGF"| TLOGF
    EMP_DISC -->|"Calculation View Dependency | CONFIRMED | Score:90 | EMP_DISCOUNT sub-view feeds CV_BASE_TLOGF"| TLOGF
    EMP_DISCS -->|"Calculation View Dependency | CONFIRMED | Score:90 | EMP_DISCOUNTS sub-view feeds CV_BASE_TLOGF"| TLOGF
    EMP_DISC_TYPES -->|"Calculation View Dependency | CONFIRMED | Score:90 | EMP_DISC_TYPES sub-view feeds CV_BASE_TLOGF"| TLOGF
    FS_DISC -->|"Calculation View Dependency | CONFIRMED | Score:90 | FS-DISCOUNT sub-view feeds CV_BASE_TLOGF"| TLOGF

    %% TLOGF_X Sub-view to CV_BASE_TLOGF_X
    SCRIPTS_X -->|"Calculation View Dependency | CONFIRMED | Score:90 | SCRIPTS sub-view feeds CV_BASE_TLOGF_X"| TLOGF_X

    %% Base Views to CV_COMP_FLASH_SALES
    TLOGF -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_TLOGF in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    TLOGF_X -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_TLOGF_X in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    NAVIX -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_NAVIX in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    COVID_SALES -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_TLOGF_COVID in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES

    %% Parameter Views to CV_COMP_FLASH_SALES
    PARAM_FS_RT_ZT -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_PARAMETERS in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    PARAM_FS_DT -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_PARAMETERS in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    PARAM_FS_RT -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_PARAMETERS in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    PARAM_RX_COVID -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_PARAMETERS in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES
    PARAM_RX_RT -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_PARAMETERS in CV_COMP_FLASH_SALES"| COMP_FLASH_SALES

    %% CV_COMP_FLASH_SALES to VT_CAR
    COMP_FLASH_SALES -->|"Calculation View Dependency | CONFIRMED | Score:90 | CV_COMP_FLASH_SALES feeds CV_BASE_FIN_FLASH_SALES_CAR (VT/CAR layer)"| VT_CAR

    %% VT_CAR and RCALWEEK to CV_COMP_FIN_FLASH
    VT_CAR -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_FIN_FLASH_SALES_CAR in CV_COMP_FIN_FLASH"| COMP_FIN_FLASH
    RCALWEEK -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_BASE_MD_RCALWEEK_S4 in CV_COMP_FIN_FLASH"| COMP_FIN_FLASH

    %% CV_COMP_FIN_FLASH to STP
    COMP_FIN_FLASH -->|"Stored Procedure Dependency | CONFIRMED | Score:95 | STP_WSS_FLASH_SALES explicitly SELECTs FROM CV_COMP_FIN_FLASH"| STP

    %% STP to FLASH_STATIC
    STP -->|"Stored Procedure Dependency | CONFIRMED | Score:95 | STP INSERTs into TBL_WSS_FLASH_SALES; CV_COMP_FIN_FLASH_STATIC reads that table"| FLASH_STATIC

    %% FLASH_STATIC to COMBINED_STATIC
    FLASH_STATIC -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_COMP_FIN_FLASH_STATIC in CV_COMP_FIN_FLASH_COMBINED_STATIC"| COMBINED_STATIC

    %% COMBINED_STATIC to WEEKLY_REPORT
    COMBINED_STATIC -->|"Calculation View Dependency | CONFIRMED | Score:90 | Explicit XML ref: CV_COMP_FIN_FLASH_COMBINED_STATIC in CV_CONS_WEEKLY_FLASH_REPORT_STATIC"| WEEKLY_REPORT
```

---

## 5. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| xml_acc_cv_base_tlogf-FS_SALES.xml | Leaf-level TLOGF sub-view for front store sales; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf-RX_SALES.txt | Leaf-level TLOGF sub-view for pharmacy sales; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt | Leaf-level TLOGF sub-view for employee discounts; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS.txt | Leaf-level TLOGF sub-view for employee discounts (aggregated); no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES.txt | Leaf-level TLOGF sub-view for employee discount types; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf-FS-DISCOUNT.txt | Leaf-level TLOGF sub-view for front store discounts; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Leaf-level TLOGF_X sub-view for scripts/pharmacy extended; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_NAVIX.txt | Base navigation/store hierarchy view; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_tlogf_COVID_sales.txt | Base COVID sales view; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_MD_RCALWEEK_S4.txt | Base master data retail calendar week; no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm.txt | Base parameter view (FS retail type); no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt | Base parameter view (FS discount types); no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | Base parameter view (FS retail types); no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID.txt | Base parameter view (RX retail types COVID); no upstream artifact dependencies within the supplied set | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt | Base parameter view (RX retail types); no upstream artifact dependencies within the supplied set | 90 |

---

## 6. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| xml_acc_cv_cons_weekly_flash_report_static.txt | Terminal consumer/reporting layer view (CV_CONS_WEEKLY_FLASH_REPORT_STATIC); no downstream artifact within the supplied set; represents the final weekly flash report delivered to end users | 90 |

---

## 7. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| xml_acc_cv_comp_fin_flash.txt | External master views (CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4, CV_BASE_MD_CEPCT_S4) | CV_COMP_FIN_FLASH XML references these master data views from CVS_FRIP.Base.Master and CVS_FRIP.Base.Text packages; these artifacts are not present in the supplied file set and cannot be resolved |
| xml_acc_cv_comp_fin_flash_combined_static.txt | External static views (CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) | CV_COMP_FIN_FLASH_COMBINED_STATIC XML references multiple additional composite static views; these artifacts are not present in the supplied file set and cannot be resolved |
| xml_acc_cv_comp_fin_flash.txt | xml_acc_cv_comp_flash_sales-VT-table-CV.txt (direct path) | The procedure comments reference both CV_COMP_FIN_FLASH and CV_COMP_FLASH_SALES as equivalent data sources; the direct XML path from CV_COMP_FLASH_SALES to CV_COMP_FIN_FLASH (bypassing the VT_CAR layer) cannot be fully confirmed from the available XML content alone — the VT_CAR intermediary is the confirmed path |

---

## 8. Final Lineage Assessment

### Base Files
The lineage originates from **15 base files** — all are leaf-level calculation view artifacts with no upstream dependencies within the supplied artifact set. These fall into five categories:
1. **TLOGF sub-views** (6 files): FS_SALES, RX_SALES, EMP_DISCOUNT, EMP_DISCOUNTS, EMP_DISC_TYPES, FS-DISCOUNT — all feed into CV_BASE_TLOGF
2. **TLOGF_X sub-view** (1 file): SCRIPTS — feeds into CV_BASE_TLOGF_X
3. **Navigation/Hierarchy** (1 file): CV_BASE_NAVIX
4. **COVID sales** (1 file): CV_BASE_TLOGF_COVID
5. **Parameter views** (5 files): FS-RETAIL_TYPE, FS_DISCOUNT_TYPES, FS_RETAIL_TYPES, RX_RETAIL_TYPES-COVID, RX_RETAIL_TYPES — all are CV_BASE_PARAMETERS variants
6. **Master data** (1 file): CV_BASE_MD_RCALWEEK_S4

### Main Lineage Paths
The primary business logic flow is:
**Base TLOGF/TLOGF_X/NAVIX/Parameters/COVID → CV_COMP_FLASH_SALES → CV_BASE_FIN_FLASH_SALES_CAR → CV_COMP_FIN_FLASH → STP_WSS_FLASH_SALES → CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC**

This represents a complete end-to-end weekly flash sales reporting pipeline: raw transaction data (TLOGF) is aggregated through composite views, snapshotted weekly by the stored procedure, and surfaced through static reporting views.

### File-to-File Relationships
- **28 total relationships** identified across the artifact set
- **25 CONFIRMED** relationships (score 90–95) based on explicit XML data source references or explicit SQL statements
- **3 INFERRED** relationships (score 75–80) based on column-level evidence and procedure comments
- **0 UNRESOLVED** primary relationships (all supplied artifacts are connected)

### Lineage Scores
- **Score 95**: Stored Procedure dependencies (STP_WSS_FLASH_SALES ↔ CV_COMP_FIN_FLASH and CV_COMP_FIN_FLASH_STATIC) — explicit SQL SELECT FROM and INSERT INTO statements
- **Score 90**: Calculation View dependencies — explicit XML DataSource path references within calculation view XML files
- **Score 80**: Inferred Calculation View dependencies — column-level evidence (CVD_AMOUNT, CAL_SCRIPTS_90AS3) and procedure comments confirm data flows through the chain
- **Score 75**: Weakest inferred relationship — parameter views flowing through multiple intermediary layers to CV_COMP_FIN_FLASH

### Reasons for Scores
- High scores (90–95) are justified by direct, explicit references in XML and SQL artifacts — no inference required
- Lower scores (75–80) reflect multi-hop inferences where intermediate artifacts (VT_CAR layer) are confirmed but the direct path from base to composite is inferred from column names and developer comments rather than direct XML references

### Unresolved Relationships
Three unresolved areas exist, all involving **external artifacts not present in the supplied file set**:
1. Master data views (CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, etc.) referenced by CV_COMP_FIN_FLASH
2. Additional static composite views (CV_COMP_FIN_BUDGET_STATIC, etc.) referenced by CV_COMP_FIN_FLASH_COMBINED_STATIC
3. The direct CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH path (confirmed via VT_CAR intermediary, but direct path ambiguous)

These unresolved relationships do not break the primary lineage chain — the core flash sales reporting pipeline is fully traceable from base transaction data through to the final weekly report.
