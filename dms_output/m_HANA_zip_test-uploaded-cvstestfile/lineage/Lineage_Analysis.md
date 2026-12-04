# Lineage Analysis Report
## File: m_HANA_zip_test-uploaded-cvstestfile

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| Total Files Analyzed | 8 |
| Total Relationships Identified | 7 |
| Total Lineage Paths Identified | 3 |
| Total Base Files Identified | 4 |
| Total Unresolved Relationships | 1 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Usage (USED / NOT USED) | Upstream Files | Downstream Files |
|------|------|--------------------|--------------------------|----------------|------------------|
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | Calculation View (CUBE) | Base view for Store Reporting Financials Budget frozen DSO - DS05 (Weekly Snapshot). Unions frozen cube (AZSRP_DS052_VT_S4) and live cube (AZSRP_DS041_VT_S4) data with FC/LC flag logic. | USED | None (external tables only) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_CEPCT_S4 | Calculation View | Base master data view for Cost Element/Profit Center Text (CEPCT). Provides text/description attributes for cost elements. | USED | None (external tables only) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_HRRP_NODE_S4 | Calculation View | Base master data view for HR/Reporting hierarchy node data (S4). Provides hierarchy node attributes. | USED | None (external tables only) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_RCAIWEEK_S4 | Calculation View | Base master data view for Retail Calendar/Week data (S4). Provides fiscal week/calendar attributes. | USED | None (external tables only) | UNRESOLVED (CV_COMP_FIN_BUDGET_STATIC references CV_BASE_MD_RCALWEEK_S4, not CV_BASE_MD_RCAIWEEK_S4) |
| CV_COMP_FIN_BUDGET_STATIC | Calculation View (Composite) | Composite financial budget view. Joins budget financials with hierarchy, store attributes, comp flags, week calendar, and cost element text. Final reporting view for budget analysis. | USED | CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC, CV_BASE_MD_CEPCT_S4 | None (terminal/downstream) |
| CV_COMP_MD_COMPFL_STATIC | Calculation View (Composite) | Composite static view for Store Comparison Flags. Reads from TBL_WSS_SRP_COMPFLAG (populated by STP_WSS_SRP_ATTRIBUTES). | USED | STP_WSS_SRP_ATTRIBUTES | CV_COMP_FIN_BUDGET_STATIC |
| CV_COMP_MD_SRPACT_STATIC | Calculation View (Composite) | Composite static view for Store Reporting Attributes (actual). Reads from TBL_WSS_SRP_ATTR_ACT (populated by STP_WSS_SRP_ATTRIBUTES). | USED | STP_WSS_SRP_ATTRIBUTES | CV_COMP_FIN_BUDGET_STATIC |
| STP_WSS_SRP_ATTRIBUTES | Stored Procedure | Populates TBL_WSS_SRP_ATTR_ACT (from CV_BASE_MD_SRPACT_S4) and TBL_WSS_SRP_COMPFLAG (from CV_BASE_MD_COMPFL_S4). Logic provider for CV_COMP_MD_SRPACT_STATIC and CV_COMP_MD_COMPFL_STATIC. | USED | None (reads from external base views CV_BASE_MD_SRPACT_S4 and CV_BASE_MD_COMPFL_S4 not in supplied artifacts) | CV_COMP_MD_COMPFL_STATIC, CV_COMP_MD_SRPACT_STATIC |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Status | Score | Reason |
|-------------|-------------|-----------------|--------|-------|--------|
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC explicitly references `/CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_WEEKLY_BUDGET_S4` in its XML DataSource definitions. Direct XML path reference confirmed. |
| CV_BASE_MD_HRRP_NODE_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC explicitly references `/CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_HRRP_NODE_S4` in its XML DataSource definitions. Direct XML path reference confirmed. |
| CV_BASE_MD_CEPCT_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC explicitly references `/CVS_FRIP.Base.Text/calculationviews/CV_BASE_MD_CEPCT_S4` in its XML DataSource definitions. Direct XML path reference confirmed. |
| STP_WSS_SRP_ATTRIBUTES | CV_COMP_MD_COMPFL_STATIC | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_SRP_ATTRIBUTES performs INSERT INTO TBL_WSS_SRP_COMPFLAG (explicit SQL). CV_COMP_MD_COMPFL_STATIC declares `CVS_FRIP.Table::TBL_WSS_SRP_COMPFLAG` as its sole DataSource. Stored Procedure is the exclusive logic provider for this view's data. ETL table TBL_WSS_SRP_COMPFLAG is intermediate storage only. |
| STP_WSS_SRP_ATTRIBUTES | CV_COMP_MD_SRPACT_STATIC | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_SRP_ATTRIBUTES performs INSERT INTO TBL_WSS_SRP_ATTR_ACT (explicit SQL). CV_COMP_MD_SRPACT_STATIC declares `CVS_FRIP.Table::TBL_WSS_SRP_ATTR_ACT` as its sole DataSource. Stored Procedure is the exclusive logic provider for this view's data. ETL table TBL_WSS_SRP_ATTR_ACT is intermediate storage only. |
| CV_COMP_MD_COMPFL_STATIC | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC explicitly references `/CVS_FRIP.Composite.Master/calculationviews/CV_COMP_MD_COMPFL_STATIC` in its XML DataSource definitions. Direct XML path reference confirmed. |
| CV_COMP_MD_SRPACT_STATIC | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC explicitly references `/CVS_FRIP.Composite.Master/calculationviews/CV_COMP_MD_SRPACT_STATIC` in its XML DataSource definitions. Direct XML path reference confirmed. |

---

## 4. Complete Lineage

### Lineage Path 1: Financial Budget Base to Composite Budget View

```
CV_BASE_FIN_WEEKLY_BUDGET_S4
    ↓ [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Determined by: Explicit XML DataSource path reference `/CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_WEEKLY_BUDGET_S4` found in CV_COMP_FIN_BUDGET_STATIC's XML definition. Direct artifact-to-artifact reference with no ambiguity.

---

### Lineage Path 2: Store Attributes Stored Procedure to Composite Static Views to Composite Budget View

```
STP_WSS_SRP_ATTRIBUTES
    ↓ [Stored Procedure Dependency | CONFIRMED | Score: 95]
CV_COMP_MD_SRPACT_STATIC
    ↓ [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Determined by: STP_WSS_SRP_ATTRIBUTES contains explicit INSERT INTO TBL_WSS_SRP_ATTR_ACT from CV_BASE_MD_SRPACT_S4 (SQL score 100 for procedure logic). CV_COMP_MD_SRPACT_STATIC declares TBL_WSS_SRP_ATTR_ACT as its sole DataSource (XML evidence). CV_COMP_FIN_BUDGET_STATIC references CV_COMP_MD_SRPACT_STATIC by explicit XML path. Minimum score across chain = 90.

---

### Lineage Path 3: Store Attributes Stored Procedure to Comp Flag Static View to Composite Budget View

```
STP_WSS_SRP_ATTRIBUTES
    ↓ [Stored Procedure Dependency | CONFIRMED | Score: 95]
CV_COMP_MD_COMPFL_STATIC
    ↓ [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Determined by: STP_WSS_SRP_ATTRIBUTES contains explicit INSERT INTO TBL_WSS_SRP_COMPFLAG from CV_BASE_MD_COMPFL_S4 (SQL score 100 for procedure logic). CV_COMP_MD_COMPFL_STATIC declares TBL_WSS_SRP_COMPFLAG as its sole DataSource (XML evidence). CV_COMP_FIN_BUDGET_STATIC references CV_COMP_MD_COMPFL_STATIC by explicit XML path. Minimum score across chain = 90.

---

### Lineage Path 4: Hierarchy Node Base to Composite Budget View

```
CV_BASE_MD_HRRP_NODE_S4
    ↓ [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Determined by: Explicit XML DataSource path reference `/CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_HRRP_NODE_S4` found in CV_COMP_FIN_BUDGET_STATIC's XML definition.

---

### Lineage Path 5: Cost Element/Profit Center Text Base to Composite Budget View

```
CV_BASE_MD_CEPCT_S4
    ↓ [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Determined by: Explicit XML DataSource path reference `/CVS_FRIP.Base.Text/calculationviews/CV_BASE_MD_CEPCT_S4` found in CV_COMP_FIN_BUDGET_STATIC's XML definition.

---

## Mermaid Lineage

```mermaid
flowchart TD
    A["CV_BASE_FIN_WEEKLY_BUDGET_S4\n(Schema: CVS_FRIP.Base.FI)\nBase Financial Budget View - Weekly Snapshot"]
    B["CV_BASE_MD_HRRP_NODE_S4\n(Schema: CVS_FRIP.Base.Master)\nBase Hierarchy Node Master Data"]
    C["CV_BASE_MD_CEPCT_S4\n(Schema: CVS_FRIP.Base.Text)\nBase Cost Element/Profit Center Text"]
    D["CV_BASE_MD_RCAIWEEK_S4\n(Schema: CVS_FRIP.Base.Master)\nBase Retail Calendar Week Data"]
    E["STP_WSS_SRP_ATTRIBUTES\n(Schema: CVS_FRIP.Procedure.FI)\nStored Procedure - Store Attributes Logic Provider"]
    F["CV_COMP_MD_SRPACT_STATIC\n(Schema: CVS_FRIP.Composite.Master)\nComposite Store Reporting Attributes Static"]
    G["CV_COMP_MD_COMPFL_STATIC\n(Schema: CVS_FRIP.Composite.Master)\nComposite Store Comp Flag Static"]
    H["CV_COMP_FIN_BUDGET_STATIC\n(Schema: CVS_FRIP.Composite.FI)\nComposite Financial Budget Static - Final View"]

    A -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML path reference in CV_COMP_FIN_BUDGET_STATIC"| H
    B -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML path reference in CV_COMP_FIN_BUDGET_STATIC"| H
    C -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML path reference in CV_COMP_FIN_BUDGET_STATIC"| H
    E -->|"Stored Procedure Dependency\nCONFIRMED | Score: 95\nINSERT INTO TBL_WSS_SRP_ATTR_ACT via SQL; sole source for CV_COMP_MD_SRPACT_STATIC"| F
    E -->|"Stored Procedure Dependency\nCONFIRMED | Score: 95\nINSERT INTO TBL_WSS_SRP_COMPFLAG via SQL; sole source for CV_COMP_MD_COMPFL_STATIC"| G
    F -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML path reference in CV_COMP_FIN_BUDGET_STATIC"| H
    G -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML path reference in CV_COMP_FIN_BUDGET_STATIC"| H
    D -.->|"UNRESOLVED RELATIONSHIP\nScore: less than 80\nCV_COMP_FIN_BUDGET_STATIC references CV_BASE_MD_RCALWEEK_S4\n(name mismatch with supplied CV_BASE_MD_RCAIWEEK_S4)"| H

    style A fill:#4CAF50,color:#fff
    style B fill:#4CAF50,color:#fff
    style C fill:#4CAF50,color:#fff
    style D fill:#FF9800,color:#fff
    style E fill:#2196F3,color:#fff
    style F fill:#9C27B0,color:#fff
    style G fill:#9C27B0,color:#fff
    style H fill:#F44336,color:#fff
```

---

## 5. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | Starting point of the financial budget lineage. Sources only from external SAP BW DSO tables (AZSRP_DS052_VT_S4, AZSRP_DS041_VT_S4). No upstream dependency on any other supplied artifact. Explicitly referenced as a DataSource by CV_COMP_FIN_BUDGET_STATIC. | 90 |
| CV_BASE_MD_HRRP_NODE_S4 | Starting point for hierarchy node master data. Sources only from external tables. No upstream dependency on any other supplied artifact. Explicitly referenced as a DataSource by CV_COMP_FIN_BUDGET_STATIC. | 90 |
| CV_BASE_MD_CEPCT_S4 | Starting point for cost element/profit center text data. Sources only from external tables. No upstream dependency on any other supplied artifact. Explicitly referenced as a DataSource by CV_COMP_FIN_BUDGET_STATIC. | 90 |
| STP_WSS_SRP_ATTRIBUTES | Starting point for store attribute and comparison flag data. Reads from external base views (CV_BASE_MD_SRPACT_S4, CV_BASE_MD_COMPFL_S4 - not in supplied artifacts). Populates ETL tables consumed by CV_COMP_MD_SRPACT_STATIC and CV_COMP_MD_COMPFL_STATIC. | 95 |

---

## 6. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| CV_COMP_FIN_BUDGET_STATIC | Terminal downstream artifact. Consumes CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_BASE_MD_CEPCT_S4, CV_COMP_MD_SRPACT_STATIC, and CV_COMP_MD_COMPFL_STATIC. No other supplied artifact references it as a DataSource. It is the final composite reporting view for financial budget analysis. | 90 |

---

## 7. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| CV_BASE_MD_RCAIWEEK_S4 | CV_COMP_FIN_BUDGET_STATIC | CV_COMP_FIN_BUDGET_STATIC contains an explicit XML DataSource reference to `/CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4`. The supplied artifact is named `CV_BASE_MD_RCAIWEEK_S4`. The names differ (RCALWEEK vs RCAIWEEK). This may be a naming variant, typo in the source XML, or a genuinely different artifact. Cannot confirm the relationship without additional evidence. Requires validation to determine if these are the same artifact. |

---

## 8. Final Lineage Assessment

### Base Files
Four base files anchor the lineage:
- **CV_BASE_FIN_WEEKLY_BUDGET_S4** - The financial data foundation, sourcing from SAP BW DSO tables for weekly budget snapshots.
- **CV_BASE_MD_HRRP_NODE_S4** - The hierarchy node master data foundation.
- **CV_BASE_MD_CEPCT_S4** - The cost element/profit center text foundation.
- **STP_WSS_SRP_ATTRIBUTES** - The stored procedure that acts as the logic provider for store attribute and comparison flag static views.

### Main Lineage Paths
Three primary lineage paths converge on the terminal view **CV_COMP_FIN_BUDGET_STATIC**:
1. **Financial Budget Path**: `CV_BASE_FIN_WEEKLY_BUDGET_S4` -> `CV_COMP_FIN_BUDGET_STATIC`
2. **Store Attributes Path**: `STP_WSS_SRP_ATTRIBUTES` -> `CV_COMP_MD_SRPACT_STATIC` -> `CV_COMP_FIN_BUDGET_STATIC`
3. **Comp Flag Path**: `STP_WSS_SRP_ATTRIBUTES` -> `CV_COMP_MD_COMPFL_STATIC` -> `CV_COMP_FIN_BUDGET_STATIC`
4. **Hierarchy Path**: `CV_BASE_MD_HRRP_NODE_S4` -> `CV_COMP_FIN_BUDGET_STATIC`
5. **Text/Description Path**: `CV_BASE_MD_CEPCT_S4` -> `CV_COMP_FIN_BUDGET_STATIC`

### File-to-File Relationships
- **7 total relationships** identified across the 8 supplied artifacts.
- All 7 confirmed relationships are supported by explicit XML DataSource path references or explicit SQL INSERT statements in the stored procedure.
- **STP_WSS_SRP_ATTRIBUTES** is correctly treated as a first-class lineage node per Rule 2 and Rule 4, with ETL tables (TBL_WSS_SRP_ATTR_ACT, TBL_WSS_SRP_COMPFLAG) excluded as primary lineage nodes.

### Lineage Scores
- **Score 95**: Stored Procedure dependencies (STP_WSS_SRP_ATTRIBUTES -> CV_COMP_MD_SRPACT_STATIC and CV_COMP_MD_COMPFL_STATIC) - explicit SQL INSERT statements with named target tables that are the sole DataSources for the downstream views.
- **Score 90**: All Calculation View dependencies - explicit XML DataSource path references found in CV_COMP_FIN_BUDGET_STATIC's XML definition.

### Unresolved Relationships
- **CV_BASE_MD_RCAIWEEK_S4** has an unresolved relationship with CV_COMP_FIN_BUDGET_STATIC. The composite view references `CV_BASE_MD_RCALWEEK_S4` (RCALWEEK) while the supplied artifact is `CV_BASE_MD_RCAIWEEK_S4` (RCAIWEEK). This name discrepancy prevents a CONFIRMED classification. This relationship requires validation - it is possible the artifact was renamed, or these are two distinct views. Until resolved, CV_BASE_MD_RCAIWEEK_S4 cannot be placed in the confirmed lineage graph.

### Overall Assessment
The lineage is well-structured with a clear hub-and-spoke pattern converging on **CV_COMP_FIN_BUDGET_STATIC** as the single terminal downstream artifact. The stored procedure **STP_WSS_SRP_ATTRIBUTES** plays a critical role as the logic provider for two intermediate composite views. All 8 supplied files have been classified (USED). Six of the eight files have confirmed lineage positions. One file (CV_BASE_MD_RCAIWEEK_S4) has an unresolved relationship due to a name mismatch in the referencing XML. The lineage is sufficient for recursive SQL expansion by a downstream SQL Consolidation Agent.
