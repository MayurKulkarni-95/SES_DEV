CREATE OR REPLACE PACKAGE kmpQMDefectTestModPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpQMDefectTestModPrx
--
-- DESCRIPTION: Quality decision related Defect and Test modification
--
-- HISTORY:     zan 2024-01-23 created
-- MESSE-884    gs2025-10-07 updated add new function getRPGNameFromMat for get
--                           PGBEZEICHNUNG from PG table
-- MESSE-884    gs2025-10-31 updated add new function getProgPickeldNOFromPgz for get
--                           POS from PGZ table
--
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
--
-- FUNCTION:    getDischargedShift
--
-- DESCRIPTION: get discharged shift from production journal
--
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   DATE
--
-- @throws none
--
-- ===========================================================================
FUNCTION getDischargedShift (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)RETURN OT_SHIFTTEXT.SHORTTEXT%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getDischargedTeam
--
-- DESCRIPTION: get discharged team from production journal
--
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   DATE
--
-- @throws none
--
-- ===========================================================================
FUNCTION getDischargedTeam (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN OT_Team.TeamName%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getShiftDuration
--
-- DESCRIPTION: get production related shift duration
--
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   During, e.g. 6:00-13:59
--
-- @throws none
--
-- ===========================================================================
FUNCTION getShiftDuration (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getInquiryNumber
--
-- DESCRIPTION: get related inquiry number
--
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   DDEMAND.ORDERIDATE
--
-- @throws none
--
-- ===========================================================================

FUNCTION getInquiryNumber (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getIlotIdFromMat
--
-- DESCRIPTION: get related Inspection lot id
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   INSPECTIONLOT.INSPECTIONLOTID
--
-- @throws none
--
-- ===========================================================================

FUNCTION getIlotIdFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN INSPECTIONLOT.INSPECTIONLOTID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getIlotIdFromMatAndOperation
--
-- DESCRIPTION: get related Inspection lot id
-- HISTORY:     calvarez 2024-05-08 created
--
-- @param pi_ME_ID       MAT.ME_ID
-- @param pi_testClass   QMOPERATION.TESTCLASS

-- @return   INSPECTIONLOT.INSPECTIONLOTID
--
-- @throws none
--
-- ===========================================================================

FUNCTION getIlotIdFromMatAndOperation (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_testClass    IN      QMOPERATION.TESTCLASS%TYPE
)
RETURN TYPTNUMBER;

-- ===========================================================================
--
-- FUNCTION:    getLastIlotIdFromMatAndOp
--
-- DESCRIPTION: get last Inspection lot id for a material and an operation
-- HISTORY:     calvarez 2024-05-08 created
--
-- @param pi_ME_ID       MAT.ME_ID
-- @param pi_testClass   QMOPERATION.TESTCLASS

-- @return   INSPECTIONLOT.INSPECTIONLOTID
--
-- @throws none
--
-- ===========================================================================

FUNCTION getLastIlotIdFromMatAndOp(
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_testClass    IN      QMOPERATION.TESTCLASS%TYPE
)
RETURN INSPECTIONLOT.INSPECTIONLOTID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getPicklingLineFromMat
--
-- DESCRIPTION: get the pickling line name on which the coil will be pickled or is alread pickled
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   Anlage
--
-- @throws none
--
-- ===========================================================================

FUNCTION getPicklingLineFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getPOCharFromMat
--
-- DESCRIPTION: get the PO char value from ME_ID
-- HISTORY:     zan 2024-01-23 created
--
-- @param pi_ME_ID  MAT.ME_ID

-- @return   Anlage
--
-- @throws none
--
-- ===========================================================================

FUNCTION getPOCharFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_Pochar_Name  IN      POCHAR.CHARNAME%TYPE
)
RETURN POCHAR.CVALUE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getPGNameFromMat
--
-- DESCRIPTION: get PG name  from ME_ID
--
-- HISTORY:     zan 2024-01-23 created
--
-- @param       pi_ME_ID  MAT.ME_ID
--
-- @return      PGBEZEICHNUNG%TYPE
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getPGNameFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN PG.PGBEZEICHNUNG%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getPlannedSOI
--
-- DESCRIPTION: get planned SOI.
--
-- HISTORY:     zliu 2024-04-17 created
--
-- @param       pi_ME_ID   material internal ID
--
-- @throws      none
--
-- ===========================================================================
FUNCTION getPlannedSOI (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN FAU.AU_NR%TYPE;

-- ===========================================================================
--
-- FUNCTION:   getMatBemerkung
--
-- DESCRIPTION: get Mat Bemerkung for XQD_DIMENSION_VD.
--
-- HISTORY:     ds 2025-09-19 MESSE-1412 created 
--
-- @param pi_ME_ID   material internal ID
--
-- @throws none
--
-- ===========================================================================
FUNCTION getMatBemerkung (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;
-- ===========================================================================
-- FUNCTION:    getCValuePOStepLineCharFromMat
--
-- DESCRIPTION: get the(cvalue) values from POSTEPLINECHAR using Mat reference
--
-- HISTORY:     Gokul 2025-09-11 MESSE-1188 created
--
-- @param       pi_ME_ID  MAT.ME_ID

-- @return      POSTEPLINECHAR.CVALUE
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getCValuePOStepLineCharFromMat (
  pi_ME_ID                IN  MAT.ME_ID%TYPE,
  pi_POSTEPLINECHAR_Name  IN  POSTEPLINECHAR.CHARNAME%TYPE
)
RETURN POSTEPLINECHAR.CVALUE%TYPE;
-- ===========================================================================
--
-- FUNCTION:    getNValueposteplinecharFromMat
--
-- DESCRIPTION: get the(nvalue) values from POSTEPLINECHAR using Mat reference
--
-- HISTORY:     Gokul 2025-09-11 MESSE-1188 created
--
-- @param       pi_ME_ID  MAT.ME_ID

-- @return      POSTEPLINECHAR.NVALUE
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getNValuePOStepLineCharFromMat (
  pi_ME_ID                IN  MAT.ME_ID%TYPE,
  pi_POSTEPLINECHAR_Name  IN  POSTEPLINECHAR.CHARNAME%TYPE
)
RETURN POSTEPLINECHAR.NVALUE%TYPE;
-- ===========================================================================
--
-- FUNCTION:    getNValuePOCharFromMat
--
-- DESCRIPTION: get the PO char value from ME_ID
--
-- HISTORY:     Gokul 2025-10-05 created
--
-- @param       pi_ME_ID  MAT.ME_ID

-- @return      POCHAR.NVALUE
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getNValuePOCharFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_Pochar_Name  IN      POCHAR.CHARNAME%TYPE
)
RETURN POCHAR.NVALUE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getRPGNameFromMat
--
-- DESCRIPTION: get PG name  from ME_ID
--
-- HISTORY:     Gokul 2025-10-08 created MESSE-884
--
-- @param       pi_ME_ID  MAT.ME_ID
--
-- @return      PGBEZEICHNUNG%TYPE
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getRPGNameFromMat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN PG.PGBEZEICHNUNG%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getProgPickeldNOFromPgz
--
-- DESCRIPTION: get POS name  from PGZ
--
-- HISTORY:     Gokul 2025-10-31 created MESSE-884
--
-- @param       pi_ME_ID  MAT.ME_ID
--
-- @return      PGZ.POS
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getProgPickeldNOFromPgz (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    getProgRepaiedNOFromPgz
--
-- DESCRIPTION: get POS name  from PGZ
--
-- HISTORY:     Gokul 2025-10-31 created MESSE-884
--
-- @param       pi_ME_ID  MAT.ME_ID
--
-- @return      PGZ.POS
--
-- @throws      none
--
-- ===========================================================================

FUNCTION getProgRepaiedNOFromPgz (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN NUMBER;

-- ===========================================================================

END kmpQMDefectTestModPrx;