# Lineage Analysis Report

---

## 1. Lineage Summary

| Metric | Value |
|--------|-------|
| Total Files Analyzed | 8 |
| Total Relationships Identified | 8 |
| Total Lineage Paths Identified | 4 |
| Total Base Files Identified | 5 |
| Total Unresolved Relationships | 1 |

---

## 2. File Inventory

| File | Type | Identified Purpose | Usage (USED / NOT USED) | Upstream Files | Downstream Files |
|------|------|--------------------|--------------------------|----------------|------------------|
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | Calculation View (CUBE) | Base financial view for Store Reporting Financials Budget frozen DSO - DS05 (Weekly Snapshot). Sources from physical tables AZSRP_DS052_VT_S4 and AZSRP_DS041_VT_S4 in schema CVS_FRIP. Applies frozen-cube / live-cube union logic with version parameter. | USED | None (Base File) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_CEPCT_S4 | Calculation View | Base master-data text view for cost-element/profit-centre text (CEPCT). Provides descriptive text attributes. Schema: CVS_FRIP.Base.Text. | USED | None (Base File) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_HRRP_NODE_S4 | Calculation View | Base master-data hierarchy node view for HRRP (HR Reporting Hierarchy). Provides organisational hierarchy nodes. Schema: CVS_FRIP.Base.Master. | USED | None (Base File) | CV_COMP_FIN_BUDGET_STATIC |
| CV_BASE_MD_RCAIWEEK_S4 | Calculation View | Base master-data retail calendar / fiscal week view. Provides fiscal-week dimension data. Schema: CVS_FRIP.Base.Master. | USED | None (Base File) | CV_COMP_FIN_BUDGET_STATIC (INFERRED – name variant CV_BASE_MD_RCALWEEK_S4 referenced) |
| CV_COMP_FIN_BUDGET_STATIC | Calculation View (Composite) | Composite financial budget static view. Joins CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC, CV_BASE_MD_RCAIWEEK_S4 (RCALWEEK variant), and CV_BASE_MD_CEPCT_S4. Final consumer of all upstream artifacts. | USED | CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC, CV_BASE_MD_RCAIWEEK_S4, CV_BASE_MD_CEPCT_S4 | None (Final/Downstream File) |
| CV_COMP_MD_COMPFL_STATIC | Calculation View (Composite) | Composite static comp-flag view. Sources from physical table TBL_WSS_SRP_COMPFLAG which is populated by STP_WSS_SRP_ATTRIBUTES. Schema: CVS_FRIP.Composite.Master. | USED | STP_WSS_SRP_ATTRIBUTES | CV_COMP_FIN_BUDGET_STATIC |
| CV_COMP_MD_SRPACT_STATIC | Calculation View (Composite) | Composite static store-attribute view. Sources from physical table TBL_WSS_SRP_ATTR_ACT which is populated by STP_WSS_SRP_ATTRIBUTES. Schema: CVS_FRIP.Composite.Master. | USED | STP_WSS_SRP_ATTRIBUTES | CV_COMP_FIN_BUDGET_STATIC |
| STP_WSS_SRP_ATTRIBUTES | Stored Procedure | Stored procedure that reads from CV_BASE_MD_SRPACT_S4 and CV_BASE_MD_COMPFL_S4 (external base views not in supplied artifacts), then inserts into TBL_WSS_SRP_ATTR_ACT (consumed by CV_COMP_MD_SRPACT_STATIC) and TBL_WSS_SRP_COMPFLAG (consumed by CV_COMP_MD_COMPFL_STATIC). Logic provider for both composite static views. | USED | None (Base File – external sources only) | CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC |

---

## 3. File Relationships

| Source File | Target File | Dependency Type | Status | Score | Reason |
|-------------|-------------|-----------------|--------|-------|--------|
| STP_WSS_SRP_ATTRIBUTES | CV_COMP_MD_SRPACT_STATIC | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_SRP_ATTRIBUTES explicitly executes INSERT INTO TBL_WSS_SRP_ATTR_ACT SELECT … FROM CV_BASE_MD_SRPACT_S4. CV_COMP_MD_SRPACT_STATIC is confirmed (via its XML data-source declaration) to source exclusively from TBL_WSS_SRP_ATTR_ACT (CVS_FRIP.Table::TBL_WSS_SRP_ATTR_ACT). Per Rule 4, the stored procedure is the logic provider; the intermediate table is not a lineage node. |
| STP_WSS_SRP_ATTRIBUTES | CV_COMP_MD_COMPFL_STATIC | Stored Procedure Dependency | CONFIRMED RELATIONSHIP | 95 | STP_WSS_SRP_ATTRIBUTES explicitly executes INSERT INTO TBL_WSS_SRP_COMPFLAG SELECT … FROM CV_BASE_MD_COMPFL_S4. CV_COMP_MD_COMPFL_STATIC is confirmed (via its XML data-source declaration) to source exclusively from TBL_WSS_SRP_COMPFLAG (CVS_FRIP.Table::TBL_WSS_SRP_COMPFLAG). Per Rule 4, the stored procedure is the logic provider; the intermediate table is not a lineage node. |
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource referencing /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_WEEKLY_BUDGET_S4. Direct XML path reference confirmed. |
| CV_BASE_MD_HRRP_NODE_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource referencing /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_HRRP_NODE_S4. Direct XML path reference confirmed. |
| CV_COMP_MD_SRPACT_STATIC | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource referencing /CVS_FRIP.Composite.Master/calculationviews/CV_COMP_MD_SRPACT_STATIC. Direct XML path reference confirmed. |
| CV_COMP_MD_COMPFL_STATIC | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource referencing /CVS_FRIP.Composite.Master/calculationviews/CV_COMP_MD_COMPFL_STATIC. Direct XML path reference confirmed. |
| CV_BASE_MD_CEPCT_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | CONFIRMED RELATIONSHIP | 90 | CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource referencing /CVS_FRIP.Base.Text/calculationviews/CV_BASE_MD_CEPCT_S4. Direct XML path reference confirmed. |
| CV_BASE_MD_RCAIWEEK_S4 | CV_COMP_FIN_BUDGET_STATIC | Calculation View Dependency | INFERRED RELATIONSHIP | 75 | CV_COMP_FIN_BUDGET_STATIC XML declares a DataSource referencing /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 (with 'L'). The supplied artifact is CV_BASE_MD_RCAIWEEK_S4 (with 'I'). The names differ by one character (RCAL vs RCAI). Strong contextual match (same schema path, same purpose – fiscal week master data) but exact name mismatch requires validation. |

---

## 4. Complete Lineage

### Lineage Path 1 — STP → CV_COMP_MD_SRPACT_STATIC → CV_COMP_FIN_BUDGET_STATIC

```
STP_WSS_SRP_ATTRIBUTES
    ↓  [Stored Procedure Dependency | CONFIRMED | Score: 95]
CV_COMP_MD_SRPACT_STATIC
    ↓  [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 92**
Determined by averaging the two confirmed relationship scores (95 + 90) / 2 = 92.5, rounded to 92. Both relationships are explicitly evidenced: the stored procedure SQL contains an explicit INSERT-SELECT from a base view into TBL_WSS_SRP_ATTR_ACT, and CV_COMP_MD_SRPACT_STATIC's XML data-source declaration names that table. CV_COMP_FIN_BUDGET_STATIC's XML explicitly references CV_COMP_MD_SRPACT_STATIC by full path.

---

### Lineage Path 2 — STP → CV_COMP_MD_COMPFL_STATIC → CV_COMP_FIN_BUDGET_STATIC

```
STP_WSS_SRP_ATTRIBUTES
    ↓  [Stored Procedure Dependency | CONFIRMED | Score: 95]
CV_COMP_MD_COMPFL_STATIC
    ↓  [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 92**
Determined by averaging the two confirmed relationship scores (95 + 90) / 2 = 92.5, rounded to 92. The stored procedure SQL contains an explicit INSERT-SELECT from CV_BASE_MD_COMPFL_S4 into TBL_WSS_SRP_COMPFLAG, and CV_COMP_MD_COMPFL_STATIC's XML data-source declaration names that table. CV_COMP_FIN_BUDGET_STATIC's XML explicitly references CV_COMP_MD_COMPFL_STATIC by full path.

---

### Lineage Path 3 — CV_BASE_FIN_WEEKLY_BUDGET_S4 → CV_COMP_FIN_BUDGET_STATIC

```
CV_BASE_FIN_WEEKLY_BUDGET_S4
    ↓  [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Single-hop confirmed relationship. CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource with the full path /CVS_FRIP.Base.FI/calculationviews/CV_BASE_FIN_WEEKLY_BUDGET_S4.

---

### Lineage Path 4 — CV_BASE_MD_HRRP_NODE_S4 → CV_COMP_FIN_BUDGET_STATIC

```
CV_BASE_MD_HRRP_NODE_S4
    ↓  [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Single-hop confirmed relationship. CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource with the full path /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_HRRP_NODE_S4.

---

### Lineage Path 5 — CV_BASE_MD_CEPCT_S4 → CV_COMP_FIN_BUDGET_STATIC

```
CV_BASE_MD_CEPCT_S4
    ↓  [Calculation View Dependency | CONFIRMED | Score: 90]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 90**
Single-hop confirmed relationship. CV_COMP_FIN_BUDGET_STATIC XML explicitly declares a DataSource with the full path /CVS_FRIP.Base.Text/calculationviews/CV_BASE_MD_CEPCT_S4.

---

### Lineage Path 6 — CV_BASE_MD_RCAIWEEK_S4 → CV_COMP_FIN_BUDGET_STATIC (INFERRED)

```
CV_BASE_MD_RCAIWEEK_S4
    ↓  [Calculation View Dependency | INFERRED | Score: 75]
CV_COMP_FIN_BUDGET_STATIC
```

**Overall Confidence Score: 75**
Inferred relationship. CV_COMP_FIN_BUDGET_STATIC references CV_BASE_MD_RCALWEEK_S4 (RCAL), while the supplied artifact is CV_BASE_MD_RCAIWEEK_S4 (RCAI). One-character name discrepancy. Same schema path and purpose (fiscal week master data) strongly suggest they are the same artifact, but exact name match cannot be confirmed without additional metadata.

---

## Mermaid Lineage

```mermaid
flowchart TD
    STP["STP_WSS_SRP_ATTRIBUTES\n[Stored Procedure]\nSchema: CVS_FRIP.Procedure.FI"]
    SRPACT["CV_COMP_MD_SRPACT_STATIC\n[Calculation View - Composite]\nSchema: CVS_FRIP.Composite.Master"]
    COMPFL["CV_COMP_MD_COMPFL_STATIC\n[Calculation View - Composite]\nSchema: CVS_FRIP.Composite.Master"]
    BUDGET["CV_BASE_FIN_WEEKLY_BUDGET_S4\n[Calculation View - Base CUBE]\nSchema: CVS_FRIP.Base.FI"]
    HRRP["CV_BASE_MD_HRRP_NODE_S4\n[Calculation View - Base]\nSchema: CVS_FRIP.Base.Master"]
    RCAI["CV_BASE_MD_RCAIWEEK_S4\n[Calculation View - Base]\nSchema: CVS_FRIP.Base.Master"]
    CEPCT["CV_BASE_MD_CEPCT_S4\n[Calculation View - Base]\nSchema: CVS_FRIP.Base.Text"]
    COMP_FIN["CV_COMP_FIN_BUDGET_STATIC\n[Calculation View - Composite Final]\nSchema: CVS_FRIP.Composite.Master"]

    STP -->|"Stored Procedure Dependency\nCONFIRMED | Score: 95\nINSERT INTO TBL_WSS_SRP_ATTR_ACT\nfrom CV_BASE_MD_SRPACT_S4"| SRPACT
    STP -->|"Stored Procedure Dependency\nCONFIRMED | Score: 95\nINSERT INTO TBL_WSS_SRP_COMPFLAG\nfrom CV_BASE_MD_COMPFL_S4"| COMPFL
    BUDGET -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML DataSource path"| COMP_FIN
    HRRP -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML DataSource path"| COMP_FIN
    SRPACT -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML DataSource path"| COMP_FIN
    COMPFL -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML DataSource path"| COMP_FIN
    CEPCT -->|"Calculation View Dependency\nCONFIRMED | Score: 90\nExplicit XML DataSource path"| COMP_FIN
    RCAI -->|"Calculation View Dependency\nINFERRED | Score: 75\nName variant: RCALWEEK vs RCAIWEEK\nRequires Validation"| COMP_FIN

    style STP fill:#f4a460,stroke:#8b4513,color:#000
    style SRPACT fill:#87ceeb,stroke:#4682b4,color:#000
    style COMPFL fill:#87ceeb,stroke:#4682b4,color:#000
    style BUDGET fill:#90ee90,stroke:#228b22,color:#000
    style HRRP fill:#90ee90,stroke:#228b22,color:#000
    style RCAI fill:#fffacd,stroke:#daa520,color:#000
    style CEPCT fill:#90ee90,stroke:#228b22,color:#000
    style COMP_FIN fill:#dda0dd,stroke:#8b008b,color:#000
```

---

## 5. Base Files

| Base File | Reason | Score |
|-----------|--------|-------|
| CV_BASE_FIN_WEEKLY_BUDGET_S4 | No upstream artifact dependencies within the supplied file set. Sources exclusively from physical SAP BW DSO tables (AZSRP_DS052_VT_S4, AZSRP_DS041_VT_S4) in schema CVS_FRIP. Starting point of the financial budget lineage path. | 90 |
| CV_BASE_MD_CEPCT_S4 | No upstream artifact dependencies within the supplied file set. Base text view for cost-element/profit-centre descriptions. Starting point of the CEPCT text lineage path. | 90 |
| CV_BASE_MD_HRRP_NODE_S4 | No upstream artifact dependencies within the supplied file set. Base hierarchy node view for HRRP. Starting point of the hierarchy node lineage path. | 90 |
| CV_BASE_MD_RCAIWEEK_S4 | No upstream artifact dependencies within the supplied file set. Base fiscal-week master-data view. Starting point of the fiscal-week lineage path (inferred connection to CV_COMP_FIN_BUDGET_STATIC). | 75 |
| STP_WSS_SRP_ATTRIBUTES | No upstream artifact dependencies within the supplied file set. Sources from external base views (CV_BASE_MD_SRPACT_S4, CV_BASE_MD_COMPFL_S4) not present in the supplied artifacts. Logic provider and starting point for the store-attribute and comp-flag lineage paths. | 95 |

---

## 6. Final / Downstream Files

| File | Reason | Score |
|------|--------|-------|
| CV_COMP_FIN_BUDGET_STATIC | Terminal node in the lineage graph. Consumes all other supplied calculation views (CV_BASE_FIN_WEEKLY_BUDGET_S4, CV_BASE_MD_HRRP_NODE_S4, CV_COMP_MD_SRPACT_STATIC, CV_COMP_MD_COMPFL_STATIC, CV_BASE_MD_CEPCT_S4, CV_BASE_MD_RCAIWEEK_S4) and has no downstream artifact within the supplied file set. Confirmed by explicit XML DataSource declarations. | 90 |

---

## 7. Unresolved Relationships

| File | Possible Related File | Reason |
|------|-----------------------|--------|
| CV_BASE_MD_RCAIWEEK_S4 | CV_COMP_FIN_BUDGET_STATIC | CV_COMP_FIN_BUDGET_STATIC XML references /CVS_FRIP.Base.Master/calculationviews/CV_BASE_MD_RCALWEEK_S4 (RCAL), while the supplied artifact is named CV_BASE_MD_RCAIWEEK_S4 (RCAI). One-character discrepancy (L vs I) prevents a fully confirmed match. Could be a typo in the XML, a version difference, or a genuinely different artifact. Requires validation against the HANA repository metadata to confirm whether RCALWEEK and RCAIWEEK are the same object. |

---

## 8. Final Lineage Assessment

### Base Files
Five base files anchor the lineage:
- **CV_BASE_FIN_WEEKLY_BUDGET_S4** (schema: CVS_FRIP.Base.FI) — financial budget data from SAP BW DSO tables.
- **CV_BASE_MD_CEPCT_S4** (schema: CVS_FRIP.Base.Text) — cost-element/profit-centre text master data.
- **CV_BASE_MD_HRRP_NODE_S4** (schema: CVS_FRIP.Base.Master) — HR reporting hierarchy node master data.
- **CV_BASE_MD_RCAIWEEK_S4** (schema: CVS_FRIP.Base.Master) — fiscal/retail calendar week master data.
- **STP_WSS_SRP_ATTRIBUTES** (schema: CVS_FRIP.Procedure.FI) — stored procedure acting as logic provider for store attribute and comp-flag data.

### Main Lineage Paths
The lineage converges on a single final consumer: **CV_COMP_FIN_BUDGET_STATIC**. There are six upstream paths feeding into it:
1. STP_WSS_SRP_ATTRIBUTES → CV_COMP_MD_SRPACT_STATIC → CV_COMP_FIN_BUDGET_STATIC
2. STP_WSS_SRP_ATTRIBUTES → CV_COMP_MD_COMPFL_STATIC → CV_COMP_FIN_BUDGET_STATIC
3. CV_BASE_FIN_WEEKLY_BUDGET_S4 → CV_COMP_FIN_BUDGET_STATIC
4. CV_BASE_MD_HRRP_NODE_S4 → CV_COMP_FIN_BUDGET_STATIC
5. CV_BASE_MD_CEPCT_S4 → CV_COMP_FIN_BUDGET_STATIC
6. CV_BASE_MD_RCAIWEEK_S4 → CV_COMP_FIN_BUDGET_STATIC (INFERRED)

### File-to-File Relationships
- **8 relationships** identified in total: 7 CONFIRMED, 1 INFERRED.
- **2 Stored Procedure Dependencies** (STP → CV_COMP_MD_SRPACT_STATIC, STP → CV_COMP_MD_COMPFL_STATIC).
- **6 Calculation View Dependencies** (base/composite views → CV_COMP_FIN_BUDGET_STATIC).

### Lineage Scores
- **Score 95**: Stored Procedure Dependencies — explicit SQL INSERT-SELECT statements in STP_WSS_SRP_ATTRIBUTES directly reference source views and target tables, which are in turn confirmed as the sole data sources of the downstream composite views.
- **Score 90**: Calculation View Dependencies — explicit XML DataSource path declarations in CV_COMP_FIN_BUDGET_STATIC reference each upstream view by full repository path.
- **Score 75**: Inferred Calculation View Dependency for CV_BASE_MD_RCAIWEEK_S4 — one-character name discrepancy (RCAI vs RCAL) between the supplied artifact name and the XML reference prevents full confirmation.

### Unresolved Relationships
One unresolved relationship exists: the connection between **CV_BASE_MD_RCAIWEEK_S4** and **CV_COMP_FIN_BUDGET_STATIC**. The XML in CV_COMP_FIN_BUDGET_STATIC references `CV_BASE_MD_RCALWEEK_S4` while the supplied file is `CV_BASE_MD_RCAIWEEK_S4`. This is likely the same artifact (same schema, same purpose), but the name discrepancy must be validated against the HANA repository before the relationship can be confirmed. All other relationships are fully confirmed by explicit XML or SQL evidence.
