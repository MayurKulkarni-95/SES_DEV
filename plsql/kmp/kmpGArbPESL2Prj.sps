CREATE OR REPLACE PACKAGE kmpGArbPESL2Prj AS
-- =========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- PACKAGE:     kmpGArbPESL2Prj
--
-- DESCRIPTION: Generic
--
--              Mapping base and rules-> see tables DD_MAP*
--
-- USAGE EXAMPLE:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- 
-- (PRJ) last update $Author: adixit $ $Date:: 2023-08-08 22:26:44 +0530 #$ $Revision: 666 $
-- (STD) last update #Author: jsonntag # #Date:: 2022-08-11 08:22:09 +0200 ## #Revision: 195014 #
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
--

-- =========================================================================
--    Dynamic handler entry points
-- =========================================================================

-- =========================================================================
--
-- PROCEDURE:   initContext
--
-- DESCRIPTION: Inits the context for a telegram.
--
-- HISTORY:     tgx 11.06.2012 created
--
--
-- =========================================================================
PROCEDURE initContext (
             pi_TlgType                     IN     gloTlg.typTlgType
            ,pi_DtReceived                  IN     DATE
);

-- =========================================================================
--
-- PROCEDURE:   setTlgInfo
--
-- DESCRIPTION: Sets the attributes in the TCQ for a telegram.
--
-- HISTORY:     tgx 11.06.2012 created
--
--
-- =========================================================================
PROCEDURE setTlgInfo(
  pi_TlgType                     IN     gloTlg.typTlgType,
  pi_TlgGTODCRec                 IN     kmpDDGTOAttr.typRecGTODC
);

-- =========================================================================
--
-- PROCEDURE:   bookProdReportL22PES
--
-- DESCRIPTION: handle "production of material"
--
--              analyse the GTO mapping objects and book production
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookProdReportL22PES (
             pi_TlgType IN gloTlg.typTlgType
);


-- =========================================================================
--
-- PROCEDURE:   bookRequestDataL22PES
--
-- DESCRIPTION: handle "request process data"
--
--              analyse the GTO mapping objects.
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookRequestProcessDataL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookRequestMasterDataL22PES
--
-- DESCRIPTION: handle "request master data"
--
--              analyse the GTO mapping objects.
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookRequestMasterDataL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookSampleReportL22PES
--
-- DESCRIPTION: handle "sample report"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookSampleReportL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookEquipStateL22PES
--
-- DESCRIPTION: handle "equipment state"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookEquipStateL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookLineStateL22PES
--
-- DESCRIPTION: handle "line state"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookLineStateL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookProcessStateL22PES
--
-- DESCRIPTION: handle "process state"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookProcessStateL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookProcessStateMultiL22PES
--
-- DESCRIPTION: handle "process state multi"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookProcessStateMultiL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookDelayReportL22PES
--
-- DESCRIPTION: handle "delay report"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookDelayReportL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookShiftReportL22PES
--
-- DESCRIPTION: handle "shift report"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookShiftReportL22PES(
             pi_TlgType IN gloTlg.typTlgType
);
-- =========================================================================
--
-- PROCEDURE:   bookStockImageL22PES
--
-- DESCRIPTION: handle "stock image"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookStockImageL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookPingL22PES
--
-- DESCRIPTION: handle "ping"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookPingL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--
-- PROCEDURE:   bookPingAckL22PES
--
-- DESCRIPTION: handle "ping acknowledgement"
--
--              analyse the GTO mapping objects
--
-- PRECONDITION:
--
-- HISTORY:     tgx 11.06.2012 created
--
-- =========================================================================
PROCEDURE bookPingAckL22PES(
             pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
--    Dynamic handler check routines
-- =========================================================================

-- =========================================================================
--
-- PROCEDURE:   checkL2Telegram
--
-- DESCRIPTION: checks the name of the telegram.
--
-- HISTORY:     tgx 11.06.2012 created
--
--
-- =========================================================================
FUNCTION checkL2Telegram( pi_TlgType IN gloTlg.typTlgType ) RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    getSpontaneousReworkStepType
--
-- DESCRIPTION: The line of the ProdReportL22PES message was unexpected, so
--              a spontaneous rework will be created. By looking at the step
--              types allowed for the line (AGTYP2ANLAGE), more than one entry
--              was found that is also classified as allowing spontaneous rework.
--              This procedure gives the project a chance to decide which step
--              type should be used. For example, it could be that the message
--              contains the information directly or indirectly. If no choice
--              is done here, the highest priority step type will be used.
--
-- HISTORY:     NL  2016-03-14 created
--
-- @param pi_StepTypeList   List of step types that could be used for the rework,
--                          i.e. all step types of this list are acceptable for
--                          the line (in AGTYP2ANLAGE) and are classified as
--                          allowing spontaneous rework. The list is sorted (DESC)
--                          according to the priority AGTYP2ANLAGE.PRIO.
--                          If the project does not make any choice in this
--                          procedure, the first entry will be used.
-- @param pi_Mat            Material for which the rework will be created.
-- @param pi_EC             Event context (could be incomplete or inconsistent).
-- @param pi_InputMatIdList List of MatId of the input material units.
-- @param pi_Line           Line at which the rework will be created.
-- @param pi_Tlg            The whole L2 message triggering this use case.
-- @return                  The chosen rework step type.
--
-- @throws none
--
-- =========================================================================
FUNCTION getSpontaneousReworkStepType(
  pi_StepTypeList   IN tabAG_STAMMDATEN.typTabPK,
  pi_Mat            IN MAT%ROWTYPE,
  pi_EC             IN gloDefPrj.typEreigniskontextPrj,
  pi_InputMatIdList IN gloDefPES.typME_ID_L,
  pi_Line           IN ANLAGE%ROWTYPE,
  pi_Tlg            IN gloTlg.typTlgType
)
RETURN AG_STAMMDATEN.AGTYP%TYPE;

-- ===========================================================================
--
-- PROCEDURE:   preCreateSpontaneousRework
--
-- DESCRIPTION: user-exit for the creation of spontaneous rework
--
-- HISTORY:     jso 2022-08-10 created
--
-- @param pio_Mat            First input material.
-- @param pio_EC             Event context.
-- @param pi_InputMatIdList  List of MatId of all input material units.
-- @param pi_Line            Line triggering the spontaneous rework.
-- @param pi_Tlg             The whole ProdReportL22PES message.
--
-- @throws none
--
-- ===========================================================================
PROCEDURE preCreateSpontaneousRework (
  pio_Mat           IN OUT NOCOPY MAT%ROWTYPE,
  pio_EC            IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj,
  pi_InputMatIdList IN            gloDefPES.typME_ID_L,
  pi_Line           IN            ANLAGE%ROWTYPE,
  pi_Tlg            IN            gloTlg.typTlgType
);

-- =========================================================================
END kmpGArbPESL2Prj;
