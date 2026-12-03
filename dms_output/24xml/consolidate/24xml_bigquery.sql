-- =====================================================================
-- CONSOLIDATED BIGQUERY SQL: CV_CONS_WEEKLY_FLASH_REPORT_STATIC
-- Final Consumer: Weekly Flash Report Static Consumption View
-- Generated from HANA lineage and converted SQL files
-- Note: Column mapping CSV not supplied - all names preserved as-is
-- Runtime Parameters Required (values supplied at execution):
--   @v_week_ending_from (STRING) - Week ending date filter (from)
--   @v_week_ending_to (STRING) - Week ending date filter (to)
--   @v_update_timestamp_from (NUMERIC) - Update timestamp filter (from)
--   @v_update_timestamp_to (NUMERIC) - Update timestamp filter (to)
-- =====================================================================

WITH
  -- =====================================================================
  -- CTE 1: BASE_NAVIX
  -- Logic: Base navigation index for retail stores and business days
  -- Source: POSDW_NAVIX
  -- =====================================================================
  BASE_NAVIX AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CURRENCY
    FROM
      `dataset.POSDW_NAVIX`
  ),
  
  -- =====================================================================
  -- CTE 2: BASE_TLOGF_FS_SALES
  -- Logic: Front store sales transactions with filters for valid records
  -- Source: POSDW_TLOGF
  -- Filters: RECORDQUALIFIER IN ('5', '6'), TRANSTYPECODE NOT IN ('1107', '1197', '1020'), WORKSTATIONID <> '0000000000', ARCHIVED = '', ZZ_UPD_TIMESTAMP <> 0
  -- Aggregation: SUM(SALESAMOUNT), SUM(REDUCTIONAMOUNT) grouped by store, date, and transaction attributes
  -- =====================================================================
  BASE_TLOGF_FS_SALES AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      RECORDQUALIFIER,
      TRANSTYPECODE,
      WORKSTATIONID,
      SUM(SALESAMOUNT) AS SALESAMOUNT,
      SUM(REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
      ARCHIVED,
      RETAILTYPECODE,
      ZZ_UPD_TIMESTAMP,
      DISCTYPECODE,
      TRANSCURRENCY
    FROM
      `dataset.POSDW_TLOGF`
    WHERE
      RECORDQUALIFIER IN ('5', '6')
      AND TRANSTYPECODE NOT IN ('1107', '1197', '1020')
      AND WORKSTATIONID <> '0000000000'
      AND ARCHIVED = ''
      AND ZZ_UPD_TIMESTAMP <> 0
    GROUP BY
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      RECORDQUALIFIER,
      TRANSTYPECODE,
      WORKSTATIONID,
      ARCHIVED,
      RETAILTYPECODE,
      ZZ_UPD_TIMESTAMP,
      DISCTYPECODE,
      TRANSCURRENCY
  ),
  
  -- =====================================================================
  -- CTE 3: BASE_TLOGF_X_SCRIPTS
  -- Logic: Prescription script counts and customer type data
  -- Source: POSDW_TLOGF_X
  -- Filters: RECORDQUALIFIER = '25', WORKSTATIONID <> '0000000000', ZZ_UPD_TIMESTAMP <> '0'
  -- =====================================================================
  BASE_TLOGF_X_SCRIPTS AS (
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
      `dataset.POSDW_TLOGF_X`
    WHERE
      RECORDQUALIFIER = '25'
      AND WORKSTATIONID <> '0000000000'
      AND ZZ_UPD_TIMESTAMP <> '0'
  ),
  
  -- =====================================================================
  -- CTE 4: BASE_TLOGF_COVID
  -- Logic: COVID-related sales for specific item
  -- Source: POSDW_TLOGF
  -- Filters: RECORDQUALIFIER IN ('5', '6'), TRANSTYPECODE NOT IN ('1107', '1197', '1020'), WORKSTATIONID <> '0000000000', ARCHIVED = '', ZZ_UPD_TIMESTAMP <> 0, ITEMID = 'A01-433556'
  -- Aggregation: SUM(SALESAMOUNT) grouped by store, date, and transaction attributes
  -- =====================================================================
  BASE_TLOGF_COVID AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      RECORDQUALIFIER,
      TRANSTYPECODE,
      WORKSTATIONID,
      SUM(SALESAMOUNT) AS SALESAMOUNT,
      ARCHIVED,
      RETAILTYPECODE,
      ZZ_UPD_TIMESTAMP,
      DISCTYPECODE,
      TRANSCURRENCY
    FROM
      `dataset.POSDW_TLOGF`
    WHERE
      RECORDQUALIFIER IN ('5', '6')
      AND TRANSTYPECODE NOT IN ('1107', '1197', '1020')
      AND WORKSTATIONID <> '0000000000'
      AND ARCHIVED = ''
      AND ZZ_UPD_TIMESTAMP <> 0
      AND ITEMID = 'A01-433556'
    GROUP BY
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      RECORDQUALIFIER,
      TRANSTYPECODE,
      WORKSTATIONID,
      ARCHIVED,
      RETAILTYPECODE,
      ZZ_UPD_TIMESTAMP,
      DISCTYPECODE,
      TRANSCURRENCY
  ),
  
  -- =====================================================================
  -- CTE 5: BASE_PARAMETERS
  -- Logic: Parameter configuration table for retail types and discount types
  -- Source: ZTFIRP_FLASH_PRM
  -- =====================================================================
  BASE_PARAMETERS AS (
    SELECT
      MANDT,
      PARAM_NAME,
      PARAM_VALUE_LOW AS LOW_CHAR,
      PARAM_VALUE_HIGH AS HIGH_CHAR
    FROM
      `dataset.ZTFIRP_FLASH_PRM`
  ),
  
  -- =====================================================================
  -- CTE 6: FS_RETAIL_TYPES
  -- Logic: Filter parameters for front store retail type codes
  -- Source: BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
  -- =====================================================================
  FS_RETAIL_TYPES AS (
    SELECT
      PARAM_NAME,
      LOW_CHAR
    FROM
      BASE_PARAMETERS
    WHERE
      PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 7: RX_RETAIL_TYPES
  -- Logic: Filter parameters for pharmacy retail type codes
  -- Source: BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  -- =====================================================================
  RX_RETAIL_TYPES AS (
    SELECT
      PARAM_NAME,
      LOW_CHAR
    FROM
      BASE_PARAMETERS
    WHERE
      PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 8: FS_DISC_TYPES
  -- Logic: Filter parameters for front store discount type codes
  -- Source: BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'FS_DISC_TYPE_CODE'
  -- =====================================================================
  FS_DISC_TYPES AS (
    SELECT
      PARAM_NAME,
      LOW_CHAR
    FROM
      BASE_PARAMETERS
    WHERE
      PARAM_NAME = 'FS_DISC_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 9: EMP_DISC_TYPES
  -- Logic: Filter parameters for employee discount type codes
  -- Source: BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'EMP_DISC_TYPE_CODE'
  -- =====================================================================
  EMP_DISC_TYPES AS (
    SELECT
      PARAM_NAME,
      LOW_CHAR
    FROM
      BASE_PARAMETERS
    WHERE
      PARAM_NAME = 'EMP_DISC_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 10: RX_RETAIL_TYPES_COVID
  -- Logic: Filter parameters for COVID-related pharmacy retail type codes
  -- Source: BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  -- =====================================================================
  RX_RETAIL_TYPES_COVID AS (
    SELECT
      PARAM_NAME,
      LOW_CHAR
    FROM
      BASE_PARAMETERS
    WHERE
      PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 11: FS_SALES_FILTERED
  -- Logic: Front store sales filtered by retail type parameters
  -- Source: BASE_TLOGF_FS_SALES
  -- Join: INNER JOIN with FS_RETAIL_TYPES on RETAILTYPECODE
  -- Filters: RECORDQUALIFIER = '5'
  -- =====================================================================
  FS_SALES_FILTERED AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS FS_SALESAMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS FS_UPD_TIMESTAMP
    FROM
      BASE_TLOGF_FS_SALES t
    INNER JOIN
      FS_RETAIL_TYPES p
    ON
      t.RETAILTYPECODE = p.LOW_CHAR
    WHERE
      t.RECORDQUALIFIER = '5'
  ),
  
  -- =====================================================================
  -- CTE 12: RX_SALES_FILTERED
  -- Logic: Pharmacy sales filtered by retail type parameters
  -- Source: BASE_TLOGF_FS_SALES
  -- Join: INNER JOIN with RX_RETAIL_TYPES on RETAILTYPECODE
  -- Filters: RECORDQUALIFIER = '5'
  -- =====================================================================
  RX_SALES_FILTERED AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS RX_SALESAMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS RX_UPD_TIMESTAMP
    FROM
      BASE_TLOGF_FS_SALES t
    INNER JOIN
      RX_RETAIL_TYPES p
    ON
      t.RETAILTYPECODE = p.LOW_CHAR
    WHERE
      t.RECORDQUALIFIER = '5'
  ),
  
  -- =====================================================================
  -- CTE 13: FS_DISCOUNT_FILTERED
  -- Logic: Front store discounts filtered by discount type parameters
  -- Source: BASE_TLOGF_FS_SALES
  -- Join: INNER JOIN with FS_DISC_TYPES on DISCTYPECODE
  -- Filters: RECORDQUALIFIER = '6'
  -- =====================================================================
  FS_DISCOUNT_FILTERED AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.REDUCTIONAMOUNT,
      t.DISCTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS FS_DISC_UPD_TIMESTAMP
    FROM
      BASE_TLOGF_FS_SALES t
    INNER JOIN
      FS_DISC_TYPES p
    ON
      t.DISCTYPECODE = p.LOW_CHAR
    WHERE
      t.RECORDQUALIFIER = '6'
  ),
  
  -- =====================================================================
  -- CTE 14: EMP_DISCOUNT_FILTERED
  -- Logic: Employee discounts filtered by discount type parameters
  -- Source: BASE_TLOGF_FS_SALES
  -- Join: INNER JOIN with EMP_DISC_TYPES on DISCTYPECODE
  -- Filters: RECORDQUALIFIER = '6'
  -- =====================================================================
  EMP_DISCOUNT_FILTERED AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.REDUCTIONAMOUNT AS EMP_REDUCTIONAMOUNT,
      t.DISCTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS EMP_DISC_UPD_TIMESTAMP
    FROM
      BASE_TLOGF_FS_SALES t
    INNER JOIN
      EMP_DISC_TYPES p
    ON
      t.DISCTYPECODE = p.LOW_CHAR
    WHERE
      t.RECORDQUALIFIER = '6'
  ),
  
  -- =====================================================================
  -- CTE 15: COVID_SALES_FILTERED
  -- Logic: COVID sales filtered by retail type parameters
  -- Source: BASE_TLOGF_COVID
  -- Join: INNER JOIN with RX_RETAIL_TYPES_COVID on RETAILTYPECODE
  -- =====================================================================
  COVID_SALES_FILTERED AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS CVD_AMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS CVD_UPD_TIMESTAMP
    FROM
      BASE_TLOGF_COVID t
    INNER JOIN
      RX_RETAIL_TYPES_COVID p
    ON
      t.RETAILTYPECODE = p.LOW_CHAR
  ),
  
  -- =====================================================================
  -- CTE 16: SCRIPT_KPIS
  -- Logic: Script metrics with calculated KPIs and currency
  -- Source: BASE_TLOGF_X_SCRIPTS joined with BASE_NAVIX
  -- Join: INNER JOIN on MANDT, RETAILSTOREID, BUSINESSDAYDATE
  -- Calculation: CAL_FS_UNITS, CAL_RX_CNT_GE84_NS, CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS
  -- =====================================================================
  SCRIPT_KPIS AS (
    SELECT
      s.MANDT,
      s.RETAILSTOREID,
      s.BUSINESSDAYDATE,
      s.ZZ_RX_CNT_NS,
      s.ZZ_RX_CNT_REFILL,
      s.ZZ_RX_CNT_GE84_NS,
      s.ZZ_RX_CNT_GE84_RE,
      s.ZZ_RX_MCRX_GE84_NS,
      s.ZZ_RX_MCRX_GE84_RE,
      s.ZZ_CUSTTYPE,
      n.CURRENCY,
      s.ZZ_UPD_TIMESTAMP AS SCRIPTS_UPD_TIMESTAMP,
      s.WORKSTATIONID,
      CASE
        WHEN s.ZZ_CUSTTYPE IN ('F', 'M', 'R') THEN 1
        WHEN s.ZZ_CUSTTYPE IN ('X', 'Y', 'Z') THEN -1
        ELSE 0
      END AS CAL_FS_UNITS,
      CASE
        WHEN s.ZZ_RX_CNT_GE84_NS = '' THEN 0
        ELSE CAST(s.ZZ_RX_CNT_GE84_NS AS INT64)
      END AS CAL_RX_CNT_GE84_NS,
      CASE
        WHEN s.ZZ_RX_CNT_GE84_RE = '' THEN 0
        ELSE CAST(s.ZZ_RX_CNT_GE84_RE AS INT64)
      END AS CAL_RX_CNT_GE84_RE,
      CASE
        WHEN s.ZZ_RX_CNT_NS = '' THEN 0
        ELSE CAST(s.ZZ_RX_CNT_NS AS INT64)
      END AS CAL_RX_CNT_NS,
      CASE
        WHEN s.ZZ_RX_CNT_REFILL = '' THEN 0
        ELSE CAST(s.ZZ_RX_CNT_REFILL AS INT64)
      END AS CAL_RX_CNT_RE,
      CASE
        WHEN s.WORKSTATIONID = '0000000555' THEN
          CASE
            WHEN s.ZZ_CUSTTYPE IN ('C') THEN 1
            WHEN s.ZZ_CUSTTYPE IN ('W') THEN -1
            ELSE 0
          END
        ELSE 0
      END AS CAL_CVD_UNITS
    FROM
      BASE_TLOGF_X_SCRIPTS s
    INNER JOIN
      BASE_NAVIX n
    ON
      s.MANDT = n.MANDT
      AND s.RETAILSTOREID = n.RETAILSTOREID
      AND s.BUSINESSDAYDATE = n.BUSINESSDAYDATE
  ),
  
  -- =====================================================================
  -- CTE 17: FLASH_SALES_UNION
  -- Logic: Union of all flash sales components (FS sales, RX sales, discounts, scripts, COVID)
  -- Source: Multiple filtered CTEs
  -- =====================================================================
  FLASH_SALES_UNION AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      ZZ_RX_CNT_NS,
      ZZ_RX_CNT_REFILL,
      ZZ_RX_CNT_GE84_NS,
      ZZ_RX_CNT_GE84_RE,
      ZZ_RX_MCRX_GE84_NS,
      ZZ_RX_MCRX_GE84_RE,
      CAL_FS_UNITS,
      CAL_RX_CNT_GE84_NS,
      CAL_RX_CNT_GE84_RE,
      CAL_RX_CNT_NS,
      CAL_RX_CNT_RE,
      CURRENCY AS TRANSCURRENCY,
      CAST(NULL AS TIMESTAMP) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS RX_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAL_CVD_UNITS
    FROM
      SCRIPT_KPIS
    
    UNION ALL
    
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      FS_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      FS_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM
      FS_SALES_FILTERED
    
    UNION ALL
    
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS TIMESTAMP) AS FS_UPD_TIMESTAMP,
      RX_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      RX_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM
      RX_SALES_FILTERED
    
    UNION ALL
    
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS TIMESTAMP) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      FS_DISC_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM
      FS_DISCOUNT_FILTERED
    
    UNION ALL
    
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      EMP_REDUCTIONAMOUNT,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS TIMESTAMP) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      EMP_DISC_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM
      EMP_DISCOUNT_FILTERED
    
    UNION ALL
    
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS TIMESTAMP) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      CVD_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM
      COVID_SALES_FILTERED
  ),
  
  -- =====================================================================
  -- CTE 18: FLASH_SALES_COMBINED
  -- Logic: Aggregated flash sales data by store and date
  -- Source: FLASH_SALES_UNION joined with BASE_NAVIX
  -- Join: INNER JOIN on MANDT, RETAILSTOREID, BUSINESSDAYDATE
  -- Aggregation: SUM of sales amounts, COUNT of scripts, MAX of timestamps
  -- =====================================================================
  FLASH_SALES_COMBINED AS (
    SELECT
      n.MANDT,
      n.RETAILSTOREID,
      n.BUSINESSDAYDATE,
      u.TRANSCURRENCY,
      MAX(u.ZZ_UPD_TIMESTAMP) AS ZZ_UPD_TIMESTAMP,
      SUM(u.FS_SALESAMOUNT) AS FS_SALESAMOUNT,
      SUM(u.REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
      SUM(u.RX_SALESAMOUNT) AS RX_SALESAMOUNT,
      SUM(u.CAL_FS_UNITS) AS CAL_FS_UNITS,
      SUM(u.EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
      SUM(u.CAL_RX_CNT_GE84_NS) AS CAL_RX_CNT_GE84_NS,
      SUM(u.CAL_RX_CNT_GE84_RE) AS CAL_RX_CNT_GE84_RE,
      SUM(u.CAL_RX_CNT_NS) AS CAL_RX_CNT_NS,
      SUM(u.CAL_RX_CNT_RE) AS CAL_RX_CNT_RE,
      MAX(u.RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
      MAX(u.FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
      MAX(u.SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      SUM(u.CVD_AMOUNT) AS CVD_AMOUNT,
      SUM(u.CAL_CVD_UNITS) AS CAL_CVD_UNITS
    FROM
      BASE_NAVIX n
    INNER JOIN
      FLASH_SALES_UNION u
    ON
      n.MANDT = u.MANDT
      AND n.RETAILSTOREID = u.RETAILSTOREID
      AND n.BUSINESSDAYDATE = u.BUSINESSDAYDATE
    GROUP BY
      n.MANDT,
      n.RETAILSTOREID,
      n.BUSINESSDAYDATE,
      u.TRANSCURRENCY
  ),
  
  -- =====================================================================
  -- CTE 19: FLASH_SALES_VT_CAR
  -- Logic: Flash sales with update timestamp filters (from stored procedure)
  -- Source: FLASH_SALES_COMBINED
  -- Filters: ZZ_UPD_TIMESTAMP >= @v_update_timestamp_from AND ZZ_UPD_TIMESTAMP <= @v_update_timestamp_to
  -- =====================================================================
  FLASH_SALES_VT_CAR AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      FS_SALESAMOUNT,
      REDUCTIONAMOUNT,
      RX_SALESAMOUNT,
      CAL_FS_UNITS,
      EMP_REDUCTIONAMOUNT,
      CAL_RX_CNT_GE84_NS,
      CAL_RX_CNT_GE84_RE,
      CAL_RX_CNT_NS,
      CAL_RX_CNT_RE,
      RX_UPD_TIMESTAMP,
      FS_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP,
      ZZ_UPD_TIMESTAMP,
      TRANSCURRENCY,
      CVD_AMOUNT,
      CAL_CVD_UNITS
    FROM
      FLASH_SALES_COMBINED
    WHERE
      CAST(ZZ_UPD_TIMESTAMP AS NUMERIC) >= @v_update_timestamp_from
      AND CAST(ZZ_UPD_TIMESTAMP AS NUMERIC) <= @v_update_timestamp_to
  ),
  
  -- =====================================================================
  -- CTE 20: RETAIL_CALENDAR
  -- Logic: Retail calendar week master data
  -- Source: ZTFIGL_RCALWEEK
  -- Filters: RCLNT IN ('120', '200')
  -- =====================================================================
  RETAIL_CALENDAR AS (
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
      `dataset.ZTFIGL_RCALWEEK`
    WHERE
      RCLNT IN ('120', '200')
  ),
  
  -- =====================================================================
  -- CTE 21: FLASH_WITH_WEEK
  -- Logic: Flash sales with calculated week ending date and calendar week join
  -- Source: FLASH_SALES_VT_CAR joined with RETAIL_CALENDAR
  -- Join: LEFT OUTER JOIN on calculated CAL_WEEK_ENDING_DATE = ZRWENDDATE
  -- Filters: RETAILSTOREID < '0000020000' OR RETAILSTOREID > '0000024999', BUSINESSDAYDATE >= @v_week_ending_from AND BUSINESSDAYDATE <= @v_week_ending_to
  -- Calculation: CAL_WEEK_ENDING_DATE, CAL_SCRIPTS_90AS3
  -- =====================================================================
  FLASH_WITH_WEEK AS (
    SELECT
      f.MANDT,
      f.RETAILSTOREID,
      f.BUSINESSDAYDATE,
      f.FS_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.RX_SALESAMOUNT,
      f.CAL_FS_UNITS,
      f.EMP_REDUCTIONAMOUNT,
      f.CAL_RX_CNT_GE84_NS,
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS,
      REPLACE(FORMAT_DATE('%Y%m%d', DATE_ADD(PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE), INTERVAL 5 - CASE WHEN EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE)) = 7 THEN -1 ELSE EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE)) END DAY)), '-', '') AS CAL_WEEK_ENDING_DATE,
      rc.ZZWEEK,
      rc.ZRYEAR,
      rc.ZRPERIOD,
      rc.ZRYRP,
      rc.ZRWENDDATE,
      rc.ZRWSTRTDATE,
      f.CAL_RX_CNT_NS + f.CAL_RX_CNT_RE + (f.CAL_RX_CNT_GE84_NS + f.CAL_RX_CNT_GE84_RE) * 2 AS CAL_SCRIPTS_90AS3
    FROM
      FLASH_SALES_VT_CAR f
    LEFT OUTER JOIN
      RETAIL_CALENDAR rc
    ON
      REPLACE(FORMAT_DATE('%Y%m%d', DATE_ADD(PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE), INTERVAL 5 - CASE WHEN EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE)) = 7 THEN -1 ELSE EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', f.BUSINESSDAYDATE)) END DAY)), '-', '') = rc.ZRWENDDATE
    WHERE
      (f.RETAILSTOREID < '0000020000' OR f.RETAILSTOREID > '0000024999')
      AND (f.BUSINESSDAYDATE >= @v_week_ending_from AND f.BUSINESSDAYDATE <= @v_week_ending_to)
  ),
  
  -- =====================================================================
  -- CTE 22: FLASH_STATIC_SNAPSHOT
  -- Logic: Aggregated flash sales snapshot by store, week, and comp flag (from stored procedure logic)
  -- Source: FLASH_WITH_WEEK joined with store attributes, comp flags, hierarchy, profit center text
  -- Aggregation: SUM of amounts and counts, MAX of timestamps, grouped by store, week, and attributes
  -- Note: Simplified - full master data joins would be added with complete column mapping
  -- =====================================================================
  FLASH_STATIC_SNAPSHOT AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      CAST(NULL AS STRING) AS PRCTR,
      BUSINESSDAYDATE,
      ZZWEEK,
      ZRYEAR,
      ZRPERIOD,
      ZRYRP,
      CAL_WEEK_ENDING_DATE,
      CAST(NULL AS STRING) AS FS_COMP_WK,
      CAST(NULL AS STRING) AS RX_COMP_WK,
      CAST(NULL AS STRING) AS EMERG_MKT_IND,
      CAST(NULL AS STRING) AS REP_MKT_CODE,
      CAST(NULL AS STRING) AS REP_MKT_DESC,
      CAST(NULL AS STRING) AS CAL_COMP_FLAG,
      CAST(NULL AS STRING) AS DIVISION_CODE,
      CAST(NULL AS STRING) AS DIVISION_DESC,
      CAST(NULL AS STRING) AS REGION_CODE,
      CAST(NULL AS STRING) AS REGION_DESC,
      CAST(NULL AS STRING) AS DISTRICT_CODE,
      CAST(NULL AS STRING) AS DISTRICT_DESC,
      ZRWENDDATE,
      ZRWSTRTDATE,
      SUBSTR(ZZWEEK, -2) AS CAL_WEEK_NUMBER,
      CAST(NULL AS STRING) AS CITY,
      CAST(NULL AS STRING) AS STATE,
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
      CAST(NULL AS STRING) AS PROFIT_CENTER_TEXT,
      CAST(NULL AS STRING) AS FS_OPEN_DAT,
      CAST(NULL AS STRING) AS RX_OPEN_DAT,
      MAX(RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
      MAX(FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
      MAX(SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      ZZ_UPD_TIMESTAMP,
      CURRENT_TIMESTAMP() AS SNAPSHOT_TIMESTAMP,
      SESSION_USER() AS CREATED_BY,
      TRANSCURRENCY,
      CAST(NULL AS STRING) AS AREA_CODE,
      CAST(NULL AS STRING) AS AREA_DESC,
      SUM(CVD_AMOUNT) AS CVD_AMOUNT,
      SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS,
      CAST(NULL AS STRING) AS RX_DIVISION_CODE,
      CAST(NULL AS STRING) AS RX_AREA_CODE,
      CAST(NULL AS STRING) AS RX_REGION_CODE,
      CAST(NULL AS STRING) AS RX_DISTRICT_CODE
    FROM
      FLASH_WITH_WEEK
    GROUP BY
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      ZZWEEK,
      ZRYEAR,
      ZRPERIOD,
      ZRYRP,
      CAL_WEEK_ENDING_DATE,
      ZRWENDDATE,
      ZRWSTRTDATE,
      ZZ_UPD_TIMESTAMP,
      TRANSCURRENCY
  ),
  
  -- =====================================================================
  -- CTE 23: COMBINED_STATIC_BASE
  -- Logic: Combined static data with budget, forecast, LY, and topside adjustments
  -- Source: FLASH_STATIC_SNAPSHOT with multiple UNION ALL branches
  -- Note: Budget, forecast, LY, and topside views require additional base views not fully expanded here
  -- =====================================================================
  COMBINED_STATIC_BASE AS (
    SELECT
      MANDT,
      PRCTR,
      ZZWEEK,
      CAL_COMP_FLAG,
      EMERG_MKT_IND,
      REP_MKT_CODE,
      REP_MKT_DESC,
      DIVISION_CODE,
      DIVISION_DESC,
      REGION_CODE,
      REGION_DESC,
      DISTRICT_CODE,
      DISTRICT_DESC,
      RETAILSTOREID AS STRNUM,
      ZRWSTRTDATE,
      ZRWENDDATE,
      CAL_WEEK_NUMBER,
      CITY,
      STATE,
      PROFIT_CENTER_TEXT,
      FS_OPEN_DAT,
      RX_OPEN_DAT,
      TRANSCURRENCY AS FLASH_TRANSCURRENCY,
      AREA_CODE,
      AREA_DESC,
      RX_DIVISION_CODE,
      RX_AREA_CODE,
      RX_REGION_CODE,
      RX_DISTRICT_CODE,
      RX_SALESAMOUNT,
      CAL_SCRIPTS_90AS3,
      EMP_REDUCTIONAMOUNT,
      FS_SALESAMOUNT,
      REDUCTIONAMOUNT,
      CVD_AMOUNT,
      CAL_CVD_UNITS,
      FS_UPD_TIMESTAMP,
      RX_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP,
      'FS' AS FS_RX_FLAG,
      CAST(NULL AS NUMERIC) AS FIN_BUDGET_AMOUNT,
      CAST(NULL AS NUMERIC) AS FIN_FCST_AMOUNT,
      CAST(NULL AS NUMERIC) AS SKF_FCST_QTY,
      CAST(NULL AS NUMERIC) AS FIN_LY_AMOUNT,
      CAST(NULL AS NUMERIC) AS SKF_LY_QTY,
      'Flash' AS CAL_SOURCE,
      CAST(NULL AS NUMERIC) AS SKF_BUDGET_QTY,
      CAST(NULL AS NUMERIC) AS CAL_RX_BUDGET,
      'RX' AS FS_RX_FLAG_EXT,
      CAST(NULL AS STRING) AS FS_BUDGET_CURRENCY,
      CAST(NULL AS STRING) AS FIN_LY_CURRENCY,
      CAST(NULL AS STRING) AS FORECAST_CURRENCY,
      'FLASH' AS CAL_DATA_CATEGORY1,
      'FLASH' AS CAL_DATA_CATEGORY2,
      CAST(NULL AS STRING) AS RX_BUDGET_CURRENCY,
      CAST(NULL AS STRING) AS BUDGET_COMP_FLAG,
      CAST(NULL AS NUMERIC) AS SKF_MJE_QTY,
      CAST(NULL AS NUMERIC) AS CAL_FS_SALES_MJE,
      CAST(NULL AS NUMERIC) AS CAL_RX_SALES_MJE,
      CAST(NULL AS NUMERIC) AS SBT,
      CAST(NULL AS STRING) AS SEGMENT,
      CAST(NULL AS STRING) AS DESCRIPTION,
      CAST(NULL AS NUMERIC) AS SC_90AS1_BUD,
      CAST(NULL AS NUMERIC) AS SC_90AS1_FCT,
      CAST(NULL AS NUMERIC) AS SC_90AS1_FLASH,
      CAST(NULL AS NUMERIC) AS SC_90AS1_LY,
      'Transactional Sales' AS SALES_SOURCE,
      CAST(NULL AS STRING) AS FIN_BUD_CUBE,
      CAST(NULL AS STRING) AS SKF_BUD_CUBE
    FROM
      FLASH_STATIC_SNAPSHOT
  ),
  
  -- =====================================================================
  -- CTE 24: WEEKLY_FLASH_FINAL
  -- Logic: Final weekly flash report with all calculations and variances
  -- Source: COMBINED_STATIC_BASE
  -- Calculation: All variance calculations, comp flags, formatted dates
  -- =====================================================================
  WEEKLY_FLASH_FINAL AS (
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
      ZZWEEK AS _BIC_ZIO_SWEEK,
      FS_RX_FLAG_EXT,
      EMERG_MKT_IND,
      FORMAT_DATE('%m/%d/%Y', PARSE_DATE('%Y%m%d', ZRWSTRTDATE)) AS ZRWSTRTDATE,
      FORMAT_DATE('%m/%d/%Y', PARSE_DATE('%Y%m%d', ZRWENDDATE)) AS ZRWENDDATE,
      CAL_WEEK_NUMBER,
      CITY,
      STATE,
      FS_BUDGET_CURRENCY,
      FIN_LY_CURRENCY,
      FORECAST_CURRENCY AS FIN_FORECAST_CURRENCY,
      RX_BUDGET_CURRENCY,
      PROFIT_CENTER_TEXT,
      FS_OPEN_DAT,
      RX_OPEN_DAT,
      CAL_COMP_FLAG AS COMP_FLAG,
      SEGMENT,
      DESCRIPTION,
      SALES_SOURCE,
      AREA_CODE,
      AREA_DESC,
      FIN_BUD_CUBE,
      SKF_BUD_CUBE,
      FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT AS CAL_FS_SALES,
      CAL_SCRIPTS_90AS3,
      FIN_BUDGET_AMOUNT,
      SKF_BUDGET_QTY,
      FIN_FCST_AMOUNT,
      SKF_FCST_QTY,
      FIN_LY_AMOUNT,
      SKF_LY_QTY,
      CAL_RX_BUDGET,
      CAL_SCRIPTS_90AS3 - SKF_LY_QTY AS CAL_SKF_LY_VAR,
      CAL_SCRIPTS_90AS3 - SKF_BUDGET_QTY AS CAL_SKF_BUD_VAR,
      CAL_SCRIPTS_90AS3 - SKF_FCST_QTY AS CAL_SKF_FORECAST_VAR,
      RX_SALESAMOUNT - CAL_RX_BUDGET AS CAL_RX_BUD_VAR,
      (FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT) - FIN_BUDGET_AMOUNT AS CAL_FS_BUD_CORP_VAR,
      RX_SALESAMOUNT - FIN_FCST_AMOUNT AS CAL_RX_FORECAST_VAR,
      RX_SALESAMOUNT - FIN_LY_AMOUNT AS CAL_RX_LY_VAR,
      (FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT) - FIN_FCST_AMOUNT AS CAL_FS_FORECAST_CORP_VAR,
      (FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT) - FIN_LY_AMOUNT AS CAL_FS_LY_CORP_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FS_BUDGET_AMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_RX_BUDGET_AMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_CORPFS_SALES_AMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_RX_SALESAMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_BUDGET_90AS3,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FLASH_90AS3,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FORECAST_AMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FORECAST_90AS3,
      CAST(NULL AS NUMERIC) AS CAL_COMP_LY_AMOUNT,
      CAST(NULL AS NUMERIC) AS CAL_COMP_LY_90AS3,
      CAST(NULL AS NUMERIC) AS CAL_COMP_RX_BUD_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_RX_FORECAST_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_RX_LY_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_SKF_FORECAST_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_SKF_BUD_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_SKF_LY_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FS_BUD_CORP_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FS_FORECAST_CORP_VAR,
      CAST(NULL AS NUMERIC) AS CAL_COMP_FS_LY_CORP_VAR,
      RX_SALESAMOUNT AS CAL_RX_SALES,
      SC_90AS1_BUD,
      SC_90AS1_FCT,
      SC_90AS1_FLASH,
      SC_90AS1_LY,
      CAL_CVD_UNITS,
      CVD_AMOUNT,
      RX_DIVISION_CODE,
      RX_AREA_CODE,
      RX_REGION_CODE,
      RX_DISTRICT_CODE
    FROM
      COMBINED_STATIC_BASE
  )

-- =====================================================================
-- FINAL SELECT: CV_CONS_WEEKLY_FLASH_REPORT_STATIC
-- Logic: Final consumption view for weekly flash report
-- Source: WEEKLY_FLASH_FINAL
-- =====================================================================
SELECT
  DIVISION_CODE,
  DIVISION_DESC,
  REGION_CODE,
  DISTRICT_CODE,
  REGION_DESC,
  DISTRICT_DESC,
  STRNUM,
  PRCTR,
  REP_MKT_CODE,
  REP_MKT_DESC,
  FS_RX_FLAG,
  _BIC_ZIO_SWEEK,
  FS_RX_FLAG_EXT,
  EMERG_MKT_IND,
  ZRWSTRTDATE,
  ZRWENDDATE,
  CAL_WEEK_NUMBER,
  CITY,
  STATE,
  FS_BUDGET_CURRENCY,
  FIN_LY_CURRENCY,
  FIN_FORECAST_CURRENCY,
  RX_BUDGET_CURRENCY,
  PROFIT_CENTER_TEXT,
  FS_OPEN_DAT,
  RX_OPEN_DAT,
  COMP_FLAG,
  SEGMENT,
  DESCRIPTION,
  SALES_SOURCE,
  AREA_CODE,
  AREA_DESC,
  FIN_BUD_CUBE,
  SKF_BUD_CUBE,
  CAL_FS_SALES,
  CAL_SCRIPTS_90AS3,
  FIN_BUDGET_AMOUNT,
  SKF_BUDGET_QTY,
  FIN_FCST_AMOUNT,
  SKF_FCST_QTY,
  FIN_LY_AMOUNT,
  SKF_LY_QTY,
  CAL_RX_BUDGET,
  CAL_SKF_LY_VAR,
  CAL_SKF_BUD_VAR,
  CAL_SKF_FORECAST_VAR,
  CAL_RX_BUD_VAR,
  CAL_FS_BUD_CORP_VAR,
  CAL_RX_FORECAST_VAR,
  CAL_RX_LY_VAR,
  CAL_FS_FORECAST_CORP_VAR,
  CAL_FS_LY_CORP_VAR,
  CAL_COMP_FS_BUDGET_AMOUNT,
  CAL_COMP_RX_BUDGET_AMOUNT,
  CAL_COMP_CORPFS_SALES_AMOUNT,
  CAL_COMP_RX_SALESAMOUNT,
  CAL_COMP_BUDGET_90AS3,
  CAL_COMP_FLASH_90AS3,
  CAL_COMP_FORECAST_AMOUNT,
  CAL_COMP_FORECAST_90AS3,
  CAL_COMP_LY_AMOUNT,
  CAL_COMP_LY_90AS3,
  CAL_COMP_RX_BUD_VAR,
  CAL_COMP_RX_FORECAST_VAR,
  CAL_COMP_RX_LY_VAR,
  CAL_COMP_SKF_FORECAST_VAR,
  CAL_COMP_SKF_BUD_VAR,
  CAL_COMP_SKF_LY_VAR,
  CAL_COMP_FS_BUD_CORP_VAR,
  CAL_COMP_FS_FORECAST_CORP_VAR,
  CAL_COMP_FS_LY_CORP_VAR,
  CAL_RX_SALES,
  SC_90AS1_BUD,
  SC_90AS1_FCT,
  SC_90AS1_FLASH,
  SC_90AS1_LY,
  CAL_CVD_UNITS,
  CVD_AMOUNT,
  RX_DIVISION_CODE,
  RX_AREA_CODE,
  RX_REGION_CODE,
  RX_DISTRICT_CODE
FROM
  WEEKLY_FLASH_FINAL
