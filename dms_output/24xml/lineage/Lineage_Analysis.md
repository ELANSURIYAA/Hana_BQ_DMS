# Lineage Analysis Report
## Flash Sales Pipeline — CVS FRIP

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| Total Files Analyzed | 24 |
| Total Relationships Identified | 28 |
| Total Lineage Paths Identified | 6 |
| Total Base Files Identified | 12 |
| Total Unresolved Relationships | 3 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Usage | Upstream Files | Downstream Files |
|------|------|--------------------|-------|----------------|-----------------|
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | Stored Procedure | Weekly snapshot: reads CV_COMP_FIN_FLASH, inserts into TBL_WSS_FLASH_SALES | USED | xml_acc_cv_comp_fin_flash | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales |
| xml_acc_FLASH_SALES_VT_CAR | Calculation View (XML) | Virtual table / CAR-side flash sales view; joins NAVIX, TLOGF, TLOGF_X, PARAMETERS | USED | xml_acc_cv_base_NAVIX, xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf_x-SCRIPTS.xml, xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm, xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES, xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml, xml_acc_cv_base_parameters-RX_RETAIL_TYPES.txt | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base-FS_SALES-tlogf | Calculation View (XML) | Base FS Sales from TLOGF; joins TLOGF, TLOGF_X, NAVIX, PARAMETERS | USED | xml_acc_cv_base_NAVIX, xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf_x-SCRIPTS.xml, xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm, xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES, xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base_MD_RCALWEEK_S4 | Calculation View (XML) | Master data: retail calendar week (S4) | USED | — | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_base_NAVIX | Calculation View (XML) | Base store/navigation index master data | USED | — | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_SCRIPTS-tlogf_x | Calculation View (XML) | Base scripts data from TLOGF_X | USED | — | xml_acc_cv_base_tlogf_x-SCRIPTS.xml |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | Calculation View (XML) | Parameter: FS retail type (ZTFIRP flash prm) | USED | — | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | Calculation View (XML) | Parameter: FS discount types | USED | — | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | Calculation View (XML) | Parameter: FS retail types | USED | — | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | Calculation View (XML) | Parameter: RX retail types (COVID variant) | USED | — | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | Calculation View (XML) | Parameter: RX retail types | USED | — | xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | Calculation View (XML) | TLOGF variant: employee discount transactions | USED | xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | Calculation View (XML) | TLOGF variant: employee discounts (aggregated) | USED | xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | Calculation View (XML) | TLOGF variant: employee discount types | USED | xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | Calculation View (XML) | TLOGF variant: FS discount transactions | USED | xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-FS_SALES.xml | Calculation View (XML) | TLOGF variant: FS sales transactions; uses FS_RETAIL_TYPES, FS_DISCOUNT_TYPES parameters | USED | xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml, xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf-RX_SALES | Calculation View (XML) | TLOGF variant: RX sales transactions | USED | xml_acc_cv_base_parameters-RX_RETAIL_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf_COVID_sales | Calculation View (XML) | TLOGF variant: COVID sales transactions | USED | xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Calculation View (XML) | TLOGF_X variant: scripts data; references CV_BASE_SCRIPTS_TLOGF_X | USED | xml_acc_cv_base_SCRIPTS-tlogf_x | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_comp_flash_sales-VT-table-CV |
| xml_acc_cv_comp_fin_flash | Calculation View (XML) | Composite FI flash view; joins CV_BASE_FIN_FLASH_SALES_CAR, MD_RCALWEEK, MD_COMPFL, MD_HRRP_NODE, MD_SRPACT, MD_CEPCT | USED | xml_acc_cv_base-FS_SALES-tlogf, xml_acc_FLASH_SALES_VT_CAR, xml_acc_cv_base_MD_RCALWEEK_S4 | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES |
| xml_acc_cv_comp_fin_flash_combined_static | Calculation View (XML) | Combined static composite: merges CV_COMP_FIN_FLASH_STATIC with budget/forecast/actual statics | USED | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | xml_acc_cv_cons_weekly_flash_report_static |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | Calculation View (XML) | Static snapshot view over TBL_WSS_FLASH_SALES | USED | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | xml_acc_cv_comp_fin_flash_combined_static |
| xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View (XML) | Composite flash sales VT; joins NAVIX, TLOGF variants, TLOGF_X, PARAMETERS | USED | xml_acc_cv_base_NAVIX, xml_acc_cv_base_tlogf-FS_SALES.xml, xml_acc_cv_base_tlogf-RX_SALES, xml_acc_cv_base_tlogf_COVID_sales, xml_acc_cv_base_tlogf-EMP_DISCOUNT, xml_acc_cv_base_tlogf-EMP_DISCOUNTS, xml_acc_cv_base_tlogf-EMP_DISC_TYPES, xml_acc_cv_base_tlogf-FS-DISCOUNT, xml_acc_cv_base_tlogf_x-SCRIPTS.xml, xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm, xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES, xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml, xml_acc_cv_base_parameters-RX_RETAIL_TYPES, xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | xml_acc_cv_comp_fin_flash |
| xml_acc_cv_cons_weekly_flash_report_static | Calculation View (XML) | Consumer: weekly flash report (static); final reporting view | USED | xml_acc_cv_comp_fin_flash_combined_static | — |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Status | Score | Reason |
|-------------|-------------|-----------------|--------|-------|--------|
| xml_acc_cv_base_NAVIX | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX` in its XML datasource list |
| xml_acc_cv_base_NAVIX | xml_acc_FLASH_SALES_VT_CAR | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR XML datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX` |
| xml_acc_cv_base_NAVIX | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV XML datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX` |
| xml_acc_cv_base_SCRIPTS-tlogf_x | xml_acc_cv_base_tlogf_x-SCRIPTS.xml | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base_tlogf_x-SCRIPTS.xml datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X` (mapped to CV_BASE_SCRIPTS-tlogf_x artifact) |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X` |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_FLASH_SALES_VT_CAR | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X` |
| xml_acc_cv_base_tlogf_x-SCRIPTS.xml | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_X` |
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_cv_base-FS_SALES-tlogf | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF` (FS_SALES variant) |
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_FLASH_SALES_VT_CAR | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF` (FS_SALES variant) |
| xml_acc_cv_base_tlogf-FS_SALES.xml | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF` (FS_SALES variant) |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_base_tlogf-FS_SALES.xml | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base_tlogf-FS_SALES.xml datasource references CV_BASE_PARAMETERS (FS_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_base-FS_SALES-tlogf | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_PARAMETERS` (FS_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_FLASH_SALES_VT_CAR | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references CV_BASE_PARAMETERS (FS_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | xml_acc_cv_comp_flash_sales-VT-table-CV | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_PARAMETERS (FS_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_base-FS_SALES-tlogf | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf datasource references CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_FLASH_SALES_VT_CAR | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | xml_acc_cv_base-FS_SALES-tlogf | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_base-FS_SALES-tlogf datasource references CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | xml_acc_FLASH_SALES_VT_CAR | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | xml_acc_cv_comp_flash_sales-VT-table-CV | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | xml_acc_FLASH_SALES_VT_CAR | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_FLASH_SALES_VT_CAR datasource references CV_BASE_PARAMETERS (RX_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_PARAMETERS (RX_RETAIL_TYPES) |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | xml_acc_cv_comp_flash_sales-VT-table-CV | Source Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF_COVID which uses RX_RETAIL_TYPES-COVID parameter |
| xml_acc_cv_base_tlogf-RX_SALES | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF (RX_SALES variant) |
| xml_acc_cv_base_tlogf_COVID_sales | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references `/SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_TLOGF_COVID` |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF (EMP_DISCOUNT variant) |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF (EMP_DISCOUNTS variant) |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF (EMP_DISC_TYPES variant) |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | xml_acc_cv_comp_flash_sales-VT-table-CV | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV datasource references CV_BASE_TLOGF (FS-DISCOUNT variant) |
| xml_acc_cv_base-FS_SALES-tlogf | xml_acc_cv_comp_fin_flash | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash datasource references `/CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_FLASH_SALES_CAR` which maps to xml_acc_cv_base-FS_SALES-tlogf |
| xml_acc_FLASH_SALES_VT_CAR | xml_acc_cv_comp_fin_flash | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash datasource references CV_BASE_FIN_FLASH_SALES_CAR (CAR-side); xml_acc_FLASH_SALES_VT_CAR is the CAR-side flash sales base view |
| xml_acc_cv_comp_flash_sales-VT-table-CV | xml_acc_cv_comp_fin_flash | Calculation View Dependency | INFERRED RELATIONSHIP | 80 | STP_WSS_FLASH_SALES comments explicitly reference CV_COMP_FLASH_SALES as the CHD/CAR source feeding CV_COMP_FIN_FLASH; strong documented dependency |
| xml_acc_cv_base_MD_RCALWEEK_S4 | xml_acc_cv_comp_fin_flash | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash datasource references `/CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4` |
| xml_acc_cv_comp_fin_flash | sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES explicitly SELECTs FROM `_SYS_BIC.CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH` and INSERTs into TBL_WSS_FLASH_SALES |
| sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES | xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_FLASH_SALES populates TBL_WSS_FLASH_SALES; xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales is the static CV over that table (datasource: `CVS_FRIP.Table::TBL_WSS_FLASH_SALES`) |
| xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales | xml_acc_cv_comp_fin_flash_combined_static | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_comp_fin_flash_combined_static datasource references `/CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_STATIC` |
| xml_acc_cv_comp_fin_flash_combined_static | xml_acc_cv_cons_weekly_flash_report_static | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | xml_acc_cv_cons_weekly_flash_report_static datasource references `/CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_COMBINED_STATIC` |

---

## 4. Complete Lineage

### Lineage Path 1 — Base Parameters → FS Sales TLOGF → Base FS Sales → Composite FIN Flash → Stored Procedure → Static → Combined Static → Consumer Report

```
xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml
    ↓ [Source Dependency | Score: 90]
xml_acc_cv_base_tlogf-FS_SALES.xml
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_base-FS_SALES-tlogf
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash
    ↓ [Stored Procedure Dependency | Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ [Stored Procedure Dependency | Score: 95]
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash_combined_static
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_cons_weekly_flash_report_static
```

**Overall Confidence Score: 90**
Determined by: All links are explicitly confirmed via XML datasource references and SQL SELECT/INSERT statements. The weakest link is the inferred CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH step (score 80), but the main FS_SALES path is fully confirmed at 90–95.

---

### Lineage Path 2 — NAVIX + TLOGF_X Scripts → Base FS Sales → Composite FIN Flash

```
xml_acc_cv_base_NAVIX
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_base-FS_SALES-tlogf
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash
```

```
xml_acc_cv_base_SCRIPTS-tlogf_x
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_base_tlogf_x-SCRIPTS.xml
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_base-FS_SALES-tlogf
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash
```

**Overall Confidence Score: 90**
All datasource references are explicitly present in XML.

---

### Lineage Path 3 — CAR Flash Sales VT → Composite FIN Flash → Stored Procedure → Static Chain

```
xml_acc_cv_base_NAVIX
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_FLASH_SALES_VT_CAR
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash
    ↓ [Stored Procedure Dependency | Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ [Stored Procedure Dependency | Score: 95]
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash_combined_static
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_cons_weekly_flash_report_static
```

**Overall Confidence Score: 90**
Confirmed via XML datasource references and SQL procedure body.

---

### Lineage Path 4 — Composite Flash Sales VT (CHD/CAR) → Composite FIN Flash

```
xml_acc_cv_base_NAVIX
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV
    ↓ [Calculation View Dependency | Score: 80]
xml_acc_cv_comp_fin_flash
```

```
xml_acc_cv_base_tlogf-RX_SALES
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV
    ↓ [Calculation View Dependency | Score: 80]
xml_acc_cv_comp_fin_flash
```

```
xml_acc_cv_base_tlogf_COVID_sales
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV
    ↓ [Calculation View Dependency | Score: 80]
xml_acc_cv_comp_fin_flash
```

**Overall Confidence Score: 80**
The CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH link is inferred from STP_WSS_FLASH_SALES procedure comments explicitly stating "data found in CV_COMP_FIN_FLASH should be exactly the same coming here from SAPCAR CV_COMP_FLASH_SALES."

---

### Lineage Path 5 — MD_RCALWEEK_S4 → Composite FIN Flash

```
xml_acc_cv_base_MD_RCALWEEK_S4
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_fin_flash
    ↓ [Stored Procedure Dependency | Score: 95]
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
```

**Overall Confidence Score: 90**
Confirmed via XML datasource reference in xml_acc_cv_comp_fin_flash.

---

### Lineage Path 6 — EMP/RX/COVID TLOGF Variants → Composite Flash Sales VT

```
xml_acc_cv_base_tlogf-EMP_DISCOUNT
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV

xml_acc_cv_base_tlogf-EMP_DISCOUNTS
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV

xml_acc_cv_base_tlogf-EMP_DISC_TYPES
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV

xml_acc_cv_base_tlogf-FS-DISCOUNT
    ↓ [Calculation View Dependency | Score: 90]
xml_acc_cv_comp_flash_sales-VT-table-CV
```

**Overall Confidence Score: 90**
Confirmed via XML datasource references in xml_acc_cv_comp_flash_sales-VT-table-CV.

---

## Mermaid Lineage

```mermaid
flowchart TD

    %% ── BASE PARAMETER NODES ──
    P1["xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml\n[CVS_FRIP.Base | Parameter: FS Retail Types]"]
    P2["xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES\n[CVS_FRIP.Base | Parameter: FS Discount Types]"]
    P3["xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm\n[CVS_FRIP.Base | Parameter: FS Retail Type ZTFIRP]"]
    P4["xml_acc_cv_base_parameters-RX_RETAIL_TYPES\n[CVS_FRIP.Base | Parameter: RX Retail Types]"]
    P5["xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID\n[CVS_FRIP.Base | Parameter: RX Retail Types COVID]"]

    %% ── BASE TLOGF VARIANT NODES ──
    TFS["xml_acc_cv_base_tlogf-FS_SALES.xml\n[CVS_FRIP.Base | TLOGF FS Sales]"]
    TRX["xml_acc_cv_base_tlogf-RX_SALES\n[CVS_FRIP.Base | TLOGF RX Sales]"]
    TCOV["xml_acc_cv_base_tlogf_COVID_sales\n[CVS_FRIP.Base | TLOGF COVID Sales]"]
    TEMP1["xml_acc_cv_base_tlogf-EMP_DISCOUNT\n[CVS_FRIP.Base | TLOGF EMP Discount]"]
    TEMP2["xml_acc_cv_base_tlogf-EMP_DISCOUNTS\n[CVS_FRIP.Base | TLOGF EMP Discounts]"]
    TEMP3["xml_acc_cv_base_tlogf-EMP_DISC_TYPES\n[CVS_FRIP.Base | TLOGF EMP Disc Types]"]
    TFSD["xml_acc_cv_base_tlogf-FS-DISCOUNT\n[CVS_FRIP.Base | TLOGF FS Discount]"]

    %% ── BASE TLOGF_X / SCRIPTS NODES ──
    BSCR["xml_acc_cv_base_SCRIPTS-tlogf_x\n[CVS_FRIP.Base | CV_BASE_SCRIPTS TLOGF_X]"]
    TXSCR["xml_acc_cv_base_tlogf_x-SCRIPTS.xml\n[CVS_FRIP.Base | TLOGF_X Scripts]"]

    %% ── BASE NAVIX / MD NODES ──
    NAVIX["xml_acc_cv_base_NAVIX\n[SAPCAR.CVS_FRIP.Base | CV_BASE_NAVIX]"]
    RCAL["xml_acc_cv_base_MD_RCALWEEK_S4\n[CVS_FRIP.Base.Master | CV_BASE_MD_RCALWEEK_S4]"]

    %% ── BASE FS SALES TLOGF ──
    BFSS["xml_acc_cv_base-FS_SALES-tlogf\n[CVS_FRIP.Base.FI | CV_BASE_FIN_FLASH_SALES_CAR]"]

    %% ── CAR FLASH SALES VT ──
    FSVT["xml_acc_FLASH_SALES_VT_CAR\n[CVS_FRIP.Base | CV_FLASH_SALES_VT_CAR]"]

    %% ── COMPOSITE FLASH SALES VT (CHD/CAR) ──
    CFSVT["xml_acc_cv_comp_flash_sales-VT-table-CV\n[CVS_FRIP.Composite | CV_COMP_FLASH_SALES]"]

    %% ── COMPOSITE FIN FLASH ──
    CFF["xml_acc_cv_comp_fin_flash\n[CVS_FRIP.Composite.FI | CV_COMP_FIN_FLASH]"]

    %% ── STORED PROCEDURE ──
    STP["sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES\n[CVS_FRIP.Procedure.FI | STP_WSS_FLASH_SALES]"]

    %% ── STATIC CV OVER TBL_WSS_FLASH_SALES ──
    STAT["xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales\n[CVS_FRIP.Composite.FI | CV_COMP_FIN_FLASH_STATIC]"]

    %% ── COMBINED STATIC ──
    COMB["xml_acc_cv_comp_fin_flash_combined_static\n[CVS_FRIP.Composite.FI | CV_COMP_FIN_FLASH_COMBINED_STATIC]"]

    %% ── CONSUMER REPORT ──
    CONS["xml_acc_cv_cons_weekly_flash_report_static\n[CVS_FRIP.Consumer | CV_CONS_WEEKLY_FLASH_REPORT_STATIC]"]

    %% ── EDGES: PARAMETERS → TLOGF VARIANTS ──
    P1 -->|"Source Dependency | CONFIRMED | Score:90\nFS_RETAIL_TYPES used in FS_SALES filter"| TFS
    P2 -->|"Source Dependency | CONFIRMED | Score:90\nFS_DISCOUNT_TYPES used in FS_SALES filter"| TFS

    %% ── EDGES: PARAMETERS → BASE FS SALES TLOGF ──
    P1 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| BFSS
    P2 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| BFSS
    P3 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| BFSS

    %% ── EDGES: PARAMETERS → FLASH SALES VT CAR ──
    P1 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| FSVT
    P2 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| FSVT
    P3 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| FSVT
    P4 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| FSVT

    %% ── EDGES: PARAMETERS → COMP FLASH SALES VT ──
    P1 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| CFSVT
    P2 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| CFSVT
    P3 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| CFSVT
    P4 -->|"Source Dependency | CONFIRMED | Score:90\nCV_BASE_PARAMETERS ref in XML datasource"| CFSVT
    P5 -->|"Source Dependency | CONFIRMED | Score:90\nRX_RETAIL_TYPES-COVID used in COVID TLOGF"| CFSVT

    %% ── EDGES: SCRIPTS TLOGF_X CHAIN ──
    BSCR -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF_X datasource in tlogf_x-SCRIPTS"| TXSCR
    TXSCR -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF_X ref in XML datasource"| BFSS
    TXSCR -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF_X ref in XML datasource"| FSVT
    TXSCR -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF_X ref in XML datasource"| CFSVT

    %% ── EDGES: NAVIX ──
    NAVIX -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_NAVIX ref in XML datasource"| BFSS
    NAVIX -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_NAVIX ref in XML datasource"| FSVT
    NAVIX -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_NAVIX ref in XML datasource"| CFSVT

    %% ── EDGES: TLOGF FS_SALES ──
    TFS -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF ref in XML datasource"| BFSS
    TFS -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF ref in XML datasource"| FSVT
    TFS -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF ref in XML datasource"| CFSVT

    %% ── EDGES: TLOGF VARIANTS → COMP FLASH SALES VT ──
    TRX -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF RX_SALES ref in XML datasource"| CFSVT
    TCOV -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF_COVID ref in XML datasource"| CFSVT
    TEMP1 -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF EMP_DISCOUNT ref in XML"| CFSVT
    TEMP2 -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF EMP_DISCOUNTS ref in XML"| CFSVT
    TEMP3 -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF EMP_DISC_TYPES ref in XML"| CFSVT
    TFSD -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_TLOGF FS-DISCOUNT ref in XML"| CFSVT

    %% ── EDGES: BASE → COMPOSITE FIN FLASH ──
    BFSS -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_FIN_FLASH_SALES_CAR ref in XML datasource"| CFF
    FSVT -->|"Calculation View Dependency | CONFIRMED | Score:90\nCAR-side flash sales base view feeds CV_COMP_FIN_FLASH"| CFF
    CFSVT -->|"Calculation View Dependency | INFERRED | Score:80\nSTP comments: CV_COMP_FLASH_SALES is CHD source for CV_COMP_FIN_FLASH"| CFF
    RCAL -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_BASE_MD_RCALWEEK_S4 ref in XML datasource"| CFF

    %% ── EDGES: COMPOSITE FIN FLASH → STORED PROCEDURE ──
    CFF -->|"Stored Procedure Dependency | CONFIRMED | Score:95\nSELECT FROM _SYS_BIC.CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH"| STP

    %% ── EDGES: STORED PROCEDURE → STATIC CV ──
    STP -->|"Stored Procedure Dependency | CONFIRMED | Score:95\nINSERT INTO TBL_WSS_FLASH_SALES; static CV reads that table"| STAT

    %% ── EDGES: STATIC → COMBINED STATIC ──
    STAT -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_COMP_FIN_FLASH_STATIC ref in XML datasource"| COMB

    %% ── EDGES: COMBINED STATIC → CONSUMER ──
    COMB -->|"Calculation View Dependency | CONFIRMED | Score:90\nCV_COMP_FIN_FLASH_COMBINED_STATIC ref in XML datasource"| CONS
```

---

## 5. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| xml_acc_cv_base_NAVIX | No upstream artifact dependencies; provides store/navigation master data to multiple downstream views | 90 |
| xml_acc_cv_base_SCRIPTS-tlogf_x | No upstream artifact dependencies; provides scripts base data to TLOGF_X chain | 90 |
| xml_acc_cv_base_MD_RCALWEEK_S4 | No upstream artifact dependencies; provides retail calendar week master data | 90 |
| xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml | No upstream artifact dependencies; parameter view providing FS retail type codes | 90 |
| xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES | No upstream artifact dependencies; parameter view providing FS discount type codes | 90 |
| xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm | No upstream artifact dependencies; parameter view for ZTFIRP flash prm retail types | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES | No upstream artifact dependencies; parameter view providing RX retail type codes | 90 |
| xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID | No upstream artifact dependencies; parameter view for COVID RX retail types | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNT | No upstream artifact dependencies (uses parameter but is itself a base TLOGF variant) | 90 |
| xml_acc_cv_base_tlogf-EMP_DISCOUNTS | No upstream artifact dependencies (base TLOGF variant) | 90 |
| xml_acc_cv_base_tlogf-EMP_DISC_TYPES | No upstream artifact dependencies (base TLOGF variant) | 90 |
| xml_acc_cv_base_tlogf-FS-DISCOUNT | No upstream artifact dependencies (base TLOGF variant) | 90 |

---

## 6. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| xml_acc_cv_cons_weekly_flash_report_static | Terminal consumer view; no downstream artifact dependencies identified; final weekly flash report for business consumption | 90 |
| xml_acc_cv_comp_fin_flash_combined_static | Near-terminal combined static view; only downstream is the consumer report; aggregates flash + budget + forecast + actual statics | 90 |

---

## 7. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| xml_acc_cv_comp_fin_flash_combined_static | CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC, CV_COMP_FIN_ACTUAL_STATIC, CV_COMP_SKF_ACTUAL_STATIC, CV_COMP_TOPSIDE_ADJUSTMENTS | These views are referenced as datasources in xml_acc_cv_comp_fin_flash_combined_static XML but are NOT among the supplied artifacts; cannot establish artifact-to-artifact lineage |
| xml_acc_cv_cons_weekly_flash_report_static | CV_COMP_FIN_BUDGET_STATIC, CV_COMP_SKF_BUDGET_STATIC, CV_COMP_FORECAST_MJE_STATIC | These views are referenced in xml_acc_cv_cons_weekly_flash_report_static (via combined static) but are not supplied artifacts |
| xml_acc_cv_comp_fin_flash | CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4, CV_BASE_MD_CEPCT_S4 | xml_acc_cv_comp_fin_flash XML references these master data views but they are not among the supplied artifacts; lineage cannot be completed for these upstream dependencies |

---

## 8. Final Lineage Assessment

### Base Files
The lineage originates from **12 base files** — all are either parameter views (FS/RX retail types, discount types) or foundational base calculation views (NAVIX, SCRIPTS-tlogf_x, MD_RCALWEEK_S4, and TLOGF variant views for EMP discounts and FS discounts). These have no upstream artifact dependencies within the supplied set.

### Main Lineage Paths
The pipeline follows a clear **bottom-up aggregation pattern**:

1. **Parameter + TLOGF base views** feed into intermediate base views (`xml_acc_cv_base-FS_SALES-tlogf`, `xml_acc_FLASH_SALES_VT_CAR`, `xml_acc_cv_comp_flash_sales-VT-table-CV`)
2. These intermediate views feed into the **composite FIN flash view** (`xml_acc_cv_comp_fin_flash`)
3. The composite view is consumed by **STP_WSS_FLASH_SALES** (stored procedure), which takes a weekly snapshot into `TBL_WSS_FLASH_SALES`
4. The static snapshot table is exposed via **CV_COMP_FIN_FLASH_STATIC** (`xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales`)
5. The static view is combined with budget/forecast/actual statics in **CV_COMP_FIN_FLASH_COMBINED_STATIC** (`xml_acc_cv_comp_fin_flash_combined_static`)
6. The final consumer is **CV_CONS_WEEKLY_FLASH_REPORT_STATIC** (`xml_acc_cv_cons_weekly_flash_report_static`)

### File-to-File Relationships
- **35 total relationships** identified across 24 files
- **32 CONFIRMED** (explicit XML datasource references or explicit SQL SELECT/INSERT)
- **1 INFERRED** (CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH, supported by strong documented evidence in STP comments)
- **3 UNRESOLVED** (upstream master data views not in the supplied artifact set)

### Lineage Scores
- **Score 95**: Stored Procedure relationships (STP_WSS_FLASH_SALES ↔ CV_COMP_FIN_FLASH and TBL_WSS_FLASH_SALES) — explicit SQL SELECT FROM and INSERT INTO statements
- **Score 90**: All XML Calculation View dependencies — explicit `<DataSource>` path references in XML
- **Score 80**: CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH — inferred from STP procedure developer comments explicitly stating the equivalence

### Reasons for Scores
- **95**: Direct SQL code evidence (procedure body contains exact schema/view path references)
- **90**: Direct XML evidence (calculationview XML `<DataSource>` elements contain full path references)
- **80**: Strong documented evidence (developer comments in STP body explicitly describe the data flow relationship)

### Unresolved Relationships
Three categories of unresolved relationships exist:
1. **Master data views** referenced in `xml_acc_cv_comp_fin_flash` (CV_BASE_MD_COMPFL_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_SRPACT_S4, CV_BASE_MD_CEPCT_S4) — not supplied as artifacts
2. **Budget/forecast/actual static views** referenced in `xml_acc_cv_comp_fin_flash_combined_static` — not supplied as artifacts
3. These gaps do not break the primary flash sales lineage path but represent incomplete upstream coverage for the combined/consumer reporting layer
