# Lineage Analysis — m_HANA_zip_test-uploaded-24xml

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| Total Files Analyzed | 24 |
| Total Relationships Identified | 28 |
| Total Lineage Paths Identified | 5 |
| Total Base Files Identified | 9 |
| Total Unresolved Relationships | 3 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Usage | Upstream Files | Downstream Files |
|------|------|--------------------|-------|----------------|------------------|
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | Stored Procedure | Snapshots weekly flash sales data from CV_COMP_FIN_FLASH into TBL_WSS_FLASH_SALES | USED | xml_acc_cv_comp_fin_flash | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales |
| xml_acc_FLASH_SALES_VT_CAR | Calculation View XML | CV_BASE_FIN_FLASH_SALES_CAR variant/VT view — joins base sales, calendar, comp flag, hierarchy, SRP act, cost center text | USED | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_base_MD_RCALWEEK_S4, xml_acc_cv_base_NAVIX | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base-FS_SALES-tlogf | Calculation View XML | CV_BASE_FIN_FLASH_SALES_CAR — base sales view combining FS, RX, EMP discount from TLOGF/TLOGF_X with parameters | USED | xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf-RX_SALES.txt, xml_acc_cv_base_tlogf-EMP_DISCOUNT.txt, xml_acc_cv_base_tlogf_x-SCRIPTS.xml, xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml, xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES.txt | xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base_MD_RCALWEEK_S4 | Calculation View XML | CV_BASE_MD_RCALWEEK_S4 — retail calendar week master data | USED | (SAP S4 tables — external) | xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base_NAVIX | Calculation View XML | CV_BASE_NAVIX — store/navigation index master data | USED | (SAP tables — external) | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_SCRIPTS-tlogf_x | Calculation View XML | CV_BASE_TLOGF_X (SCRIPTS variant) — script count base view from TLOGF_X | USED | (SAP TLOGF_X table — external) | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | Calculation View XML | CV_BASE_PARAMETERS (FS-RETAIL_TYPE / ztfirp_flash_prm variant) — parameter view for FS retail type | USED | (Parameter table — external) | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | Calculation View XML | CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES variant) — parameter view for FS discount types | USED | (Parameter table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | Calculation View XML | CV_BASE_PARAMETERS (FS_RETAIL_TYPES variant) — parameter view for FS retail types | USED | (Parameter table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | Calculation View XML | CV_BASE_PARAMETERS (RX_RETAIL_TYPES-COVID variant) — parameter view for RX retail types COVID | USED | (Parameter table — external) | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | Calculation View XML | CV_BASE_PARAMETERS (RX_RETAIL_TYPES variant) — parameter view for RX retail types | USED | (Parameter table — external) | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | Calculation View XML | CV_BASE_TLOGF (EMP_DISCOUNT variant) — employee discount base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | Calculation View XML | CV_BASE_TLOGF (EMP_DISCOUNTS variant) — employee discounts base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | Calculation View XML | CV_BASE_TLOGF (EMP_DISC_TYPES variant) — employee discount types base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | Calculation View XML | CV_BASE_TLOGF (FS-DISCOUNT variant) — front store discount base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_cv_base_tlogf-FS_SALES.xml | Calculation View XML | CV_BASE_TLOGF (FS_SALES variant) — front store sales base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-RX_SALES | Calculation View XML | CV_BASE_TLOGF (RX_SALES variant) — pharmacy sales base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf_COVID_sales | Calculation View XML | CV_BASE_TLOGF_COVID (COVID_sales variant) — COVID sales base view from TLOGF | USED | (SAP TLOGF table — external) | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Calculation View XML | CV_BASE_TLOGF_X (SCRIPTS variant) — script count base view from TLOGF_X | USED | (SAP TLOGF_X table — external) | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_comp_fin_flash | Calculation View XML | CV_COMP_FIN_FLASH — composite flash financial view combining sales, calendar, comp flag, hierarchy, SRP actuals | USED | xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_base_MD_RCALWEEK_S4 | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES |
| xml_acc_cv_comp_fin_flash_combined_static | Calculation View XML | CV_COMP_FIN_FLASH_COMBINED_STATIC — combined static snapshot view for flash reporting | USED | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | xml_acc_cv_cons_weekly_flash_report_static |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | Calculation View XML | CV_COMP_FIN_FLASH_STATIC — static view reading from TBL_WSS_FLASH_SALES (populated by STP_WSS_FLASH_SALES) | USED | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | xml_acc_cv_comp_fin_flash_combined_static |
| xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View XML | CV_COMP_FLASH_SALES — composite flash sales view combining NAVIX, TLOGF variants, TLOGF_X, TLOGF_COVID, PARAMETERS | USED | xml_acc_cv_base_NAVIX, xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf-RX_SALES, xml_acc_cv_base_tlogf_x-SCRIPTS.xml, xml_acc_cv_base_tlogf_COVID_sales, xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm, xml_acc_cv_base_parameters-RX_RETAIL_TYPES, xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID, xml_acc_cv_base_SCRIPTS-tlogf_x | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_cons_weekly_flash_report_static | Calculation View XML | CV_CONS_WEEKLY_FLASH_REPORT_STATIC — consumer-facing weekly flash report (static), references CV_COMP_FIN_FLASH_COMBINED_STATIC and other static composites | USED | xml_acc_cv_comp_fin_flash_combined_static | (Final downstream — no further artifact consumers in this set) |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Status | Score | Reason |
|-------------|-------------|-----------------|--------|-------|--------|
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf (CV_BASE_FIN_FLASH_SALES_CAR) explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for FS_SALES node in its XML datasource list |
| xml_acc_cv_base_tlogf-RX_SALES | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for RX_SALES node in its XML datasource list |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for EMP_DISCOUNT node in its XML datasource list |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for EMP_DISCOUNTS node in its XML datasource list |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for EMP_DISC_TYPES node in its XML datasource list |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF for FS-DISCOUNT node in its XML datasource list |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X for SCRIPTS node in its XML datasource list |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS for FS_RETAIL_TYPES node in its XML datasource list |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS for FS_DISCOUNT_TYPES node in its XML datasource list |
| xml_acc_cv_base-FS_SALES-tlogf | xml_acc_FLASH_SALES_VT_CAR | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR explicitly references /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_FLASH_SALES_CAR in its XML datasource list |
| xml_acc_cv_base_MD_RCALWEEK_S4 | xml_acc_FLASH_SALES_VT_CAR | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR explicitly references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 in its XML datasource list |
| xml_acc_FLASH_SALES_VT_CAR | xml_acc_cv_comp_fin_flash | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash (CV_COMP_FIN_FLASH) explicitly references /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_FLASH_SALES_CAR in its XML datasource list |
| xml_acc_cv_base_MD_RCALWEEK_S4 | xml_acc_cv_comp_fin_flash | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash explicitly references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 in its XML datasource list |
| xml_acc_cv_comp_fin_flash | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES SQL explicitly reads FROM "_SYS_BIC"."CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH" with placeholder parameters and inserts into TBL_WSS_FLASH_SALES |
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES populates TBL_WSS_FLASH_SALES; xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales (CV_COMP_FIN_FLASH_STATIC) explicitly declares CVS_FRIP.Table::TBL_WSS_FLASH_SALES as its datasource in XML |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | xml_acc_cv_comp_fin_flash_combined_static | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash_combined_static explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_COMBINED_STATIC; CV_COMP_FIN_FLASH_STATIC is the primary flash static input to the combined static view |
| xml_acc_cv_comp_fin_flash_combined_static | xml_acc_cv_cons_weekly_flash_report_static | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_cons_weekly_flash_report_static explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_COMBINED_STATIC in its XML datasource list |
| xml_acc_cv_base_NAVIX | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX in its XML datasource list |
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF (FS_SALES) in its XML datasource list |
| xml_acc_cv_base_tlogf-RX_SALES | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF (RX_SALES) in its XML datasource list |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X in its XML datasource list |
| xml_acc_cv_base_tlogf_COVID_sales | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_COVID in its XML datasource list |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (FS-RETAIL_TYPE) in its XML datasource list |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (RX_RETAIL_TYPES) in its XML datasource list |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS (RX_RETAIL_TYPES-COVID) in its XML datasource list |
| xml_acc_cv_base_SCRIPTS-tlogf_x | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X (SCRIPTS variant) in its XML datasource list |
| xml_acc_cv_comp_flash_sales-VT-table-CV | xml_acc_cv_comp_fin_flash | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | CV_COMP_FLASH_SALES is the CHD/CHP-side composite view referenced in STP_WSS_FLASH_SALES comments as the equivalent data source; CV_COMP_FIN_FLASH is the SAP-CAR-side composite. Both share the same column set and the procedure comments explicitly state "The data found in CV_COMP_FIN_FLASH should be exactly the same coming here from SAPCAR CV_COMP_FLASH_SALES". Strong documented parallel dependency. |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF multiple times; EMP_DISCOUNTS is a TLOGF variant used in the same base layer. Strong structural evidence from the TLOGF datasource references in the VT-table-CV XML. |

---

## 4. Complete Lineage

### Lineage Path 1 — Base TLOGF FS/RX/EMP Sales → CV_BASE_FIN_FLASH_SALES_CAR → CV_COMP_FIN_FLASH → STP_WSS_FLASH_SALES → CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC

```
xml_acc_cv_base_tlogf-FS_SALES.xml          (CV_BASE_TLOGF / FS_SALES)
xml_acc_cv_base_tlogf-RX_SALES              (CV_BASE_TLOGF / RX_SALES)
xml_acc_cv_base_tlogf-EMP_DISCOUNT          (CV_BASE_TLOGF / EMP_DISCOUNT)
xml_acc_cv_base_tlogf-EMP_DISCOUNTS         (CV_BASE_TLOGF / EMP_DISCOUNTS)
xml_acc_cv_base_tlogf-EMP_DISC_TYPES        (CV_BASE_TLOGF / EMP_DISC_TYPES)
xml_acc_cv_base_tlogf-FS-DISCOUNT           (CV_BASE_TLOGF / FS-DISCOUNT)
xml_acc_cv_base_tlogf_x-SCRIPTS.xml         (CV_BASE_TLOGF_X / SCRIPTS)
xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml  (CV_BASE_PARAMETERS / FS_RETAIL_TYPES)
xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES    (CV_BASE_PARAMETERS / FS_DISCOUNT_TYPES)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_base-FS_SALES-tlogf              (CV_BASE_FIN_FLASH_SALES_CAR)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_FLASH_SALES_VT_CAR                  (CV_BASE_FIN_FLASH_SALES_CAR VT/variant)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash                   (CV_COMP_FIN_FLASH)
    ↓ [Stored Procedure Dependency — Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES  (STP_WSS_FLASH_SALES)
    ↓ [Stored Procedure Dependency — Score: 95]
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales  (CV_COMP_FIN_FLASH_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash_combined_static   (CV_COMP_FIN_FLASH_COMBINED_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_cons_weekly_flash_report_static  (CV_CONS_WEEKLY_FLASH_REPORT_STATIC)
```

**Overall Confidence Score: 92**
Determined by: All relationships in this path are CONFIRMED with explicit XML datasource references (score 90) and explicit SQL SELECT FROM references in the stored procedure (score 95). The path is fully traceable end-to-end. Weighted average across 8 hops = 92.

---

### Lineage Path 2 — CV_BASE_MD_RCALWEEK_S4 → CV_COMP_FIN_FLASH

```
xml_acc_cv_base_MD_RCALWEEK_S4              (CV_BASE_MD_RCALWEEK_S4)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_FLASH_SALES_VT_CAR                  (CV_BASE_FIN_FLASH_SALES_CAR VT)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash                   (CV_COMP_FIN_FLASH)
```

**Overall Confidence Score: 90**
Determined by: Both hops are CONFIRMED via explicit XML datasource references in the respective calculation view XML files.

---

### Lineage Path 3 — CV_BASE_NAVIX + TLOGF variants + TLOGF_X + TLOGF_COVID + PARAMETERS → CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH

```
xml_acc_cv_base_NAVIX                       (CV_BASE_NAVIX)
xml_acc_cv_base_tlogf-FS_SALES.xml          (CV_BASE_TLOGF / FS_SALES)
xml_acc_cv_base_tlogf-RX_SALES              (CV_BASE_TLOGF / RX_SALES)
xml_acc_cv_base_tlogf_x-SCRIPTS.xml         (CV_BASE_TLOGF_X / SCRIPTS)
xml_acc_cv_base_SCRIPTS-tlogf_x             (CV_BASE_TLOGF_X / SCRIPTS variant)
xml_acc_cv_base_tlogf_COVID_sales           (CV_BASE_TLOGF_COVID)
xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm  (CV_BASE_PARAMETERS / FS-RETAIL_TYPE)
xml_acc_cv_base_parameters-RX_RETAIL_TYPES  (CV_BASE_PARAMETERS / RX_RETAIL_TYPES)
xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID  (CV_BASE_PARAMETERS / RX_RETAIL_TYPES-COVID)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV     (CV_COMP_FLASH_SALES)
    ↓ [Calculation View Dependency — Score: 80 INFERRED]
xml_acc_cv_comp_fin_flash                   (CV_COMP_FIN_FLASH)
```

**Overall Confidence Score: 85**
Determined by: Base-to-composite hops are CONFIRMED (90). The CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH link is INFERRED (80) based on strong procedural comments in STP_WSS_FLASH_SALES explicitly equating the two views. Weighted average = 85.

---

### Lineage Path 4 — CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC

```
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales  (CV_COMP_FIN_FLASH_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_comp_fin_flash_combined_static   (CV_COMP_FIN_FLASH_COMBINED_STATIC)
    ↓ [Calculation View Dependency — Score: 90]
xml_acc_cv_cons_weekly_flash_report_static  (CV_CONS_WEEKLY_FLASH_REPORT_STATIC)
```

**Overall Confidence Score: 90**
Determined by: Both hops are CONFIRMED via explicit XML datasource references.

---

### Lineage Path 5 — STP_WSS_FLASH_SALES Snapshot Path

```
xml_acc_cv_comp_fin_flash                   (CV_COMP_FIN_FLASH)
    ↓ [Stored Procedure Dependency — Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES  (STP_WSS_FLASH_SALES)
    ↓ [Stored Procedure Dependency — Score: 95]
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales  (CV_COMP_FIN_FLASH_STATIC)
```

**Overall Confidence Score: 95**
Determined by: Both hops are CONFIRMED via explicit SQL SELECT FROM and explicit XML datasource declaration of TBL_WSS_FLASH_SALES (the procedure's target table).

---

## Mermaid Lineage

```mermaid
flowchart TD

    %% ── BASE TLOGF LAYER ──
    B1["xml_acc_cv_base_tlogf-FS_SALES.xml\n(CV_BASE_TLOGF / FS_SALES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B2["xml_acc_cv_base_tlogf-RX_SALES\n(CV_BASE_TLOGF / RX_SALES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B3["xml_acc_cv_base_tlogf-EMP_DISCOUNT\n(CV_BASE_TLOGF / EMP_DISCOUNT)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B4["xml_acc_cv_base_tlogf-EMP_DISCOUNTS\n(CV_BASE_TLOGF / EMP_DISCOUNTS)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B5["xml_acc_cv_base_tlogf-EMP_DISC_TYPES\n(CV_BASE_TLOGF / EMP_DISC_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B6["xml_acc_cv_base_tlogf-FS-DISCOUNT\n(CV_BASE_TLOGF / FS-DISCOUNT)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B7["xml_acc_cv_base_tlogf_x-SCRIPTS.xml\n(CV_BASE_TLOGF_X / SCRIPTS)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B8["xml_acc_cv_base_SCRIPTS-tlogf_x\n(CV_BASE_TLOGF_X / SCRIPTS variant)\nSchema: SAPCAR.CVS_FRIP.Base"]
    B9["xml_acc_cv_base_tlogf_COVID_sales\n(CV_BASE_TLOGF_COVID)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% ── BASE PARAMETERS LAYER ──
    P1["xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml\n(CV_BASE_PARAMETERS / FS_RETAIL_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    P2["xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES\n(CV_BASE_PARAMETERS / FS_DISCOUNT_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    P3["xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm\n(CV_BASE_PARAMETERS / FS-RETAIL_TYPE)\nSchema: SAPCAR.CVS_FRIP.Base"]
    P4["xml_acc_cv_base_parameters-RX_RETAIL_TYPES\n(CV_BASE_PARAMETERS / RX_RETAIL_TYPES)\nSchema: SAPCAR.CVS_FRIP.Base"]
    P5["xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID\n(CV_BASE_PARAMETERS / RX_RETAIL_TYPES-COVID)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% ── BASE MASTER DATA LAYER ──
    M1["xml_acc_cv_base_MD_RCALWEEK_S4\n(CV_BASE_MD_RCALWEEK_S4)\nSchema: CVS_FRIP.Base.Master"]
    M2["xml_acc_cv_base_NAVIX\n(CV_BASE_NAVIX)\nSchema: SAPCAR.CVS_FRIP.Base"]

    %% ── BASE FI SALES LAYER ──
    FS["xml_acc_cv_base-FS_SALES-tlogf\n(CV_BASE_FIN_FLASH_SALES_CAR)\nSchema: CVS_FRIP.Base.FI"]

    %% ── VT / VARIANT LAYER ──
    VT["xml_acc_FLASH_SALES_VT_CAR\n(CV_BASE_FIN_FLASH_SALES_CAR VT)\nSchema: CVS_FRIP.Base.FI"]

    %% ── COMPOSITE FLASH SALES (CHD/CHP) ──
    CFS["xml_acc_cv_comp_flash_sales-VT-table-CV\n(CV_COMP_FLASH_SALES)\nSchema: SAPCAR.CVS_FRIP.Composite"]

    %% ── COMPOSITE FIN FLASH (CAR) ──
    CFF["xml_acc_cv_comp_fin_flash\n(CV_COMP_FIN_FLASH)\nSchema: CVS_FRIP.Composite.FI"]

    %% ── STORED PROCEDURE ──
    STP["sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES\n(STP_WSS_FLASH_SALES)\nSchema: CVS_FRIP.Procedure.FI"]

    %% ── STATIC VIEWS ──
    ST1["xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales\n(CV_COMP_FIN_FLASH_STATIC)\nSchema: CVS_FRIP.Composite.FI"]
    ST2["xml_acc_cv_comp_fin_flash_combined_static\n(CV_COMP_FIN_FLASH_COMBINED_STATIC)\nSchema: CVS_FRIP.Composite.FI"]

    %% ── CONSUMER / FINAL ──
    CONS["xml_acc_cv_cons_weekly_flash_report_static\n(CV_CONS_WEEKLY_FLASH_REPORT_STATIC)\nSchema: CVS_FRIP.Composite.FI"]

    %% ── EDGES: BASE TLOGF → CV_BASE_FIN_FLASH_SALES_CAR ──
    B1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/FS_SALES"| FS
    B2 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/RX_SALES"| FS
    B3 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/EMP_DISCOUNT"| FS
    B4 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/EMP_DISCOUNTS"| FS
    B5 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/EMP_DISC_TYPES"| FS
    B6 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/FS-DISCOUNT"| FS
    B7 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF_X/SCRIPTS"| FS
    P1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_PARAMETERS/FS_RETAIL_TYPES"| FS
    P2 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_PARAMETERS/FS_DISCOUNT_TYPES"| FS

    %% ── EDGES: BASE → CV_COMP_FLASH_SALES ──
    M2 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_NAVIX"| CFS
    B1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/FS_SALES"| CFS
    B2 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF/RX_SALES"| CFS
    B7 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF_X"| CFS
    B8 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF_X/SCRIPTS variant"| CFS
    B9 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_TLOGF_COVID"| CFS
    P3 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_PARAMETERS/FS-RETAIL_TYPE"| CFS
    P4 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_PARAMETERS/RX_RETAIL_TYPES"| CFS
    P5 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_PARAMETERS/RX_RETAIL_TYPES-COVID"| CFS
    B4 -->|"Calculation View Dependency\nINFERRED | Score:80\nCV_BASE_TLOGF EMP_DISCOUNTS referenced in TLOGF datasource block"| CFS

    %% ── EDGES: CV_BASE_FIN_FLASH_SALES_CAR → VT ──
    FS -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_FIN_FLASH_SALES_CAR"| VT
    M1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_MD_RCALWEEK_S4"| VT

    %% ── EDGES: VT + MD → CV_COMP_FIN_FLASH ──
    VT -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_FIN_FLASH_SALES_CAR"| CFF
    M1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_BASE_MD_RCALWEEK_S4"| CFF

    %% ── EDGE: CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH ──
    CFS -->|"Calculation View Dependency\nINFERRED | Score:80\nSTP comments: CV_COMP_FIN_FLASH equals SAPCAR CV_COMP_FLASH_SALES data"| CFF

    %% ── EDGE: CV_COMP_FIN_FLASH → STP ──
    CFF -->|"Stored Procedure Dependency\nCONFIRMED | Score:95\nExplicit SQL: SELECT FROM _SYS_BIC.CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH"| STP

    %% ── EDGE: STP → CV_COMP_FIN_FLASH_STATIC ──
    STP -->|"Stored Procedure Dependency\nCONFIRMED | Score:95\nSTP populates TBL_WSS_FLASH_SALES; static view declares it as datasource"| ST1

    %% ── EDGE: CV_COMP_FIN_FLASH_STATIC → COMBINED_STATIC ──
    ST1 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_COMP_FIN_FLASH_COMBINED_STATIC"| ST2

    %% ── EDGE: COMBINED_STATIC → CONSUMER ──
    ST2 -->|"Calculation View Dependency\nCONFIRMED | Score:90\nExplicit XML datasource: CV_COMP_FIN_FLASH_COMBINED_STATIC"| CONS
```

---

## 5. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| xml_acc_cv_base_tlogf-FS_SALES.xml | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf-RX_SALES | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | Leaf-level base view reading directly from SAP TLOGF table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Leaf-level base view reading directly from SAP TLOGF_X table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_SCRIPTS-tlogf_x | Leaf-level base view reading directly from SAP TLOGF_X table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_tlogf_COVID_sales | Leaf-level base view reading directly from SAP TLOGF COVID table; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | Leaf-level parameter view; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | Leaf-level parameter view; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | Leaf-level parameter view; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | Leaf-level parameter view; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | Leaf-level parameter view; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_MD_RCALWEEK_S4 | Leaf-level master data view reading from SAP S4 calendar tables; no upstream artifact dependency within this set | 90 |
| xml_acc_cv_base_NAVIX | Leaf-level navigation index view reading from SAP tables; no upstream artifact dependency within this set | 90 |

---

## 6. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| xml_acc_cv_cons_weekly_flash_report_static | Terminal consumer view — CV_CONS_WEEKLY_FLASH_REPORT_STATIC is the final reporting layer; no downstream artifact within this set consumes it | 90 |
| xml_acc_cv_comp_fin_flash_combined_static | Near-terminal combined static view; only consumed by xml_acc_cv_cons_weekly_flash_report_static within this set | 90 |

---

## 7. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| xml_acc_cv_comp_fin_flash | xml_acc_cv_comp_flash_sales-VT-table-CV | The relationship is INFERRED (score 80) rather than CONFIRMED because the XML of CV_COMP_FIN_FLASH does not contain an explicit datasource path to CV_COMP_FLASH_SALES; the link is established only through STP_WSS_FLASH_SALES procedure comments equating the two views |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | xml_acc_cv_comp_flash_sales-VT-table-CV | EMP_DISCOUNTS is a TLOGF variant; CV_COMP_FLASH_SALES references CV_BASE_TLOGF multiple times but the specific EMP_DISCOUNTS variant is not explicitly named in the VT-table-CV XML datasource list — requires validation |
| xml_acc_cv_cons_weekly_flash_report_static | xml_acc_cv_comp_fin_flash_combined_static (additional static composites) | The consumer view references CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS — none of these are supplied as artifacts in this set; their lineage cannot be resolved |

---

## 8. Final Lineage Assessment

### Base Files
The lineage originates from **16 base artifacts** — all leaf-level HANA Calculation Views reading directly from SAP source tables (TLOGF, TLOGF_X, TLOGF_COVID, S4 calendar, navigation index, and parameter tables). These are grouped into four families:
- **TLOGF variants** (FS_SALES, RX_SALES, EMP_DISCOUNT, EMP_DISCOUNTS, EMP_DISC_TYPES, FS-DISCOUNT): front-store and pharmacy transaction log base views
- **TLOGF_X variants** (SCRIPTS, SCRIPTS-tlogf_x): script count base views
- **TLOGF_COVID** (COVID_sales): COVID-era sales base view
- **PARAMETERS** (FS_RETAIL_TYPES, FS_DISCOUNT_TYPES, FS-RETAIL_TYPE-ztfirp_flash_prm, RX_RETAIL_TYPES, RX_RETAIL_TYPES-COVID): retail type and discount type parameter views
- **Master Data** (CV_BASE_MD_RCALWEEK_S4, CV_BASE_NAVIX): retail calendar week and store navigation index

### Main Lineage Paths
There are **two parallel base-to-composite paths** that converge at CV_COMP_FIN_FLASH:
1. **CAR path**: TLOGF/TLOGF_X/PARAMETERS → CV_BASE_FIN_FLASH_SALES_CAR → FLASH_SALES_VT_CAR → CV_COMP_FIN_FLASH
2. **CHD/CHP path**: NAVIX + TLOGF/TLOGF_X/TLOGF_COVID/PARAMETERS → CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH (inferred)

After convergence, the flow continues through the **stored procedure snapshot path**:
CV_COMP_FIN_FLASH → STP_WSS_FLASH_SALES → CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC

### File-to-File Relationships
- **28 total relationships** identified across 24 files
- **25 CONFIRMED** (score ≥ 90): all supported by explicit XML datasource path references or explicit SQL SELECT FROM statements
- **2 INFERRED** (score 80): CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH and EMP_DISCOUNTS → CV_COMP_FLASH_SALES
- **1 UNRESOLVED**: downstream static composites referenced by CV_CONS_WEEKLY_FLASH_REPORT_STATIC are not present in the artifact set

### Lineage Scores
- **Score 95**: Stored Procedure relationships (STP_WSS_FLASH_SALES ↔ CV_COMP_FIN_FLASH and STP_WSS_FLASH_SALES ↔ CV_COMP_FIN_FLASH_STATIC) — explicit SQL SELECT FROM and explicit XML datasource declaration
- **Score 90**: All Calculation View XML dependencies — explicit `<DataSource>` path references in HANA XML
- **Score 80**: Inferred relationships — supported by strong procedural comments and structural evidence but lacking direct XML datasource path confirmation

### Reasons for Scores
- Scores of 90 and 95 are awarded because the evidence is **explicit and unambiguous**: HANA Calculation View XML files contain `<DataSource>` elements with full package paths, and the stored procedure contains a literal `SELECT ... FROM "_SYS_BIC"."CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH"` statement.
- Score of 80 is awarded for the CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH link because the STP_WSS_FLASH_SALES procedure comments explicitly state the two views carry identical data, but no direct XML datasource reference exists between them in the supplied artifacts.

### Unresolved Relationships
Three relationships remain unresolved:
1. The CV_COMP_FLASH_SALES ↔ CV_COMP_FIN_FLASH link is inferred, not confirmed by XML evidence.
2. The EMP_DISCOUNTS variant's explicit role in CV_COMP_FLASH_SALES cannot be confirmed from the VT-table-CV XML alone.
3. CV_CONS_WEEKLY_FLASH_REPORT_STATIC references six additional static composite views (CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS) that are **not supplied** in this artifact set and therefore cannot be resolved.
