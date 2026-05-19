CREATE OR REPLACE PACKAGE kmpReportPESPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpReportPESPrx
--
-- DESCRIPTION: Project specific report generation.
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

-- ===========================================================================
--
-- PROCEDURE:    printSampleLabel1
--
-- DESCRIPTION:  generated sample label1 printing/preview tasks
--
-- HISTORY:      zliu 2023-09-01 Creation
--
-- ===========================================================================
PROCEDURE printSampleLabel1(
  pi_SampMatId   IN  SAMP_MAT.SAMPMATID%TYPE,
  pi_NoOfLabels  IN  PSIDRUAUFTRAG.KOPIEN%TYPE     := 1,
  pi_Printer     IN  PSIDRUSTAMMDATEN.DRUCKER%TYPE := NULL,
  pi_Preview     IN  BOOLEAN                       := FALSE,
  po_BewNr       OUT PSIDRUAUFTRAG.BEWNR%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:    printSampleLabel2
--
-- DESCRIPTION:  generated sample label1 printing/preview tasks
--
-- HISTORY:      zliu 2023-09-01 Creation
--
-- ===========================================================================
PROCEDURE printSampleLabel2(
  pi_SampMatId   IN  SAMP_MAT.SAMPMATID%TYPE,
  pi_NoOfLabels  IN  PSIDRUAUFTRAG.KOPIEN%TYPE     := 1,
  pi_Printer     IN  PSIDRUSTAMMDATEN.DRUCKER%TYPE := NULL,
  pi_Preview     IN  BOOLEAN                       := FALSE,
  po_BewNr       OUT PSIDRUAUFTRAG.BEWNR%TYPE
);

-- ===========================================================================
END kmpReportPESPrx;