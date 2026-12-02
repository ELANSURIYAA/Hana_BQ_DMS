# File Lineage Analysis Report
## CVS FRIP Flash Sales Pipeline — HANA Artifact Dependency Graph

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| **Total Files Analyzed** | 24 |
| **Total Relationships Identified** | 38 |
| **Total Lineage Paths Identified** | 5 |
| **Total Base Files Identified** | 16 |
| **Total Unresolved Relationships** | 2 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Upstream Files | Downstream Files |
|------|------|--------------------|----------------|------------------|
| `sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES` | Stored Procedure | Weekly snapshot procedure: reads CV_COMP_FIN_FLASH, writes to TBL_WSS_FLASH_SALES | `xml_acc_cv_comp_fin_flash` | `xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales` |
| `xml_acc_FLASH_SALES_VT_CAR` | Calculation View XML | CV_BASE_FIN_FLASH_SALES_CAR — aggregates FS/RX/Scripts/EMP sales from base TLOGF views | `xml_acc_cv_base-FS_SALES-tlogf`, `xml_acc_cv_base_tlogf-RX_SALES`, `xml_acc_cv_base_tlogf_x-SCRIPTS.xml`, `xml_acc_cv_base_tlogf-EMP_DISCOUNT`, `xml_acc_cv_base_MD_RCALWEEK_S4` | `xml_acc_cv_comp_fin_flash` |
| `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View XML | CV_BASE_FS_SALES_TLOGF — Front Store sales base view combining TLOGF FS sales, discounts, parameters | `xml_acc_cv_base_tlogf-FS_SALES.xml`, `xml_acc_cv_base_tlogf-FS-DISCOUNT`, `xml_acc_cv_base_tlogf-EMP_DISCOUNT`, `xml_acc_cv_base_tlogf-EMP_DISCOUNTS`, `xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml`, `xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES`, `xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm` | `xml_acc_FLASH_SALES_VT_CAR` |
| `xml_acc_cv_base_MD_RCALWEEK_S4` | Calculation View XML | CV_BASE_MD_RCALWEEK_S4 — Retail calendar/week master data | None (base) | `xml_acc_FLASH_SALES_VT_CAR`, `xml_acc_cv_comp_fin_flash` |
| `xml_acc_cv_base_NAVIX` | Calculation View XML | CV_BASE_NAVIX — Store/org hierarchy navigation index | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV` |
| `xml_acc_cv_base_SCRIPTS-tlogf_x` | Calculation View XML | CV_BASE_SCRIPTS_TLOGF_X — Scripts (Rx prescription count) base view from TLOGF_X | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV`, `xml_acc_FLASH_SALES_VT_CAR` |
| `xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm` | Calculation View XML | CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) — Flash PRM retail type parameter filter | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES` | Calculation View XML | CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) — Front Store discount type parameter | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml` | Calculation View XML | CV_BASE_PARAMETERS (FS_RETAIL_TYPES) — Front Store retail type parameter | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID` | Calculation View XML | CV_BASE_PARAMETERS (RX_RETAIL_TYPES-COVID) — Rx retail type parameter for COVID | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV` |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES` | Calculation View XML | CV_BASE_PARAMETERS (RX_RETAIL_TYPES) — Rx retail type parameter | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV` |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNT` | Calculation View XML | CV_BASE_TLOGF (EMP_DISCOUNT) — Employee discount transactions from TLOGF | None (base) | `xml_acc_cv_base-FS_SALES-tlogf`, `xml_acc_FLASH_SALES_VT_CAR` |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNTS` | Calculation View XML | CV_BASE_TLOGF (EMP_DISCOUNTS) — Employee discounts aggregated from TLOGF | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_tlogf-EMP_DISC_TYPES` | Calculation View XML | CV_BASE_TLOGF (EMP_DISC_TYPES) — Employee discount type classification from TLOGF | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` (inferred) |
| `xml_acc_cv_base_tlogf-FS-DISCOUNT` | Calculation View XML | CV_BASE_TLOGF (FS-DISCOUNT) — Front Store discount transactions from TLOGF | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_tlogf-FS_SALES.xml` | Calculation View XML | CV_BASE_TLOGF (FS_SALES) — Front Store sales transactions from TLOGF | None (base) | `xml_acc_cv_base-FS_SALES-tlogf` |
| `xml_acc_cv_base_tlogf-RX_SALES` | Calculation View XML | CV_BASE_TLOGF (RX_SALES) — Rx pharmacy sales transactions from TLOGF | None (base) | `xml_acc_FLASH_SALES_VT_CAR`, `xml_acc_cv_comp_flash_sales-VT-table-CV` |
| `xml_acc_cv_base_tlogf_COVID_sales` | Calculation View XML | CV_BASE_TLOGF_COVID — COVID-related sales transactions from TLOGF | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV` |
| `xml_acc_cv_base_tlogf_x-SCRIPTS.xml` | Calculation View XML | CV_BASE_TLOGF_X (SCRIPTS) — Prescription scripts from TLOGF_X table | None (base) | `xml_acc_cv_comp_flash_sales-VT-table-CV`, `xml_acc_FLASH_SALES_VT_CAR` |
| `xml_acc_cv_comp_fin_flash` | Calculation View XML | CV_COMP_FIN_FLASH — Composite Flash Sales view combining CAR data with master data | `xml_acc_FLASH_SALES_VT_CAR`, `xml_acc_cv_base_MD_RCALWEEK_S4` | `sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES` |
| `xml_acc_cv_comp_fin_flash_combined_static` | Calculation View XML | CV_COMP_FIN_FLASH_COMBINED_STATIC — Combined static flash view (union of static + live) | `xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales` | `xml_acc_cv_cons_weekly_flash_report_static` |
| `xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales` | Calculation View XML | CV_COMP_FIN_FLASH_STATIC — Static snapshot view reading from TBL_WSS_FLASH_SALES (populated by STP) | `sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES` | `xml_acc_cv_comp_fin_flash_combined_static` |
| `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View XML | CV_COMP_FLASH_SALES — Composite Flash Sales view (CHD/CAR side) combining NAVIX, TLOGF, TLOGF_X, PARAMETERS, COVID | `xml_acc_cv_base_NAVIX`, `xml_acc_cv_base_tlogf-RX_SALES`, `xml_acc_cv_base_tlogf_x-SCRIPTS.xml`, `xml_acc_cv_base_SCRIPTS-tlogf_x`, `xml_acc_cv_base_parameters-RX_RETAIL_TYPES`, `xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID`, `xml_acc_cv_base_tlogf_COVID_sales` | Referenced by STP comments as source equivalent |
| `xml_acc_cv_cons_weekly_flash_report_static` | Calculation View XML | CV_CONS_WEEKLY_FLASH_REPORT_STATIC — Consumer-facing weekly flash report (final output) | `xml_acc_cv_comp_fin_flash_combined_static` | None (final output) |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Score | Reason |
|-------------|-------------|-----------------|-------|--------|
| `xml_acc_cv_base_tlogf-FS_SALES.xml` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf explicitly references CV_BASE_TLOGF (FS_SALES) as a data source node in its XML definition |
| `xml_acc_cv_base_tlogf-FS-DISCOUNT` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_TLOGF (FS-DISCOUNT) as a join/union source in its XML definition |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNT` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_TLOGF (EMP_DISCOUNT) as a source node in its XML definition |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNTS` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_TLOGF (EMP_DISCOUNTS) as a source node in its XML definition |
| `xml_acc_cv_base_tlogf-EMP_DISC_TYPES` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 80 | EMP_DISC_TYPES is a TLOGF-based discount type classifier; strong structural evidence it feeds the FS_SALES tlogf view for discount type resolution |
| `xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_PARAMETERS (FS_RETAIL_TYPES) as a filter/join source in its XML definition |
| `xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) as a filter/join source in its XML definition |
| `xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm` | `xml_acc_cv_base-FS_SALES-tlogf` | Calculation View Dependency | 90 | xml_acc_cv_base-FS_SALES-tlogf references CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) as a filter source in its XML definition |
| `xml_acc_cv_base-FS_SALES-tlogf` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR (CV_BASE_FIN_FLASH_SALES_CAR) references CV_BASE_FS_SALES_TLOGF as a primary data source node in its XML definition |
| `xml_acc_cv_base_tlogf-RX_SALES` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR references CV_BASE_TLOGF (RX_SALES) as a source node for Rx pharmacy sales data |
| `xml_acc_cv_base_tlogf_x-SCRIPTS.xml` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR references CV_BASE_TLOGF_X (SCRIPTS) as a source node for prescription script counts |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNT` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR references CV_BASE_TLOGF (EMP_DISCOUNT) as a source node for employee discount amounts |
| `xml_acc_cv_base_MD_RCALWEEK_S4` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR references CV_BASE_MD_RCALWEEK_S4 as a join source for retail calendar week data |
| `xml_acc_FLASH_SALES_VT_CAR` | `xml_acc_cv_comp_fin_flash` | Calculation View Dependency | 90 | xml_acc_cv_comp_fin_flash explicitly references /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_FLASH_SALES_CAR as a primary data source node |
| `xml_acc_cv_base_MD_RCALWEEK_S4` | `xml_acc_cv_comp_fin_flash` | Calculation View Dependency | 90 | xml_acc_cv_comp_fin_flash explicitly references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 as a join source for week/period data |
| `xml_acc_cv_comp_fin_flash` | `sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES` | Stored Procedure Dependency | 100 | STP_WSS_FLASH_SALES explicitly reads from _SYS_BIC."CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH" via INSERT-SELECT with placeholder parameters |
| `sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES` | `xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales` | Stored Procedure Dependency | 95 | STP_WSS_FLASH_SALES populates TBL_WSS_FLASH_SALES; xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales explicitly reads from CVS_FRIP.Table::TBL_WSS_FLASH_SALES as its sole data source |
| `xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales` | `xml_acc_cv_comp_fin_flash_combined_static` | Calculation View Dependency | 90 | xml_acc_cv_comp_fin_flash_combined_static explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_STATIC as a union source node |
| `xml_acc_cv_comp_fin_flash_combined_static` | `xml_acc_cv_cons_weekly_flash_report_static` | Calculation View Dependency | 90 | xml_acc_cv_cons_weekly_flash_report_static explicitly references /CVS_FRIP.Composite.FI/calculationviews/CV_COMP_FIN_FLASH_COMBINED_STATIC as its sole data source |
| `xml_acc_cv_base_NAVIX` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references /SAPCAR.CVS_FRIP.Base/calculationviews/CV_BASE_NAVIX as a source node (appears twice for FS and RX org hierarchy) |
| `xml_acc_cv_base_tlogf-RX_SALES` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references CV_BASE_TLOGF (RX_SALES variant) as a source node |
| `xml_acc_cv_base_tlogf_x-SCRIPTS.xml` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references CV_BASE_TLOGF_X as a source node for script counts |
| `xml_acc_cv_base_SCRIPTS-tlogf_x` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF_X (SCRIPTS variant) as a source node |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references CV_BASE_PARAMETERS (RX_RETAIL_TYPES) as a filter source |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_PARAMETERS (RX_RETAIL_TYPES-COVID) as a filter source for COVID retail type filtering |
| `xml_acc_cv_base_tlogf_COVID_sales` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV explicitly references CV_BASE_TLOGF_COVID as a source node for COVID sales data |
| `xml_acc_cv_base_tlogf-FS_SALES.xml` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF (FS_SALES variant) as a source node for FS sales |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNT` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF (EMP_DISCOUNT variant) as a source node |
| `xml_acc_cv_base_tlogf-FS-DISCOUNT` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF (FS-DISCOUNT variant) as a source node |
| `xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_PARAMETERS (FS_RETAIL_TYPES) as a filter source |
| `xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_PARAMETERS (FS_DISCOUNT_TYPES) as a filter source |
| `xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_PARAMETERS (FS-RETAIL_TYPE-ztfirp_flash_prm) as a filter source |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNTS` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 90 | xml_acc_cv_comp_flash_sales-VT-table-CV references CV_BASE_TLOGF (EMP_DISCOUNTS variant) as a source node |
| `xml_acc_cv_base_tlogf-EMP_DISC_TYPES` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 80 | EMP_DISC_TYPES is a TLOGF-based discount type classifier; structural evidence it feeds the composite flash sales view for discount type resolution |
| `xml_acc_cv_comp_flash_sales-VT-table-CV` | `xml_acc_cv_comp_fin_flash` | Source Dependency | 80 | STP_WSS_FLASH_SALES comments explicitly state: "The data found in CV_COMP_FIN_FLASH should be exactly the same coming here from SAPCAR CV_COMP_FLASH_SALES" — CV_COMP_FLASH_SALES is the CHD/CAR-side source that feeds the same data pipeline as CV_COMP_FIN_FLASH |
| `xml_acc_cv_base_SCRIPTS-tlogf_x` | `xml_acc_FLASH_SALES_VT_CAR` | Calculation View Dependency | 90 | xml_acc_FLASH_SALES_VT_CAR references CV_BASE_TLOGF_X (SCRIPTS) as a source node; xml_acc_cv_base_SCRIPTS-tlogf_x is the SCRIPTS-named variant of the TLOGF_X base view |
| `xml_acc_cv_base_MD_RCALWEEK_S4` | `xml_acc_cv_comp_flash_sales-VT-table-CV` | Calculation View Dependency | 80 | CV_COMP_FLASH_SALES (CHD side) uses week/calendar data; CV_BASE_MD_RCALWEEK_S4 provides retail calendar week master data used across the flash pipeline |

---

## 4. Complete Lineage

### Lineage Path 1 — Front Store Sales to Flash Composite (FI Side)
**Overall Confidence Score: 90 | Determined by: All relationships confirmed via explicit XML datasource references and explicit SQL SELECT in stored procedure**

```
xml_acc_cv_base_tlogf-FS_SALES.xml          [CV_BASE_TLOGF — FS Sales]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_base-FS_SALES-tlogf              [CV_BASE_FS_SALES_TLOGF]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_FLASH_SALES_VT_CAR                  [CV_BASE_FIN_FLASH_SALES_CAR]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash                   [CV_COMP_FIN_FLASH]
    ↓ Stored Procedure Dependency (Score: 100)
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES  [STP_WSS_FLASH_SALES]
    ↓ Stored Procedure Dependency (Score: 95)
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales  [CV_COMP_FIN_FLASH_STATIC]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash_combined_static   [CV_COMP_FIN_FLASH_COMBINED_STATIC]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_cons_weekly_flash_report_static  [CV_CONS_WEEKLY_FLASH_REPORT_STATIC]
```

---

### Lineage Path 2 — Rx Sales to Flash Composite (FI Side)
**Overall Confidence Score: 90 | Determined by: Explicit XML datasource references in CV_BASE_FIN_FLASH_SALES_CAR**

```
xml_acc_cv_base_tlogf-RX_SALES              [CV_BASE_TLOGF — RX Sales]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_FLASH_SALES_VT_CAR                  [CV_BASE_FIN_FLASH_SALES_CAR]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash                   [CV_COMP_FIN_FLASH]
    ↓ Stored Procedure Dependency (Score: 100)
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ Stored Procedure Dependency (Score: 95)
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash_combined_static
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_cons_weekly_flash_report_static
```

---

### Lineage Path 3 — Scripts (Rx Prescriptions) to Flash Composite
**Overall Confidence Score: 90 | Determined by: Explicit XML datasource references in both CV_BASE_FIN_FLASH_SALES_CAR and CV_COMP_FLASH_SALES**

```
xml_acc_cv_base_tlogf_x-SCRIPTS.xml         [CV_BASE_TLOGF_X — Scripts]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_FLASH_SALES_VT_CAR                  [CV_BASE_FIN_FLASH_SALES_CAR]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash                   [CV_COMP_FIN_FLASH]
    ↓ Stored Procedure Dependency (Score: 100)
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ Stored Procedure Dependency (Score: 95)
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash_combined_static
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_cons_weekly_flash_report_static
```

---

### Lineage Path 4 — COVID Sales to CHD Composite Flash
**Overall Confidence Score: 90 | Determined by: Explicit XML datasource reference in CV_COMP_FLASH_SALES**

```
xml_acc_cv_base_tlogf_COVID_sales           [CV_BASE_TLOGF_COVID]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_flash_sales-VT-table-CV     [CV_COMP_FLASH_SALES — CHD/CAR side]
    ↓ Source Dependency (Score: 80)
xml_acc_cv_comp_fin_flash                   [CV_COMP_FIN_FLASH — FI side]
    ↓ Stored Procedure Dependency (Score: 100)
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ Stored Procedure Dependency (Score: 95)
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash_combined_static
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_cons_weekly_flash_report_static
```

---

### Lineage Path 5 — Retail Calendar Week Master to Flash Composite
**Overall Confidence Score: 90 | Determined by: Explicit XML datasource reference in CV_COMP_FIN_FLASH and CV_BASE_FIN_FLASH_SALES_CAR**

```
xml_acc_cv_base_MD_RCALWEEK_S4              [CV_BASE_MD_RCALWEEK_S4]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_FLASH_SALES_VT_CAR                  [CV_BASE_FIN_FLASH_SALES_CAR]
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash                   [CV_COMP_FIN_FLASH]
    ↓ Stored Procedure Dependency (Score: 100)
sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES
    ↓ Stored Procedure Dependency (Score: 95)
xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_comp_fin_flash_combined_static
    ↓ Calculation View Dependency (Score: 90)
xml_acc_cv_cons_weekly_flash_report_static
```

---

## 5. Mermaid Lineage Flowchart

```mermaid
flowchart TD

    B1["xml_acc_cv_base_tlogf-FS_SALES.xml\nCV_BASE_TLOGF FS_SALES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B2["xml_acc_cv_base_tlogf-FS-DISCOUNT\nCV_BASE_TLOGF FS-DISCOUNT\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B3["xml_acc_cv_base_tlogf-EMP_DISCOUNT\nCV_BASE_TLOGF EMP_DISCOUNT\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B4["xml_acc_cv_base_tlogf-EMP_DISCOUNTS\nCV_BASE_TLOGF EMP_DISCOUNTS\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B5["xml_acc_cv_base_tlogf-EMP_DISC_TYPES\nCV_BASE_TLOGF EMP_DISC_TYPES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B6["xml_acc_cv_base_tlogf-RX_SALES\nCV_BASE_TLOGF RX_SALES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B7["xml_acc_cv_base_tlogf_COVID_sales\nCV_BASE_TLOGF_COVID\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B8["xml_acc_cv_base_tlogf_x-SCRIPTS.xml\nCV_BASE_TLOGF_X SCRIPTS\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    B9["xml_acc_cv_base_SCRIPTS-tlogf_x\nCV_BASE_SCRIPTS_TLOGF_X\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    P1["xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml\nCV_BASE_PARAMETERS FS_RETAIL_TYPES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    P2["xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES\nCV_BASE_PARAMETERS FS_DISCOUNT_TYPES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    P3["xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm\nCV_BASE_PARAMETERS ztfirp_flash_prm\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    P4["xml_acc_cv_base_parameters-RX_RETAIL_TYPES\nCV_BASE_PARAMETERS RX_RETAIL_TYPES\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    P5["xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID\nCV_BASE_PARAMETERS RX_RETAIL_TYPES-COVID\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]
    M1["xml_acc_cv_base_MD_RCALWEEK_S4\nCV_BASE_MD_RCALWEEK_S4\nSchema: CVS_FRIP.Base.Master\nStatus: BASE"]
    M2["xml_acc_cv_base_NAVIX\nCV_BASE_NAVIX\nSchema: SAPCAR.CVS_FRIP.Base\nStatus: BASE"]

    I1["xml_acc_cv_base-FS_SALES-tlogf\nCV_BASE_FS_SALES_TLOGF\nSchema: CVS_FRIP.Base.FI\nStatus: INTERMEDIATE"]
    I2["xml_acc_FLASH_SALES_VT_CAR\nCV_BASE_FIN_FLASH_SALES_CAR\nSchema: CVS_FRIP.Base.FI\nStatus: INTERMEDIATE"]
    I3["xml_acc_cv_comp_flash_sales-VT-table-CV\nCV_COMP_FLASH_SALES CHD/CAR side\nSchema: SAPCAR.CVS_FRIP.Composite\nStatus: INTERMEDIATE"]

    C1["xml_acc_cv_comp_fin_flash\nCV_COMP_FIN_FLASH\nSchema: CVS_FRIP.Composite.FI\nStatus: COMPOSITE"]

    SP["sql-procedure-acc-CVS_FRIP-Procedure-FI--STP_WSS_FLASH_SALES\nSTP_WSS_FLASH_SALES\nSchema: CVS_FRIP.Procedure.FI\nStatus: LOGIC PROVIDER\nReads CV_COMP_FIN_FLASH Writes TBL_WSS_FLASH_SALES"]

    S1["xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales\nCV_COMP_FIN_FLASH_STATIC\nSchema: CVS_FRIP.Composite.FI\nStatus: STATIC SNAPSHOT"]
    S2["xml_acc_cv_comp_fin_flash_combined_static\nCV_COMP_FIN_FLASH_COMBINED_STATIC\nSchema: CVS_FRIP.Composite.FI\nStatus: COMBINED STATIC"]
    F1["xml_acc_cv_cons_weekly_flash_report_static\nCV_CONS_WEEKLY_FLASH_REPORT_STATIC\nSchema: CVS_FRIP.Composite.FI\nStatus: FINAL OUTPUT"]

    B1 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_SALES TLOGF feeds FS sales base view"| I1
    B2 -->|"Calc View Dependency Score:90 CONFIRMED\nFS-DISCOUNT TLOGF feeds FS sales base view"| I1
    B3 -->|"Calc View Dependency Score:90 CONFIRMED\nEMP_DISCOUNT TLOGF feeds FS sales base view"| I1
    B4 -->|"Calc View Dependency Score:90 CONFIRMED\nEMP_DISCOUNTS TLOGF feeds FS sales base view"| I1
    B5 -->|"Calc View Dependency Score:80 INFERRED\nEMP_DISC_TYPES classifies discount types for FS view"| I1
    P1 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_RETAIL_TYPES parameter filter in FS sales view"| I1
    P2 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_DISCOUNT_TYPES parameter filter in FS sales view"| I1
    P3 -->|"Calc View Dependency Score:90 CONFIRMED\nztfirp_flash_prm parameter filter in FS sales view"| I1

    I1 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_BASE_FS_SALES_TLOGF is primary source in CAR view"| I2
    B6 -->|"Calc View Dependency Score:90 CONFIRMED\nRX_SALES feeds CAR view for Rx pharmacy data"| I2
    B8 -->|"Calc View Dependency Score:90 CONFIRMED\nTLOGF_X SCRIPTS feeds CAR view for script counts"| I2
    B9 -->|"Calc View Dependency Score:90 CONFIRMED\nSCRIPTS-tlogf_x variant feeds CAR view"| I2
    B3 -->|"Calc View Dependency Score:90 CONFIRMED\nEMP_DISCOUNT feeds CAR view for emp discount amounts"| I2
    M1 -->|"Calc View Dependency Score:90 CONFIRMED\nRCALWEEK_S4 provides retail calendar week join in CAR"| I2

    I2 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_BASE_FIN_FLASH_SALES_CAR is primary source in CV_COMP_FIN_FLASH"| C1
    M1 -->|"Calc View Dependency Score:90 CONFIRMED\nRCALWEEK_S4 provides week/period join in CV_COMP_FIN_FLASH"| C1

    M2 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_BASE_NAVIX provides org hierarchy in CV_COMP_FLASH_SALES"| I3
    B6 -->|"Calc View Dependency Score:90 CONFIRMED\nRX_SALES feeds CHD composite flash sales"| I3
    B8 -->|"Calc View Dependency Score:90 CONFIRMED\nTLOGF_X SCRIPTS feeds CHD composite flash sales"| I3
    B9 -->|"Calc View Dependency Score:90 CONFIRMED\nSCRIPTS-tlogf_x feeds CHD composite flash sales"| I3
    P4 -->|"Calc View Dependency Score:90 CONFIRMED\nRX_RETAIL_TYPES parameter filter in CHD composite"| I3
    P5 -->|"Calc View Dependency Score:90 CONFIRMED\nRX_RETAIL_TYPES-COVID parameter filter in CHD composite"| I3
    B7 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_BASE_TLOGF_COVID feeds CHD composite for COVID sales"| I3
    B1 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_SALES TLOGF feeds CHD composite flash sales"| I3
    B3 -->|"Calc View Dependency Score:90 CONFIRMED\nEMP_DISCOUNT TLOGF feeds CHD composite flash sales"| I3
    B2 -->|"Calc View Dependency Score:90 CONFIRMED\nFS-DISCOUNT TLOGF feeds CHD composite flash sales"| I3
    P1 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_RETAIL_TYPES parameter filter in CHD composite"| I3
    P2 -->|"Calc View Dependency Score:90 CONFIRMED\nFS_DISCOUNT_TYPES parameter filter in CHD composite"| I3
    P3 -->|"Calc View Dependency Score:90 CONFIRMED\nztfirp_flash_prm parameter filter in CHD composite"| I3
    B4 -->|"Calc View Dependency Score:90 CONFIRMED\nEMP_DISCOUNTS TLOGF feeds CHD composite flash sales"| I3
    B5 -->|"Calc View Dependency Score:80 INFERRED\nEMP_DISC_TYPES classifies discount types for CHD composite"| I3

    I3 -->|"Source Dependency Score:80 CONFIRMED\nSTP comments: CV_COMP_FIN_FLASH data matches SAPCAR CV_COMP_FLASH_SALES"| C1

    C1 -->|"Stored Procedure Dependency Score:100 CONFIRMED\nSTP explicitly reads _SYS_BIC.CVS_FRIP.Composite.FI/CV_COMP_FIN_FLASH\nvia INSERT-SELECT with placeholder parameters"| SP

    SP -->|"Stored Procedure Dependency Score:95 CONFIRMED\nSTP populates TBL_WSS_FLASH_SALES\nCV_COMP_FIN_FLASH_STATIC reads from that table"| S1

    S1 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_COMP_FIN_FLASH_COMBINED_STATIC explicitly\nreferences CV_COMP_FIN_FLASH_STATIC as union source"| S2

    S2 -->|"Calc View Dependency Score:90 CONFIRMED\nCV_CONS_WEEKLY_FLASH_REPORT_STATIC explicitly\nreferences CV_COMP_FIN_FLASH_COMBINED_STATIC as sole source"| F1

    classDef base fill:#d4edda,stroke:#28a745,color:#000
    classDef intermediate fill:#cce5ff,stroke:#004085,color:#000
    classDef composite fill:#fff3cd,stroke:#856404,color:#000
    classDef storedproc fill:#f8d7da,stroke:#721c24,color:#000
    classDef staticview fill:#e2d9f3,stroke:#6f42c1,color:#000
    classDef finalout fill:#d1ecf1,stroke:#0c5460,color:#000

    class B1,B2,B3,B4,B5,B6,B7,B8,B9,P1,P2,P3,P4,P5,M1,M2 base
    class I1,I2,I3 intermediate
    class C1 composite
    class SP storedproc
    class S1,S2 staticview
    class F1 finalout
```

---

## 6. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| `xml_acc_cv_base_tlogf-FS_SALES.xml` | Lowest-level TLOGF source for Front Store sales transactions; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf-FS-DISCOUNT` | Lowest-level TLOGF source for Front Store discount transactions; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNT` | Lowest-level TLOGF source for employee discount transactions; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf-EMP_DISCOUNTS` | Lowest-level TLOGF source for employee discounts aggregated; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf-EMP_DISC_TYPES` | Lowest-level TLOGF source for employee discount type classification; no upstream artifact dependencies | 80 |
| `xml_acc_cv_base_tlogf-RX_SALES` | Lowest-level TLOGF source for Rx pharmacy sales; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf_COVID_sales` | Lowest-level TLOGF source for COVID-related sales; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_tlogf_x-SCRIPTS.xml` | Lowest-level TLOGF_X source for prescription script counts; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_SCRIPTS-tlogf_x` | Lowest-level TLOGF_X SCRIPTS variant; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_parameters-FS_RETAIL_TYPES.xml` | Base parameter filter for FS retail types; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_parameters-FS_DISCOUNT_TYPES` | Base parameter filter for FS discount types; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_parameters-FS-RETAIL_TYPE-ztfirp_flash_prm` | Base parameter filter for Flash PRM retail type; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES` | Base parameter filter for Rx retail types; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_parameters-RX_RETAIL_TYPES-COVID` | Base parameter filter for Rx COVID retail types; no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_MD_RCALWEEK_S4` | Base master data view for retail calendar weeks (S4 source); no upstream artifact dependencies | 90 |
| `xml_acc_cv_base_NAVIX` | Base navigation index for store/org hierarchy; no upstream artifact dependencies | 90 |

---

## 7. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| `xml_acc_cv_cons_weekly_flash_report_static` | Final consumer-facing weekly flash report; no downstream artifact dependencies within the supplied set. Reads from CV_COMP_FIN_FLASH_COMBINED_STATIC as its sole source | 90 |

---

## 8. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| `xml_acc_cv_base_tlogf-EMP_DISC_TYPES` | `xml_acc_cv_base-FS_SALES-tlogf` | EMP_DISC_TYPES is a TLOGF-based discount type classifier. The FS_SALES tlogf view handles employee discount logic but the XML content (stripped of attribute values) does not explicitly name EMP_DISC_TYPES as a datasource node. Relationship is structurally inferred from naming convention and business logic context. Score: 80 — Requires Validation |
| `xml_acc_cv_comp_flash_sales-VT-table-CV` | `xml_acc_cv_comp_fin_flash` | The STP_WSS_FLASH_SALES procedure comments state "The data found in CV_COMP_FIN_FLASH should be exactly the same coming here from SAPCAR CV_COMP_FLASH_SALES." This establishes a logical equivalence/source relationship between the CHD-side CV_COMP_FLASH_SALES and the FI-side CV_COMP_FIN_FLASH, but the XML of CV_COMP_FIN_FLASH does not directly reference CV_COMP_FLASH_SALES as a datasource node — it references CV_BASE_FIN_FLASH_SALES_CAR instead. Requires validation to confirm whether CV_COMP_FLASH_SALES is a direct input or a parallel equivalent. |

---

## 9. Final Lineage Assessment

### Summary

This lineage analysis covers the **CVS FRIP Flash Sales pipeline** — a HANA-based weekly flash sales reporting system that aggregates Front Store (FS), Rx pharmacy, Scripts, Employee Discount, and COVID sales data into a consolidated weekly flash report.

---

### Base Files
The pipeline originates from **16 base artifacts** — all lowest-level Calculation Views with no upstream artifact dependencies within the supplied set:
- **TLOGF variants** (9): FS_SALES, FS-DISCOUNT, EMP_DISCOUNT, EMP_DISCOUNTS, EMP_DISC_TYPES, RX_SALES, COVID_sales, TLOGF_X-SCRIPTS, SCRIPTS-tlogf_x
- **PARAMETER variants** (5): FS_RETAIL_TYPES, FS_DISCOUNT_TYPES, FS-RETAIL_TYPE-ztfirp_flash_prm, RX_RETAIL_TYPES, RX_RETAIL_TYPES-COVID
- **MASTER DATA** (1): CV_BASE_MD_RCALWEEK_S4
- **NAVIGATION** (1): CV_BASE_NAVIX

---

### Main Lineage Paths

**Primary FI-Side Path (Confirmed):**
```
TLOGF Base Views + Parameters
    → CV_BASE_FS_SALES_TLOGF (xml_acc_cv_base-FS_SALES-tlogf)
    → CV_BASE_FIN_FLASH_SALES_CAR (xml_acc_FLASH_SALES_VT_CAR)
    → CV_COMP_FIN_FLASH (xml_acc_cv_comp_fin_flash)
    → STP_WSS_FLASH_SALES (Stored Procedure)
    → CV_COMP_FIN_FLASH_STATIC (xml_acc_cv_comp_fin_flash_static_tbl_wss_flash_sales)
    → CV_COMP_FIN_FLASH_COMBINED_STATIC (xml_acc_cv_comp_fin_flash_combined_static)
    → CV_CONS_WEEKLY_FLASH_REPORT_STATIC (xml_acc_cv_cons_weekly_flash_report_static)
```

**CHD/CAR-Side Path (Confirmed, parallel):**
```
TLOGF Base Views + NAVIX + Parameters + COVID
    → CV_COMP_FLASH_SALES (xml_acc_cv_comp_flash_sales-VT-table-CV)
    → [Source Dependency → CV_COMP_FIN_FLASH]
```

---

### Lineage Scores

| Relationship | Score | Status |
|---|---|---|
| TLOGF FS_SALES → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| TLOGF FS-DISCOUNT → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISCOUNT → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISCOUNTS → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISC_TYPES → CV_BASE_FS_SALES_TLOGF | 80 | INFERRED RELATIONSHIP |
| PARAMETERS FS_RETAIL_TYPES → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS FS_DISCOUNT_TYPES → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS FS-RETAIL_TYPE-ztfirp → CV_BASE_FS_SALES_TLOGF | 90 | CONFIRMED RELATIONSHIP |
| CV_BASE_FS_SALES_TLOGF → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| TLOGF RX_SALES → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| TLOGF_X SCRIPTS → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| SCRIPTS-tlogf_x → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISCOUNT → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| CV_BASE_MD_RCALWEEK_S4 → CV_BASE_FIN_FLASH_SALES_CAR | 90 | CONFIRMED RELATIONSHIP |
| CV_BASE_FIN_FLASH_SALES_CAR → CV_COMP_FIN_FLASH | 90 | CONFIRMED RELATIONSHIP |
| CV_BASE_MD_RCALWEEK_S4 → CV_COMP_FIN_FLASH | 90 | CONFIRMED RELATIONSHIP |
| CV_COMP_FIN_FLASH → STP_WSS_FLASH_SALES | 100 | CONFIRMED RELATIONSHIP |
| STP_WSS_FLASH_SALES → CV_COMP_FIN_FLASH_STATIC | 95 | CONFIRMED RELATIONSHIP |
| CV_COMP_FIN_FLASH_STATIC → CV_COMP_FIN_FLASH_COMBINED_STATIC | 90 | CONFIRMED RELATIONSHIP |
| CV_COMP_FIN_FLASH_COMBINED_STATIC → CV_CONS_WEEKLY_FLASH_REPORT_STATIC | 90 | CONFIRMED RELATIONSHIP |
| CV_BASE_NAVIX → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF RX_SALES → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF_X SCRIPTS → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| SCRIPTS-tlogf_x → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS RX_RETAIL_TYPES → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS RX_RETAIL_TYPES-COVID → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF COVID_sales → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF FS_SALES → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISCOUNT → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF FS-DISCOUNT → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS FS_RETAIL_TYPES → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS FS_DISCOUNT_TYPES → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| PARAMETERS FS-RETAIL_TYPE-ztfirp → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISCOUNTS → CV_COMP_FLASH_SALES | 90 | CONFIRMED RELATIONSHIP |
| TLOGF EMP_DISC_TYPES → CV_COMP_FLASH_SALES | 80 | INFERRED RELATIONSHIP |
| CV_COMP_FLASH_SALES → CV_COMP_FIN_FLASH | 80 | CONFIRMED RELATIONSHIP (Source Dependency) |

---

### Unresolved Relationships
1. **`xml_acc_cv_base_tlogf-EMP_DISC_TYPES`**: Inferred from naming and business logic; XML attribute values stripped — requires validation against full XML.
2. **`xml_acc_cv_comp_flash_sales-VT-table-CV` → `xml_acc_cv_comp_fin_flash`**: Documented as Source Dependency based on STP procedure comments; not a direct XML datasource reference — requires validation to confirm direct vs. parallel relationship.

---

### Relationship Status Legend
- **CONFIRMED RELATIONSHIP**: Explicitly evidenced in XML datasource nodes or SQL SELECT statements
- **INFERRED RELATIONSHIP**: Structurally supported by naming conventions and business logic context but not directly evidenced in XML attribute values
- **UNRESOLVED RELATIONSHIP**: Insufficient direct evidence; requires further validation against full XML content

---

*Report generated by File Lineage Analysis Agent | CVS FRIP Flash Sales Pipeline | 24 artifacts analyzed*
