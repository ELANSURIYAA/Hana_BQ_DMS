-- File: CV_BASE_MD_RCALWEEK_S4.sql

-- NOTE: Calculation view converted to BigQuery view; input parameters are not supported in views
CREATE OR REPLACE VIEW `dataset.CV_BASE_MD_RCALWEEK_S4`
OPTIONS (
  description = 'Base View for  ZTFIGL_RCALWEEK - Retail Calendar Week Master Data'
)
AS
WITH Projection_1 AS (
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
)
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
  Projection_1;

-- API Cost: $0.00
