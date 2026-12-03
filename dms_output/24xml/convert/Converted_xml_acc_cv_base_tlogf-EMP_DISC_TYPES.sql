-- File: CV_BASE_PARAMETERS.sql

CREATE OR REPLACE VIEW `dataset.CV_BASE_PARAMETERS`
OPTIONS (
  description = 'Base View for Parameters table'
)
AS
WITH Projection_1 AS (
  SELECT
    MANDT,
    PARAM_NAME,
    PARAM_VALUE_LOW AS LOW_CHAR,
    PARAM_VALUE_HIGH AS HIGH_CHAR
  FROM
    `dataset.ZTFIRP_FLASH_PRM`
)
SELECT
  MANDT,
  PARAM_NAME,
  LOW_CHAR,
  HIGH_CHAR
FROM
  Projection_1;

-- API Cost: $0.00
