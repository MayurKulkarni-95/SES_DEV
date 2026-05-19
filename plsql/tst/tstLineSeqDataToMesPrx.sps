CREATE OR REPLACE PACKAGE 
-- last update $Author: rsalt $ $Date:: 2023-09-15 19:54:17 +0530 #$ $Revision: 950 $
tstLineSeqDataToMesPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstLineSeqDataToMesPrx
--
-- DESCRIPTION: Unit tests for LineSeqDataToMES message 
--
-- HISTORY:     rs 2023-09-03 created
--
-- ===========================================================================

-- local constants
-- ---------------

-- local types
-- -----------

-- local variables
-- ---------------

-- =========================================================================
--
-- PROCEDURE:   testLineSeqDataToMES
--
-- DESCRIPTION: Unit Test for LineSeqDataToMES
-- =========================================================================
-- %test
PROCEDURE testLineSeqDataToMES;

-- =========================================================================
--
-- FUNCTION:   FUNCTION sndLineSeqDataToMES
--
-- DESCRIPTION: Creates and processes a LineSeqDataToMES message.
--
-- =========================================================================
FUNCTION sndLineSeqDataToMES (
  pi_LineId             IN ANLAGE.ANLAGE%TYPE,
  pi_LineSequenceId     IN VARCHAR2,
  pi_NumTundishes       IN NUMBER,
  pi_HeatsPerTundish    IN NUMBER,
  pi_SlabsPerHeat       IN NUMBER,
  pi_Grades             IN VARCHAR2, 
  pi_Widths             IN VARCHAR2, 
  pi_Thicknesses        IN VARCHAR2, 
  pi_Weights            IN VARCHAR2, 
  pi_POIDs              IN VARCHAR2 
) RETURN VARCHAR2;


END tstLineSeqDataToMesPrx;
/
