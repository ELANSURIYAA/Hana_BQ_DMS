-- CV_COMP_FIN_BUDGET_STATIC.sql

-- NOTE: Input parameters IP_VERSION, IP_WEEK_ENDING_FROM, IP_WEEK_ENDING_TO converted to table function parameters because BigQuery views cannot take parameters
-- NOTE: Derivation rules for IP_WEEK_ENDING_FROM and IP_WEEK_ENDING_TO referencing scalar function CVS_FRIP.Composite.Master::SFN_PRIOR_FISCAL_WEEK cannot be reproduced in BigQuery
-- NOTE: Source calculation view CV_BASE_FIN_WEEKLY_BUDGET_S4 referenced as target dataset view
-- NOTE: Source calculation view CV_BASE_MD_HRRP_NODE_S4 referenced as target dataset view
-- NOTE: Source calculation view CV_COMP_MD_SRPACT_STATIC referenced as target dataset view
-- NOTE: Source calculation view CV_COMP_MD_COMPFL_STATIC referenced as target dataset view
-- NOTE: Source calculation view CV_BASE_MD_RCALWEEK_S4 referenced as target dataset view
-- NOTE: Source calculation view CV_BASE_MD_CEPCT_S4 referenced as target dataset view
CREATE OR REPLACE TABLE FUNCTION `dataset.CV_COMP_FIN_BUDGET_STATIC`(
  IP_VERSION STRING,
  IP_WEEK_ENDING_FROM STRING,
  IP_WEEK_ENDING_TO STRING
)
RETURNS TABLE<
  MANDT STRING,
  FISCPER STRING,
  FISCVARNT STRING,
  FISCYEAR STRING,
  FISCPER3 STRING,
  _BIC_ZIO_SWEEK STRING,
  _B631_S_CHRTACCT STRING,
  _B631_S_CO_AREA STRING,
  _BIC_ZIO_CMPCD STRING,
  _B631_S_PROFTCTR STRING,
  FS_RX_FLAG STRING,
  _B631_S_COSTCNTR STRING,
  _B631_S_FUNCAREA STRING,
  _BIC_ZIO_VER STRING,
  _BIC_ZIO_SAUDT STRING,
  _B631_S_GL_ACCT STRING,
  _BIC_ZWWPC_PA1 STRING,
  _BIC_ZWWSC_PA1 STRING,
  _B631_S_AMOUNT_NEGATIVE NUMERIC,
  CURRENCY STRING,
  _BIC_ZIO_AMT NUMERIC,
  REP_MKT_CODE STRING,
  REP_MKT_DESC STRING,
  EMERG_MKT_IND STRING,
  FS_COMP_WK STRING,
  RX_COMP_WK STRING,
  COMP_FLAG STRING,
  DIVISION_CODE STRING,
  DIVISION_DESC STRING,
  AREA_CODE STRING,
  AREA_DESC STRING,
  DISTRICT_CODE STRING,
  DISTRICT_DESC STRING,
  STRNUM STRING,
  REGION_CODE STRING,
  REGION_DESC STRING,
  ZRWSTRTDATE DATE,
  ZRWENDDATE DATE,
  CAL_WEEK_NUMBER STRING,
  CITY STRING,
  STATE STRING,
  _B631_S_AMOUNT NUMERIC,
  PROFIT_CENTER_TEXT STRING,
  FS_OPEN_DAT DATE,
  RX_OPEN_DAT DATE,
  FIN_BUD_CUBE STRING,
  RX_DIVISION_CODE STRING,
  RX_AREA_CODE STRING,
  RX_REGION_CODE STRING,
  RX_DISTRICT_CODE STRING
>
AS (
  WITH WEEKLY_SNAPSHOT_DS05 AS (
    SELECT
      FISCPER,
      FISCVARNT,
      FISCYEAR,
      FISCPER3,
      MANDT,
      _BIC_ZIO_SWEEK,
      _B631_S_CHRTACCT,
      _B631_S_CO_AREA,
      _BIC_ZIO_CMPCD,
      _B631_S_PROFTCTR,
      _B631_S_COSTCNTR,
      _B631_S_FUNCAREA,
      _BIC_ZIO_VER,
      _BIC_ZIO_SAUDT,
      _B631_S_GL_ACCT,
      _BIC_ZWWPC_PA1,
      _BIC_ZWWSC_PA1,
      _B631_S_AMOUNT,
      CURRENCY,
      _BIC_ZIO_AMT,
      FLAG
    FROM
      `dataset.CV_BASE_FIN_WEEKLY_BUDGET_S4`(IP_VERSION)
    WHERE
      FISCVARNT = 'K4'
      AND _BIC_ZIO_SWEEK BETWEEN IP_WEEK_ENDING_FROM AND IP_WEEK_ENDING_TO
      AND _BIC_ZIO_VER = IP_VERSION
      AND _BIC_ZIO_SAUDT IN ('1', '10')
  ),
  HIER_NODE AS (
    SELECT
      MANDT,
      PARNODE,
      HRYVALTO,
      NODEVALUE
    FROM
      `dataset.CV_BASE_MD_HRRP_NODE_S4`
    WHERE
      STRPOS(PARNODE, 'CORE_RET') > 0
      AND HRYVALTO = '99991231'
  ),
  Join_1 AS (
    SELECT
      w.FISCPER,
      w.FISCVARNT,
      w.FISCYEAR,
      w.FISCPER3,
      w.MANDT,
      w._BIC_ZIO_SWEEK,
      w._B631_S_CHRTACCT,
      w._B631_S_CO_AREA,
      w._BIC_ZIO_CMPCD,
      w._B631_S_PROFTCTR,
      w._B631_S_COSTCNTR,
      w._B631_S_FUNCAREA,
      w._BIC_ZIO_VER,
      w._BIC_ZIO_SAUDT,
      w._B631_S_GL_ACCT,
      w._BIC_ZWWPC_PA1,
      w._BIC_ZWWSC_PA1,
      w._B631_S_AMOUNT,
      w.CURRENCY,
      w._BIC_ZIO_AMT,
      h.PARNODE,
      w.FLAG
    FROM
      WEEKLY_SNAPSHOT_DS05 w
    INNER JOIN
      HIER_NODE h
    ON
      w._B631_S_PROFTCTR = h.NODEVALUE
  ),
  ONLY_CORE_RET_DATA AS (
    SELECT
      FISCPER,
      FISCVARNT,
      FISCYEAR,
      FISCPER3,
      MANDT,
      _BIC_ZIO_SWEEK,
      _B631_S_CHRTACCT,
      _B631_S_CO_AREA,
      _BIC_ZIO_CMPCD,
      _B631_S_PROFTCTR,
      _B631_S_COSTCNTR,
      _B631_S_FUNCAREA,
      _BIC_ZIO_VER,
      _BIC_ZIO_SAUDT,
      _B631_S_GL_ACCT,
      _BIC_ZWWPC_PA1,
      _BIC_ZWWSC_PA1,
      _B631_S_AMOUNT,
      CURRENCY,
      _BIC_ZIO_AMT,
      FLAG
    FROM
      Join_1
  ),
  STORE_ATTR_ACTUAL AS (
    SELECT
      MANDT,
      STRNUM,
      PRCTR,
      REP_MKT_CODE,
      REP_MKT_DESC,
      EMERG_MKT_IND,
      DIVISION_CODE,
      DIVISION_DESC,
      AREA_CODE,
      AREA_DESC,
      DISTRICT_CODE,
      DISTRICT_DESC,
      REGION_CODE,
      REGION_DESC,
      CITY,
      STATE,
      FS_OPEN_DAT,
      RX_OPEN_DAT,
      RX_DIVISION_CODE,
      RX_AREA_CODE,
      RX_REGION_CODE,
      RX_DISTRICT_CODE
    FROM
      `dataset.CV_COMP_MD_SRPACT_STATIC`
  ),
  Join_2 AS (
    SELECT
      o._BIC_ZIO_AMT,
      o.CURRENCY,
      o._B631_S_AMOUNT,
      o._BIC_ZWWSC_PA1,
      o._BIC_ZWWPC_PA1,
      o._B631_S_GL_ACCT,
      o._BIC_ZIO_SAUDT,
      o._BIC_ZIO_VER,
      o._B631_S_FUNCAREA,
      o._B631_S_COSTCNTR,
      o._B631_S_PROFTCTR,
      o._BIC_ZIO_CMPCD,
      o._B631_S_CO_AREA,
      o._B631_S_CHRTACCT,
      o._BIC_ZIO_SWEEK,
      o.MANDT,
      o.FISCPER3,
      o.FISCYEAR,
      o.FISCVARNT,
      o.FISCPER,
      s.REP_MKT_CODE,
      s.REP_MKT_DESC,
      s.EMERG_MKT_IND,
      s.DIVISION_CODE,
      s.DIVISION_DESC,
      s.AREA_CODE,
      s.AREA_DESC,
      s.DISTRICT_CODE,
      s.DISTRICT_DESC,
      s.STRNUM,
      s.REGION_CODE,
      s.REGION_DESC,
      s.CITY,
      s.STATE,
      s.FS_OPEN_DAT,
      s.RX_OPEN_DAT,
      o.FLAG,
      s.RX_DIVISION_CODE,
      s.RX_AREA_CODE,
      s.RX_REGION_CODE,
      s.RX_DISTRICT_CODE
    FROM
      ONLY_CORE_RET_DATA o
    LEFT OUTER JOIN
      STORE_ATTR_ACTUAL s
    ON
      o._B631_S_PROFTCTR = s.PRCTR
  ),
  WEEK_NUMBER AS (
    SELECT
      FISCPER,
      FISCVARNT,
      FISCYEAR,
      FISCPER3,
      MANDT,
      _BIC_ZIO_SWEEK,
      _B631_S_CHRTACCT,
      _B631_S_CO_AREA,
      _BIC_ZIO_CMPCD,
      _B631_S_PROFTCTR,
      _B631_S_COSTCNTR,
      _B631_S_FUNCAREA,
      _BIC_ZIO_VER,
      _BIC_ZIO_SAUDT,
      _B631_S_GL_ACCT,
      _BIC_ZWWPC_PA1,
      _BIC_ZWWSC_PA1,
      _B631_S_AMOUNT,
      CURRENCY,
      _BIC_ZIO_AMT,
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
      CITY,
      STATE,
      FS_OPEN_DAT,
      RX_OPEN_DAT,
      FLAG,
      RX_DIVISION_CODE,
      RX_AREA_CODE,
      RX_REGION_CODE,
      RX_DISTRICT_CODE,
      SUBSTR(_BIC_ZIO_SWEEK, -2) AS CAL_STORE_WEEK_NUMBER
    FROM
      Join_2
  ),
  COMP_FLAG_BUDGET AS (
    SELECT
      MANDT,
      PRCTR,
      STRNUM,
      FS_COMP_WK,
      RX_COMP_WK,
      ZWEEK,
      ZMONTH,
      ZYEAR,
      COMP_VER
    FROM
      `dataset.CV_COMP_MD_COMPFL_STATIC`
    WHERE
      COMP_VER = IP_VERSION
  ),
  Join_3 AS (
    SELECT
      w.FISCPER,
      w.FISCVARNT,
      w.FISCYEAR,
      w.FISCPER3,
      w.MANDT,
      w._BIC_ZIO_SWEEK,
      w._B631_S_CHRTACCT,
      w._B631_S_CO_AREA,
      w._BIC_ZIO_CMPCD,
      w._B631_S_PROFTCTR,
      w._B631_S_COSTCNTR,
      w._B631_S_FUNCAREA,
      w._BIC_ZIO_VER,
      w._BIC_ZIO_SAUDT,
      w._B631_S_GL_ACCT,
      w._BIC_ZWWPC_PA1,
      w._BIC_ZWWSC_PA1,
      w._B631_S_AMOUNT,
      w.CURRENCY,
      w._BIC_ZIO_AMT,
      w.REP_MKT_CODE,
      w.REP_MKT_DESC,
      w.EMERG_MKT_IND,
      w.CAL_STORE_WEEK_NUMBER,
      c.FS_COMP_WK,
      c.RX_COMP_WK,
      w.DIVISION_CODE,
      w.DIVISION_DESC,
      w.AREA_CODE,
      w.AREA_DESC,
      w.DISTRICT_CODE,
      w.DISTRICT_DESC,
      w.STRNUM,
      w.REGION_CODE,
      w.REGION_DESC,
      w.CITY,
      w.STATE,
      w.FS_OPEN_DAT,
      w.RX_OPEN_DAT,
      w.FLAG,
      w.RX_DIVISION_CODE,
      w.RX_AREA_CODE,
      w.RX_REGION_CODE,
      w.RX_DISTRICT_CODE
    FROM
      WEEK_NUMBER w
    LEFT OUTER JOIN
      COMP_FLAG_BUDGET c
    ON
      w._B631_S_PROFTCTR = c.PRCTR
      AND w._BIC_ZIO_SWEEK = c.ZWEEK
  ),
  CAL_WEEK AS (
    SELECT
      ZZWEEK,
      ZRWSTRTDATE,
      ZRWENDDATE,
      RCLNT
    FROM
      `dataset.CV_BASE_MD_RCALWEEK_S4`
  ),
  Join_4 AS (
    SELECT
      j.RX_COMP_WK,
      j.FS_COMP_WK,
      j.FISCPER,
      j.FISCVARNT,
      j.FISCYEAR,
      j.FISCPER3,
      j.MANDT,
      j._BIC_ZIO_SWEEK,
      j._B631_S_CHRTACCT,
      j._B631_S_CO_AREA,
      j._BIC_ZIO_CMPCD,
      j._B631_S_PROFTCTR,
      j._B631_S_COSTCNTR,
      j._B631_S_FUNCAREA,
      j._BIC_ZIO_VER,
      j._BIC_ZIO_SAUDT,
      j._B631_S_GL_ACCT,
      j._BIC_ZWWPC_PA1,
      j._BIC_ZWWSC_PA1,
      j._B631_S_AMOUNT,
      j.CURRENCY,
      j._BIC_ZIO_AMT,
      j.REP_MKT_CODE,
      j.REP_MKT_DESC,
      j.EMERG_MKT_IND,
      j.DIVISION_CODE,
      j.DIVISION_DESC,
      j.AREA_CODE,
      j.AREA_DESC,
      j.DISTRICT_CODE,
      j.DISTRICT_DESC,
      j.STRNUM,
      j.REGION_CODE,
      j.REGION_DESC,
      c.ZRWSTRTDATE,
      c.ZRWENDDATE,
      j.CITY,
      j.STATE,
      j.FS_OPEN_DAT,
      j.RX_OPEN_DAT,
      j.FLAG,
      j.RX_DIVISION_CODE,
      j.RX_AREA_CODE,
      j.RX_REGION_CODE,
      j.RX_DISTRICT_CODE
    FROM
      Join_3 j
    LEFT OUTER JOIN
      CAL_WEEK c
    ON
      j._BIC_ZIO_SWEEK = c.ZZWEEK
  ),
  PROFIT_CENTER_TEXT AS (
    SELECT
      MANDT,
      PRCTR,
      LTEXT AS PROFIT_CENTER_TEXT
    FROM
      `dataset.CV_BASE_MD_CEPCT_S4`
  ),
  Join_5 AS (
    SELECT
      j.RX_COMP_WK,
      j.FS_COMP_WK,
      j.FISCPER,
      j.FISCVARNT,
      j.FISCYEAR,
      j.FISCPER3,
      j.MANDT,
      j._BIC_ZIO_SWEEK,
      j._B631_S_CHRTACCT,
      j._B631_S_CO_AREA,
      j._BIC_ZIO_CMPCD,
      j._B631_S_PROFTCTR,
      j._B631_S_COSTCNTR,
      j._B631_S_FUNCAREA,
      j._BIC_ZIO_VER,
      j._BIC_ZIO_SAUDT,
      j._B631_S_GL_ACCT,
      j._BIC_ZWWPC_PA1,
      j._BIC_ZWWSC_PA1,
      j._B631_S_AMOUNT AS _B631_S_AMOUNT_NEGATIVE,
      j.CURRENCY,
      j._BIC_ZIO_AMT,
      j.REP_MKT_CODE,
      j.REP_MKT_DESC,
      j.EMERG_MKT_IND,
      j.DIVISION_CODE,
      j.DIVISION_DESC,
      j.AREA_CODE,
      j.AREA_DESC,
      j.DISTRICT_CODE,
      j.DISTRICT_DESC,
      j.STRNUM,
      j.REGION_CODE,
      j.REGION_DESC,
      j.ZRWSTRTDATE,
      j.ZRWENDDATE,
      j.CITY,
      j.STATE,
      p.PROFIT_CENTER_TEXT,
      j.FS_OPEN_DAT,
      j.RX_OPEN_DAT,
      j.FLAG,
      j.RX_DIVISION_CODE,
      j.RX_AREA_CODE,
      j.RX_REGION_CODE,
      j.RX_DISTRICT_CODE
    FROM
      Join_4 j
    LEFT OUTER JOIN
      PROFIT_CENTER_TEXT p
    ON
      j._B631_S_PROFTCTR = p.PRCTR
  ),
  FLAGS AS (
    SELECT
      RX_COMP_WK,
      FS_COMP_WK,
      FISCPER,
      FISCVARNT,
      FISCYEAR,
      FISCPER3,
      MANDT,
      _BIC_ZIO_SWEEK,
      _B631_S_CHRTACCT,
      _B631_S_CO_AREA,
      _BIC_ZIO_CMPCD,
      _B631_S_PROFTCTR,
      _B631_S_COSTCNTR,
      _B631_S_FUNCAREA,
      _BIC_ZIO_VER,
      _BIC_ZIO_SAUDT,
      _B631_S_GL_ACCT,
      _BIC_ZWWPC_PA1,
      _BIC_ZWWSC_PA1,
      _B631_S_AMOUNT_NEGATIVE,
      CURRENCY,
      _BIC_ZIO_AMT,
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
      ZRWSTRTDATE,
      ZRWENDDATE,
      CITY,
      STATE,
      PROFIT_CENTER_TEXT,
      FS_OPEN_DAT,
      RX_OPEN_DAT,
      FLAG,
      RX_DIVISION_CODE,
      RX_AREA_CODE,
      RX_REGION_CODE,
      RX_DISTRICT_CODE,
      CASE SUBSTR(_BIC_ZWWPC_PA1, 1, 2)
        WHEN 'FS' THEN 'FS'
        WHEN 'RX' THEN 'RX'
        ELSE ''
      END AS CAL_FS_RX_FLAG,
      SUBSTR(_BIC_ZIO_SWEEK, -2) AS CAL_WEEK_NUMBER,
      _B631_S_AMOUNT_NEGATIVE * -1 AS _B631_S_AMOUNT
    FROM
      Join_5
  )
  SELECT
    MANDT,
    FISCPER,
    FISCVARNT,
    FISCYEAR,
    FISCPER3,
    _BIC_ZIO_SWEEK,
    _B631_S_CHRTACCT,
    _B631_S_CO_AREA,
    _BIC_ZIO_CMPCD,
    _B631_S_PROFTCTR,
    CAL_FS_RX_FLAG AS FS_RX_FLAG,
    _B631_S_COSTCNTR,
    _B631_S_FUNCAREA,
    _BIC_ZIO_VER,
    _BIC_ZIO_SAUDT,
    _B631_S_GL_ACCT,
    _BIC_ZWWPC_PA1,
    _BIC_ZWWSC_PA1,
    _B631_S_AMOUNT_NEGATIVE,
    CURRENCY,
    _BIC_ZIO_AMT,
    REP_MKT_CODE,
    REP_MKT_DESC,
    EMERG_MKT_IND,
    FS_COMP_WK,
    RX_COMP_WK,
    IFNULL(
      CASE CAL_FS_RX_FLAG
        WHEN 'FS' THEN FS_COMP_WK
        WHEN 'RX' THEN RX_COMP_WK
        ELSE FS_COMP_WK
      END,
      '0'
    ) AS COMP_FLAG,
    DIVISION_CODE,
    DIVISION_DESC,
    AREA_CODE,
    AREA_DESC,
    DISTRICT_CODE,
    DISTRICT_DESC,
    STRNUM,
    REGION_CODE,
    REGION_DESC,
    ZRWSTRTDATE,
    ZRWENDDATE,
    CAL_WEEK_NUMBER,
    CITY,
    STATE,
    _B631_S_AMOUNT,
    PROFIT_CENTER_TEXT,
    FS_OPEN_DAT,
    RX_OPEN_DAT,
    FLAG AS FIN_BUD_CUBE,
    RX_DIVISION_CODE,
    RX_AREA_CODE,
    RX_REGION_CODE,
    RX_DISTRICT_CODE
  FROM
    FLAGS
);

-- API Cost: $0.00
