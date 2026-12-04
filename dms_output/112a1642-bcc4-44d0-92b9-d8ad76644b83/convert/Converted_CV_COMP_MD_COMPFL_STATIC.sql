-- File: CV_COMP_MD_COMPFL_STATIC.sql

CREATE OR REPLACE VIEW `dataset.CV_COMP_MD_COMPFL_STATIC`
OPTIONS (
  description = 'Wrapper View on Snapshot Table for Store Profile - Comp Flag'
)
AS
WITH Projection_1 AS (
  SELECT
    MANDT,
    PRCTR,
    STRNUM,
    COMP_VER,
    ZWEEK,
    ZMONTH,
    ZYEAR,
    FS_COMP_PRE,
    RX_COMP_PRE,
    FS_COMP_MON,
    RX_COMP_MON,
    FS_COMP_WK,
    RX_COMP_WK
  FROM
    `dataset.TBL_WSS_SRP_COMPFLAG`
)
SELECT
  MANDT,
  PRCTR,
  STRNUM,
  COMP_VER,
  ZWEEK,
  ZMONTH,
  ZYEAR,
  FS_COMP_PRE,
  RX_COMP_PRE,
  FS_COMP_MON,
  RX_COMP_MON,
  FS_COMP_WK,
  RX_COMP_WK
FROM
  Projection_1;

-- API Cost: $0.00
