CREATE OR REPLACE PACKAGE tstDataGenPOL
AS
-- last update $Author: rsalt $ $Date:: 2023-06-03 19:05:22 +0530 #$ $Revision: 111 $
-- ===========================================================================
-- PACKAGE:     tstDataGenPOL
--
-- DESCRIPTION: Creates test data using Metals APIs. This has several
-- advantages to maintaining test data by inser scripts.
-- It is easier to use; allows creating different scenarios; the resulting
-- data is consistent; there are booking events, history entries etc.
--
-- *** Production Orders ***
-- The API to create POs follows the builder concept. You first define the data
-- of your PO: head, steps and step lines and then call the create function
-- to book the creation using the POL API.
--
-- Typical usage:
--  defPOHead( 4711, 1);
--  defPOStep( entAg_StammdatenPrx.WALZ_WARM, 20000);
--  defPOStepLine( 'WBB' );
--  defPOStep( entAg_StammdatenPrx.VERSAND);
--  createPO;
--
-- The def-functions set standard data. The data can be modified after each
-- def-call by accessing global variables currentPO and currentPOStep.
--
-- HISTORY:     jli 2017-03-17 created based on PES tstDataGenPrj and GESPROFI tstDataGenPrx
--
-- ===========================================================================

-- global constants
-- ----------------
--DD constants for CHAR objects
DDOBJ_POCHARS            CONSTANT DD_OBJ.OBJNAME%TYPE := 'TESTPOCHARS';
DDOBJ_POSTEPCHARS        CONSTANT DD_OBJ.OBJNAME%TYPE := 'TESTPOSTEPCHARS';
DDOBJ_POSTEPLINECHARS    CONSTANT DD_OBJ.OBJNAME%TYPE := 'TESTPOSTEPLINECHARS';
--KUNDENNR: char and col have a different name, KUNDENNR vs KUNDENNRASCHAR
DDATTR_KUNDENNRASCHAR    CONSTANT DD_ATTR.ATTRNAME%TYPE := 'KUNDENNRASCHAR';
DDATTR_KUNDENTEXT        CONSTANT DD_ATTR.ATTRNAME%TYPE := 'KUNDENTEXT';     --string
DDATTR_AGEW_SOLL         CONSTANT DD_ATTR.ATTRNAME%TYPE := 'AGEW_SOLL';      --number
DDATTR_TERMIN_FL_SOLL    CONSTANT DD_ATTR.ATTRNAME%TYPE := 'TERMIN_FL_SOLL'; --date
DDATTR_STRCHAR1          CONSTANT DD_ATTR.ATTRNAME%TYPE := 'STRCHAR1';
DDATTR_STRCHAR2          CONSTANT DD_ATTR.ATTRNAME%TYPE := 'STRCHAR2';
DDATTR_NUMCHAR1          CONSTANT DD_ATTR.ATTRNAME%TYPE := 'NUMCHAR1';
DDATTR_DATCHAR1          CONSTANT DD_ATTR.ATTRNAME%TYPE := 'DATCHAR1';
DDATTR_OUTLENGTHTGT      CONSTANT DD_ATTR.ATTRNAME%TYPE := 'OUTLENGTHTGT';
DDATTR_OUTLENGTHMIN      CONSTANT DD_ATTR.ATTRNAME%TYPE := 'OUTLENGTHMIN';
DDATTR_OUTLENGTHMAX      CONSTANT DD_ATTR.ATTRNAME%TYPE := 'OUTLENGTHMAX';

POKIND_PRODUCTION_ORDER  CONSTANT FAU.Auftragsart%TYPE  := 'MTO'; --'P';

ERPPOID                  CONSTANT FAU.ERPFa_Nr%TYPE     := 4711;

-- global types
-- ------------

-- global variables
-- ----------------
vgCurrentPO         FAU%ROWTYPE;
vgCurrentPOStep     FAG%ROWTYPE;
vgCurrentPOStepLine FAGVP%ROWTYPE;
vgCurrentNvCharCont gloDefDD.typRecGenCharContainer;
vgEventContext      gloDefPrj.typEreigniskontextPrj;


-- ===========================================================================
--
-- PROCEDURE:   logPO
--
-- DESCRIPTION: Log the first PO from POC. Much more simple (structural) logging
--  than in entPOL!
--
-- HISTORY:     jli 2017-03-20 created
--
-- ===========================================================================
PROCEDURE logPO(
  pi_POC  entPOLDef.typPOChain);

-- ===========================================================================
--
-- FUNCTION:    getPrimaryLine
--
-- DESCRIPTION: Return primary line from AG_STAMMDATEN for given PO step type.
--
-- HISTORY:     jli 2017-03-17 created
--
-- @param pi_PoStepType  POStep type
-- @return               Line ID
--
-- ===========================================================================
FUNCTION getPrimaryLine (
  pi_PoStepType   IN      AG_STAMMDATEN.PRIMAERANLAGE%TYPE)
 RETURN AG_STAMMDATEN.PRIMAERANLAGE%TYPE;

-- =============================================================================
--
-- NAME: defPOHead
--
-- DESCRIPTION: starts the definition of a new Production Order. Sets
--   some default data to the PO head.
--
-- HISTORY:     jli 2017-03-17 created
--
-- =============================================================================
PROCEDURE defPOHead(
  pi_POKind      IN  FAU.Auftragsart%TYPE := tstDataGenPOL.POKIND_PRODUCTION_ORDER);

-- =============================================================================
--
-- NAME: defPOStep
--
-- DESCRIPTION: defines a new PO step as part of the current order to be created.
--  Current version supports a POstep type only once within a PO!
--  pi_WithPrimaryLine is for the case, that you don't want to define lines and the
--  default line should be added. If a line is specified manually, no line will be
--  added automatically.
--
-- HISTORY:     jli 2017-03-17 created
--
-- =============================================================================
PROCEDURE defPOStep(
  pi_poStepType      IN FAG.AGTYP%TYPE,
  pi_WithPrimaryLine IN BOOLEAN := TRUE);

-- =============================================================================
--
-- NAME: defPOStepLine
--
-- DESCRIPTION: defines the PO step line data as part of the current step
-- to be created.
--
-- HISTORY:     jli 2017-03-17 created
--
-- =============================================================================
PROCEDURE defPOStepLine(
  pi_line          IN FAGVP.ANLAGE%TYPE);

-- =============================================================================
--
-- NAME:        createPO
--
-- DESCRIPTION: Creates the current PO with all the previously defined steps
--              and step lines using POL API.
--
--              By default, the pi_CompleteSteps indicates that this routine
--              should complete the PO steps if necessary, by appending an extra
--              "STOP" step where needed.
--
-- HISTORY:     jli 2017-03-17 created
--
-- =============================================================================
FUNCTION createPO
 RETURN FAU.Fa_Nr%TYPE;

-- ===========================================================================
--
-- PROCEDURE:   resetGlobalPOVars
--
-- DESCRIPTION: resets the global variables which are used to create the PO
--
-- HISTORY:     jso 2022-07-13 created
--
-- @throws none
--
-- ===========================================================================
PROCEDURE resetGlobalPOVars;

-- ============================================================================
--
--  NAME:        createPO4TestCfg (moved from tstDataGenPrj.createPO4POL)
--
--  DESCRIPTION: Creates a PO based on the given test configuration
--
--  HISTORY:     dvasilevich 27.07.2018 created
--
-- ============================================================================
FUNCTION createPO4TestCfg(
    pi_PO_LINE_CONFIG IN tstCommon.typTabPOLineTestCfg,
    pi_PoType         IN FAU.FA_TYP%TYPE := NULL )
  RETURN FAU.FA_NR%TYPE;

-- ===========================================================================
--
-- PROCEDURE:   createPO4TestCfg
--
-- DESCRIPTION: Creates a PO based on the given test configuration
--
-- HISTORY:     tm 2020-12-11 created
--              NL 2021-04-09 moved here from tstUTReworkInPONetSAP.L_createPO
--
-- ===========================================================================
PROCEDURE createPO4TestCfg (
  pi_POLineConfig IN     tstCommon.typTabPOLineTestCfg,
  pi_PoType       IN     FAU.FA_TYP%TYPE := NULL,
  po_PoId            OUT FAU.FA_NR%TYPE,
  po_tPoSteps        OUT tabFag.typTabRow
);

-- ===========================================================================
--
-- PROCEDURE:   createPO4TestCfg
--
-- DESCRIPTION: Creates a PO based on the given test configuration
--
-- HISTORY:     tm 2020-12-11 created
--              NL 2021-04-09 moved here from tstUTReworkInPONetSAP.L_createPO
--
-- ===========================================================================
PROCEDURE createPO4TestCfg (
  pi_POLineConfig IN     tstCommon.typTabPOLineTestCfg,
  pi_PoType       IN     FAU.FA_TYP%TYPE := NULL,
  po_PoId            OUT FAU.FA_NR%TYPE,
  po_tPoSteps        OUT tabFag.typTabRow,
  po_tDecoupling     OUT tabFag.typTabRow
);

-- ============================================================================
--
--  NAME:        createPO4TestCfgExt
--
--  DESCRIPTION: Creates a PO based on the given test configuration
--
--  HISTORY:     UWE 2020.10 created (new API)
--
-- ============================================================================
FUNCTION createPO4TestCfgExt(
    pi_PO_LINE_CONFIG        IN  tstCommon.typTabPOLineTestCfg
   ,pi_PoType                IN  FAU.FA_TYP%TYPE
   ,pi_PoKind                IN  FAU.Auftragsart%TYPE
   ,pi_FlagCreateMPoOnAlloc  IN  FAU.FLAGCREATEMPOONALLOC%TYPE
 )
  RETURN FAU.FA_NR%TYPE;

-- =============================================================================
--
-- NAME:        changePO
--
-- DESCRIPTION: PO update of current PO with all the previously defined steps
--              and step lines using POL API.
--
-- HISTORY:     jli 2017-03-17 created
--
-- =============================================================================
PROCEDURE changePO(
  pi_POId  FAU.FA_NR%TYPE,
  pi_mergeAll BOOLEAN := TRUE);

-- ===========================================================================
--
-- PROCEDURE:   linkPOs
--
-- DESCRIPTION: Link the POs. Balacing needs to be triggered manually.
--
-- HISTORY:     jli 2019-08-23 created
--
-- ===========================================================================
PROCEDURE linkPOs(
  pi_POIdSrc     IN FAU.FA_NR%TYPE,
  pi_POIdTgt     IN FAG.FA_NR%TYPE,
  pi_POStepIdTgt IN FAG.AG_ID%TYPE,
  pi_Weight      IN FAUZ.GEW%TYPE := NULL );

-- ===========================================================================
--
--  NAME:        createPOMD4TestCfg (moved from tstDataGenPrj.createPOMD4POL)
--
--  DESCRIPTION: Creates a PO Template based on the given test configuration
--
--  HISTORY:     Parul 23.07.2019 created
--
-- ===========================================================================
FUNCTION createPOMD4TestCfg(
  pi_PO_LINE_CONFIG IN tstCommon.typTabPOLineTestCfg
 ,pi_Fau_St_Id      IN FAU_ST.Fau_St_Id%TYPE := NULL
)
RETURN FAU_ST%ROWTYPE;

-- =========================================================================
--
-- PROCEDURE:   resetEventContext
--
-- HISTORY:     eke 2015-01-30 created
--
-- =========================================================================
PROCEDURE resetEventContext;

-- =========================================================================
--
-- NAME:        createMatMaster
--
-- DESCRIPTION: Creates a material master entry. It is recommended to use
--   this procedure with named parameters, because it will be extended in
--   the future.
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
FUNCTION createMatMaster(
  pi_MatMasterId      MAT_ST.MAT_ST_ID%TYPE     := NULL,
  pi_ERPMatMasterId   MAT_ST.ERPMATERIALNR%TYPE := NULL,
  pi_LocMaterialNo    MAT_ST.LOCMATERIALNR%TYPE := NULL
 )
RETURN MAT_ST.MAT_ST_ID%TYPE;

-- =========================================================================
--
-- NAME:        defChar
--
-- DESCRIPTION: defines a characteristic with the given value for the current
--   char container. This is setup based on the last call of #defPOHead,
--   #defPOStep or #defPOStepLine
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
PROCEDURE defChar(
  pi_CharName      IN DDONL_ATTR.ATTRNAME%TYPE,
  pi_Value         IN VARCHAR2
);
PROCEDURE defChar(
  pi_CharName      IN DDONL_ATTR.ATTRNAME%TYPE,
  pi_Value         IN DATE
);
PROCEDURE defChar(
  pi_CharName      IN DDONL_ATTR.ATTRNAME%TYPE,
  pi_Value         IN NUMBER
);

-- =========================================================================
--
-- NAME:        setUpDDPOChars
--
-- DESCRIPTION: set up the DD for PO characteristics. This procedures prepares
--   default entries in DD offline tables. Finally the online tables have to be
--   generated by #setUpDDGenOnl.
--   Furthermore the default char name for PO chars is changed for testing.
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
PROCEDURE setUpDDPOChars;

-- =========================================================================
--
-- NAME:        setUpDDGenOnl
--
-- DESCRIPTION: set up the DD for test characteristics. This procedures generates
--   the online tables for the DD test system.
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
PROCEDURE setUpDDGenOnl;

-- =========================================================================
--
-- NAME:        addDDAttr4CharWRef
--
-- DESCRIPTION: add entry in DD_ATTR with attribute reference.
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
PROCEDURE addDDAttr4CharWRef(
  pi_objName          DD_ATTR.OBJNAME%TYPE,
  pi_attrName         DD_ATTR.ATTRNAME%TYPE,
  pi_objNameRef       DD_ATTR.OBJNAMEREF%TYPE,
  pi_attrNameRef      DD_ATTR.ATTRNAMEREF%TYPE,
  pi_alternateMapping DD_ATTR.HIBXMLFRAGMENT%TYPE,
  pi_paramTgtId       DD_ATTR.PARAMTGTID%TYPE     := NULL
);

-- =========================================================================
--
-- NAME:        addDDAttr4CharWData
--
-- DESCRIPTION: add entry in DD_ATTR with attribute data.
--
-- HISTORY:     jli 2017-07-05 created
--
-- =========================================================================
PROCEDURE addDDAttr4CharWData(
  pi_objName     DD_ATTR.OBJNAME%TYPE,
  pi_attrName    DD_ATTR.ATTRNAME%TYPE,
  pi_dataType    DD_ATTR.DATATYPE%TYPE,
  pi_paramSrcId  DD_ATTR.PARAMSRCID%TYPE := NULL,
  pi_paramTgtId  DD_ATTR.PARAMTGTID%TYPE := NULL
);

-- ===========================================================================
--
-- PROCEDURE:   setERPData
--
-- DESCRIPTION: sets ERP relevant attributes to given pi_POID
--
-- HISTORY:     tm 2020-12-11 created
--              NL 2021-04-09 moved here from tstUTReworkInPONetSAP.L_setERPData2iPO
--
-- ===========================================================================
PROCEDURE setERPData(
  pi_POID       IN    FAU.FA_NR%TYPE,
  pi_ERPPOID    IN    FAU.ERPFA_NR%TYPE := ERPPOID
);

-- ============================================================================
END;
