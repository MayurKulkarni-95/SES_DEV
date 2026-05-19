CREATE OR REPLACE PACKAGE kmpQMQDUtilPrx AS
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     kmpQMQDUtilPrx
--
-- DESCRIPTION: Utilities for quality decision..
--
-- HISTORY:     zliu 2024-06-14 created
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-17 13:46:36 +0530 #$ $Revision: 29236 $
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
-- PROCEDURE:   findActiveQDbyMat
--
-- DESCRIPTION: Look for active QD entries the material is part of.
--              Finished and released entries are ignored.
--              PO reference must also match to qualify.
--              Returns list of inspection lot ids of resulting QD lots.
--
-- @param pi_MatRefType   RefType for Matid (e.g. 'MAT')
-- @param pi_MatId        Reference material used to collect quality results
-- @param pi_poId         referenced PO related to material
-- @param pi_ag_id        referenced PO step related to material
-- @param pio_TInstrList    output list of QD lots
--
-- =========================================================================
PROCEDURE findActiveQDbyMat(
  pi_MatRefType    IN     QMTESTLOT.MATREFTYPE%TYPE,
  pi_MatId         IN     QMTESTLOT.MATID%TYPE,
  pi_PoId          IN     FAU.FA_NR%TYPE,
  pi_ag_id         IN     FAG.AG_ID%TYPE,
  pio_ILotId_L     IN OUT NOCOPY kmpInspectionLotPES.typILotId_L
);

-- ===========================================================================
--
-- FUNCTION:    HasPendingMechanicalChars
--
-- DESCRIPTION: checks if the material has pending Mechanical Characteristics or
-- not. FOr this purpose, we check the TST test chars expected in the inspection
-- plan and check if they have been tested and are associated to a sample.
-- If we don't find a sample, or there is 1 or more missing char, we consider
-- that the CCMM are pendingnd return TRUE. Else, all the chars are present, we
-- return FALSE.
--
-- HISTORY:     aperez 2025-07-08 created
--
-- @param pi_ME_ID ID of the coil.
-- @return         TRUE/FALSE according to description above.
--
-- @throws none
--
-- ===========================================================================
FUNCTION HasPendingMechanicalChars (
  pi_ME_ID     IN      MAT.ME_ID%TYPE
)
RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    getEditableSample
--
-- DESCRIPTION: get editable sample. Get sample with higher origin and seq no.
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION getEditableSample (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN SAMP_MAT.SAMPMATID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getUnqualifiedChars
--
-- DESCRIPTION: get unqualified characteristics name list.
--
-- HISTORY:     zliu 2024-05-29 created
--
-- @param pi_ME_ID       Material internal ID
-- @param pi_TestClass   Test name without variant, e.g. CHEM
-- @param pi_FlagConcess The concession flag to care or not, if 'N' or empty, just
--                       taken consider of qualified flag, otherwise the characteristics
--                       that marked as FlagConcess = 'Y' will not returned.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getUnqualifiedChars (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_TestClass    IN      QMOPERATION.TESTCLASS%TYPE
 ,pi_FlagConcess  IN      XMAT2CHARCONCESS.FLAG_CONCESS%TYPE := glo.FLAG_NO
)
RETURN tabQMCHARACTERISTIC.typTabPK;

-- ===========================================================================
--
-- FUNCTION:    getUnqualifiedChars
--
-- DESCRIPTION: get unqualified characteristics name list.
--
-- HISTORY:     zliu 2024-05-29 created
--
-- @param pi_ME_ID       Material internal ID
-- @param pi_TestClass   Test name without variant, e.g. CHEM
-- @param pi_FlagConcess The concession flag to care or not, if 'N' or empty, just
--                       taken consider of qualified flag, otherwise the characteristics
--                       that marked as FlagConcess = 'Y' will not returned.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getUnqualifiedChars (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
 ,pi_FlagConcess  IN      XMAT2CHARCONCESS.FLAG_CONCESS%TYPE := glo.FLAG_NO
)
RETURN tabQMCHARACTERISTIC.typTabPK;
-- ===========================================================================
--
-- FUNCTION:    getValidSample
--
-- DESCRIPTION: get valid sample for a material and a qmoperation .
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION getValidSample (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_Test         IN      QMOPERATION.OPERATIONNUMBER%TYPE
)
RETURN SAMP_MAT.SAMPMATID%TYPE;
-- ===========================================================================
--
-- FUNCTION:    getValidSamples4QD
--
-- DESCRIPTION: get valid samples for quality decision a material and a qmoperation based on test requirements.
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION getValidSamples4QD (
  pi_ME_ID        IN      MAT.ME_ID%TYPE,
  pi_Test         IN      QMOPERATION.OPERATIONNUMBER%TYPE
)
RETURN gloDefPrj.typPrjElements;

-- ===========================================================================
--
-- FUNCTION:    getValidSamples4Certificates
--
-- DESCRIPTION: get valid samples for quality decision a material and a qmoperation
-- based on test requirements. If the test requirement says to use Statistical results,
-- we search that sample.
--
-- HISTORY:     aperez 2025-03-31 created
--
-- ===========================================================================
FUNCTION getValidSample4Certificates (
  pi_ME_ID          IN    MAT.ME_ID%TYPE,
  pi_Test           IN    QMOPERATION.OPERATIONNUMBER%TYPE,
  po_is_statistical OUT   VARCHAR2)
RETURN SAMP_MAT.SAMPMATID%TYPE;

-- ===========================================================================
--
-- FUNCTION:   isStatistical4Certificates
--
-- DESCRIPTION: get Statistical flag for quality decision from material and a qmoperation
-- based on test requirements. 
--
-- HISTORY:     mkoziel 2025-10-06 created
--
-- ===========================================================================
FUNCTION isStatistical4Certificates (
  pi_ME_ID          IN    MAT.ME_ID%TYPE,
  pi_Test           IN    QMOPERATION.OPERATIONNUMBER%TYPE)
  RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getDateResultSecTreat
--
-- DESCRIPTION: get last secondary treatment analisys date .
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION getDateResultSecTreat (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
)
RETURN SAMP_RESULT.DTRESULT%TYPE;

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

-- ===========================================================================
--
-- FUNCTION:    calcElongation
--
-- DESCRIPTION: calculates elongation for not tested materials based on their
--              thickness and the thickness of the tested material.
--
-- HISTORY:     calvarez 2024-09-25 created
--
-- ===========================================================================
FUNCTION calcElongation (
  pi_ME_ID          IN      MAT.ME_ID%TYPE,
  pi_SAMPMATID      IN      SAMP_MAT.SAMPMATID%TYPE,
  pi_Elongation     IN      NUMBER
) RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    getSelfControlFlag
--
-- DESCRIPTION: get self-control flag (auto control and quality tech), return 'Y'
--              if at least one of them are 'Y', otherwise return 'N'.
--
-- HISTORY:     zliu 2025-09-24 created
--
-- @param pi_ME_ID Material internal ID
-- @return         Self-control set from screen
--
-- ===========================================================================
FUNCTION getSelfControlFlag (
  pi_ME_ID          IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getExpectedYSChar
--
-- DESCRIPTION: Gets the correct YS char to be sent in the CDR message:
-- For statistical samples, this will always be "YS"
-- For regular samples, it can be YS2, YS5, YSL, or YSH, it is given by the
-- the value of POCHAR CP_YSMEASTCOND_1 = {2, 5, L, H}. If the required YS% char
-- is not found, we return the default one, which is YS2.
--
-- HISTORY:     aperez 2025-03-20 created
--              vp     2025-09-15, Need to chage TP_XXX parameters for CP_XXX
--
-- @param pi_insp_lot_id        FQD lot ID
-- @param pi_is_statistical     TRUE if the sample is statistical, FALSE otherwise
-- @param pi_operation_number   Operation number (TST.002, TST.003...)
-- @param pi_FA_NR              PO number
-- @return                      {YS, YS2, YS5, YSH, YSL}
--
-- @throws none
--
-- ===========================================================================
FUNCTION getExpectedYSChar (
  pi_insp_lot_id        IN INSPECTIONLOTCH.INSPECTIONLOTID%TYPE,
  pi_is_statistical     IN VARCHAR2,
  pi_operation_number   IN INSPECTIONLOTCH.OPERATIONNUMBER%TYPE,
  pi_FA_NR              IN FAU.FA_NR%TYPE,
  pi_mat_id             IN MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
END kmpQMQDUtilPrx;