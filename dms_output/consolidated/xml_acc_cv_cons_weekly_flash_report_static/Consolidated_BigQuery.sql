-- =====================================================================
-- CTE 1: CV_BASE_MD_RCALWEEK_S4
-- Logic: Base calendar week dimension from ZTFIGL_RCALWEEK
-- Source: PROJECT.DATASET.ZTFIGL_RCALWEEK
-- Filters: RCLNT IN (120, 200)
-- =====================================================================
WITH CV_BASE_MD_RCALWEEK_S4 AS (
  SELECT
    RCLNT,
    ZZWEEK,
    ZCALYRP,
    ZRYEAR,
    ZRPERIOD,
    ZRYRP,
    ZRYRQTR,
    ZRWSTRTDATE,
    ZRWENDDATE
  FROM
    `PROJECT.DATASET.ZTFIGL_RCALWEEK`
  WHERE
    RCLNT IN (120, 200)
),

-- =====================================================================
-- CTE 2: CV_BASE_NAVIX
-- Logic: Base store navigation index from POSDW_NAVIX
-- Source: PROJECT.DATASET.POSDW_NAVIX
-- =====================================================================
CV_BASE_NAVIX AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CURRENCY
  FROM
    `PROJECT.DATASET.POSDW_NAVIX`
),

-- =====================================================================
-- CTE 3: CV_BASE_TLOGF_BASE
-- Logic: Base transaction log filtered for sales and discounts
-- Source: PROJECT.DATASET.POSDW_TLOGF
-- Filters: RECORDQUALIFIER IN (5, 6), TRANSTYPECODE NOT IN (1107, 1197, 1020), WORKSTATIONID != '0000000000', ARCHIVED = '', ZZ_UPD_TIMESTAMP != 0
-- =====================================================================
CV_BASE_TLOGF_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    TRANSTYPECODE,
    WORKSTATIONID,
    SALESAMOUNT,
    REDUCTIONAMOUNT,
    ARCHIVED,
    RETAILTYPECODE,
    ZZ_UPD_TIMESTAMP,
    DISCTYPECODE,
    TRANSCURRENCY,
    ITEMID
  FROM
    `PROJECT.DATASET.POSDW_TLOGF`
  WHERE
    RECORDQUALIFIER IN (5, 6)
    AND TRANSTYPECODE NOT IN (1107, 1197, 1020)
    AND WORKSTATIONID != '0000000000'
    AND ARCHIVED = ''
    AND ZZ_UPD_TIMESTAMP != 0
),

-- =====================================================================
-- CTE 4: CV_BASE_TLOGF_X_BASE
-- Logic: Extended transaction log for scripts/prescriptions
-- Source: PROJECT.DATASET.POSDW_TLOGF_X
-- Filters: RECORDQUALIFIER = 25, WORKSTATIONID != '0000000000', ZZ_UPD_TIMESTAMP != '0'
-- =====================================================================
CV_BASE_TLOGF_X_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    WORKSTATIONID,
    ARCHIVED,
    ZZ_UPD_TIMESTAMP,
    ZZ_CUSTTYPE,
    ZZ_RX_CNT_NS,
    ZZ_RX_CNT_REFILL,
    ZZ_RX_CNT_GE84_NS,
    ZZ_RX_CNT_GE84_RE,
    ZZ_RX_MCRX_GE84_NS,
    ZZ_RX_MCRX_GE84_RE
  FROM
    `PROJECT.DATASET.POSDW_TLOGF_X`
  WHERE
    RECORDQUALIFIER = 25
    AND WORKSTATIONID != '0000000000'
    AND ZZ_UPD_TIMESTAMP != '0'
),

-- =====================================================================
-- CTE 5: CV_BASE_PARAMETERS
-- Logic: Flash report parameter configuration
-- Source: PROJECT.DATASET.ZTFIRP_FLASH_PRM
-- =====================================================================
CV_BASE_PARAMETERS AS (
  SELECT
    MANDT,
    PARAM_NAME,
    PARAM_VALUE_LOW AS LOW_CHAR,
    PARAM_VALUE_HIGH AS HIGH_CHAR
  FROM
    `PROJECT.DATASET.ZTFIRP_FLASH_PRM`
),

-- =====================================================================
-- CTE 6: NAVIX_FLASH
-- Logic: Store identifiers for flash sales
-- Source: CV_BASE_NAVIX
-- =====================================================================
NAVIX_FLASH AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE
  FROM CV_BASE_NAVIX
),

-- =====================================================================
-- CTE 7: FS_SALES_BASE
-- Logic: Front store sales transactions (RECORDQUALIFIER = 5)
-- Source: CV_BASE_TLOGF_BASE
-- Filters: RECORDQUALIFIER = 5
-- =====================================================================
FS_SALES_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    SALESAMOUNT AS FS_SALESAMOUNT,
    RETAILTYPECODE,
    TRANSCURRENCY,
    ZZ_UPD_TIMESTAMP AS FS_UPD_TIMESTAMP
  FROM CV_BASE_TLOGF_BASE
  WHERE RECORDQUALIFIER = 5
),

-- =====================================================================
-- CTE 8: FS_RETAIL_TYPES
-- Logic: Front store retail type parameters
-- Source: CV_BASE_PARAMETERS
-- Filters: PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
-- =====================================================================
FS_RETAIL_TYPES AS (
  SELECT
    PARAM_NAME,
    LOW_CHAR
  FROM CV_BASE_PARAMETERS
  WHERE PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
),

-- =====================================================================
-- CTE 9: FS_SALES
-- Logic: Front store sales filtered by retail type parameters
-- Source: FS_SALES_BASE
-- Join: INNER JOIN FS_RETAIL_TYPES on RETAILTYPECODE
-- =====================================================================
FS_SALES AS (
  SELECT
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.FS_SALESAMOUNT,
    l.RETAILTYPECODE,
    l.TRANSCURRENCY,
    l.FS_UPD_TIMESTAMP
  FROM FS_SALES_BASE l
  INNER JOIN FS_RETAIL_TYPES r
    ON l.RETAILTYPECODE = r.LOW_CHAR
),

-- =====================================================================
-- CTE 10: FS_DISCOUNT_BASE
-- Logic: Front store discount transactions (RECORDQUALIFIER = 6)
-- Source: CV_BASE_TLOGF_BASE
-- Filters: RECORDQUALIFIER = 6
-- =====================================================================
FS_DISCOUNT_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    REDUCTIONAMOUNT,
    RETAILTYPECODE,
    DISCTYPECODE,
    TRANSCURRENCY,
    ZZ_UPD_TIMESTAMP
  FROM CV_BASE_TLOGF_BASE
  WHERE RECORDQUALIFIER = 6
),

-- =====================================================================
-- CTE 11: FS_DISC_TYPES
-- Logic: Front store discount type parameters
-- Source: CV_BASE_PARAMETERS
-- Filters: PARAM_NAME = 'FS_DISC_TYPE_CODE'
-- =====================================================================
FS_DISC_TYPES AS (
  SELECT
    PARAM_NAME,
    LOW_CHAR
  FROM CV_BASE_PARAMETERS
  WHERE PARAM_NAME = 'FS_DISC_TYPE_CODE'
),

-- =====================================================================
-- CTE 12: FS_DISCOUNT
-- Logic: Front store discounts filtered by discount type parameters
-- Source: FS_DISCOUNT_BASE
-- Join: INNER JOIN FS_DISC_TYPES on DISCTYPECODE
-- =====================================================================
FS_DISCOUNT AS (
  SELECT
    l.REDUCTIONAMOUNT,
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.DISCTYPECODE,
    l.TRANSCURRENCY,
    l.ZZ_UPD_TIMESTAMP AS FS_DISC_UPD_TIMESTAMP
  FROM FS_DISCOUNT_BASE l
  INNER JOIN FS_DISC_TYPES r
    ON l.DISCTYPECODE = r.LOW_CHAR
),

-- =====================================================================
-- CTE 13: RX_SALES_BASE
-- Logic: Pharmacy sales transactions (RECORDQUALIFIER = 5)
-- Source: CV_BASE_TLOGF_BASE
-- Filters: RECORDQUALIFIER = 5
-- =====================================================================
RX_SALES_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    SALESAMOUNT AS RX_SALESAMOUNT,
    RETAILTYPECODE,
    TRANSCURRENCY,
    ZZ_UPD_TIMESTAMP AS RX_UPD_TIMESTAMP
  FROM CV_BASE_TLOGF_BASE
  WHERE RECORDQUALIFIER = 5
),

-- =====================================================================
-- CTE 14: RX_RETAIL_TYPES
-- Logic: Pharmacy retail type parameters
-- Source: CV_BASE_PARAMETERS
-- Filters: PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
-- =====================================================================
RX_RETAIL_TYPES AS (
  SELECT
    PARAM_NAME,
    LOW_CHAR
  FROM CV_BASE_PARAMETERS
  WHERE PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
),

-- =====================================================================
-- CTE 15: RX_SALES
-- Logic: Pharmacy sales filtered by retail type parameters
-- Source: RX_SALES_BASE
-- Join: INNER JOIN RX_RETAIL_TYPES on RETAILTYPECODE
-- =====================================================================
RX_SALES AS (
  SELECT
    l.RX_SALESAMOUNT,
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.RETAILTYPECODE,
    l.TRANSCURRENCY,
    l.RX_UPD_TIMESTAMP
  FROM RX_SALES_BASE l
  INNER JOIN RX_RETAIL_TYPES r
    ON l.RETAILTYPECODE = r.LOW_CHAR
),

-- =====================================================================
-- CTE 16: EMP_DISCOUNT_BASE
-- Logic: Employee discount transactions (RECORDQUALIFIER = 6)
-- Source: CV_BASE_TLOGF_BASE
-- Filters: RECORDQUALIFIER = 6
-- =====================================================================
EMP_DISCOUNT_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    RECORDQUALIFIER,
    REDUCTIONAMOUNT AS EMP_REDUCTIONAMOUNT,
    RETAILTYPECODE,
    DISCTYPECODE,
    TRANSCURRENCY,
    ZZ_UPD_TIMESTAMP
  FROM CV_BASE_TLOGF_BASE
  WHERE RECORDQUALIFIER = 6
),

-- =====================================================================
-- CTE 17: EMP_DISC_TYPES
-- Logic: Employee discount type parameters
-- Source: CV_BASE_PARAMETERS
-- Filters: PARAM_NAME = 'EMP_DISC_TYPE_CODE'
-- =====================================================================
EMP_DISC_TYPES AS (
  SELECT
    PARAM_NAME,
    LOW_CHAR
  FROM CV_BASE_PARAMETERS
  WHERE PARAM_NAME = 'EMP_DISC_TYPE_CODE'
),

-- =====================================================================
-- CTE 18: EMP_DISCOUNT
-- Logic: Employee discounts filtered by discount type parameters
-- Source: EMP_DISCOUNT_BASE
-- Join: INNER JOIN EMP_DISC_TYPES on DISCTYPECODE
-- =====================================================================
EMP_DISCOUNT AS (
  SELECT
    l.EMP_REDUCTIONAMOUNT,
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.DISCTYPECODE,
    l.TRANSCURRENCY,
    l.ZZ_UPD_TIMESTAMP AS EMP_DISC_UPD_TIMESTAMP
  FROM EMP_DISCOUNT_BASE l
  INNER JOIN EMP_DISC_TYPES r
    ON l.DISCTYPECODE = r.LOW_CHAR
),

-- =====================================================================
-- CTE 19: SCRIPTS_BASE
-- Logic: Prescription script counts and metrics
-- Source: CV_BASE_TLOGF_X_BASE
-- =====================================================================
SCRIPTS_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    ZZ_RX_CNT_NS,
    ZZ_RX_CNT_REFILL,
    ZZ_RX_CNT_GE84_NS,
    ZZ_RX_CNT_GE84_RE,
    ZZ_RX_MCRX_GE84_NS,
    ZZ_RX_MCRX_GE84_RE,
    ZZ_CUSTTYPE,
    ZZ_UPD_TIMESTAMP,
    WORKSTATIONID
  FROM CV_BASE_TLOGF_X_BASE
),

-- =====================================================================
-- CTE 20: NAVIX_2
-- Logic: Store currency information for scripts
-- Source: CV_BASE_NAVIX
-- =====================================================================
NAVIX_2 AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CURRENCY
  FROM CV_BASE_NAVIX
),

-- =====================================================================
-- CTE 21: SCRIPTS_WITH_CURRENCY
-- Logic: Scripts joined with currency information
-- Source: SCRIPTS_BASE
-- Join: INNER JOIN NAVIX_2 on MANDT, RETAILSTOREID, BUSINESSDAYDATE
-- =====================================================================
SCRIPTS_WITH_CURRENCY AS (
  SELECT
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.ZZ_RX_CNT_NS,
    l.ZZ_RX_CNT_REFILL,
    l.ZZ_RX_CNT_GE84_NS,
    l.ZZ_RX_CNT_GE84_RE,
    l.ZZ_RX_MCRX_GE84_NS,
    l.ZZ_RX_MCRX_GE84_RE,
    l.ZZ_CUSTTYPE,
    r.CURRENCY,
    l.ZZ_UPD_TIMESTAMP AS SCRIPTS_UPD_TIMESTAMP,
    l.WORKSTATIONID
  FROM SCRIPTS_BASE l
  INNER JOIN NAVIX_2 r
    ON l.MANDT = r.MANDT
    AND l.RETAILSTOREID = r.RETAILSTOREID
    AND l.BUSINESSDAYDATE = r.BUSINESSDAYDATE
),

-- =====================================================================
-- CTE 22: SCRIPT_KPIS
-- Logic: Calculate script KPIs including FS units, RX counts, and COVID units
-- Source: SCRIPTS_WITH_CURRENCY
-- Calculation: CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS
-- =====================================================================
SCRIPT_KPIS AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    ZZ_RX_CNT_NS,
    ZZ_RX_CNT_REFILL,
    ZZ_RX_CNT_GE84_NS,
    ZZ_RX_CNT_GE84_RE,
    ZZ_RX_MCRX_GE84_NS,
    ZZ_RX_MCRX_GE84_RE,
    ZZ_CUSTTYPE,
    CURRENCY,
    SCRIPTS_UPD_TIMESTAMP,
    WORKSTATIONID,
    CASE 
      WHEN ZZ_CUSTTYPE IN ('F','M','R') THEN 1 
      WHEN ZZ_CUSTTYPE IN ('X','Y','Z') THEN -1 
      ELSE 0 
    END AS CAL_FS_UNITS,
    CASE 
      WHEN ZZ_RX_CNT_GE84_NS = '' THEN 0 
      ELSE CAST(ZZ_RX_CNT_GE84_NS AS INT64) 
    END AS CAL_RX_CNT_GE84_NS,
    CASE 
      WHEN ZZ_RX_CNT_GE84_RE = '' THEN 0 
      ELSE CAST(ZZ_RX_CNT_GE84_RE AS INT64) 
    END AS CAL_RX_CNT_GE84_RE,
    CASE 
      WHEN ZZ_RX_CNT_NS = '' THEN 0 
      ELSE CAST(ZZ_RX_CNT_NS AS INT64) 
    END AS CAL_RX_CNT_NS,
    CASE 
      WHEN ZZ_RX_CNT_REFILL = '' THEN 0 
      ELSE CAST(ZZ_RX_CNT_REFILL AS INT64) 
    END AS CAL_RX_CNT_RE,
    CASE 
      WHEN WORKSTATIONID = '0000000555' THEN 
        CASE 
          WHEN ZZ_CUSTTYPE IN ('C') THEN 1 
          WHEN ZZ_CUSTTYPE IN ('W') THEN -1 
          ELSE 0 
        END 
      ELSE 0 
    END AS CAL_CVD_UNITS
  FROM SCRIPTS_WITH_CURRENCY
),

-- =====================================================================
-- CTE 23: COVID_SALES_BASE
-- Logic: COVID-related sales transactions (ITEMID = 'A01-433556')
-- Source: CV_BASE_TLOGF_BASE
-- Filters: ITEMID = 'A01-433556'
-- =====================================================================
COVID_SALES_BASE AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    SALESAMOUNT AS CVD_AMOUNT,
    RETAILTYPECODE,
    TRANSCURRENCY,
    ZZ_UPD_TIMESTAMP AS CVD_UPD_TIMESTAMP,
    ITEMID
  FROM CV_BASE_TLOGF_BASE
  WHERE ITEMID = 'A01-433556'
),

-- =====================================================================
-- CTE 24: RX_RETAIL_TYPES_COVID
-- Logic: COVID-specific pharmacy retail type parameters
-- Source: CV_BASE_PARAMETERS
-- Filters: PARAM_NAME = 'RX_RETAIL_TYPE_CODE_COVID'
-- =====================================================================
RX_RETAIL_TYPES_COVID AS (
  SELECT
    PARAM_NAME,
    LOW_CHAR
  FROM CV_BASE_PARAMETERS
  WHERE PARAM_NAME = 'RX_RETAIL_TYPE_CODE_COVID'
),

-- =====================================================================
-- CTE 25: COVID_SALES
-- Logic: COVID sales filtered by retail type parameters
-- Source: COVID_SALES_BASE
-- Join: INNER JOIN RX_RETAIL_TYPES_COVID on RETAILTYPECODE
-- =====================================================================
COVID_SALES AS (
  SELECT
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    l.CVD_AMOUNT,
    l.RETAILTYPECODE,
    l.TRANSCURRENCY,
    l.CVD_UPD_TIMESTAMP
  FROM COVID_SALES_BASE l
  INNER JOIN RX_RETAIL_TYPES_COVID r
    ON l.RETAILTYPECODE = r.LOW_CHAR
),

-- =====================================================================
-- CTE 26: FLASH_SALES_UNION
-- Logic: Union all flash sales components (scripts, FS sales, employee discounts, RX sales, FS discounts, COVID sales)
-- Source: SCRIPT_KPIS, FS_SALES, EMP_DISCOUNT, RX_SALES, FS_DISCOUNT, COVID_SALES
-- =====================================================================
FLASH_SALES_UNION AS (
  SELECT
    ZZ_RX_CNT_NS,
    ZZ_RX_CNT_REFILL,
    ZZ_RX_CNT_GE84_NS,
    ZZ_RX_CNT_GE84_RE,
    ZZ_RX_MCRX_GE84_NS,
    ZZ_RX_MCRX_GE84_RE,
    CAL_FS_UNITS,
    CAL_RX_CNT_GE84_NS AS CAL_RX_CNT_GE84_NS_CALC,
    CAL_RX_CNT_GE84_RE AS CAL_RX_CNT_GE84_RE_CALC,
    CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
    CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
    CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
    CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAL_RX_CNT_NS AS CAL_RX_CNT_NS_CALC,
    CAL_RX_CNT_RE AS CAL_RX_CNT_RE_CALC,
    CURRENCY AS TRANSCURRENCY,
    CAST(NULL AS INT64) AS FS_UPD_TIMESTAMP,
    CAST(NULL AS INT64) AS RX_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
    CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
    CAL_CVD_UNITS
  FROM SCRIPT_KPIS

  UNION ALL

  SELECT
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    FS_SALESAMOUNT,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    TRANSCURRENCY,
    FS_UPD_TIMESTAMP,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    FS_UPD_TIMESTAMP,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS INT64)
  FROM FS_SALES

  UNION ALL

  SELECT
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS FLOAT64),
    EMP_REDUCTIONAMOUNT,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    TRANSCURRENCY,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    EMP_DISC_UPD_TIMESTAMP,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS INT64)
  FROM EMP_DISCOUNT

  UNION ALL

  SELECT
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    RX_SALESAMOUNT,
    CAST(NULL AS FLOAT64),
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    TRANSCURRENCY,
    CAST(NULL AS INT64),
    RX_UPD_TIMESTAMP,
    CAST(NULL AS INT64),
    RX_UPD_TIMESTAMP,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS INT64)
  FROM RX_SALES

  UNION ALL

  SELECT
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    REDUCTIONAMOUNT,
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    TRANSCURRENCY,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    FS_DISC_UPD_TIMESTAMP,
    CAST(NULL AS FLOAT64),
    CAST(NULL AS INT64)
  FROM FS_DISCOUNT

  UNION ALL

  SELECT
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    CAST(NULL AS FLOAT64),
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    TRANSCURRENCY,
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CAST(NULL AS INT64),
    CVD_UPD_TIMESTAMP,
    CVD_AMOUNT,
    CAST(NULL AS INT64)
  FROM COVID_SALES
),

-- =====================================================================
-- CTE 27: FLASH_SALES_AGGREGATED
-- Logic: Aggregate flash sales by store, date, currency, and timestamp
-- Source: FLASH_SALES_UNION
-- Aggregation: SUM sales amounts and counts, MAX timestamps, GROUP BY MANDT, RETAILSTOREID, BUSINESSDAYDATE, TRANSCURRENCY, ZZ_UPD_TIMESTAMP
-- =====================================================================
FLASH_SALES_AGGREGATED AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    BUSINESSDAYDATE,
    SUM(FS_SALESAMOUNT) AS FS_SALESAMOUNT,
    SUM(REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
    SUM(RX_SALESAMOUNT) AS RX_SALESAMOUNT,
    COUNT(ZZ_RX_CNT_NS) AS ZZ_RX_CNT_NS,
    COUNT(ZZ_RX_CNT_REFILL) AS ZZ_RX_CNT_REFILL,
    COUNT(ZZ_RX_CNT_GE84_NS) AS ZZ_RX_CNT_GE84_NS,
    COUNT(ZZ_RX_CNT_GE84_RE) AS ZZ_RX_CNT_GE84_RE,
    COUNT(ZZ_RX_MCRX_GE84_NS) AS ZZ_RX_MCRX_GE84_NS,
    COUNT(ZZ_RX_MCRX_GE84_RE) AS ZZ_RX_MCRX_GE84_RE,
    SUM(CAL_FS_UNITS) AS CAL_FS_UNITS,
    SUM(EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
    SUM(CAL_RX_CNT_GE84_NS_CALC) AS CAL_RX_CNT_GE84_NS,
    SUM(CAL_RX_CNT_GE84_RE_CALC) AS CAL_RX_CNT_GE84_RE,
    SUM(CAL_RX_CNT_NS_CALC) AS CAL_RX_CNT_NS,
    SUM(CAL_RX_CNT_RE_CALC) AS CAL_RX_CNT_RE,
    TRANSCURRENCY,
    MAX(FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
    MAX(RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
    MAX(SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    SUM(CVD_AMOUNT) AS CVD_AMOUNT,
    SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS
  FROM FLASH_SALES_UNION
  GROUP BY 
    MANDT, 
    RETAILSTOREID, 
    BUSINESSDAYDATE, 
    TRANSCURRENCY, 
    ZZ_UPD_TIMESTAMP
),

-- =====================================================================
-- CTE 28: CV_COMP_FLASH_SALES_VT_CAR
-- Logic: Join NAVIX with aggregated flash sales (CV_BASE_FIN_FLASH_SALES_CAR layer)
-- Source: NAVIX_FLASH, FLASH_SALES_AGGREGATED
-- Join: INNER JOIN on MANDT, RETAILSTOREID, BUSINESSDAYDATE
-- =====================================================================
CV_COMP_FLASH_SALES_VT_CAR AS (
  SELECT
    l.MANDT,
    l.RETAILSTOREID,
    l.BUSINESSDAYDATE,
    r.FS_SALESAMOUNT,
    r.REDUCTIONAMOUNT,
    r.RX_SALESAMOUNT,
    r.ZZ_RX_CNT_NS,
    r.ZZ_RX_CNT_REFILL,
    r.ZZ_RX_CNT_GE84_NS,
    r.ZZ_RX_CNT_GE84_RE,
    r.ZZ_RX_MCRX_GE84_NS,
    r.ZZ_RX_MCRX_GE84_RE,
    r.CAL_FS_UNITS,
    r.EMP_REDUCTIONAMOUNT,
    r.CAL_RX_CNT_GE84_NS AS CAL_RX_CNT_GE84_NS_FINAL,
    r.CAL_RX_CNT_GE84_RE AS CAL_RX_CNT_GE84_RE_FINAL,
    r.CAL_RX_CNT_NS AS CAL_RX_CNT_NS_FINAL,
    r.CAL_RX_CNT_RE AS CAL_RX_CNT_RE_FINAL,
    r.TRANSCURRENCY,
    r.RX_UPD_TIMESTAMP,
    r.FS_UPD_TIMESTAMP,
    r.SCRIPTS_UPD_TIMESTAMP,
    r.ZZ_UPD_TIMESTAMP,
    r.CVD_AMOUNT,
    r.CAL_CVD_UNITS
  FROM NAVIX_FLASH l
  INNER JOIN FLASH_SALES_AGGREGATED r
    ON l.MANDT = r.MANDT
    AND l.RETAILSTOREID = r.RETAILSTOREID
    AND l.BUSINESSDAYDATE = r.BUSINESSDAYDATE
),

-- =====================================================================
-- CTE 29: FLASH_SALES_VT_CAR_FILTERED
-- Logic: Filter flash sales by update timestamp and week ending date range, calculate week ending date
-- Source: CV_COMP_FLASH_SALES_VT_CAR
-- Filters: ZZ_UPD_TIMESTAMP >= @v_update_timestamp_from AND <= @v_update_timestamp_to, RETAILSTOREID range exclusion, BUSINESSDAYDATE >= @v_week_ending_from_date AND <= @v_week_ending_to_date
-- Calculation: CAL_WEEK_ENDING_DATE (Saturday of the week)
-- =====================================================================
FLASH_SALES_VT_CAR_FILTERED AS (
  SELECT
    MANDT,
    BUSINESSDAYDATE,
    FS_SALESAMOUNT,
    REDUCTIONAMOUNT,
    RX_SALESAMOUNT,
    CAL_FS_UNITS,
    EMP_REDUCTIONAMOUNT,
    CAL_RX_CNT_GE84_NS_FINAL AS CAL_RX_CNT_GE84_NS,
    CAL_RX_CNT_GE84_RE_FINAL AS CAL_RX_CNT_GE84_RE,
    RETAILSTOREID,
    CAL_RX_CNT_NS_FINAL AS CAL_RX_CNT_NS,
    CAL_RX_CNT_RE_FINAL AS CAL_RX_CNT_RE,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    TRANSCURRENCY,
    CVD_AMOUNT,
    CAL_CVD_UNITS,
    REPLACE(
      FORMAT_DATE('%Y%m%d',
        DATE_ADD(
          SAFE_CAST(BUSINESSDAYDATE AS DATE),
          INTERVAL (5 - (CASE 
            WHEN EXTRACT(DAYOFWEEK FROM SAFE_CAST(BUSINESSDAYDATE AS DATE)) = 7 
            THEN -1 
            ELSE EXTRACT(DAYOFWEEK FROM SAFE_CAST(BUSINESSDAYDATE AS DATE)) 
          END)) DAY
        )
      ),
      '-', ''
    ) AS CAL_WEEK_ENDING_DATE
  FROM CV_COMP_FLASH_SALES_VT_CAR
  WHERE
    ZZ_UPD_TIMESTAMP >= @v_update_timestamp_from
    AND ZZ_UPD_TIMESTAMP <= @v_update_timestamp_to
    AND (RETAILSTOREID < '0000020000' OR RETAILSTOREID > '0000024999')
    AND (BUSINESSDAYDATE >= @v_week_ending_from_date AND BUSINESSDAYDATE <= @v_week_ending_to_date)
),

-- =====================================================================
-- CTE 30: FLASH_WITH_WEEK
-- Logic: Join flash sales with calendar week dimension
-- Source: FLASH_SALES_VT_CAR_FILTERED, CV_BASE_MD_RCALWEEK_S4
-- Join: LEFT JOIN on CAL_WEEK_ENDING_DATE = ZRWENDDATE
-- =====================================================================
FLASH_WITH_WEEK AS (
  SELECT
    RC.ZZWEEK,
    RC.ZRYEAR,
    RC.ZRPERIOD,
    RC.ZRYRP,
    RC.ZRWENDDATE,
    RC.ZRWSTRTDATE,
    F.MANDT,
    F.BUSINESSDAYDATE,
    F.FS_SALESAMOUNT,
    F.REDUCTIONAMOUNT,
    F.RX_SALESAMOUNT,
    F.CAL_FS_UNITS,
    F.EMP_REDUCTIONAMOUNT,
    F.CAL_RX_CNT_GE84_NS,
    F.CAL_RX_CNT_GE84_RE,
    F.CAL_WEEK_ENDING_DATE,
    F.CAL_RX_CNT_NS,
    F.CAL_RX_CNT_RE,
    F.RETAILSTOREID AS RETAILSTOREID_CAR,
    F.RX_UPD_TIMESTAMP,
    F.FS_UPD_TIMESTAMP,
    F.SCRIPTS_UPD_TIMESTAMP,
    F.ZZ_UPD_TIMESTAMP,
    F.TRANSCURRENCY,
    F.CVD_AMOUNT,
    F.CAL_CVD_UNITS
  FROM FLASH_SALES_VT_CAR_FILTERED F
  LEFT JOIN CV_BASE_MD_RCALWEEK_S4 RC
    ON F.CAL_WEEK_ENDING_DATE = RC.ZRWENDDATE
),

-- =====================================================================
-- CTE 31: STORE_ATTR
-- Logic: Store master attributes from CV_BASE_MD_SRPACT_S4
-- Source: PROJECT.DATASET.CV_BASE_MD_SRPACT_S4
-- =====================================================================
STORE_ATTR AS (
  SELECT
    MANDT,
    STRNUM,
    PRCTR,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    CITY,
    STATE,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    AREA_CODE,
    AREA_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM
    `PROJECT.DATASET.CV_BASE_MD_SRPACT_S4`
),

-- =====================================================================
-- CTE 32: FLASH_WITH_STORE
-- Logic: Join flash sales with store attributes
-- Source: FLASH_WITH_WEEK, STORE_ATTR
-- Join: LEFT JOIN on RETAILSTOREID_CAR = STRNUM
-- =====================================================================
FLASH_WITH_STORE AS (
  SELECT
    S.PRCTR,
    S.EMERG_MKT_IND,
    S.REP_MKT_CODE,
    S.REP_MKT_DESC,
    S.DIVISION_CODE,
    S.DIVISION_DESC,
    S.REGION_CODE,
    S.REGION_DESC,
    S.DISTRICT_CODE,
    S.DISTRICT_DESC,
    S.CITY,
    S.STATE,
    S.FS_OPEN_DAT,
    S.RX_OPEN_DAT,
    W.CAL_RX_CNT_GE84_RE,
    W.CAL_RX_CNT_GE84_NS,
    W.EMP_REDUCTIONAMOUNT,
    W.CAL_FS_UNITS,
    W.RX_SALESAMOUNT,
    W.REDUCTIONAMOUNT,
    W.FS_SALESAMOUNT,
    W.BUSINESSDAYDATE,
    W.MANDT,
    W.ZZWEEK,
    W.ZRYEAR,
    W.ZRPERIOD,
    W.ZRYRP,
    W.CAL_WEEK_ENDING_DATE,
    S.STRNUM AS RETAILSTOREID,
    W.CAL_RX_CNT_NS,
    W.CAL_RX_CNT_RE,
    W.ZRWENDDATE,
    W.ZRWSTRTDATE,
    W.RX_UPD_TIMESTAMP,
    W.FS_UPD_TIMESTAMP,
    W.SCRIPTS_UPD_TIMESTAMP,
    W.ZZ_UPD_TIMESTAMP,
    W.TRANSCURRENCY,
    S.AREA_CODE,
    S.AREA_DESC,
    W.CVD_AMOUNT,
    W.CAL_CVD_UNITS,
    S.RX_DIVISION_CODE,
    S.RX_AREA_CODE,
    S.RX_REGION_CODE,
    S.RX_DISTRICT_CODE
  FROM FLASH_WITH_WEEK W
  LEFT JOIN STORE_ATTR S
    ON W.RETAILSTOREID_CAR = S.STRNUM
),

-- =====================================================================
-- CTE 33: HIERARCHY
-- Logic: Hierarchy nodes for profit center filtering
-- Source: PROJECT.DATASET.CV_BASE_MD_HRRP_NODE_S4
-- Filters: PARNODE contains 'CORE_RET', HRYVALTO = '99991231'
-- =====================================================================
HIERARCHY AS (
  SELECT
    PARNODE,
    HRYVALTO,
    MANDT,
    NODEVALUE
  FROM
    `PROJECT.DATASET.CV_BASE_MD_HRRP_NODE_S4`
  WHERE
    REGEXP_CONTAINS(PARNODE, r'CORE_RET') 
    AND HRYVALTO = '99991231'
),

-- =====================================================================
-- CTE 34: FLASH_WITH_HIERARCHY
-- Logic: Filter flash sales by hierarchy nodes
-- Source: FLASH_WITH_STORE, HIERARCHY
-- Join: INNER JOIN on PRCTR = NODEVALUE
-- =====================================================================
FLASH_WITH_HIERARCHY AS (
  SELECT
    J6.*,
    H.NODEVALUE AS JOIN_NODEVALUE_PRCTR
  FROM FLASH_WITH_STORE J6
  INNER JOIN HIERARCHY H
    ON J6.PRCTR = H.NODEVALUE
),

-- =====================================================================
-- CTE 35: COMP_FLAG
-- Logic: Comparable store flags by week
-- Source: PROJECT.DATASET.CV_BASE_MD_COMPFL_S4
-- Filters: COMP_VER = @ip_version
-- =====================================================================
COMP_FLAG AS (
  SELECT
    MANDT,
    PRCTR,
    STRNUM,
    COMP_VER,
    FS_COMP_WK,
    RX_COMP_WK,
    ZWEEK
  FROM
    `PROJECT.DATASET.CV_BASE_MD_COMPFL_S4`
  WHERE
    COMP_VER = @ip_version
),

-- =====================================================================
-- CTE 36: FLASH_WITH_COMP
-- Logic: Join flash sales with comparable store flags
-- Source: FLASH_WITH_HIERARCHY, COMP_FLAG
-- Join: LEFT JOIN on PRCTR and ZZWEEK = ZWEEK
-- =====================================================================
FLASH_WITH_COMP AS (
  SELECT
    J3.*,
    CF.FS_COMP_WK,
    CF.RX_COMP_WK
  FROM FLASH_WITH_HIERARCHY J3
  LEFT JOIN COMP_FLAG CF
    ON J3.PRCTR = CF.PRCTR 
    AND J3.ZZWEEK = CF.ZWEEK
),

-- =====================================================================
-- CTE 37: CALCULATIONS
-- Logic: Calculate scripts 90AS3, comp flag, and week number
-- Source: FLASH_WITH_COMP
-- Calculation: CAL_SCRIPTS_90AS3, CAL_COMP_FLAG, CAL_WEEK_NUMBER
-- =====================================================================
CALCULATIONS AS (
  SELECT
    CAL_RX_CNT_RE,
    CAL_RX_CNT_NS,
    CAL_RX_CNT_GE84_RE,
    CAL_RX_CNT_GE84_NS,
    EMP_REDUCTIONAMOUNT,
    CAL_FS_UNITS,
    RX_SALESAMOUNT,
    REDUCTIONAMOUNT,
    FS_SALESAMOUNT,
    REP_MKT_DESC,
    REP_MKT_CODE,
    EMERG_MKT_IND,
    RX_COMP_WK,
    FS_COMP_WK,
    CAL_WEEK_ENDING_DATE,
    ZRYRP,
    ZRPERIOD,
    ZRYEAR,
    ZZWEEK,
    BUSINESSDAYDATE,
    PRCTR,
    RETAILSTOREID,
    MANDT,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CITY,
    STATE,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    CVD_AMOUNT,
    CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE,
    CAL_RX_CNT_NS + CAL_RX_CNT_RE + (CAL_RX_CNT_GE84_NS + CAL_RX_CNT_GE84_RE) * 2 AS CAL_SCRIPTS_90AS3,
    CASE
      WHEN (FS_COMP_WK IS NULL OR RX_COMP_WK IS NULL) THEN '0'
      ELSE CAST(GREATEST(CAST(FS_COMP_WK AS STRING), CAST(RX_COMP_WK AS STRING)) AS STRING)
    END AS CAL_COMP_FLAG,
    RIGHT(CAST(ZZWEEK AS STRING), 2) AS CAL_WEEK_NUMBER
  FROM FLASH_WITH_COMP
),

-- =====================================================================
-- CTE 38: EMPLOYEE_DISCOUNT
-- Logic: Aggregate employee discounts to create comp/non-comp pseudo stores
-- Source: CALCULATIONS
-- Aggregation: SUM EMP_REDUCTIONAMOUNT, MAX timestamps, GROUP BY all dimensions except PRCTR
-- Calculation: CAL_PRCTR based on CAL_COMP_FLAG
-- =====================================================================
EMPLOYEE_DISCOUNT AS (
  SELECT
    SUM(EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
    ZRYRP,
    ZRPERIOD,
    ZRYEAR,
    ZZWEEK,
    BUSINESSDAYDATE,
    CAL_WEEK_ENDING_DATE,
    CAL_COMP_FLAG,
    CAL_WEEK_NUMBER,
    MANDT,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CITY,
    STATE,
    DISTRICT_CODE,
    DISTRICT_DESC,
    REGION_CODE,
    REGION_DESC,
    RX_COMP_WK,
    FS_COMP_WK,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    PRCTR AS PRCTR_ORG,
    MAX(RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
    MAX(FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
    MAX(SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE,
    CASE
      WHEN CAL_COMP_FLAG = '1' THEN '0000562075'
      WHEN CAL_COMP_FLAG = '0' THEN '0000562076'
      ELSE NULL
    END AS CAL_PRCTR
  FROM CALCULATIONS
  GROUP BY
    ZRYRP, ZRPERIOD, ZRYEAR, ZZWEEK, BUSINESSDAYDATE, CAL_WEEK_ENDING_DATE, 
    CAL_COMP_FLAG, CAL_WEEK_NUMBER, MANDT, ZRWENDDATE, ZRWSTRTDATE, CITY, 
    STATE, DISTRICT_CODE, DISTRICT_DESC, REGION_CODE, REGION_DESC, RX_COMP_WK, 
    FS_COMP_WK, FS_OPEN_DAT, RX_OPEN_DAT, PRCTR, ZZ_UPD_TIMESTAMP, TRANSCURRENCY, 
    AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, 
    RX_DISTRICT_CODE
),

-- =====================================================================
-- CTE 39: COMP_NONCOMP_STORE_ATTR
-- Logic: Store attributes for comp/non-comp pseudo stores
-- Source: STORE_ATTR
-- Filters: PRCTR IN ('0000562075', '0000562076')
-- =====================================================================
COMP_NONCOMP_STORE_ATTR AS (
  SELECT
    MANDT,
    STRNUM,
    PRCTR,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    CITY,
    STATE,
    AREA_CODE,
    AREA_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM STORE_ATTR
  WHERE PRCTR IN ('0000562075', '0000562076')
),

-- =====================================================================
-- CTE 40: EMP_DISC_WITH_STORE
-- Logic: Join employee discounts with comp/non-comp store attributes
-- Source: EMPLOYEE_DISCOUNT, COMP_NONCOMP_STORE_ATTR
-- Join: LEFT JOIN on CAL_PRCTR = PRCTR
-- =====================================================================
EMP_DISC_WITH_STORE AS (
  SELECT
    ED.MANDT,
    ED.CAL_PRCTR AS PRCTR,
    ED.BUSINESSDAYDATE,
    ED.ZZWEEK,
    ED.ZRYEAR,
    ED.ZRPERIOD,
    ED.ZRYRP,
    ED.ZRWENDDATE,
    ED.ZRWSTRTDATE,
    ED.CAL_WEEK_NUMBER,
    ED.EMP_REDUCTIONAMOUNT,
    CSA.EMERG_MKT_IND,
    CSA.REP_MKT_CODE,
    CSA.REP_MKT_DESC,
    CSA.DIVISION_CODE,
    CSA.DIVISION_DESC,
    CSA.REGION_CODE,
    CSA.REGION_DESC,
    CSA.DISTRICT_CODE,
    CSA.DISTRICT_DESC,
    CSA.CITY,
    CSA.STATE,
    ED.CAL_COMP_FLAG,
    ED.RX_COMP_WK,
    ED.FS_COMP_WK,
    CSA.STRNUM,
    ED.CAL_WEEK_ENDING_DATE,
    ED.FS_OPEN_DAT,
    ED.RX_OPEN_DAT,
    ED.RX_UPD_TIMESTAMP,
    ED.FS_UPD_TIMESTAMP,
    ED.SCRIPTS_UPD_TIMESTAMP,
    ED.ZZ_UPD_TIMESTAMP,
    ED.TRANSCURRENCY,
    CSA.AREA_CODE,
    CSA.AREA_DESC,
    CSA.RX_DIVISION_CODE,
    CSA.RX_AREA_CODE,
    CSA.RX_REGION_CODE,
    CSA.RX_DISTRICT_CODE
  FROM EMPLOYEE_DISCOUNT ED
  LEFT JOIN COMP_NONCOMP_STORE_ATTR CSA
    ON ED.CAL_PRCTR = CSA.PRCTR
),

-- =====================================================================
-- CTE 41: UNION_CALCULATIONS_EMP
-- Logic: Union regular calculations with employee discount pseudo stores
-- Source: CALCULATIONS, EMP_DISC_WITH_STORE
-- =====================================================================
UNION_CALCULATIONS_EMP AS (
  SELECT
    RETAILSTOREID,
    CAL_WEEK_ENDING_DATE,
    FS_COMP_WK,
    RX_COMP_WK,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CAL_COMP_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    FS_SALESAMOUNT,
    REDUCTIONAMOUNT,
    RX_SALESAMOUNT,
    CAL_FS_UNITS,
    CAL_RX_CNT_GE84_NS,
    CAL_RX_CNT_GE84_RE,
    CAL_SCRIPTS_90AS3,
    CAL_RX_CNT_NS,
    CAL_RX_CNT_RE,
    MANDT,
    PRCTR,
    BUSINESSDAYDATE,
    ZZWEEK,
    ZRYEAR,
    ZRPERIOD,
    ZRYRP,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    CVD_AMOUNT,
    CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM CALCULATIONS

  UNION ALL

  SELECT
    STRNUM AS RETAILSTOREID,
    CAL_WEEK_ENDING_DATE,
    FS_COMP_WK,
    RX_COMP_WK,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CAL_COMP_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
    CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
    CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
    CAST(NULL AS INT64) AS CAL_FS_UNITS,
    CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
    CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
    CAST(NULL AS INT64) AS CAL_SCRIPTS_90AS3,
    CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
    CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
    MANDT,
    PRCTR,
    BUSINESSDAYDATE,
    ZZWEEK,
    ZRYEAR,
    ZRPERIOD,
    ZRYRP,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    EMP_REDUCTIONAMOUNT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
    CAST(NULL AS INT64) AS CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM EMP_DISC_WITH_STORE
),

-- =====================================================================
-- CTE 42: PROFIT_CENTER_TEXT
-- Logic: Profit center descriptions
-- Source: PROJECT.DATASET.CV_BASE_MD_CEPCT_S4
-- =====================================================================
PROFIT_CENTER_TEXT AS (
  SELECT
    MANDT,
    PRCTR,
    LTEXT AS PROFIT_CENTER_TEXT
  FROM
    `PROJECT.DATASET.CV_BASE_MD_CEPCT_S4`
),

-- =====================================================================
-- CTE 43: CV_COMP_FIN_FLASH_OUTPUT
-- Logic: Join union with profit center text (CV_COMP_FIN_FLASH output)
-- Source: UNION_CALCULATIONS_EMP, PROFIT_CENTER_TEXT
-- Join: LEFT JOIN on PRCTR
-- =====================================================================
CV_COMP_FIN_FLASH_OUTPUT AS (
  SELECT
    U1.*,
    PCT.PROFIT_CENTER_TEXT
  FROM UNION_CALCULATIONS_EMP U1
  LEFT JOIN PROFIT_CENTER_TEXT PCT
    ON U1.PRCTR = PCT.PRCTR
),

-- =====================================================================
-- CTE 44: TBL_WSS_FLASH_SALES_INSERT
-- Logic: Stored procedure STP_WSS_FLASH_SALES INSERT SELECT - prepare data for TBL_WSS_FLASH_SALES
-- Source: CV_COMP_FIN_FLASH_OUTPUT
-- Calculation: SNAPSHOT_TIMESTAMP = CURRENT_TIMESTAMP(), CREATED_BY = SESSION_USER()
-- =====================================================================
TBL_WSS_FLASH_SALES_INSERT AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    PRCTR,
    BUSINESSDAYDATE,
    ZZWEEK,
    ZRYEAR,
    ZRPERIOD,
    ZRYRP,
    CAL_WEEK_ENDING_DATE,
    FS_COMP_WK,
    RX_COMP_WK,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CAL_COMP_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    FS_SALESAMOUNT,
    REDUCTIONAMOUNT,
    RX_SALESAMOUNT,
    CAL_FS_UNITS,
    CAL_RX_CNT_GE84_NS,
    CAL_RX_CNT_GE84_RE,
    CAL_SCRIPTS_90AS3,
    CAL_RX_CNT_NS,
    CAL_RX_CNT_RE,
    EMP_REDUCTIONAMOUNT,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    ZZ_UPD_TIMESTAMP,
    CURRENT_TIMESTAMP() AS SNAPSHOT_TIMESTAMP,
    SESSION_USER() AS CREATED_BY,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    CVD_AMOUNT,
    CAL_CVD_UNITS
  FROM CV_COMP_FIN_FLASH_OUTPUT
),

-- =====================================================================
-- CTE 45: CV_COMP_FIN_FLASH_STATIC
-- Logic: CV_COMP_FIN_FLASH_STATIC reads from TBL_WSS_FLASH_SALES and aggregates
-- Source: TBL_WSS_FLASH_SALES_INSERT (representing the table)
-- Aggregation: SUM sales amounts and counts, MAX timestamps, GROUP BY all dimensions
-- =====================================================================
CV_COMP_FIN_FLASH_STATIC AS (
  SELECT
    MANDT,
    RETAILSTOREID,
    PRCTR,
    BUSINESSDAYDATE,
    ZZWEEK,
    ZRYEAR,
    ZRPERIOD,
    ZRYRP,
    CAL_WEEK_ENDING_DATE,
    FS_COMP_WK,
    RX_COMP_WK,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CAL_COMP_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    ZRWENDDATE,
    ZRWSTRTDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    ZZ_UPD_TIMESTAMP,
    SNAPSHOT_TIMESTAMP,
    CREATED_BY,
    TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE,
    SUM(FS_SALESAMOUNT) AS FS_SALESAMOUNT,
    SUM(REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
    SUM(RX_SALESAMOUNT) AS RX_SALESAMOUNT,
    SUM(CAL_FS_UNITS) AS CAL_FS_UNITS,
    SUM(CAL_RX_CNT_GE84_NS) AS CAL_RX_CNT_GE84_NS,
    SUM(CAL_RX_CNT_GE84_RE) AS CAL_RX_CNT_GE84_RE,
    SUM(CAL_SCRIPTS_90AS3) AS CAL_SCRIPTS_90AS3,
    SUM(CAL_RX_CNT_NS) AS CAL_RX_CNT_NS,
    SUM(CAL_RX_CNT_RE) AS CAL_RX_CNT_RE,
    SUM(EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
    MAX(RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
    MAX(FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
    MAX(SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
    SUM(CVD_AMOUNT) AS CVD_AMOUNT,
    SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS
  FROM TBL_WSS_FLASH_SALES_INSERT
  GROUP BY
    MANDT, RETAILSTOREID, PRCTR, BUSINESSDAYDATE, ZZWEEK, ZRYEAR, ZRPERIOD, 
    ZRYRP, CAL_WEEK_ENDING_DATE, FS_COMP_WK, RX_COMP_WK, EMERG_MKT_IND, 
    REP_MKT_CODE, REP_MKT_DESC, CAL_COMP_FLAG, DIVISION_CODE, DIVISION_DESC, 
    REGION_CODE, REGION_DESC, DISTRICT_CODE, DISTRICT_DESC, ZRWENDDATE, 
    ZRWSTRTDATE, CAL_WEEK_NUMBER, CITY, STATE, PROFIT_CENTER_TEXT, FS_OPEN_DAT, 
    RX_OPEN_DAT, ZZ_UPD_TIMESTAMP, SNAPSHOT_TIMESTAMP, CREATED_BY, TRANSCURRENCY, 
    AREA_CODE, AREA_DESC, RX_DIVISION_CODE, RX_AREA_CODE, RX_REGION_CODE, 
    RX_DISTRICT_CODE
),

-- =====================================================================
-- CTE 46: FLASH_COMBINED
-- Logic: CV_COMP_FIN_FLASH_COMBINED_STATIC reads from CV_COMP_FIN_FLASH_STATIC
-- Source: CV_COMP_FIN_FLASH_STATIC
-- =====================================================================
FLASH_COMBINED AS (
  SELECT
    MANDT,
    PRCTR,
    ZZWEEK,
    CAL_COMP_FLAG,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    RX_SALESAMOUNT,
    CAL_SCRIPTS_90AS3,
    EMP_REDUCTIONAMOUNT,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    RETAILSTOREID,
    ZZWEEK AS EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    FS_SALESAMOUNT,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_UPD_TIMESTAMP,
    FS_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    REDUCTIONAMOUNT,
    TRANSCURRENCY AS FLASH_TRANSCURRENCY,
    AREA_CODE,
    AREA_DESC,
    CVD_AMOUNT,
    CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM CV_COMP_FIN_FLASH_STATIC
),

-- =====================================================================
-- CTE 47: FS_BUDGET
-- Logic: Front store budget data
-- Source: PROJECT.DATASET.CV_COMP_FIN_BUDGET_STATIC
-- Filters: FS_RX_FLAG = 'FS'
-- =====================================================================
FS_BUDGET AS (
  SELECT
    MANDT,
    FISCPER,
    _BIC_ZIO_SWEEK,
    _B631_S_AMOUNT,
    _B631_S_PROFTCTR,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    COMP_FLAG AS BUDGET_COMP_FLAG,
    FS_RX_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    REGION_CODE,
    REGION_DESC,
    EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    CURRENCY AS FS_BUDGET_CURRENCY,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    FIN_BUD_CUBE,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_FIN_BUDGET_STATIC`
  WHERE FS_RX_FLAG = 'FS'
),

-- =====================================================================
-- CTE 48: SKF_BUDGET
-- Logic: Script key figure budget data
-- Source: PROJECT.DATASET.CV_COMP_SKF_BUDGET_STATIC
-- =====================================================================
SKF_BUDGET AS (
  SELECT
    MANDT,
    _B631_S_PROFTCTR,
    _BIC_ZIO_SWEEK,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    _BIC_ZIO_SKFQ,
    RX_COMP_WK,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    REGION_CODE,
    REGION_DESC,
    STRNUM,
    CAL_WEEK_NUMBER,
    ZRWENDDATE,
    EOUBGB4I,
    CITY,
    STATE,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    SKF_BUD_CUBE,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_SKF_BUDGET_STATIC`
),

-- =====================================================================
-- CTE 49: FORECAST_MJE
-- Logic: Forecast and manual journal entry data
-- Source: PROJECT.DATASET.CV_COMP_FORECAST_MJE_STATIC
-- =====================================================================
FORECAST_MJE AS (
  SELECT
    MANDT,
    _BIC_ZIO_SWEEK,
    PRCTR AS _B631_S_PROFTCTR,
    FS_RX_FLAG,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    COMP_FLAG,
    FIN_FCST_AMOUNT AS _B631_S_AMOUNT,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    FIN_FORECAST_CURRENCY AS FORECAST_CURRENCY,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    SKF_FCST_QTY,
    CAL_DATA_CATEGORY1,
    CAL_DATA_CATEGORY2,
    CAL_SOURCE,
    CAL_COMP_FLAG_DESC,
    CAL_EMERG_MKT_IND,
    FS_RX_FLAG_EXT,
    SBT,
    SKF_MJE_QTY,
    CAL_FS_SALES_MJE,
    CAL_RX_SALES_MJE,
    AREA_CODE,
    AREA_DESC,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_FORECAST_MJE_STATIC`
),

-- =====================================================================
-- CTE 50: FIN_LY
-- Logic: Financial last year actual data
-- Source: PROJECT.DATASET.CV_COMP_FIN_ACTUAL_STATIC
-- =====================================================================
FIN_LY AS (
  SELECT
    MANDT,
    _BIC_ZIO_SWEEK,
    _B631_S_PROFTCTR,
    FS_RX_FLAG,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    COMP_FLAG,
    _B631_S_AMOUNT,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    CITY,
    STATE,
    EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CURRENCY AS FIN_LY_CURRENCY,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    CAL_WEEK,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_FIN_ACTUAL_STATIC`
),

-- =====================================================================
-- CTE 51: SKF_LY
-- Logic: Script key figure last year actual data
-- Source: PROJECT.DATASET.CV_COMP_SKF_ACTUAL_STATIC
-- =====================================================================
SKF_LY AS (
  SELECT
    MANDT,
    _BIC_ZIO_SWEEK,
    _B631_S_PROFTCTR,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    RX_COMP_WK,
    _BIC_ZIO_SKFQ,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    CITY,
    STATE,
    CAL_WEEK_NUMBER,
    EOUBGB4I,
    ZRWENDDATE,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    CAL_WEEK,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_SKF_ACTUAL_STATIC`
),

-- =====================================================================
-- CTE 52: RX_BUDGET
-- Logic: Pharmacy budget data
-- Source: PROJECT.DATASET.CV_COMP_FIN_BUDGET_STATIC
-- Filters: _BIC_ZWWPC_PA1 = 'RXGENRL', _B631_S_AMOUNT != '0'
-- =====================================================================
RX_BUDGET AS (
  SELECT
    MANDT,
    _BIC_ZWWPC_PA1,
    _B631_S_PROFTCTR,
    FISCPER,
    _BIC_ZIO_SWEEK,
    _B631_S_AMOUNT,
    FS_RX_FLAG,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    REGION_CODE,
    REGION_DESC,
    EOUBGB4I,
    ZRWENDDATE,
    COMP_FLAG AS BUDGET_COMP_FLAG,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    FIN_BUD_CUBE,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_FIN_BUDGET_STATIC`
  WHERE _BIC_ZWWPC_PA1 = 'RXGENRL'
    AND _B631_S_AMOUNT != '0'
),

-- =====================================================================
-- CTE 53: FS_TOPSIDE_ADJ
-- Logic: Front store topside adjustments
-- Source: PROJECT.DATASET.CV_COMP_TOPSIDE_ADJUSTMENTS
-- Filters: TYPE = 'FS'
-- =====================================================================
FS_TOPSIDE_ADJ AS (
  SELECT
    APPLICATION,
    DESCRIPTION,
    MANDT,
    PRCTR,
    S4_ACCOUNT,
    SEGMENT,
    TYPE,
    WEEK_YEAR,
    ZYEAR,
    FS_BUD,
    FS_FCT,
    FS_FLASH,
    FS_LY,
    RX_BUD,
    RX_FCT,
    RX_FLASH,
    RX_LY,
    SC_90AS1_BUD,
    SC_90AS1_FCT,
    SC_90AS1_FLASH,
    SC_90AS1_LY,
    CAL_SC_90AS3_FLASH,
    CAL_SC_90AS3_BUD,
    CAL_SC_90AS3_FCT,
    CAL_SC_90AS3_LY,
    CAL_WEEK_NUMBER,
    STRNUM,
    DIVISION_CODE,
    DIVISION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    REGION_DESC,
    REGION_CODE,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CITY,
    STATE,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    AREA_CODE,
    AREA_DESC,
    EMERG_MKT_IND,
    CAL_COMP_FLAG,
    EOUBGB4I,
    ZRWENDDATE,
    PROFIT_CENTER_DESCR,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_TOPSIDE_ADJUSTMENTS`
  WHERE TYPE = 'FS'
),

-- =====================================================================
-- CTE 54: RX_TOPSIDE_ADJ
-- Logic: Pharmacy topside adjustments
-- Source: PROJECT.DATASET.CV_COMP_TOPSIDE_ADJUSTMENTS
-- Filters: TYPE != 'FS'
-- =====================================================================
RX_TOPSIDE_ADJ AS (
  SELECT
    TYPE,
    APPLICATION,
    DESCRIPTION,
    MANDT,
    PRCTR,
    S4_ACCOUNT,
    SEGMENT,
    WEEK_YEAR,
    ZYEAR,
    FS_BUD,
    FS_FCT,
    FS_FLASH,
    FS_LY,
    RX_BUD,
    RX_FLASH,
    RX_LY,
    RX_FCT,
    SC_90AS1_BUD,
    SC_90AS1_FCT,
    SC_90AS1_FLASH,
    SC_90AS1_LY,
    CAL_SC_90AS3_FLASH,
    CAL_SC_90AS3_BUD,
    CAL_SC_90AS3_FCT,
    CAL_SC_90AS3_LY,
    CAL_WEEK_NUMBER,
    STRNUM,
    DIVISION_CODE,
    DIVISION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    REGION_DESC,
    REGION_CODE,
    REP_MKT_CODE,
    REP_MKT_DESC,
    CITY,
    STATE,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    AREA_CODE,
    AREA_DESC,
    EMERG_MKT_IND,
    CAL_COMP_FLAG,
    EOUBGB4I,
    ZRWENDDATE,
    PROFIT_CENTER_DESCR,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM `PROJECT.DATASET.CV_COMP_TOPSIDE_ADJUSTMENTS`
  WHERE TYPE != 'FS'
),

-- =====================================================================
-- CTE 55: COMBINED_ALL_SOURCES
-- Logic: Union all data sources (flash, budgets, forecasts, actuals, adjustments)
-- Source: FLASH_COMBINED, FS_BUDGET, FORECAST_MJE, FIN_LY, SKF_LY, SKF_BUDGET, FS_TOPSIDE_ADJ, RX_TOPSIDE_ADJ, RX_BUDGET
-- =====================================================================
COMBINED_ALL_SOURCES AS (
  SELECT
    RX_SALESAMOUNT AS RX_SALESAMOUNT,
    CAL_SCRIPTS_90AS3 AS CAL_SCRIPTS_90AS3,
    EMP_REDUCTIONAMOUNT AS EMP_REDUCTIONAMOUNT,
    CAST(NULL AS STRING) AS FS_RX_FLAG,
    CAST(NULL AS FLOAT64) AS FIN_BUDGET_AMOUNT,
    CAST(NULL AS FLOAT64) AS FIN_FCST_AMOUNT,
    CAST(NULL AS FLOAT64) AS SKF_FCST_QTY,
    CAST(NULL AS FLOAT64) AS FIN_LY_AMOUNT,
    CAST(NULL AS FLOAT64) AS SKF_LY_QTY,
    CAST(NULL AS STRING) AS CAL_SOURCE,
    RETAILSTOREID AS STRNUM,
    DISTRICT_DESC,
    DISTRICT_CODE,
    REGION_DESC,
    REGION_CODE,
    DIVISION_DESC,
    DIVISION_CODE,
    CAST(NULL AS FLOAT64) AS SKF_BUDGET_QTY,
    CAL_COMP_FLAG AS COMP_FLAG,
    ZZWEEK AS _BIC_ZIO_SWEEK,
    REP_MKT_DESC,
    REP_MKT_CODE,
    EMERG_MKT_IND,
    PRCTR,
    MANDT,
    CAST(NULL AS FLOAT64) AS CAL_RX_BUDGET,
    CAST(NULL AS STRING) AS FS_RX_FLAG_EXT,
    EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    FS_SALESAMOUNT,
    CAST(NULL AS STRING) AS FS_BUDGET_CURRENCY,
    CAST(NULL AS STRING) AS FIN_LY_CURRENCY,
    CAST(NULL AS STRING) AS FORECAST_CURRENCY,
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING) AS CAL_DATA_CATEGORY1,
    CAST(NULL AS STRING) AS CAL_DATA_CATEGORY2,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    CAST(NULL AS STRING) AS RX_BUDGET_CURRENCY,
    FS_UPD_TIMESTAMP,
    RX_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    CAST(NULL AS STRING) AS BUDGET_COMP_FLAG,
    CAST(NULL AS FLOAT64) AS SKF_MJE_QTY,
    CAST(NULL AS FLOAT64) AS CAL_FS_SALES_MJE,
    CAST(NULL AS FLOAT64) AS CAL_RX_SALES_MJE,
    CAST(NULL AS FLOAT64) AS SBT,
    REDUCTIONAMOUNT,
    FLASH_TRANSCURRENCY,
    CAST(NULL AS STRING) AS SEGMENT,
    CAST(NULL AS STRING) AS DESCRIPTION,
    CAST(NULL AS FLOAT64) AS SC_90AS1_BUD,
    CAST(NULL AS FLOAT64) AS SC_90AS1_FCT,
    CAST(NULL AS FLOAT64) AS SC_90AS1_FLASH,
    CAST(NULL AS FLOAT64) AS SC_90AS1_LY,
    CAST(NULL AS STRING) AS SALES_SOURCE,
    AREA_CODE,
    AREA_DESC,
    CAST(NULL AS STRING) AS FIN_BUD_CUBE,
    CAST(NULL AS STRING) AS SKF_BUD_CUBE,
    CVD_AMOUNT,
    CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM FLASH_COMBINED

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    _B631_S_AMOUNT,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    _BIC_ZIO_SWEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),
    FS_BUDGET_CURRENCY,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),
    BUDGET_COMP_FLAG,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    FIN_BUD_CUBE,
    CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM FS_BUDGET

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),
    FS_RX_FLAG,
    CAST(NULL AS FLOAT64),
    _B631_S_AMOUNT,
    SKF_FCST_QTY,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),
    CAL_SOURCE,
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),
    COMP_FLAG,
    _BIC_ZIO_SWEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    CAST(NULL AS FLOAT64),
    FS_RX_FLAG_EXT,
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),
    FORECAST_CURRENCY,
    PROFIT_CENTER_TEXT,
    CAL_DATA_CATEGORY1,CAL_DATA_CATEGORY2,
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS STRING),
    SKF_MJE_QTY,CAL_FS_SALES_MJE,CAL_RX_SALES_MJE,
    SBT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),
    CAL_SOURCE,
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM FORECAST_MJE

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),
    FS_RX_FLAG,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),
    _B631_S_AMOUNT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),
    COMP_FLAG,
    CAL_WEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    CAST(NULL AS FLOAT64),
    FS_RX_FLAG,
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    FIN_LY_CURRENCY,
    CAST(NULL AS STRING),
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM FIN_LY

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),
    _BIC_ZIO_SKFQ,
    CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),
    RX_COMP_WK,
    CAL_WEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM SKF_LY

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    _BIC_ZIO_SKFQ,
    CAST(NULL AS STRING),
    _BIC_ZIO_SWEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),
    RX_COMP_WK,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),
    SKF_BUD_CUBE,
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM SKF_BUDGET

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    FS_BUD,FS_FCT,
    CAST(NULL AS FLOAT64),
    FS_LY,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),
    CAL_COMP_FLAG,
    WEEK_YEAR,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    PRCTR,MANDT,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    FS_FLASH,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_DESCR,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    SEGMENT,DESCRIPTION,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM FS_TOPSIDE_ADJ

  UNION ALL

  SELECT
    RX_FLASH,CAL_SC_90AS3_FLASH,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),
    RX_FCT,CAL_SC_90AS3_FCT,
    RX_LY,CAL_SC_90AS3_LY,
    CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAL_SC_90AS3_BUD,
    CAL_COMP_FLAG,
    WEEK_YEAR,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    PRCTR,MANDT,
    RX_BUD,
    CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_DESCR,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    SEGMENT,DESCRIPTION,
    SC_90AS1_BUD,SC_90AS1_FCT,SC_90AS1_FLASH,SC_90AS1_LY,
    CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM RX_TOPSIDE_ADJ

  UNION ALL

  SELECT
    CAST(NULL AS FLOAT64),CAST(NULL AS INT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    STRNUM,DISTRICT_DESC,DISTRICT_CODE,REGION_DESC,REGION_CODE,DIVISION_DESC,DIVISION_CODE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    _BIC_ZIO_SWEEK,
    REP_MKT_DESC,REP_MKT_CODE,EMERG_MKT_IND,
    _B631_S_PROFTCTR,MANDT,
    _B631_S_AMOUNT,
    CAST(NULL AS STRING),
    EOUBGB4I,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,
    CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),
    PROFIT_CENTER_TEXT,
    CAST(NULL AS STRING),CAST(NULL AS STRING),
    FS_OPEN_DAT,RX_OPEN_DAT,
    CAST(NULL AS STRING),CAST(NULL AS INT64),CAST(NULL AS INT64),CAST(NULL AS INT64),
    BUDGET_COMP_FLAG,
    CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS FLOAT64),CAST(NULL AS STRING),
    AREA_CODE,AREA_DESC,
    FIN_BUD_CUBE,
    CAST(NULL AS STRING),CAST(NULL AS FLOAT64),CAST(NULL AS INT64),
    RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
  FROM RX_BUDGET
),

-- =====================================================================
-- CTE 56: AGGREGATION_COMBINED
-- Logic: Aggregate all sources by dimensions
-- Source: COMBINED_ALL_SOURCES
-- Aggregation: SUM amounts and quantities, MAX timestamps, GROUP BY all dimensions
-- =====================================================================
AGGREGATION_COMBINED AS (
  SELECT
    MANDT,
    CAL_SOURCE,
    DIVISION_CODE,
    DIVISION_DESC,
    REGION_CODE,
    REGION_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    PRCTR,
    EMERG_MKT_IND,
    REP_MKT_CODE,
    REP_MKT_DESC,
    FS_RX_FLAG,
    _BIC_ZIO_SWEEK,
    FS_RX_FLAG_EXT,
    EOUBGB4I,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    FS_BUDGET_CURRENCY,
    FIN_LY_CURRENCY,
    FORECAST_CURRENCY,
    SUM(RX_SALESAMOUNT) AS RX_SALESAMOUNT,
    SUM(CAL_SCRIPTS_90AS3) AS CAL_SCRIPTS_90AS3,
    SUM(EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
    SUM(FIN_BUDGET_AMOUNT) AS FIN_BUDGET_AMOUNT,
    SUM(SKF_BUDGET_QTY) AS SKF_BUDGET_QTY,
    SUM(FIN_FCST_AMOUNT) AS FIN_FCST_AMOUNT,
    SUM(SKF_FCST_QTY) AS SKF_FCST_QTY,
    SUM(FIN_LY_AMOUNT) AS FIN_LY_AMOUNT,
    SUM(SKF_LY_QTY) AS SKF_LY_QTY,
    SUM(CAL_RX_BUDGET) AS CAL_RX_BUDGET,
    SUM(FS_SALESAMOUNT) AS FS_SALESAMOUNT,
    PROFIT_CENTER_TEXT,
    CAL_DATA_CATEGORY1,
    CAL_DATA_CATEGORY2,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    RX_BUDGET_CURRENCY,
    MAX(FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
    MAX(RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,
    SUM(SKF_MJE_QTY) AS SKF_MJE_QTY,
    SUM(CAL_FS_SALES_MJE) AS CAL_FS_SALES_MJE,
    SUM(CAL_RX_SALES_MJE) AS CAL_RX_SALES_MJE,
    SUM(SBT) AS SBT,
    SUM(REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
    FLASH_TRANSCURRENCY,
    SEGMENT,
    DESCRIPTION,
    SC_90AS1_BUD,
    SC_90AS1_FCT,
    SC_90AS1_FLASH,
    SC_90AS1_LY,
    SALES_SOURCE,
    COMP_FLAG,
    BUDGET_COMP_FLAG,
    AREA_CODE,
    AREA_DESC,
    FIN_BUD_CUBE,
    SKF_BUD_CUBE,
    SUM(CVD_AMOUNT) AS CVD_AMOUNT,
    SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM COMBINED_ALL_SOURCES
  GROUP BY
    MANDT,CAL_SOURCE,DIVISION_CODE,DIVISION_DESC,REGION_CODE,REGION_DESC,
    DISTRICT_CODE,DISTRICT_DESC,STRNUM,PRCTR,EMERG_MKT_IND,REP_MKT_CODE,
    REP_MKT_DESC,FS_RX_FLAG,_BIC_ZIO_SWEEK,FS_RX_FLAG_EXT,EOUBGB4I,ZRWENDDATE,
    CAL_WEEK_NUMBER,CITY,STATE,FS_BUDGET_CURRENCY,FIN_LY_CURRENCY,FORECAST_CURRENCY,
    PROFIT_CENTER_TEXT,CAL_DATA_CATEGORY1,CAL_DATA_CATEGORY2,FS_OPEN_DAT,RX_OPEN_DAT,
    RX_BUDGET_CURRENCY,SCRIPTS_UPD_TIMESTAMP,FLASH_TRANSCURRENCY,SEGMENT,DESCRIPTION,
    SC_90AS1_BUD,SC_90AS1_FCT,SC_90AS1_FLASH,SC_90AS1_LY,SALES_SOURCE,COMP_FLAG,
    BUDGET_COMP_FLAG,AREA_CODE,AREA_DESC,FIN_BUD_CUBE,SKF_BUD_CUBE,RX_DIVISION_CODE,
    RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
),

-- =====================================================================
-- CTE 57: VARIANCES_BASE
-- Logic: Calculate base variances and corporate FS sales
-- Source: AGGREGATION_COMBINED
-- Calculation: CAL_FS_SALES, CAL_FS_BUD_VAR, CAL_FS_FORECAST_VAR, CAL_FS_LY_VAR, CAL_SCRIPTS_90AS3
-- =====================================================================
VARIANCES_BASE AS (
  SELECT
    MANDT,CAL_SOURCE,DIVISION_CODE,DIVISION_DESC,REGION_CODE,REGION_DESC,
    DISTRICT_CODE,DISTRICT_DESC,STRNUM,PRCTR,EMERG_MKT_IND,REP_MKT_CODE,
    REP_MKT_DESC,FS_RX_FLAG,_BIC_ZIO_SWEEK,FS_RX_FLAG_EXT,EOUBGB4I,ZRWENDDATE,
    CAL_WEEK_NUMBER,CITY,STATE,FS_BUDGET_CURRENCY,FIN_LY_CURRENCY,FORECAST_CURRENCY,
    RX_SALESAMOUNT,
    CAL_SCRIPTS_90AS3 AS CAL_SCRIPTS_90AS3_CAR,
    EMP_REDUCTIONAMOUNT,FIN_BUDGET_AMOUNT,SKF_BUDGET_QTY,FIN_FCST_AMOUNT,
    SKF_FCST_QTY,FIN_LY_AMOUNT,SKF_LY_QTY,CAL_RX_BUDGET,FS_SALESAMOUNT,
    PROFIT_CENTER_TEXT,CAL_DATA_CATEGORY1,CAL_DATA_CATEGORY2,FS_OPEN_DAT,
    RX_OPEN_DAT,RX_BUDGET_CURRENCY,FS_UPD_TIMESTAMP,RX_UPD_TIMESTAMP,
    SCRIPTS_UPD_TIMESTAMP,SKF_MJE_QTY,CAL_FS_SALES_MJE,CAL_RX_SALES_MJE,SBT,
    REDUCTIONAMOUNT,FLASH_TRANSCURRENCY,SEGMENT,DESCRIPTION,SC_90AS1_BUD,
    SC_90AS1_FCT,SC_90AS1_FLASH,SC_90AS1_LY,SALES_SOURCE,COMP_FLAG,
    BUDGET_COMP_FLAG,AREA_CODE,AREA_DESC,FIN_BUD_CUBE,SKF_BUD_CUBE,CVD_AMOUNT,
    CAL_CVD_UNITS,RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE,
    FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT + CAL_FS_SALES_MJE + SBT AS CAL_FS_SALES,
    FS_SALESAMOUNT - FIN_BUDGET_AMOUNT AS CAL_FS_BUD_VAR,
    CASE WHEN FS_RX_FLAG = 'FS' THEN FS_SALESAMOUNT - FIN_FCST_AMOUNT ELSE 0 END AS CAL_FS_FORECAST_VAR,
    CASE WHEN FS_RX_FLAG = 'FS' THEN FS_SALESAMOUNT - FIN_LY_AMOUNT ELSE 0 END AS CAL_FS_LY_VAR,
    CAL_SCRIPTS_90AS3 + SKF_MJE_QTY AS CAL_SCRIPTS_90AS3
  FROM AGGREGATION_COMBINED
),

-- =====================================================================
-- CTE 58: VARIANCES_WITH_RX
-- Logic: Calculate RX sales
-- Source: VARIANCES_BASE
-- Calculation: CAL_RX_SALES
-- =====================================================================
VARIANCES_WITH_RX AS (
  SELECT
    v.*,
    RX_SALESAMOUNT + CAL_RX_SALES_MJE AS CAL_RX_SALES
  FROM VARIANCES_BASE v
),

-- =====================================================================
-- CTE 59: VARIANCES_FINAL
-- Logic: Calculate all final variances and comparable store metrics
-- Source: VARIANCES_WITH_RX
-- Calculation: All variance and comparable store calculations
-- =====================================================================
VARIANCES_FINAL AS (
  SELECT
    v.*,
    CAL_RX_SALES - CAL_RX_BUDGET AS CAL_RX_BUD_VAR,
    CAL_SCRIPTS_90AS3 - SKF_FCST_QTY AS CAL_SKF_FORECAST_VAR,
    CAL_SCRIPTS_90AS3 - SKF_BUDGET_QTY AS CAL_SKF_BUD_VAR,
    CAL_SCRIPTS_90AS3 - SKF_LY_QTY AS CAL_SKF_LY_VAR,
    CAL_FS_SALES - FIN_BUDGET_AMOUNT AS CAL_FS_BUD_CORP_VAR,
    CASE WHEN FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_FCST_AMOUNT ELSE 0 END AS CAL_FS_FORECAST_CORP_VAR,
    CASE WHEN FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_LY_AMOUNT ELSE 0 END AS CAL_FS_LY_CORP_VAR,
    CASE WHEN FS_RX_FLAG_EXT = 'RX' THEN CAL_RX_SALES - FIN_FCST_AMOUNT ELSE 0 END AS CAL_RX_FORECAST_VAR,
    CASE WHEN FS_RX_FLAG_EXT = 'RX' THEN CAL_RX_SALES - FIN_LY_AMOUNT ELSE 0 END AS CAL_RX_LY_VAR,
    CASE WHEN BUDGET_COMP_FLAG = '1' THEN FIN_BUDGET_AMOUNT ELSE 0 END AS CAL_COMP_FS_BUDGET_AMOUNT,
    CASE WHEN COMP_FLAG = '1' THEN CAL_FS_SALES ELSE 0 END AS CAL_COMP_CORPFS_SALES_AMOUNT,
    CASE WHEN COMP_FLAG = '1' THEN FS_SALESAMOUNT ELSE 0 END AS CAL_COMP_FS_SALESAMOUNT,
    CASE WHEN COMP_FLAG = '1' THEN CAL_RX_SALES ELSE 0 END AS CAL_COMP_RX_SALESAMOUNT,
    CASE WHEN BUDGET_COMP_FLAG = '1' THEN SKF_BUDGET_QTY ELSE 0 END AS CAL_COMP_BUDGET_90AS3,
    CASE WHEN COMP_FLAG = '1' THEN CAL_SCRIPTS_90AS3 ELSE 0 END AS CAL_COMP_FLASH_90AS3,
    CASE WHEN COMP_FLAG = '1' THEN FIN_FCST_AMOUNT ELSE 0 END AS CAL_COMP_FORECAST_AMOUNT,
    CASE WHEN COMP_FLAG = '1' THEN SKF_FCST_QTY ELSE 0 END AS CAL_COMP_FORECAST_90AS3,
    CASE WHEN COMP_FLAG = '1' THEN FIN_LY_AMOUNT ELSE 0 END AS CAL_COMP_LY_AMOUNT,
    CASE WHEN COMP_FLAG = '1' THEN SKF_LY_QTY ELSE 0 END AS CAL_COMP_LY_90AS3,
    CASE WHEN COMP_FLAG = '1' THEN CAL_FS_SALES - FIN_BUDGET_AMOUNT ELSE 0 END AS CAL_COMP_FS_BUD_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_FCST_AMOUNT ELSE 0 END AS CAL_COMP_FS_FORECAST_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_LY_AMOUNT ELSE 0 END AS CAL_COMP_FS_LY_VAR,
    CASE WHEN COMP_FLAG = '1' THEN CAL_RX_SALES - CAL_RX_BUDGET ELSE 0 END AS CAL_COMP_RX_BUD_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG_EXT = 'RX' THEN CAL_RX_SALES - FIN_FCST_AMOUNT ELSE 0 END AS CAL_COMP_RX_FORECAST_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG_EXT = 'RX' THEN CAL_RX_SALES - FIN_LY_AMOUNT ELSE 0 END AS CAL_COMP_RX_LY_VAR,
    CASE WHEN COMP_FLAG = '1' THEN CAL_SCRIPTS_90AS3 - SKF_FCST_QTY ELSE 0 END AS CAL_COMP_SKF_FORECAST_VAR,
    CASE WHEN COMP_FLAG = '1' THEN CAL_SCRIPTS_90AS3 - SKF_BUDGET_QTY ELSE 0 END AS CAL_COMP_SKF_BUD_VAR,
    CASE WHEN COMP_FLAG = '1' THEN CAL_SCRIPTS_90AS3 - SKF_LY_QTY ELSE 0 END AS CAL_COMP_SKF_LY_VAR,
    CASE WHEN COMP_FLAG = '1' THEN CAL_FS_SALES - FIN_BUDGET_AMOUNT ELSE 0 END AS CAL_COMP_FS_BUD_CORP_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_FCST_AMOUNT ELSE 0 END AS CAL_COMP_FS_FORECAST_CORP_VAR,
    CASE WHEN COMP_FLAG = '1' AND FS_RX_FLAG = 'FS' THEN CAL_FS_SALES - FIN_LY_AMOUNT ELSE 0 END AS CAL_COMP_FS_LY_CORP_VAR,
    CASE WHEN BUDGET_COMP_FLAG = '1' THEN CAL_RX_BUDGET ELSE 0 END AS CAL_COMP_RX_BUDGET_AMOUNT
  FROM VARIANCES_WITH_RX v
)

-- =====================================================================
-- CTE 60: FINAL OUTPUT
-- Logic: CV_CONS_WEEKLY_FLASH_REPORT_STATIC - Final aggregation for consumer report
-- Source: VARIANCES_FINAL
-- Aggregation: SUM all measures, GROUP BY all dimensions
-- =====================================================================
SELECT
  DIVISION_CODE,
  DIVISION_DESC,
  REGION_CODE,
  REGION_DESC,
  DISTRICT_CODE,
  DISTRICT_DESC,
  STRNUM,
  PRCTR,
  REP_MKT_CODE,
  REP_MKT_DESC,
  FS_RX_FLAG,
  _BIC_ZIO_SWEEK,
  SUM(CAL_FS_SALES) AS CAL_FS_SALES,
  SUM(CAL_SCRIPTS_90AS3) AS CAL_SCRIPTS_90AS3,
  SUM(EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
  SUM(FIN_BUDGET_AMOUNT) AS FIN_BUDGET_AMOUNT,
  SUM(SKF_BUDGET_QTY) AS SKF_BUDGET_QTY,
  SUM(FIN_FCST_AMOUNT) AS FIN_FCST_AMOUNT,
  SUM(SKF_FCST_QTY) AS SKF_FCST_QTY,
  SUM(FIN_LY_AMOUNT) AS FIN_LY_AMOUNT,
  SUM(SKF_LY_QTY) AS SKF_LY_QTY,
  SUM(CAL_RX_BUDGET) AS CAL_RX_BUDGET,
  FS_RX_FLAG_EXT,
  EMERG_MKT_IND,
  ZRWENDDATE AS ZRWSTRTDATE,
  ZRWENDDATE,
  CAL_WEEK_NUMBER,
  CITY,
  STATE,
  FS_BUDGET_CURRENCY,
  FIN_LY_CURRENCY,
  FORECAST_CURRENCY,
  RX_BUDGET_CURRENCY,
  SUM(CAL_SKF_LY_VAR) AS CAL_SKF_LY_VAR,
  SUM(CAL_SKF_BUD_VAR) AS CAL_SKF_BUD_VAR,
  SUM(CAL_SKF_FORECAST_VAR) AS CAL_SKF_FORECAST_VAR,
  SUM(CAL_RX_BUD_VAR) AS CAL_RX_BUD_VAR,
  SUM(CAL_FS_BUD_VAR) AS CAL_FS_BUD_VAR,
  SUM(CAL_FS_BUD_CORP_VAR) AS CAL_FS_BUD_CORP_VAR,
  SUM(CAL_RX_FORECAST_VAR) AS CAL_RX_FORECAST_VAR,
  SUM(CAL_RX_LY_VAR) AS CAL_RX_LY_VAR,
  SUM(CAL_FS_FORECAST_VAR) AS CAL_FS_FORECAST_VAR,
  SUM(CAL_FS_LY_VAR) AS CAL_FS_LY_VAR,
  SUM(CAL_FS_FORECAST_CORP_VAR) AS CAL_FS_FORECAST_CORP_VAR,
  SUM(CAL_FS_LY_CORP_VAR) AS CAL_FS_LY_CORP_VAR,
  PROFIT_CENTER_TEXT,
  CAL_DATA_CATEGORY1,
  CAL_DATA_CATEGORY2,
  FS_OPEN_DAT,
  RX_OPEN_DAT,
  SUM(CAL_COMP_FS_BUDGET_AMOUNT) AS CAL_COMP_FS_BUDGET_AMOUNT,
  SUM(CAL_COMP_RX_BUDGET_AMOUNT) AS CAL_COMP_RX_BUDGET_AMOUNT,
  SUM(CAL_COMP_CORPFS_SALES_AMOUNT) AS CAL_COMP_CORPFS_SALES_AMOUNT,
  SUM(CAL_COMP_FS_SALESAMOUNT) AS CAL_COMP_FS_SALESAMOUNT,
  SUM(CAL_COMP_RX_SALESAMOUNT) AS CAL_COMP_RX_SALESAMOUNT,
  SUM(CAL_COMP_BUDGET_90AS3) AS CAL_COMP_BUDGET_90AS3,
  SUM(CAL_COMP_FLASH_90AS3) AS CAL_COMP_FLASH_90AS3,
  SUM(CAL_COMP_FORECAST_AMOUNT) AS CAL_COMP_FORECAST_AMOUNT,
  SUM(CAL_COMP_FORECAST_90AS3) AS CAL_COMP_FORECAST_90AS3,
  SUM(CAL_COMP_LY_AMOUNT) AS CAL_COMP_LY_AMOUNT,
  SUM(CAL_COMP_LY_90AS3) AS CAL_COMP_LY_90AS3,
  SUM(CAL_COMP_FS_BUD_VAR) AS CAL_COMP_FS_BUD_VAR,
  SUM(CAL_COMP_FS_FORECAST_VAR) AS CAL_COMP_FS_FORECAST_VAR,
  SUM(CAL_COMP_FS_LY_VAR) AS CAL_COMP_FS_LY_VAR,
  SUM(CAL_COMP_RX_BUD_VAR) AS CAL_COMP_RX_BUD_VAR,
  SUM(CAL_COMP_RX_FORECAST_VAR) AS CAL_COMP_RX_FORECAST_VAR,
  SUM(CAL_COMP_RX_LY_VAR) AS CAL_COMP_RX_LY_VAR,
  SUM(CAL_COMP_SKF_FORECAST_VAR) AS CAL_COMP_SKF_FORECAST_VAR,
  SUM(CAL_COMP_SKF_BUD_VAR) AS CAL_COMP_SKF_BUD_VAR,
  SUM(CAL_COMP_SKF_LY_VAR) AS CAL_COMP_SKF_LY_VAR,
  SUM(CAL_COMP_FS_BUD_CORP_VAR) AS CAL_COMP_FS_BUD_CORP_VAR,
  SUM(CAL_COMP_FS_FORECAST_CORP_VAR) AS CAL_COMP_FS_FORECAST_CORP_VAR,
  SUM(CAL_COMP_FS_LY_CORP_VAR) AS CAL_COMP_FS_LY_CORP_VAR,
  COMP_FLAG AS CAL_COMP_FLAG,
  SUM(SKF_MJE_QTY) AS SKF_MJE_QTY,
  SUM(CAL_FS_SALES_MJE) AS CAL_FS_SALES_MJE,
  SUM(CAL_RX_SALES_MJE) AS CAL_RX_SALES_MJE,
  SUM(CAL_RX_SALES) AS CAL_RX_SALES,
  SBT,
  SEGMENT,
  DESCRIPTION,
  SUM(SC_90AS1_BUD) AS SC_90AS1_BUD,
  SUM(SC_90AS1_FCT) AS SC_90AS1_FCT,
  SUM(SC_90AS1_FLASH) AS SC_90AS1_FLASH,
  SUM(SC_90AS1_LY) AS SC_90AS1_LY,
  SALES_SOURCE,
  AREA_CODE,
  AREA_DESC,
  FIN_BUD_CUBE,
  SKF_BUD_CUBE,
  SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS,
  SUM(CVD_AMOUNT) AS CVD_AMOUNT,
  RX_DIVISION_CODE,
  RX_AREA_CODE,
  RX_REGION_CODE,
  RX_DISTRICT_CODE
FROM VARIANCES_FINAL
GROUP BY
  DIVISION_CODE,DIVISION_DESC,REGION_CODE,REGION_DESC,DISTRICT_CODE,DISTRICT_DESC,
  STRNUM,PRCTR,REP_MKT_CODE,REP_MKT_DESC,FS_RX_FLAG,_BIC_ZIO_SWEEK,FS_RX_FLAG_EXT,
  EMERG_MKT_IND,ZRWENDDATE,CAL_WEEK_NUMBER,CITY,STATE,FS_BUDGET_CURRENCY,
  FIN_LY_CURRENCY,FORECAST_CURRENCY,RX_BUDGET_CURRENCY,PROFIT_CENTER_TEXT,
  CAL_DATA_CATEGORY1,CAL_DATA_CATEGORY2,FS_OPEN_DAT,RX_OPEN_DAT,COMP_FLAG,SBT,
  SEGMENT,DESCRIPTION,SALES_SOURCE,AREA_CODE,AREA_DESC,FIN_BUD_CUBE,SKF_BUD_CUBE,
  RX_DIVISION_CODE,RX_AREA_CODE,RX_REGION_CODE,RX_DISTRICT_CODE
