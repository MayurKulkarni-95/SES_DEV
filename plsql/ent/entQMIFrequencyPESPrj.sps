CREATE OR REPLACE PACKAGE entQMIFrequencyPESPrj  AS
-- ===========================================================================
-- Copyright (C) 2011 PSI Metals GmbH
--
-- PACKAGE:      entQMIFrequencyPESPrj
--
-- DESCRIPTION:  Project specific functions on entity QMIFrequency
--
-- USAGE EXAMPLE:
--
-- HISTORY:      spo  16.11.11  created
--               spo  01.05.13  Sample planning based on TESTREQUIREMENT
--
-- (PRJ) last update $Author: lnevrala $ $Date:: 2023-08-30 19:43:43 +0530 #$ $Revision: 779 $
-- (STD) last update #Author: ASprock # #Date:: 2015-10-12 15:55:49 +0200 ## #Revision: 95338 #
--
-- ===========================================================================
--
-- Global constants
-- ----------------

-- Global types
-- ------------

-- Global variables
-- ----------------

-- ===========================================================================
--
-- FUNCTION:  getHeatID
--
-- DESCRIPTION: get Heatno from MAT or LOT
--
-- HISTORY:      spo  01.05.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getHeatID(
  pi_MATREFTYPE        IN       VARCHAR2,
  pi_MATID             IN       VARCHAR2
) RETURN MAT.HEATNO%TYPE;

-- ===========================================================================
--
-- FUNCTION:  getLotID
--
-- DESCRIPTION: get LOT ID from MAT or LOT
--
-- HISTORY:      spo  01.05.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getLotID(
  pi_MATREFTYPE        IN       VARCHAR2,
  pi_MATID             IN       VARCHAR2
) RETURN LOTITEM.LOTID%TYPE;

-- ===========================================================================
--
-- FUNCTION:  getAnnealingID
--
-- DESCRIPTION: get Annealing ID to mat
--
-- HISTORY:      spo  18.12.14 created
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getAnnealingID(
  pi_MATREFTYPE        IN       VARCHAR2,
  pi_MATID             IN       VARCHAR2
) RETURN VARCHAR2;

-- ===========================================================================
--
-- PROCEDURE:  getGrade
--
-- DESCRIPTION: get Grade from mat
--
-- HISTORY:      lnevrela  23.08.08 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE getGrade(
  pi_MATREFTYPE        IN       VARCHAR2,
  pi_MATID             IN       VARCHAR2,
  po_GRADE             OUT      VARCHAR2
);

-- ===========================================================================
--
-- FUNCTION:  getFreqObject
--
-- DESCRIPTION: Generates the FREQOBJECT-name depending on TReqScope and
--              TReqMatSelKEy defined in TESTREQUIREMENT
--              (project specific FREQTYPEs)
--
-- HISTORY:      spo  01.05.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getFreqObject  (
  pi_TReqRec         IN     TESTREQUIREMENT%ROWTYPE,
  pi_MATREFTYPE      IN     VARCHAR2,
  pi_MATID           IN     VARCHAR2,
  pi_FA_NR           IN     MAT.FA_NR%TYPE,
  pi_AG_ID           IN     FAG.AG_ID%TYPE,
  pi_Anlage          IN     FAGVP.Anlage%TYPE,
  pi_PG_ID           IN     PG.PG_ID%TYPE,
  pi_PlanScope       IN     SAMP_MAT.PlanScope%TYPE,
  pi_PrStepRel       IN     SAMP_MAT.PrStepRel%TYPE,
  pi_ProcessContext  IN     VARCHAR2
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:  getTestLotBuildDirection
--
-- DESCRIPTION: determine how the test lot should be built
--
--              Possible returns:
--              F = forward: test lot includes tested material and follow-up
--                  material (but before next test)
--              B = backward: test lot includes tested material and material
--                  processed before it (but after previous test)
--              see also: entQMIFrequencyPes.getTestLotBuildDirection
--
-- HISTORY:      spo  12.10.15 created
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getTestLotBuildDirection  (
  pi_FreqObject      IN     QMIFREQUENCY.FREQOBJECT%TYPE
)
RETURN VARCHAR2;


-- ===========================================================================
--
-- PROCEDURE:   SampleRemoved
--
-- DESCRIPTION: Corrects QMIFREQUENCY and TESTPLANNINGDECISION
--              when a sample is removed (deleted, rejected, not taken)
--
-- HISTORY:      spo  06.05.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE SampleRemoved  (
  pi_SampMatID         IN      SAMP_MAT.SAMPMATID%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   PlanscopeRemoved
--
-- DESCRIPTION: Corrects QMIFREQUENCY and TESTPLANNINGDECISION
--              when a plan scope is removed
--
-- HISTORY:      spo  21.10.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE PlanscopeRemoved  (
  pi_Planscope         IN      SAMP_MAT.PLANSCOPE%TYPE
);

-- <<<DEPRECATED>>> ----------------------------------------------------------
-- from here: DEPRECATED versions using QMINSTR
-- <<<DEPRECATED>>> ----------------------------------------------------------

-- ===========================================================================
--
-- FUNCTION:  getFreqObject
--
-- DESCRIPTION: Generates the FREQOBJECT-name depending on FreqType
--              (project specific FREQTYPEs)
--
-- HISTORY:      spo  16.11.11 created
--               spo  26.02.13 new parameter pi_LotID
--               spo  01.05.13 This routine is now OBSOLETE!
--
-- EXCEPTION:
--
-- ===========================================================================
FUNCTION getFreqObject  (
  pi_QMInstrRec    IN QMInstr%ROWTYPE,
  pi_HeatID        IN VARCHAR2,
  pi_LotID         IN VARCHAR2
)
RETURN VARCHAR2;

END entQMIFrequencyPESPrj;



