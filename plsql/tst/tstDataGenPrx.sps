CREATE OR REPLACE PACKAGE tstDataGenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstDataGenPrx
--
-- DESCRIPTION: Helper package to create test data for automatic tests.
--
-- HISTORY:     rs 2023-09-03 created
--
-- last update $Author: adixit $ $Date:: 2023-08-15 06:56:26 +0530 #$ $Revision: 696 $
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
-- FUNCTION:   createCoil
--
-- DESCRIPTION: Creates a coil
--
-- =========================================================================
FUNCTION createCoil
     RETURN MAT%ROWTYPE;

-- =========================================================================
--
-- FUNCTION:   createPO
--
-- DESCRIPTION: Creates a production order and returns its FA_NR
--
-- =========================================================================
FUNCTION createPO(
     pi_PoStepType  IN  AG_STAMMDATEN.AGTYP%TYPE,
     pi_LineType    IN  ANLAGE.ANLAGENART%TYPE,
     pi_Line        IN  ANLAGE.ANLAGE%TYPE)
     RETURN FAU.FA_NR%TYPE;

-- =========================================================================
--
-- FUNCTION:   getDefaultProdReport1to1
--
-- DESCRIPTION: Creates and returns a message structure of type tlgPESxL2.TProdReportL22PES.
--              The returned message structure can be adjusted as desired to fit specific
--              test requirements.
--
-- =========================================================================
FUNCTION getDefaultProdReport1to1 (
  pi_InputMat           IN MAT%ROWTYPE,
  pi_LineId             IN ANLAGE.ANLAGE%TYPE,
  pi_OutputMatLocalId   IN MAT.BEZEICHNUNG%TYPE := NULL
) RETURN tlgPESxL2.TProdReportL22PES;

-- =========================================================================
--
-- FUNCTION:   getDefaultSalesOrder
--
-- DESCRIPTION: Creates and returns a message structure of type SalesOrdRcv.
--              The returned message structure can be adjusted as desired to fit specific
--              test requirements.
--
-- =========================================================================
FUNCTION getDefaultSalesOrder (
  pi_OrderID            IN TAP.AU_NR%TYPE,
  pi_Weight             IN MAT.GEW%TYPE)
  RETURN tlgSAPxPSIPrj.TSalesOrdRcv;

-- =========================================================================
--
-- FUNCTION:   getDefaultProdOrderOD2POL
--
-- DESCRIPTION: Creates and returns a message structure of getDefaultProdOrderOD2POL.
--              The returned message structure can be adjusted as desired to fit specific
--              test requirements.
--
-- =========================================================================
FUNCTION getDefaultProdOrderOD2POL (
  pi_POID               IN FAU.FA_NR%TYPE)
  RETURN TLGODXPOLPRJ.TProdOrderOD2POL;
-- ===========================================================================
--
-- FUNCTION:   getDefaultProcessStateL22PES
--
-- DESCRIPTION: Creates and returns a message structure of type tlgPESxL2.TProdReportL22PES.
--              The returned message structure can be adjusted as desired to fit specific
--              test requirements.
--
-- =========================================================================
FUNCTION getDefaultProcessStateL22PES (
  
  pi_LineId             IN ANLAGE.ANLAGE%TYPE
  
) RETURN tlgPESxL2.TProcessStateL22PES;
-- =========================================================================
END tstDataGenPrx;
/
