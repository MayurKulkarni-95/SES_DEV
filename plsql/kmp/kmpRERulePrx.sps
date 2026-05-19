create or replace PACKAGE kmpRERulePrx AS
-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpRERulePrx
--
-- DESCRIPTION: Project enhancements for ReRuleEngin
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-17#$
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
-- =========================================================================
--
-- FUNCTION:     ISCOILLASTSEQUENCE
--
-- DESCRIPTION:   Check if coil is last in the sequence.
--
-- =========================================================================
 FUNCTION ISCOILLASTSEQUENCE(ME_ID_INP IN VARCHAR2)
 RETURN VARCHAR2;

-- =========================================================================
--
-- FUNCTION:   ISXCOMMERCIALWEIGHT_NOTBTW
--
-- DESCRIPTION: check commercialWeight not btween XPROCESSWEIGHT.
--

--
-- =========================================================================
FUNCTION ISXCOMMERCIALWEIGHT_NOTBTW (
  pi_Me_Id IN MAT.Me_Id%TYPE
 ) RETURN VARCHAR2;

 -- =========================================================================
--
-- FUNCTION:   SE_4N0EDefectOfTypeRule
--
-- DESCRIPTION: check HR coil defect to PKL line. 
--

--
-- =========================================================================
FUNCTION SE_4N0EDefectOfTypeRule (
  pi_Me_Id IN MAT.Me_Id%TYPE
 ,pi_DefectType IN  VLFehlerTyp.FehlerTyp%TYPE := NULL
) RETURN VARCHAR2 ;

-- ===========================================================================
--
-- FUNCTION:   CheckIN_DEVELOPMENT
--
-- DESCRIPTION: CheckIN_DEVELOPMENT
--

-- ===========================================================================
FUNCTION CheckIN_DEVELOPMENT(
  pi_Me_Id IN MAT.Me_Id%TYPE
  ) RETURN VARCHAR2;
  
-- ===========================================================================
--
-- FUNCTION:   CheckManualDef
--
-- DESCRIPTION: Check Manual Defect
--

-- ===========================================================================
FUNCTION CheckManualDef(
  pi_Me_Id IN MAT.Me_Id%TYPE,
  pi_Defect IN MATFEHLER.FEHLERTYP%TYPE
 ) RETURN VARCHAR2;
 
-- =========================================================================
--
-- FUNCTION:   ISCOILDEFF
--
-- DESCRIPTION: Check if coil Defective
--

-- ===========================================================================
FUNCTION ISCOILDEFF(pi_Me_Id IN MAT.Me_Id%TYPE,
  pi_Defect IN MATFEHLER.FEHLERTYP%TYPE
 ) RETURN VARCHAR2;
 
-- =========================================================================
--
-- FUNCTION:     is_chem_result_in_range
--
-- DESCRIPTION:   Function that returns the first chemical element that is out of range, 
--                 if all chemical elements are within range it returns null.
--
-- =========================================================================
FUNCTION IS_CHEM_RESULT_IN_RANGE(v_me_id in mat.me_id%type)
 RETURN VARCHAR2;

-- ==========================================================================
--
-- FUNCTION:     ysminval_direccionT
--
-- DESCRIPTION:   ysminval_direccionT
--
-- =========================================================================
FUNCTION ysminval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     ysmaxval_direccionT
--
-- DESCRIPTION:   ysmaxval_direccionT
--
-- =========================================================================
FUNCTION ysmaxval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     ysminval_direccionL
--
-- DESCRIPTION:   ysminval_direccionL
--
-- =========================================================================
FUNCTION ysminval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     ysmaxval_direccionL
--
-- DESCRIPTION:   ysmaxval_direccionL
--
-- =========================================================================
FUNCTION ysmaxval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     utsminval_direccionT
--
-- DESCRIPTION:   utsminval_direccionT
--
-- =========================================================================
FUNCTION utsminval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     utsmaxval_direccionT
--
-- DESCRIPTION:   utsmaxval_direccionT
--
-- =========================================================================
FUNCTION utsmaxval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     utsminval_direccionL
--
-- DESCRIPTION:   utsminval_direccionL
--
-- =========================================================================
FUNCTION utsminval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     utsmaxval_direccionL
--
-- DESCRIPTION:   utsmaxval_direccionL
--
-- =========================================================================
FUNCTION utsmaxval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     elgminval_direccionT
--
-- DESCRIPTION:   elgminval_direccionT
--
-- =========================================================================
FUNCTION elgminval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     elgmaxval_direccionT
--
-- DESCRIPTION:   elgmaxval_direccionT
--
-- =========================================================================
FUNCTION elgmaxval_direccionT(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     elgminval_direccionL
--
-- DESCRIPTION:   elgminval_direccionL
--
-- =========================================================================
FUNCTION elgminval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     elgmaxval_direccionL
--
-- DESCRIPTION:   elgmaxval_direccionL
--
-- =========================================================================
FUNCTION elgmaxval_direccionL(pi_ME_ID MAT.ME_ID%TYPE)
 RETURN NUMBER;
 
-- ===========================================================================
--
-- FUNCTION:   XCOMMERCIALWEIGHT_RANGE
--
-- DESCRIPTION: XCOMMERCIALWEIGHT_RANGE
--
-- ===========================================================================
FUNCTION XCOMMERCIALWEIGHT_RANGE (v_ME_ID IN MAT.ME_ID%TYPE) RETURN VARCHAR2;
 
-- ===========================================================================
--
-- FUNCTION:   manualdefSettle
--
-- DESCRIPTION: manualdefSettle
--
-- ===========================================================================
FUNCTION manualdefSettle(
  pi_Me_Id IN MAT.Me_Id%TYPE,
  pi_Defect IN MATFEHLER.FEHLERTYP%TYPE
 ) RETURN VARCHAR2;
 
-- ==========================================================================
--
-- FUNCTION:     CheckMezcla
--
-- DESCRIPTION:   CheckMezcla
--
-- =========================================================================
FUNCTION CheckMezcla(
  pi_Me_Id IN MAT.Me_Id%TYPE
 ) RETURN NUMBER;
 
-- ==========================================================================
--
-- FUNCTION:     checkPklSchedule
--
-- DESCRIPTION:   checkPklSchedule
--
-- =========================================================================
FUNCTION checkPklSchedule (
  pi_Me_Id IN MAT.Me_Id%TYPE
 ) RETURN VARCHAR2;


-- =========================================================================
--
-- FUNCTION:     YS_TENSILE_T
--
-- DESCRIPTION:   YS_TENSILE_T for the SAMP_DIRECTION 
--
-- =========================================================================
FUNCTION YS_TENSILE_T(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- ==========================================================================
--
-- FUNCTION:     YS_TENSILE_L
--
-- DESCRIPTION:   YS_TENSILE_L for the SAMP_DIRECTION 
--
-- =========================================================================
FUNCTION YS_TENSILE_L(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- ==========================================================================
--
-- FUNCTION:     L2_RM_L
--
-- DESCRIPTION:   L2_RM_L for the SAMP_DIRECTION 
--
-- =========================================================================
FUNCTION L2_RM_L(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- ==========================================================================
--
-- FUNCTION:     L2_RM_T
--
-- DESCRIPTION:   L2_RM_T for the SAMP_DIRECTION 
--
-- =========================================================================
FUNCTION L2_RM_T(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- ==========================================================================
--
-- FUNCTION:     L2_A_L
--
-- DESCRIPTION:   L2_A_L for the SAMP_DIRECTION 
--
-- =========================================================================
FUNCTION L2_A_L(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- FUNCTION:     L2_A_T
--
-- DESCRIPTION:   L2_A_T for the SAMP_DIRECTION 
-- =========================================================================
FUNCTION L2_A_T(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN NUMBER;
-- =========================================================================
-- FUNCTION:    getPlanCoilPosOnHeat
--
-- DESCRIPTION: gets LFD_ZEILE_SUB from mat
--
--
-- HISTORY:     calvarez 2025-03-28 created
--
--
-- ===========================================================================
FUNCTION getPlanCoilPosOnHeat(
  pi_ME_ID MAT.ME_ID%TYPE
 ) RETURN PGZ.LFD_ZEILE_SUB%TYPE;

  -- =========================================================================
--
-- FUNCTION:    getSecondSampPos
--
-- DESCRIPTION: gets Second Samp pos for TR.
--              If null checks rest of TR for same heat and test, and returns it.
--
--
-- HISTORY:     calvarez 2025-03-28 created
--
--
-- ===========================================================================
FUNCTION getSecondSampPos(
  pi_ME_ID MAT.ME_ID%TYPE,
  pi_TESTREQUIREMENTID   TESTREQUIREMENT.TESTREQUIREMENTID%TYPE
 ) RETURN INSPECTIONPLANCH.TARGETVALUENUM%TYPE;

-- ===========================================================================
--
-- FUNCTION:   getFreqCodeTon4Heat 
--
-- DESCRIPTION: Returns freqCode = 'TONNAGE' if any material in the heat of coil
--              has TR freqCode = 'TONNAGE'. else TESTREQUIREMENT.FREQCODE
--
-- HISTORY:     sla 2025-04-28 created
--
-- ===========================================================================
FUNCTION getFreqCodeTon4Heat (
  pi_ME_ID                MAT.ME_ID%TYPE,
  pi_TESTREQUIREMENTID    TESTREQUIREMENT.TESTREQUIREMENTID%TYPE
) RETURN TESTREQUIREMENT.FREQCODE%TYPE;

-- ===========================================================================
--
-- FUNCTION:   getWeightFreqTon4Heat
--
-- DESCRIPTION: 
--
-- HISTORY:     sla 2025-04-28 created
--
-- ===========================================================================
FUNCTION getWeightFreqTon4Heat (
  pi_ME_ID                MAT.ME_ID%TYPE,
  pi_TESTREQUIREMENTID    TESTREQUIREMENT.TESTREQUIREMENTID%TYPE
) RETURN INSPECTIONPLANCH.TARGETVALUENUM%TYPE;

-- ===========================================================================
--
-- FUNCTION:    hasActiveRuleDefect4200
--
-- DESCRIPTION: heck the material has the active defect 4200 that created by given
--              rule ID.
--
-- HISTORY:     zliu 2025-07-14 created
--
-- @param pi_ME_ID   material internal ID
-- @param pi_RuleId  Rule ID
-- @return         return 'Y' if found active defect NOT created by give rule ID.
--
-- ===========================================================================
FUNCTION hasActiveRuleDefect4200 (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_RuleId       IN      RE_RULE.RULE_ID%TYPE
)
RETURN VARCHAR2;
-- ===========================================================================
--
-- FUNCTION:    checkdefect4cmd
--
-- DESCRIPTION: To check 4CMD
--
-- HISTORY:     2025-07-22 created

-- @return         return 'Y' if found active defect NOT created by give rule ID.
--
-- ===========================================================================
FUNCTION checkdefect4cmd (
  pi_me_id IN mat.me_id%TYPE
 ) RETURN VARCHAR2;


END kmpRERulePrx;