-- =====================================================================
-- Consolidated BigQuery SQL for CV_CONS_WEEKLY_FLASH_REPORT_STATIC
-- Final Consumer: Weekly Flash Report Static Consumption View
-- 
-- This consolidated query represents the complete dependency chain from
-- terminal physical sources through all intermediate transformations to
-- the final consumer view.
--
-- Runtime Parameters:
-- @ip_version STRING - Comparison version flag
-- @ip_week_ending_from STRING - Week ending date range start (YYYYMMDD)
-- @ip_week_ending_to STRING - Week ending date range end (YYYYMMDD)
-- @ip_upd_timestamp_from STRING - Update timestamp range start
-- @ip_upd_timestamp_to STRING - Update timestamp range end
-- =====================================================================

WITH
  -- =====================================================================
  -- CTE 1: NAVIX
  -- Logic: Base navigation index providing store-day currency information
  -- Source: POSDW_NAVIX
  -- =====================================================================
  NAVIX AS (
    SELECT
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CURRENCY
    FROM `dataset.POSDW_NAVIX`
  ),
  
  -- =====================================================================
  -- CTE 2: CV_BASE_TLOGF
  -- Logic: Base transaction log flat table with filters and aggregation
  -- Source: POSDW_TLOGF
  -- Filters: RECORDQUALIFIER IN ('5','6'), TRANSTYPECODE NOT IN ('1107','1197','1020'), 
  --          WORKSTATIONID <> '0000000000', ARCHIVED = '', ZZ_UPD_TIMESTAMP <> 0
  -- Aggregation: SUM(SALESAMOUNT), SUM(REDUCTIONAMOUNT) by store, day, and transaction attributes
  -- =====================================================================
  CV_BASE_TLOGF AS (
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
    FROM `dataset.POSDW_TLOGF`
    WHERE RECORDQUALIFIER IN ('5', '6')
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
  -- CTE 3: CV_BASE_TLOGF_X
  -- Logic: Base transaction log extensions for prescription metrics
  -- Source: POSDW_TLOGF_X
  -- Filters: RECORDQUALIFIER = '25', WORKSTATIONID <> '0000000000', ZZ_UPD_TIMESTAMP <> '0'
  -- =====================================================================
  CV_BASE_TLOGF_X AS (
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
    FROM `dataset.POSDW_TLOGF_X`
    WHERE RECORDQUALIFIER = '25'
      AND WORKSTATIONID <> '0000000000'
      AND ZZ_UPD_TIMESTAMP <> '0'
  ),
  
  -- =====================================================================
  -- CTE 4: CV_BASE_TLOGF_COVID
  -- Logic: COVID-specific transaction log for vaccine sales
  -- Source: _POSDW_TLOGF
  -- Filters: RECORDQUALIFIER IN ('5','6'), TRANSTYPECODE NOT IN ('1107','1197','1020'),
  --          WORKSTATIONID <> '0000000000', ARCHIVED = '', ZZ_UPD_TIMESTAMP <> '0',
  --          ITEMID = 'A01-433556'
  -- Aggregation: SUM(SALESAMOUNT) by store, day, and transaction attributes
  -- =====================================================================
  CV_BASE_TLOGF_COVID AS (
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
    FROM `dataset._POSDW_TLOGF`
    WHERE RECORDQUALIFIER IN ('5', '6')
      AND TRANSTYPECODE NOT IN ('1107', '1197', '1020')
      AND WORKSTATIONID <> '0000000000'
      AND ARCHIVED = ''
      AND ZZ_UPD_TIMESTAMP <> '0'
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
  -- CTE 5: CV_BASE_PARAMETERS
  -- Logic: Parameter configuration table for retail and discount type codes
  -- Source: ZTFIRP_FLASH_PRM
  -- =====================================================================
  CV_BASE_PARAMETERS AS (
    SELECT
      MANDT,
      PARAM_NAME,
      PARAM_VALUE_LOW AS LOW_CHAR,
      PARAM_VALUE_HIGH AS HIGH_CHAR
    FROM `dataset.ZTFIRP_FLASH_PRM`
  ),
  
  -- =====================================================================
  -- CTE 6: FS_SALES
  -- Logic: Front store sales filtered by retail type codes
  -- Source: CV_BASE_TLOGF joined with CV_BASE_PARAMETERS
  -- Filters: RECORDQUALIFIER = '5', PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
  -- =====================================================================
  FS_SALES AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS FS_SALESAMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS FS_UPD_TIMESTAMP
    FROM CV_BASE_TLOGF t
    INNER JOIN CV_BASE_PARAMETERS p
      ON t.RETAILTYPECODE = p.LOW_CHAR
    WHERE t.RECORDQUALIFIER = '5'
      AND p.PARAM_NAME = 'FS_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 7: FS_DISCOUNT
  -- Logic: Front store discount amounts filtered by discount type codes
  -- Source: CV_BASE_TLOGF joined with CV_BASE_PARAMETERS
  -- Filters: RECORDQUALIFIER = '6', PARAM_NAME = 'FS_DISC_TYPE_CODE'
  -- =====================================================================
  FS_DISCOUNT AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.REDUCTIONAMOUNT,
      t.DISCTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS FS_DISC_UPD_TIMESTAMP
    FROM CV_BASE_TLOGF t
    INNER JOIN CV_BASE_PARAMETERS p
      ON t.DISCTYPECODE = p.LOW_CHAR
    WHERE t.RECORDQUALIFIER = '6'
      AND p.PARAM_NAME = 'FS_DISC_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 8: EMP_DISCOUNT
  -- Logic: Employee discount amounts filtered by employee discount type codes
  -- Source: CV_BASE_TLOGF joined with CV_BASE_PARAMETERS
  -- Filters: RECORDQUALIFIER = '6', PARAM_NAME = 'EMP_DISC_TYPE_CODE'
  -- =====================================================================
  EMP_DISCOUNT AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.REDUCTIONAMOUNT AS EMP_REDUCTIONAMOUNT,
      t.DISCTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS EMP_DISC_UPD_TIMESTAMP
    FROM CV_BASE_TLOGF t
    INNER JOIN CV_BASE_PARAMETERS p
      ON t.DISCTYPECODE = p.LOW_CHAR
    WHERE t.RECORDQUALIFIER = '6'
      AND p.PARAM_NAME = 'EMP_DISC_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 9: RX_SALES
  -- Logic: Pharmacy sales filtered by retail type codes
  -- Source: CV_BASE_TLOGF joined with CV_BASE_PARAMETERS
  -- Filters: RECORDQUALIFIER = '5', PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  -- =====================================================================
  RX_SALES AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS RX_SALESAMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS RX_UPD_TIMESTAMP
    FROM CV_BASE_TLOGF t
    INNER JOIN CV_BASE_PARAMETERS p
      ON t.RETAILTYPECODE = p.LOW_CHAR
    WHERE t.RECORDQUALIFIER = '5'
      AND p.PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 10: COVID_SALES
  -- Logic: COVID vaccine sales filtered by retail type codes
  -- Source: CV_BASE_TLOGF_COVID joined with CV_BASE_PARAMETERS
  -- Filters: PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  -- =====================================================================
  COVID_SALES AS (
    SELECT
      t.MANDT,
      t.RETAILSTOREID,
      t.BUSINESSDAYDATE,
      t.SALESAMOUNT AS CVD_AMOUNT,
      t.RETAILTYPECODE,
      t.TRANSCURRENCY,
      t.ZZ_UPD_TIMESTAMP AS CVD_UPD_TIMESTAMP
    FROM CV_BASE_TLOGF_COVID t
    INNER JOIN CV_BASE_PARAMETERS p
      ON t.RETAILTYPECODE = p.LOW_CHAR
    WHERE p.PARAM_NAME = 'RX_RETAIL_TYPE_CODE'
  ),
  
  -- =====================================================================
  -- CTE 11: SCRIPT_KPIs
  -- Logic: Prescription metrics with calculated KPIs for units and counts
  -- Source: CV_BASE_TLOGF_X joined with NAVIX
  -- Calculation: CAL_FS_UNITS (based on ZZ_CUSTTYPE), CAL_RX_CNT_GE84_NS, 
  --              CAL_RX_CNT_GE84_RE, CAL_RX_CNT_NS, CAL_RX_CNT_RE, CAL_CVD_UNITS
  -- =====================================================================
  SCRIPT_KPIs AS (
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
    FROM CV_BASE_TLOGF_X s
    INNER JOIN NAVIX n
      ON s.MANDT = n.MANDT
      AND s.RETAILSTOREID = n.RETAILSTOREID
      AND s.BUSINESSDAYDATE = n.BUSINESSDAYDATE
  ),
  
  -- =====================================================================
  -- CTE 12: FLASH_SALES_UNION
  -- Logic: Union all flash sales components (FS, RX, scripts, discounts, COVID)
  -- Source: Multiple CTEs unioned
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
      CAL_RX_CNT_GE84_NS,
      CAL_RX_CNT_GE84_RE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAL_RX_CNT_NS,
      CAL_RX_CNT_RE,
      CURRENCY AS TRANSCURRENCY,
      CAST(NULL AS DATETIME) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS RX_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAL_CVD_UNITS
    FROM SCRIPT_KPIs
    
    UNION ALL
    
    SELECT
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      FS_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS SCRIPTS_UPD_TIMESTAMP,
      FS_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM FS_SALES
    
    UNION ALL
    
    SELECT
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      EMP_REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS DATETIME) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS SCRIPTS_UPD_TIMESTAMP,
      EMP_DISC_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM EMP_DISCOUNT
    
    UNION ALL
    
    SELECT
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS DATETIME) AS FS_UPD_TIMESTAMP,
      RX_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS SCRIPTS_UPD_TIMESTAMP,
      RX_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM RX_SALES
    
    UNION ALL
    
    SELECT
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS DATETIME) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS SCRIPTS_UPD_TIMESTAMP,
      FS_DISC_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CAST(NULL AS FLOAT64) AS CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM FS_DISCOUNT
    
    UNION ALL
    
    SELECT
      CAST(NULL AS STRING) AS ZZ_RX_CNT_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_REFILL,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_CNT_GE84_RE,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_NS,
      CAST(NULL AS STRING) AS ZZ_RX_MCRX_GE84_RE,
      CAST(NULL AS INT64) AS CAL_FS_UNITS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_GE84_RE,
      CAST(NULL AS FLOAT64) AS FS_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS EMP_REDUCTIONAMOUNT,
      CAST(NULL AS FLOAT64) AS RX_SALESAMOUNT,
      CAST(NULL AS FLOAT64) AS REDUCTIONAMOUNT,
      MANDT,
      RETAILSTOREID,
      BUSINESSDAYDATE,
      CAST(NULL AS INT64) AS CAL_RX_CNT_NS,
      CAST(NULL AS INT64) AS CAL_RX_CNT_RE,
      TRANSCURRENCY,
      CAST(NULL AS DATETIME) AS FS_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS RX_UPD_TIMESTAMP,
      CAST(NULL AS DATETIME) AS SCRIPTS_UPD_TIMESTAMP,
      CVD_UPD_TIMESTAMP AS ZZ_UPD_TIMESTAMP,
      CVD_AMOUNT,
      CAST(NULL AS INT64) AS CAL_CVD_UNITS
    FROM COVID_SALES
  ),
  
  -- =====================================================================
  -- CTE 13: CV_COMP_FLASH_SALES
  -- Logic: Aggregated flash sales combining all components by store and day
  -- Source: FLASH_SALES_UNION joined with NAVIX
  -- Aggregation: SUM of all sales, discounts, and script counts
  -- =====================================================================
  CV_COMP_FLASH_SALES AS (
    SELECT
      n.MANDT,
      n.RETAILSTOREID,
      n.BUSINESSDAYDATE,
      SUM(u.FS_SALESAMOUNT) AS FS_SALESAMOUNT,
      SUM(u.REDUCTIONAMOUNT) AS REDUCTIONAMOUNT,
      SUM(u.RX_SALESAMOUNT) AS RX_SALESAMOUNT,
      SUM(u.CAL_FS_UNITS) AS CAL_FS_UNITS,
      SUM(u.EMP_REDUCTIONAMOUNT) AS EMP_REDUCTIONAMOUNT,
      SUM(u.CAL_RX_CNT_GE84_NS) AS CAL_RX_CNT_GE84_NS,
      SUM(u.CAL_RX_CNT_GE84_RE) AS CAL_RX_CNT_GE84_RE,
      SUM(u.CAL_RX_CNT_NS) AS CAL_RX_CNT_NS,
      SUM(u.CAL_RX_CNT_RE) AS CAL_RX_CNT_RE,
      u.TRANSCURRENCY,
      MAX(u.FS_UPD_TIMESTAMP) AS FS_UPD_TIMESTAMP,
      MAX(u.RX_UPD_TIMESTAMP) AS RX_UPD_TIMESTAMP,
      MAX(u.SCRIPTS_UPD_TIMESTAMP) AS SCRIPTS_UPD_TIMESTAMP,
      u.ZZ_UPD_TIMESTAMP,
      SUM(u.CVD_AMOUNT) AS CVD_AMOUNT,
      SUM(u.CAL_CVD_UNITS) AS CAL_CVD_UNITS
    FROM NAVIX n
    INNER JOIN FLASH_SALES_UNION u
      ON n.MANDT = u.MANDT
      AND n.RETAILSTOREID = u.RETAILSTOREID
      AND n.BUSINESSDAYDATE = u.BUSINESSDAYDATE
    GROUP BY
      n.MANDT,
      n.RETAILSTOREID,
      n.BUSINESSDAYDATE,
      u.TRANSCURRENCY,
      u.ZZ_UPD_TIMESTAMP
  ),
  
  -- =====================================================================
  -- CTE 14: FLASH_WITH_WEEK
  -- Logic: Flash sales with calculated week ending date and filters
  -- Source: CV_COMP_FLASH_SALES
  -- Filters: RETAILSTOREID outside test range (20000-24999), 
  --          ZZ_UPD_TIMESTAMP within parameter range,
  --          BUSINESSDAYDATE within week parameter range
  -- Calculation: CAL_WEEK_ENDING_DATE (Saturday of the week)
  -- =====================================================================
  FLASH_WITH_WEEK AS (
    SELECT
      MANDT,
      BUSINESSDAYDATE,
      FS_SALESAMOUNT,
      REDUCTIONAMOUNT,
      RX_SALESAMOUNT,
      CAL_FS_UNITS,
      EMP_REDUCTIONAMOUNT,
      CAL_RX_CNT_GE84_NS,
      CAL_RX_CNT_GE84_RE,
      RETAILSTOREID,
      CAL_RX_CNT_NS,
      CAL_RX_CNT_RE,
      RX_UPD_TIMESTAMP,
      FS_UPD_TIMESTAMP,
      SCRIPTS_UPD_TIMESTAMP,
      ZZ_UPD_TIMESTAMP,
      TRANSCURRENCY,
      CVD_AMOUNT,
      CAL_CVD_UNITS,
      REPLACE(CAST(DATE_ADD(PARSE_DATE('%Y%m%d', BUSINESSDAYDATE), 
        INTERVAL (5 - CASE WHEN EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', BUSINESSDAYDATE)) = 7 
        THEN -1 ELSE EXTRACT(DAYOFWEEK FROM PARSE_DATE('%Y%m%d', BUSINESSDAYDATE)) END) DAY) 
        AS STRING FORMAT 'YYYYMMDD'), '-', '') AS CAL_WEEK_ENDING_DATE
    FROM CV_COMP_FLASH_SALES
    WHERE (RETAILSTOREID < '0000020000' OR RETAILSTOREID > '0000024999')
      AND CAST(ZZ_UPD_TIMESTAMP AS NUMERIC) >= CAST(COALESCE(@ip_upd_timestamp_from, '19000101000000') AS NUMERIC)
      AND CAST(ZZ_UPD_TIMESTAMP AS NUMERIC) <= CAST(COALESCE(@ip_upd_timestamp_to, '99991231125959') AS NUMERIC)
      AND BUSINESSDAYDATE >= @ip_week_ending_from
      AND BUSINESSDAYDATE <= @ip_week_ending_to
  ),
  
  -- =====================================================================
  -- CTE 15: RETAIL_CALENDAR
  -- Logic: Retail calendar week master data
  -- Source: ZTFIGL_RCALWEEK
  -- Filters: RCLNT IN ('120', '200')
  -- =====================================================================
  RETAIL_CALENDAR AS (
    SELECT
      RCLNT,
      ZZWEEK,
      ZRYEAR,
      ZRPERIOD,
      ZRYRP,
      ZRWENDDATE,
      ZRWSTRTDATE
    FROM `SAP_S4.ZTFIGL_RCALWEEK`
    WHERE RCLNT IN ('120', '200')
  ),
  
  -- =====================================================================
  -- CTE 16: FLASH_WITH_CALENDAR
  -- Logic: Flash sales joined with retail calendar for week attributes
  -- Source: FLASH_WITH_WEEK left joined with RETAIL_CALENDAR
  -- Join: ON CAL_WEEK_ENDING_DATE = ZRWENDDATE
  -- =====================================================================
  FLASH_WITH_CALENDAR AS (
    SELECT
      rc.ZZWEEK,
      rc.ZRYEAR,
      rc.ZRPERIOD,
      rc.ZRYRP,
      rc.ZRWENDDATE,
      rc.ZRWSTRTDATE,
      f.MANDT,
      f.BUSINESSDAYDATE,
      f.FS_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.RX_SALESAMOUNT,
      f.CAL_FS_UNITS,
      f.EMP_REDUCTIONAMOUNT,
      f.CAL_RX_CNT_GE84_NS,
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_WEEK_ENDING_DATE,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.RETAILSTOREID,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS
    FROM FLASH_WITH_WEEK f
    LEFT OUTER JOIN RETAIL_CALENDAR rc
      ON f.CAL_WEEK_ENDING_DATE = rc.ZRWENDDATE
  ),
  
  -- =====================================================================
  -- CTE 17: COMP_FLAG
  -- Logic: Store comparability flags by version and week
  -- Source: CV_BASE_MD_COMPFL_S4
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
    FROM `dataset.CV_BASE_MD_COMPFL_S4`
    WHERE COMP_VER = @ip_version
  ),
  
  -- =====================================================================
  -- CTE 18: HIERARCHY
  -- Logic: Store hierarchy for core retail stores
  -- Source: CV_BASE_MD_HRRP_NODE_S4
  -- Filters: PARNODE contains 'CORE_RET', HRYVALTO = '99991231'
  -- =====================================================================
  HIERARCHY AS (
    SELECT
      PARNODE,
      HRYVALTO,
      MANDT,
      NODEVALUE
    FROM `dataset.CV_BASE_MD_HRRP_NODE_S4`
    WHERE REGEXP_CONTAINS(PARNODE, r'.*CORE_RET.*')
      AND HRYVALTO = '99991231'
  ),
  
  -- =====================================================================
  -- CTE 19: STORE_ATTR
  -- Logic: Store attributes including market, division, region, district
  -- Source: CV_BASE_MD_SRPACT_S4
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
    FROM `dataset.CV_BASE_MD_SRPACT_S4`
  ),
  
  -- =====================================================================
  -- CTE 20: FLASH_WITH_STORE_ATTR
  -- Logic: Flash sales with store attributes
  -- Source: FLASH_WITH_CALENDAR left joined with STORE_ATTR
  -- Join: ON RETAILSTOREID = STRNUM
  -- =====================================================================
  FLASH_WITH_STORE_ATTR AS (
    SELECT
      sa.PRCTR,
      sa.EMERG_MKT_IND,
      sa.REP_MKT_CODE,
      sa.REP_MKT_DESC,
      sa.DIVISION_CODE,
      sa.DIVISION_DESC,
      sa.REGION_CODE,
      sa.REGION_DESC,
      sa.DISTRICT_CODE,
      sa.DISTRICT_DESC,
      sa.CITY,
      sa.STATE,
      sa.FS_OPEN_DAT,
      sa.RX_OPEN_DAT,
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_RX_CNT_GE84_NS,
      f.EMP_REDUCTIONAMOUNT,
      f.CAL_FS_UNITS,
      f.RX_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.FS_SALESAMOUNT,
      f.BUSINESSDAYDATE,
      f.MANDT,
      f.ZZWEEK,
      f.ZRYEAR,
      f.ZRPERIOD,
      f.ZRYRP,
      f.CAL_WEEK_ENDING_DATE,
      f.RETAILSTOREID,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.ZRWENDDATE,
      f.ZRWSTRTDATE,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      sa.AREA_CODE,
      sa.AREA_DESC,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS,
      sa.RX_DIVISION_CODE,
      sa.RX_AREA_CODE,
      sa.RX_REGION_CODE,
      sa.RX_DISTRICT_CODE
    FROM FLASH_WITH_CALENDAR f
    LEFT OUTER JOIN STORE_ATTR sa
      ON f.RETAILSTOREID = sa.STRNUM
  ),
  
  -- =====================================================================
  -- CTE 21: FLASH_CORE_RETAIL
  -- Logic: Flash sales filtered to core retail stores via hierarchy
  -- Source: HIERARCHY inner joined with FLASH_WITH_STORE_ATTR
  -- Join: ON NODEVALUE = PRCTR
  -- =====================================================================
  FLASH_CORE_RETAIL AS (
    SELECT
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_RX_CNT_GE84_NS,
      f.EMP_REDUCTIONAMOUNT,
      f.CAL_FS_UNITS,
      f.RX_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.FS_SALESAMOUNT,
      f.BUSINESSDAYDATE,
      f.MANDT,
      f.ZZWEEK,
      f.ZRYEAR,
      f.ZRPERIOD,
      f.ZRYRP,
      f.CAL_WEEK_ENDING_DATE,
      f.RETAILSTOREID,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.ZRWENDDATE,
      f.ZRWSTRTDATE,
      f.PRCTR,
      f.EMERG_MKT_IND,
      f.REP_MKT_CODE,
      f.REP_MKT_DESC,
      f.DIVISION_CODE,
      f.DIVISION_DESC,
      f.REGION_CODE,
      f.REGION_DESC,
      f.DISTRICT_CODE,
      f.DISTRICT_DESC,
      f.CITY,
      f.STATE,
      f.FS_OPEN_DAT,
      f.RX_OPEN_DAT,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      f.AREA_CODE,
      f.AREA_DESC,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS,
      f.RX_DIVISION_CODE,
      f.RX_AREA_CODE,
      f.RX_REGION_CODE,
      f.RX_DISTRICT_CODE
    FROM HIERARCHY h
    INNER JOIN FLASH_WITH_STORE_ATTR f
      ON h.NODEVALUE = f.PRCTR
  ),
  
  -- =====================================================================
  -- CTE 22: FLASH_WITH_COMP_FLAG
  -- Logic: Flash sales with comparability flags
  -- Source: FLASH_CORE_RETAIL left joined with COMP_FLAG
  -- Join: ON PRCTR = PRCTR AND ZZWEEK = ZWEEK
  -- =====================================================================
  FLASH_WITH_COMP_FLAG AS (
    SELECT
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_RX_CNT_GE84_NS,
      f.EMP_REDUCTIONAMOUNT,
      f.CAL_FS_UNITS,
      f.RX_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.FS_SALESAMOUNT,
      f.BUSINESSDAYDATE,
      f.MANDT,
      f.ZZWEEK,
      f.ZRYEAR,
      f.ZRPERIOD,
      f.ZRYRP,
      f.CAL_WEEK_ENDING_DATE,
      f.RETAILSTOREID,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.ZRWENDDATE,
      f.ZRWSTRTDATE,
      f.PRCTR,
      f.EMERG_MKT_IND,
      f.REP_MKT_CODE,
      f.REP_MKT_DESC,
      f.DIVISION_CODE,
      f.DIVISION_DESC,
      f.REGION_CODE,
      f.REGION_DESC,
      f.DISTRICT_CODE,
      f.DISTRICT_DESC,
      f.CITY,
      f.STATE,
      f.FS_OPEN_DAT,
      f.RX_OPEN_DAT,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      f.AREA_CODE,
      f.AREA_DESC,
      cf.FS_COMP_WK,
      cf.RX_COMP_WK,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS,
      f.RX_DIVISION_CODE,
      f.RX_AREA_CODE,
      f.RX_REGION_CODE,
      f.RX_DISTRICT_CODE
    FROM FLASH_CORE_RETAIL f
    LEFT OUTER JOIN COMP_FLAG cf
      ON f.PRCTR = cf.PRCTR
      AND f.ZZWEEK = cf.ZWEEK
  ),
  
  -- =====================================================================
  -- CTE 23: FLASH_CALCULATIONS
  -- Logic: Flash sales with calculated fields including scripts and comp flag
  -- Source: FLASH_WITH_COMP_FLAG
  -- Calculation: CAL_SCRIPTS_90AS3 (scripts adjusted to 90-day supply),
  --              CAL_COMP_FLAG (overall comparability), CAL_WEEK_NUMBER
  -- =====================================================================
  FLASH_CALCULATIONS AS (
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
      IF(GREATEST(FS_COMP_WK, RX_COMP_WK) IS NULL, '0', GREATEST(FS_COMP_WK, RX_COMP_WK)) AS CAL_COMP_FLAG,
      SUBSTR(ZZWEEK, LENGTH(ZZWEEK) - 1, 2) AS CAL_WEEK_NUMBER
    FROM FLASH_WITH_COMP_FLAG
  ),
  
  -- =====================================================================
  -- CTE 24: PROFIT_CENTER_TEXT
  -- Logic: Profit center descriptions
  -- Source: CV_BASE_MD_CEPCT_S4
  -- =====================================================================
  PROFIT_CENTER_TEXT AS (
    SELECT
      MANDT,
      PRCTR,
      LTEXT AS PROFIT_CENTER_TEXT
    FROM `dataset.CV_BASE_MD_CEPCT_S4`
  ),
  
  -- =====================================================================
  -- CTE 25: FLASH_WITH_PC_TEXT
  -- Logic: Flash sales with profit center text
  -- Source: FLASH_CALCULATIONS left joined with PROFIT_CENTER_TEXT
  -- Join: ON PRCTR = PRCTR
  -- =====================================================================
  FLASH_WITH_PC_TEXT AS (
    SELECT
      f.MANDT,
      f.RETAILSTOREID,
      f.PRCTR,
      f.BUSINESSDAYDATE,
      f.ZZWEEK,
      f.ZRYEAR,
      f.ZRPERIOD,
      f.ZRYRP,
      f.CAL_WEEK_ENDING_DATE,
      f.FS_COMP_WK,
      f.RX_COMP_WK,
      f.EMERG_MKT_IND,
      f.REP_MKT_CODE,
      f.REP_MKT_DESC,
      f.CAL_COMP_FLAG,
      f.DIVISION_CODE,
      f.DIVISION_DESC,
      f.REGION_CODE,
      f.REGION_DESC,
      f.DISTRICT_CODE,
      f.DISTRICT_DESC,
      f.ZRWENDDATE,
      f.ZRWSTRTDATE,
      f.CAL_WEEK_NUMBER,
      f.CITY,
      f.STATE,
      f.FS_SALESAMOUNT,
      f.REDUCTIONAMOUNT,
      f.RX_SALESAMOUNT,
      f.CAL_FS_UNITS,
      f.CAL_RX_CNT_GE84_NS,
      f.CAL_RX_CNT_GE84_RE,
      f.CAL_SCRIPTS_90AS3,
      f.CAL_RX_CNT_NS,
      f.CAL_RX_CNT_RE,
      f.EMP_REDUCTIONAMOUNT,
      pct.PROFIT_CENTER_TEXT,
      f.FS_OPEN_DAT,
      f.RX_OPEN_DAT,
      f.RX_UPD_TIMESTAMP,
      f.FS_UPD_TIMESTAMP,
      f.SCRIPTS_UPD_TIMESTAMP,
      f.ZZ_UPD_TIMESTAMP,
      f.TRANSCURRENCY,
      f.AREA_CODE,
      f.AREA_DESC,
      f.CVD_AMOUNT,
      f.CAL_CVD_UNITS,
      f.RX_DIVISION_CODE,
      f.RX_AREA_CODE,
      f.RX_REGION_CODE,
      f.RX_DISTRICT_CODE
    FROM FLASH_CALCULATIONS f
    LEFT OUTER JOIN PROFIT_CENTER_TEXT pct
      ON f.PRCTR = pct.PRCTR
  )

-- =====================================================================
-- FINAL SELECT: CV_CONS_WEEKLY_FLASH_REPORT_STATIC
-- Logic: Final aggregated weekly flash report with all KPIs
-- Source: FLASH_WITH_PC_TEXT
-- Aggregation: SUM of all sales, scripts, and variance measures by 
--              division, region, district, store, week, and other dimensions
-- =====================================================================
SELECT
  DIVISION_CODE,
  DIVISION_DESC,
  REGION_CODE,
  DISTRICT_CODE,
  REGION_DESC,
  DISTRICT_DESC,
  RETAILSTOREID AS STRNUM,
  PRCTR,
  REP_MKT_CODE,
  REP_MKT_DESC,
  'FS' AS FS_RX_FLAG,
  ZZWEEK AS _BIC_ZIO_SWEEK,
  'FS' AS FS_RX_FLAG_EXT,
  EMERG_MKT_IND,
  ZRWSTRTDATE,
  ZRWENDDATE,
  CAL_WEEK_NUMBER,
  CITY,
  STATE,
  TRANSCURRENCY AS FS_BUDGET_CURRENCY,
  TRANSCURRENCY AS FIN_LY_CURRENCY,
  TRANSCURRENCY AS FIN_FORECAST_CURRENCY,
  TRANSCURRENCY AS RX_BUDGET_CURRENCY,
  PROFIT_CENTER_TEXT,
  FS_OPEN_DAT,
  RX_OPEN_DAT,
  CAL_COMP_FLAG AS COMP_FLAG,
  CAST(NULL AS STRING) AS SEGMENT,
  CAST(NULL AS STRING) AS DESCRIPTION,
  'Transactional Sales' AS SALES_SOURCE,
  AREA_CODE,
  AREA_DESC,
  CAST(NULL AS STRING) AS FIN_BUD_CUBE,
  CAST(NULL AS STRING) AS SKF_BUD_CUBE,
  SUM(FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT) AS CAL_FS_SALES,
  SUM(CAL_SCRIPTS_90AS3) AS CAL_SCRIPTS_90AS3,
  CAST(NULL AS NUMERIC) AS FIN_BUDGET_AMOUNT,
  CAST(NULL AS NUMERIC) AS SKF_BUDGET_QTY,
  CAST(NULL AS NUMERIC) AS FIN_FCST_AMOUNT,
  CAST(NULL AS NUMERIC) AS SKF_FCST_QTY,
  CAST(NULL AS NUMERIC) AS FIN_LY_AMOUNT,
  CAST(NULL AS NUMERIC) AS SKF_LY_QTY,
  CAST(NULL AS NUMERIC) AS CAL_RX_BUDGET,
  CAST(NULL AS NUMERIC) AS CAL_SKF_LY_VAR,
  CAST(NULL AS NUMERIC) AS CAL_SKF_BUD_VAR,
  CAST(NULL AS NUMERIC) AS CAL_SKF_FORECAST_VAR,
  CAST(NULL AS NUMERIC) AS CAL_RX_BUD_VAR,
  CAST(NULL AS NUMERIC) AS CAL_FS_BUD_CORP_VAR,
  CAST(NULL AS NUMERIC) AS CAL_RX_FORECAST_VAR,
  CAST(NULL AS NUMERIC) AS CAL_RX_LY_VAR,
  CAST(NULL AS NUMERIC) AS CAL_FS_FORECAST_CORP_VAR,
  CAST(NULL AS NUMERIC) AS CAL_FS_LY_CORP_VAR,
  CAST(NULL AS NUMERIC) AS CAL_COMP_FS_BUDGET_AMOUNT,
  CAST(NULL AS NUMERIC) AS CAL_COMP_RX_BUDGET_AMOUNT,
  SUM(CASE WHEN CAL_COMP_FLAG = '1' THEN FS_SALESAMOUNT - REDUCTIONAMOUNT - EMP_REDUCTIONAMOUNT ELSE 0 END) AS CAL_COMP_CORPFS_SALES_AMOUNT,
  SUM(CASE WHEN CAL_COMP_FLAG = '1' THEN RX_SALESAMOUNT ELSE 0 END) AS CAL_COMP_RX_SALESAMOUNT,
  CAST(NULL AS NUMERIC) AS CAL_COMP_BUDGET_90AS3,
  SUM(CASE WHEN CAL_COMP_FLAG = '1' THEN CAL_SCRIPTS_90AS3 ELSE 0 END) AS CAL_COMP_FLASH_90AS3,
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
  SUM(RX_SALESAMOUNT) AS CAL_RX_SALES,
  CAST(NULL AS NUMERIC) AS SC_90AS1_BUD,
  CAST(NULL AS NUMERIC) AS SC_90AS1_FCT,
  CAST(NULL AS NUMERIC) AS SC_90AS1_FLASH,
  CAST(NULL AS NUMERIC) AS SC_90AS1_LY,
  SUM(CAL_CVD_UNITS) AS CAL_CVD_UNITS,
  SUM(CVD_AMOUNT) AS CVD_AMOUNT,
  RX_DIVISION_CODE,
  RX_AREA_CODE,
  RX_REGION_CODE,
  RX_DISTRICT_CODE
FROM FLASH_WITH_PC_TEXT
GROUP BY
  DIVISION_CODE,
  DIVISION_DESC,
  REGION_CODE,
  DISTRICT_CODE,
  REGION_DESC,
  DISTRICT_DESC,
  RETAILSTOREID,
  PRCTR,
  REP_MKT_CODE,
  REP_MKT_DESC,
  ZZWEEK,
  EMERG_MKT_IND,
  ZRWSTRTDATE,
  ZRWENDDATE,
  CAL_WEEK_NUMBER,
  CITY,
  STATE,
  TRANSCURRENCY,
  PROFIT_CENTER_TEXT,
  FS_OPEN_DAT,
  RX_OPEN_DAT,
  CAL_COMP_FLAG,
  AREA_CODE,
  AREA_DESC,
  RX_DIVISION_CODE,
  RX_AREA_CODE,
  RX_REGION_CODE,
  RX_DISTRICT_CODE
