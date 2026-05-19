CREATE OR REPLACE PACKAGE kmpQMQDPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpQMQDPrx
--
-- DESCRIPTION: Quality decision related actions, qualified, concession, deallocation
--              and so on.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-15 11:12:51 +0530 #$ $Revision: 29122 $
--
-- ===========================================================================

-- global constants
DOWNGRADE_1A  VLBEWERTUNGTECHNISCH.BEWERTUNGTECHNISCH%TYPE := '1A';
DOWNGRADE_2A  VLBEWERTUNGTECHNISCH.BEWERTUNGTECHNISCH%TYPE := '2A';
DOWNGRADE_3A  VLBEWERTUNGTECHNISCH.BEWERTUNGTECHNISCH%TYPE := '3A';
TYPE_WAIT4QD  VLFEHLERTYP.FEHLERTYP%TYPE := 'wait4QD';

QM_ACTION_CODE_QUALIFIED  VLQMACTIONCODE.ACTIONCODE%TYPE := gloDefQM.QMJ_EVENT_QDRELEASE;
QM_ACTION_CODE_CONCESSION VLQMACTIONCODE.ACTIONCODE%TYPE := 'MATCONCESSIONQM'; 
QM_ACTION_CODE_DOWNGRADE  VLQMACTIONCODE.ACTIONCODE%TYPE := 'MATDEGRADEQM';
QM_ACTION_CODE_SCRAP      VLQMACTIONCODE.ACTIONCODE%TYPE := 'MATSCRAPQM';
QM_ACTION_CODE_LOTADD     VLQMACTIONCODE.ACTIONCODE%TYPE := 'LOTADDITION';
QM_ACTION_CODE_LOTREMOVE  VLQMACTIONCODE.ACTIONCODE%TYPE := 'LOTREMOVE';
QM_ACTION_CODE_DEALLOCATE VLQMACTIONCODE.ACTIONCODE%TYPE := gloDefQM.QMJ_EVENT_MATDEALLOCATEQM;
QM_ACTION_CODE_REWORK     VLQMACTIONCODE.ACTIONCODE%TYPE := gloDefQM.QMJ_EVENT_MATREWORKQM;
QM_ACTION_CODE_REDO       VLQMACTIONCODE.ACTIONCODE%TYPE := 'REDO_QD';
-- ----------------


-- global types
-- ------------

-- global variables
  vgMinTgt     NUMBER;
  vgMaxTgt     NUMBER;
-- ----------------

-- ===========================================================================
--
-- FUNCTION:    getPoCharValue
--
-- DESCRIPTION: get PO char value.
--
-- HISTORY:     calvarez 2024-03-21 created
--
-- @param pi_ME_ID  MAT.ME_ID
-- @return         found TypRGenericChar entry
--
-- @throws none
--
-- ===========================================================================
FUNCTION getPoCharValue (
  pi_FA_NR        IN      FAU.FA_NR%TYPE
 ,pi_CharName     IN      MATCHAR.CHARNAME%TYPE
)
RETURN TypRGenericChar;

-- ===========================================================================
--
-- FUNCTION:    getMatCharValue
--
-- DESCRIPTION: get Mat char value.
--
-- HISTORY:     calvarez 2024-03-21 created
--
-- @param pi_ME_ID  MAT.ME_ID
-- @return         found TypRGenericChar entry
--
-- @throws none
--
-- ===========================================================================
FUNCTION getMatCharValue (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_CharName     IN      MATCHAR.CHARNAME%TYPE
)
RETURN TypRGenericChar;

-- ===========================================================================
--
-- PROCEDURE:   initXMAT_QD
--
-- DESCRIPTION: initialize XMAT_QD%ROWTYPE and create inspection test result if not exist.
--
-- HISTORY:     calvarez 2024-01-31 created
--
-- @throws none
--
-- ===========================================================================
PROCEDURE initXMAT_QD(
    pi_ME_ID    IN    XMAT_QD.ME_ID%TYPE
  , po_XMatQD   OUT   XMAT_QD%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:   checkCoilDefect
--
-- DESCRIPTION: check coil defect information.
--
-- HISTORY:     zliu 2024-03-15 created
--
-- @param pi_ME_ID  Material internal ID
--
-- @throws none
--
-- ===========================================================================
PROCEDURE checkCoilDefect (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   bookQualified
--
-- DESCRIPTION: book the material as qualified, reference to DLGQMTARGETSPESPRJ.releaseQD
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE bookQualified (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
 ,po_IsQual       OUT     BOOLEAN
 ,po_NQChars      OUT     VARCHAR2 
);

-- ===========================================================================
--
-- PROCEDURE:   bookConcession
--
-- DESCRIPTION: book the material as concession.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE bookConcession (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_Reason       IN      VLFEHLERTYP.FEHLERTYP%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:   bookDowngrade
--
-- DESCRIPTION: book the material as downgrade.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE bookDowngrade (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_Reason       IN      VLFEHLERTYP.FEHLERTYP%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:   bookDeallocate
--
-- DESCRIPTION: book the material as de-allocate.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE bookDeallocate (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_Reason       IN      VLFEHLERTYP.FEHLERTYP%TYPE := NULL
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:   markAsScrap
--
-- DESCRIPTION: change material disposition to 3A to be scrapped.
--
-- HISTORY:     calvarez 2024-09-02 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE markAsScrap (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_Reason       IN      VLFEHLERTYP.FEHLERTYP%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- FUNCTION:   isWait4QD
--
-- DESCRIPTION: return the material is waiting for quality decision or not.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @return          return true is material is waiting for QD, otherwise false.
--
-- @throws none
--
-- ===========================================================================
FUNCTION isWait4QD (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    getPendingQDState
--
-- DESCRIPTION: get pending state of coil.
--
-- HISTORY:     zliu 2024-03-19 created
--
-- @param pi_ME_ID  Material internal ID
-- @return          return Y is material is pending for QD, otherwise false.
--
-- ===========================================================================
FUNCTION getPendingQDState (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:   createWait4QDBlock
--
-- DESCRIPTION: create wait4QD blocking after QD created or unreleased, precedure
--              will be called in glo_handler(QMAction/postQMAction).
--
-- @param pio_QMActionCtx   Context information about the quality related
--                          event
--
-- @throws assertion failed
-- =========================================================================
PROCEDURE createWait4QDBlock(
  pio_QMActionCtx  IN OUT NOCOPY  gloDefQM.typQMActionCtx
);

-- ===========================================================================
--
-- PROCEDURE:   undoQD
--
-- DESCRIPTION: undo quality decision and material will entry wait4QD state.
--              the material must be allocated to PO, not in APA, not in PG.
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws assertion failed
--
-- ===========================================================================
PROCEDURE undoQD (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,po_undone       OUT     BOOLEAN 
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- FUNCTION:   isReworkOrder
--
-- DESCRIPTION: return the PO is reowrk order to not
--
-- HISTORY:     zliu 2023-12-28 created
--
-- @param pi_Fa_Nr  Production order
-- @return          return Y if rework PO, otherwise N.
--
-- @throws none
--
-- ===========================================================================
FUNCTION isReworkOrder (
  pi_Fa_Nr IN fau.fa_nr%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- Procedure:    getNextAGTYP
--
-- BESCHREIBUNG: finds type of next fag
--               see getNextAG
--
-- EXCEPTIONS:   no exceptions, if there is no next fag, return-values is null
--
-- HISTORIE:     zliu 2023-12-28 created
--
-- ===========================================================================
FUNCTION getNextAGTYP (
  pi_FA_NR              IN      FAG.FA_NR%TYPE,
  pi_AG_ID              IN      FAG.AG_ID%TYPE
)
RETURN FAG.AGTYP%TYPE;

-- ===========================================================================
--
-- PROCEDURE:    createQD4ReworkProd
--
-- DESCRIPTION:  callback
--               to be called after production of a PO step
--
-- PARAMETER:    pio_MatInPrjRec_L is the list of input materials
--               pio_MatOutPrjRec_L is the list of produced materials
--               pio_EK is the event context of the caller
--
-- HISTORY:      zliu 2023-12-28 created
--
-- ===========================================================================
PROCEDURE createQD4ReworkProd(
  pio_MatInPrjRec_L     IN OUT NOCOPY gloDefPrj.typMatPrjRec_L,
  pio_MatOutPrjRec_L    IN OUT NOCOPY gloDefPrj.typMatPrjRec_L,
  pio_EK                IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- FUNCTION:    getQDILotStatus
--
-- DESCRIPTION: get QD inspection lot status.
--
-- HISTORY:     zliu 2024-03-26 created
--
-- @param pi_ME_ID  Material internal ID
-- @return          QD inspection lot status.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getQDILotStatus (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN INSPECTIONLOT.QDSTATUS%TYPE;

-- ===========================================================================
--
-- FUNCTION:    flag4downgrade
--
-- DESCRIPTION: get flag the material can be downgraded or not.
--
-- HISTORY:     zliu 2024-03-26 created
--
-- @param pi_ME_ID  Material internal ID
-- @return          'Y' is can be downgraded, otherwise 'N'.
--
-- @throws none
--
-- ===========================================================================
FUNCTION flag4downgrade (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;
-- ===========================================================================
--
-- FUNCTION:    getElementsOutOfRange
--
-- DESCRIPTION: get elements out of range and returns them comma separated.
--
-- HISTORY:     calvarez 2024-05-29 created
--
--
-- @throws none
--
-- ===========================================================================
FUNCTION getElementsOutOfRange (
  pi_ME_ID                  IN      MAT.ME_ID%TYPE,  
  pi_TESTINSTRUCTIONID      IN      TESTINSTRUCTIONHEAD.TESTINSTRUCTIONID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getElementsOutOfRange
--
-- DESCRIPTION: get elements out of range and returns them comma separated.
--
-- HISTORY:     calvarez 2024-05-29 created
--
--
-- @throws none
--
-- ===========================================================================
FUNCTION getElementsOutOfRange (
  pi_ME_ID                  IN     MAT.ME_ID%TYPE,
  pi_SAMPMATID              IN     SAMP_MAT.SAMPMATID%TYPE
)RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getElementsOutOfRangeDCPC
--
-- DESCRIPTION: get elements out of range according to DCPC 
--              and returns them comma separated.
--
-- HISTORY:     slara 2025-09-30 created
--
--
-- @throws none
--
-- ===========================================================================
FUNCTION getElementsOutOfRangeDCPC (
  pi_ME_ID                  IN     MAT.ME_ID%TYPE,
  pi_SAMPMATID              IN     SAMP_MAT.SAMPMATID%TYPE
)RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    suitsConcession
--
-- DESCRIPTION: checks if any characteristic is marked as suitbale for conession
--               for a given test type and insepction lot id. Returns Y/N
--
-- HISTORY:     calvarez 2024-06-05 created
--
--
-- @throws none
--
-- ===========================================================================
FUNCTION suitsConcession (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_FA_NR        IN      MAT.FA_NR%TYPE,
  pi_Operation    IN      QMOPERATION.OPERATIONNUMBER%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- PROCEDURE:    changeConcessionSuit
--
-- DESCRIPTION: changes flag suitable for concession for the given ILotId and
--              test name.
--              If flag is checked, INSPECTIONLOTCH is updated to 'Y' for 
--              non qualified characteristics related to test.
--              If flag is unchecked, INSPECTIONLOTCH is updated  to 'N' 
--              for all characteristics related to test.
--
-- HISTORY:     calvarez 2024-06-05 created
--
--
-- ===========================================================================
PROCEDURE changeConcessionSuit (
  pi_Operation        IN      QMOPERATION.OPERATIONNUMBER%TYPE,
  pi_CharName         IN      XMAT2CHARCONCESS.CHARNAME%TYPE := NULL,
  pi_ME_ID            IN      XMAT2CHARCONCESS.ME_ID%TYPE,
  pi_suitConcessFlag  IN      VARCHAR
);

-- ===========================================================================
--
-- FUNCTION:    getELasticLimit
--
-- DESCRIPTION: gets elastic limit related to the PO and checks if it has to
--              be changed before displaying on QD screen
--
-- HISTORY:     calvarez 2024-06-05 created
--
--
-- ===========================================================================
FUNCTION getELasticLimit (
  pi_ME_ID            IN      MAT.ME_ID%TYPE,
  pi_Rp5              IN      NUMBER,
  pi_Rp2              IN      NUMBER,  
  pi_ReH              IN      NUMBER,
  pi_ReL              IN      NUMBER    
) RETURN VARCHAR2;

--===========================================================================
--
-- PROCEDURE:    checkReworkPrimaryAllowed
--
-- DESCRIPTION:  check if defect can be set as rework primary on a material.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-07-12 created
--
--===========================================================================
PROCEDURE checkReworkPrimaryAllowed (
  pi_ME_ID          IN  MAT.ME_ID%TYPE,
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE
);

--===========================================================================
--
-- PROCEDURE:    checkReason4DeallocAllowed
--
-- DESCRIPTION:  check if defect can be set as rework primary on a material.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-09-11 created
--
--===========================================================================
PROCEDURE checkReason4DeallocAllowed (
  pi_ME_ID          IN  MAT.ME_ID%TYPE,
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE
);

--===========================================================================
--
-- PROCEDURE:    checkReason4DowngradeAllowed
--
-- DESCRIPTION:  check if defect can be set as rework primary on a material.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-09-11 created
--
--===========================================================================
PROCEDURE checkReason4DowngradeAllowed (
  pi_ME_ID          IN  MAT.ME_ID%TYPE,
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE
);
--===========================================================================
--
-- PROCEDURE:    checkReason4NA
--
-- DESCRIPTION:  check if defect can be set as rework primary on a material.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-09-11created
--
--===========================================================================
PROCEDURE checkReason4NA (
  pi_ME_ID         IN  MAT.ME_ID%TYPE,
  pi_DefectType    IN  MATFEHLER.FEHLERTYP%TYPE,
  pi_flag_FNA      IN  BOOLEAN := FALSE
);
--===========================================================================
--
-- PROCEDURE:    updNAReason
--
-- DESCRIPTION:  Check if QD exists for material and if so, updates NA reason.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-09-11 created
--
--===========================================================================
PROCEDURE updNAReason (
  pi_ME_ID          IN  MAT.ME_ID%TYPE,
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE,
  pi_Downgrade      IN  BOOLEAN := FALSE
);

-- ===========================================================================
--
-- PROCEDURE:   settleWait4QDDefect
--
-- DESCRIPTION: settle wait4QD defect (blocking) after quality decision, qualified,
--              concession, degrade, deallocation and so on.
--
-- HISTORY:     zliu 2024-01-24 created
--
-- @param pi_ME_ID  Material internal ID
-- @param pio_EK    Event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE settleWait4QDDefect (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:    bookUnqualified
--
-- DESCRIPTION:  called after production of a Tension Leveling PO step
--               Resets the AutoControlTech and QualityTech flags
--
-- PARAMETER:    pio_MatInPrjRec_L is the list of input materials
--               pio_MatOutPrjRec_L is the list of produced materials
--               pio_EK is the event context of the caller
--
-- ===========================================================================
PROCEDURE bookUnqualified(
  pio_MatInPrjRec_L     IN OUT NOCOPY gloDefPrj.typMatPrjRec_L,
  pio_MatOutPrjRec_L    IN OUT NOCOPY gloDefPrj.typMatPrjRec_L,
  pio_EK                IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- FUNCTION:    isSamplePlanned
--
-- DESCRIPTION: checks if a sample is planned for a coil and test .
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION isSamplePlanned (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_TestName     IN      QMOPERATION.OPERATIONNUMBER%TYPE
) RETURN VARCHAR2;

--===========================================================================
--
-- PROCEDURE:    checkSettleDefectAllowedForUser
--
-- DESCRIPTION:  check if current user is allowed to settle  defect.
--
-- EXCEPTION:    NotAuthorizedSettleDefect
--
--===========================================================================
PROCEDURE checkSettleDefectAllowedForUser (
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE
);

--===========================================================================
--
-- PROCEDURE:    checkDeleteDefectAllowedForUser
--
-- DESCRIPTION:  check if current user is allowed to delete defect.
--
-- EXCEPTION:    NotAuthorizedDeleteDefect
--
--===========================================================================
PROCEDURE checkDeleteDefectAllowedForUser (
  pi_DefectType     IN  VLFEHLERTYP.FEHLERTYP%TYPE
);

-- =========================================================================
--
-- PROCEDURE:    checkNull_CCMM
--
-- DESCRIPTION:  Checks null mechanical characteristics.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      calvarez   16.11.2023 created
--
--==========================================================================
PROCEDURE checkNull_CCMM(
  pio_MatPrjRec      IN OUT   gloDefPrj.TypMatprjRec
) ;

-- ===========================================================================
--
-- PROCEDURE:   coilAPAUpdate
--
-- DESCRIPTION: Handler configured in GLO_HANDLERLIST as postQMAction.
-- Reviews the status of the coil and tries to set it to APA according
-- to rules defined in MESSE-1311. This way, if the event originating this call is
-- settling a defect or modifying AutoControl/Quality Tech flags 
-- {pio_QMActionCtx.EventCode} IN ( gloDefQM.QMJ_EVENT_RESULTAPPROVAL, gloDefQM.QMJ_EVENT_DEFECTUNBLOCK )
-- we try to set the coil to APA by calling entMatPrx.setAPA, which does an internal 
-- call to entMatPrx.validateAPA to see if all the conditions are met, but it is
-- called in a way that no exceptions are raised if coil can't be set to APA.
--
-- HISTORY:     aperez 2025-09-24 created
--
-- @param pio_QMActionCtx
--
-- @throws none
--
-- ===========================================================================
PROCEDURE coilAPAUpdate (
  pio_QMActionCtx    IN OUT  gloDefQM.typQMActionCtx
);

-- ===========================================================================
END kmpQMQDPrx;

