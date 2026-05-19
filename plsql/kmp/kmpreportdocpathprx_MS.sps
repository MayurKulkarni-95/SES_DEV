create or replace PACKAGE kmpReportDocPathPrx_MS AS
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     kmpReportDocPathPrx
--
-- DESCRIPTION: Project specific report generation to send to DocPath.
--
-- HISTORY:     sbarreras 2024-08-09 created
--
-- last update $Author: a.kar $ $Date:: 2025-05-15 15:48:16 +0200 #$ $Revision: 20818 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:    getHRProductionAndLocationsReport
--
-- DESCRIPTION:  generated the structure of HR Production report needed to
--               send to DocPath in base64 encoding
--
-- HISTORY:      sbarreras 2024-08-09 creation
--
-- ===========================================================================
FUNCTION getHRProductionAndLocationsReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
)
RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getSteelShopReport
--
-- DESCRIPTION:  generated the structure of Steel Shop report needed to
--                 send to DocPath
--
-- HISTORY:      AMDC 2024-09-13 creation
--
-- ===========================================================================
FUNCTION getSteelShopReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getTundishSummarySchReport
--
-- DESCRIPTION:  generated the structure of Tundish Summary Schedule report
--               needed to send to DocPath
--
-- HISTORY:      AMDC-AB 2024-09-26 creation
--
-- ===========================================================================
FUNCTION getTundishSummarySchReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getTundishDetailSchReport
--
-- DESCRIPTION:  generated the structure of Tundish Detailed schedule report
--               needed to send to DocPath
--
-- HISTORY:      AMDC 2024-09-30 creation
--
-- ===========================================================================
FUNCTION getTundishDetailSchReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getPicklingLineSchReport
--
-- DESCRIPTION:  generated the structure of Pickling Line Schedule report
--               needed to send to DocPath
--
-- HISTORY:      AMDC 2024-09-30 creation
--
-- ===========================================================================
FUNCTION getPicklingLineSchReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getHRCoilsListReport
--
-- DESCRIPTION:  generated the structure of HR coils list report needed to
--               send to DocPath
--
-- HISTORY:      AMDC 2024-10-07 creation
--
-- ===========================================================================
FUNCTION getHRCoilsListReport(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;
-- ===========================================================================
--
-- PROCEDURE:    getHRSchedulesList
--
-- DESCRIPTION:  generated the structure of HR Schedule list report needed to
--               send to DocPath
--
-- HISTORY:      AMDC 2025-04-21 creation
--
-- ===========================================================================

FUNCTION getHRSchedulesList(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;

-- ===========================================================================
--
-- PROCEDURE:    getProductionHRSummary
--
-- DESCRIPTION:  generated the structure of Production HR summary report needed to
--               send to DocPath
--
-- HISTORY:      AMDC 2025-05-01 creation
--
-- ===========================================================================

FUNCTION getProductionHRSummary(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;

-- ===========================================================================
--
-- PROCEDURE:    getHRMonthlyProduction
--
-- DESCRIPTION:  generated the structure of Production Monthly summary report needed to
--               send to DocPath
--
-- HISTORY:      AMDC 2025-05-01 creation
--
-- ===========================================================================

FUNCTION getHRMonthlyProduction(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;

  -- ===========================================================================
--
-- PROCEDURE:    getQualityDaily
--
-- DESCRIPTION:  generated the structure of Quality report needed to
--               send to DocPath
--
-- HISTORY:      AMDC 2025-05-14 creation
--
-- ===========================================================================

FUNCTION getQualityDaily(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;

-- TODO MESSE-385
-- TODO HEADER
FUNCTION getSampleLabel(
  pi_ID          IN  PSIDRUAUFTRAG.BEWNR%TYPE
) RETURN CLOB;

END kmpReportDocPathPrx_MS;--
--