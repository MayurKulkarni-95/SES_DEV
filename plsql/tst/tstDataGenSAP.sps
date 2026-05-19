CREATE OR REPLACE PACKAGE tstDataGenSAP AS

-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     tstDataGenSAP
--
-- DESCRIPTION: package for Data generation helper procedure.
--
--
--
-- USAGE EXAMPLE:
--
-- HISTORY:     parul 2019-12-20 created
--
-- last update $Author: apatra $ $Date:: 2023-10-24 19:43:12 +0530 #$ $Revision: 1284 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

TYPE TypText IS RECORD
(
  TEXTOBJECT VARCHAR2(10),
  TEXTNAME VARCHAR2(70),
  TEXTID VARCHAR2(10),
  TEXTLANGUAGE VARCHAR2(2),
  TEXTFORMAT VARCHAR2(3),
  TEXTLINE VARCHAR2(132)

);

TYPE TypTabText IS TABLE OF TypText;

TYPE TypChar IS RECORD
(
  CharName VARCHAR2(30),
  CValue   VARCHAR2(30),
  NValue   NUMBER,
  DValue   DATE,
  Unit     VARCHAR2(3)
);

TYPE TypTabChar IS TABLE OF TypChar;

-- global variables
-- ----------------

FUNCTION createTestChar(
  pi_CharName  IN VARCHAR2 := NULL,
  pi_CValue    IN VARCHAR2 := NULL,
  pi_NValue    IN NUMBER := NULL,
  pi_DValue    IN DATE  := NULL,
  pi_Unit      IN VARCHAR2 := NULL
)
RETURN TypChar;


-- ===========================================================================
--
-- PROCEDURE:   insSAPAttr
--
-- DESCRIPTION: insert given attribute for the given object name in the database.
--
-- HISTORY:     parul 2019-10-15 created
--
--
-- ===========================================================================
PROCEDURE insSAPAttr
(
  pi_ObjName      IN  DDSAP_ATTR.OBJNAME%TYPE
 ,pi_AttrName     IN  DDSAP_ATTR.ATTRNAME%TYPE
 ,pi_type         IN  DDSAP_ATTR.SAPATTRTYPE%TYPE
 ,pi_TblName      IN  DDSAP_ATTR.DDATTROBJNAME%TYPE
 ,pi_ColName      IN  DDSAP_ATTR.DDATTRNAME%TYPE
 ,pi_Unit         IN  DDSAP_ATTR.DATAUNIT%TYPE := NULL
 ,pi_RuleStorage  IN  DDSAP_ATTR.RuleStorage%TYPE := gloDDSAPTools.RULE_VALUE2COLUMN
 ,pi_DDSystem     IN  DDSAP_ATTR.DDSystem%TYPE := gloDefERPPrj.DDSYSTEM_SAP
);

-- =========================================================================
--
-- PROCEDURE:   createMatMaster
--
-- DESCRIPTION: creates a test mat_ST entry for the given ERPMaterialNr and type.
--
-- HISTORY:     wf 2020-02-26 created
--
-- @param pi_MatMasterId      ERP Material Nr of the mat Master
-- @param pi_MaterialType     type of the material master  e.g. BR, S
-- @param po_MAT_ST           created MAT_ST row type
--
-- @throws none
--
-- =========================================================================
PROCEDURE createMatMaster (
  pi_MatMasterId         IN  MAT_ST.ERPMaterialNr%TYPE
 ,pi_MaterialType        IN  MAT_ST.TYP%TYPE
 ,po_MAT_ST              OUT MAT_ST%ROWTYPE
);



-- =========================================================================
--
-- PROCEDURE:   prepareAnalysisChar
--
-- DESCRIPTION: creates  ERPChar structure for Analysis based on table ELEMENT.
--
--              - element names used for char names of the output list are upper case
--                e.g. input  'C;Li;Mn;Fe;' or 'C;LI;MN;FE'
--                     output char name always  C, LI, MN, FE
--
--              - if pi_ListofElements IS NULL all elements from table ELEMENT are used
--
--              - created entries are appended to an existing pio_tAnalysisChar
--
--
-- HISTORY:     wf 2022-04-04 created
--
-- @param pio_tAnalysisChar    list of analysis char value type ERPChar structure
-- @param pi_ListOfElements    semicolon separated list of chemical elemnts for analysis chars
-- @param pi_setNumValue       if TRUE (Default) num value for each element is generated
-- @param pi_setAimValue       if TRUE a aim == num value for each element is generated  Default FALSE
-- @param pi_setMinValue       if TRUE a min value for each element is generated  Default FALSE
-- @param pi_setMaxValue       if TRUE a min value for each element is generated  Default FALSE
-- @param pi_setAVGValue       if TRUE an average value for each element is generated  Default FALSE
--
-- @throws none
--
-- =========================================================================
PROCEDURE prepareAnalysisChar (
  pio_tAnalysisChar   IN OUT  entERPChar.typTabERPChar
 ,pi_ListOfElements   IN      VARCHAR2 DEFAULT NULL
 ,pi_setNumValue      IN      BOOLEAN  DEFAULT TRUE
 ,pi_setAimValue      IN      BOOLEAN  DEFAULT FALSE
 ,pi_setMinValue      IN      BOOLEAN  DEFAULT FALSE
 ,pi_setMaxValue      IN      BOOLEAN  DEFAULT FALSE
 ,pi_setAVGValue      IN      BOOLEAN  DEFAULT FALSE
 );

-- =========================================================================
--
-- PROCEDURE:   createDDSAP_ATTR4AnalysisChar
--
-- DESCRIPTION: creates DDSAP_ATTR entries for Analysis Chars.
--
--              - element names for DDSAP_ATTR.SAPNAME are created in upper case
--                e.g. input can vary: 'C;Li;Mn;Fe;' or 'C;LI;MN;FE'
--
--              - if pi_ListofElements IS NULL all elements from table ELEMENT are used
--
-- HISTORY:     wf 2022-04-09 created
--
-- @param pi_ObjName           Objectname used with the DDSAP_ATTR
-- @param pi_TargetTable       Target Analysis table name
-- @param pi_ListOfElements    semicolon separated list of chemical elemnts for analysis chars
--
-- @throws  various if traget table is not properly prepared with element columns
--
-- =========================================================================
PROCEDURE createDDSAP_ATTR4AnalysisChar (
  pi_ObjName         IN  DDSAP_ATTR.ObjName%TYPE
 ,pi_TargetTable     IN  DDSAP_ATTR.DDAttrObjName%TYPE
 ,pi_ListOfElements  IN  VARCHAR2  DEFAULT NULL
 ,pi_ATTRDirection   IN  VARCHAR2 DEFAULT entDDSAP_ATTR.ATTR_DOWNLOAD
);

-- =========================================================================
--
-- PROCEDURE:   genERP_WorkCenterData
--
-- DESCRIPTION: generates the ERP_Workcenter data and set Anlage WorkCenterId.
--
--
-- =========================================================================
PROCEDURE genERP_WorkCenterData
;
-- ===========================================================================
END tstDataGenSAP;

