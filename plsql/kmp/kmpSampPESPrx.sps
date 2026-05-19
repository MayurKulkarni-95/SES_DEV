CREATE OR REPLACE PACKAGE kmpSampPESPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpSampPESPrx
--
-- DESCRIPTION: Project specific treatment for sample
--
-- HISTORY:     zliu 2023-09-01 created
--
-- last update $Author: zliu $ $Date:: 2023-09-04 12:51:33 +0530 #$ $Revision: 808 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- =========================================================================
--
-- PROCEDURE:    printSampleLabel1
--
-- DESCRIPTION:  print first sample label after sample taken.
--
-- HISTORY:     zliu 2023-09-01 created
--
-- @param pio_QMActionCtx   Quality action context
--
-- @throws none
--
-- =========================================================================
PROCEDURE printSampleLabel1 (
  pio_QMActionCtx    IN OUT  gloDefQM.typQMActionCtx
);

-- =========================================================================
--
-- PROCEDURE:    printSampleLabel2
--
-- DESCRIPTION:  print second sample label after sample taken.
--
-- HISTORY:     zliu 2023-09-01 created
--
-- @param pio_QMActionCtx   Quality action context
--
-- @throws none
--
-- =========================================================================
PROCEDURE printSampleLabel2 (
  pio_QMActionCtx    IN OUT  gloDefQM.typQMActionCtx
);

-- ===========================================================================
END kmpSampPESPrx;