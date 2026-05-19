CREATE OR REPLACE PACKAGE tstProductionPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstProductionPrx
--
-- DESCRIPTION: Production related tests 
--
-- HISTORY:     rsalt 2022-12-12 created
--
-- last update $Author: rsalt $ $Date:: 2022-12-12 11:20:21 +0000 #$ $Revision: 7601 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ============================================================================
--
--  NAME:        beforeEach
--
--  DESCRIPTION: setup the environment before each tests
--
---- ============================================================================
-- %beforeEach
PROCEDURE beforeEach;

-- ============================================================================
--
-- PROCEDURE:   tstCreatePicklePO
--
-- DESCRIPTION: Test creation of PO for pickling
--
-- ============================================================================
-- %test
PROCEDURE tstCreatePicklePO;

-- ============================================================================
--
-- PROCEDURE:   tstCreateAndAllocateMat
--
-- DESCRIPTION: Test creation of Hot Rolled Coil and allocation to Pickling PO
--
-- ============================================================================
-- %test
PROCEDURE tstCreateAndAllocateMat;

-- ============================================================================
--
-- PROCEDURE:   tstPickledCoilProduction
--
-- DESCRIPTION: Test production of Pickled Coil
--
-- ============================================================================
-- %test
PROCEDURE tstPickledCoilProduction;

-- ============================================================================
--
-- PROCEDURE:   manualHRCoilProduction
--
-- DESCRIPTION: Simulates manual production of Hot Roll Coil from line production screen
--
-- ============================================================================
PROCEDURE manualHRCoilProduction
(
   pi_HEAT_ID          IN  VARCHAR2
  ,pi_SLAB_ID          IN  VARCHAR2
  ,pi_COIL_ID          IN  VARCHAR2
  ,pi_PLAN_SEQU_ID     IN  VARCHAR2
  ,pi_PLAN_HEAT_POS    IN  VARCHAR2
  ,pi_POIDTGT          IN  VARCHAR2
  ,pi_WIDTH            IN  VARCHAR2
  ,pi_THICKNESS        IN  VARCHAR2
  ,pi_WEIGHT           IN  VARCHAR2
  ,pi_LENGTH           IN  VARCHAR2
);

-- ============================================================================
--
-- PROCEDURE:   GetNextMatId
--
-- DESCRIPTION: Get next material local id based on contents of MAT
--
-- ============================================================================
FUNCTION GetNextMatId(
   pi_Pattern   IN VARCHAR2,
   pi_Typ       IN MAT.TYP%TYPE
) RETURN VARCHAR2;
-- ============================================================================
--
-- PROCEDURE:   GetNextHeatId
--
-- DESCRIPTION: Get next heat id based on naming convention:
--
--         HAANNNN
--         H = Identification of the Electric Arc Furnace ( 1=HEA1, 2 = HEA2)
--         AA= Last two digits of the year eg 22
--         NNNN=Number of the casting within the year.
--
-- ============================================================================
FUNCTION GetNextHeatId RETURN VARCHAR2;

-- ============================================================================
--
-- PROCEDURE:   GetNextSlabId
--
-- DESCRIPTION: Get next slab id based on naming convention:
--
--         EAASSSSCCPP
--         
--         E= Identification of the CC machine. ( A=CC1, B=CC2 )
--         AA= Last two digits of the year eg 22
--         SSSS=Sequence within the year (0001,0002,0003,..)
--         CC=Cast number within the sequence (01,02,03,..)
--         PP=Position of the slab within the casting (01,02,03,..)
--
-- ============================================================================
FUNCTION GetNextSlabId RETURN VARCHAR2;

-- ============================================================================
--
-- PROCEDURE:   GetNextHRCoilId
--
-- DESCRIPTION: Get next coil id based on naming convention:
--
--          AMINNNN
--           
--          A = Final digit of year
--          M = Month (1=January, 2=February, .. 9 =September, A=October, B=November, C=December
--          I = Identification of the split. (0, 9 or 8)
--
-- ============================================================================
FUNCTION GetNextHRCoilId RETURN VARCHAR2;

-- ============================================================================
--
-- PROCEDURE:   tstManualHRCoilProduction
--
-- DESCRIPTION: Test manual production of Hot Rolled Coil
--
-- ============================================================================
-- %test
PROCEDURE tstManualHRCoilProduction;

-- ============================================================================
END tstProductionPrx;
