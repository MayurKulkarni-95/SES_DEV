create or replace PACKAGE kmpSEMPgPrx AS
-- ===========================================================================
--
-- Copyright (C) 2004 PSI-BT
--
-- PACKAGE:      kmpSEMPgPrx
--
-- BESCHREIBUNG: Projektspezifische Verwaltung von Programmen
--
-- DESCRIPTION: Project specific line program (schedule) management
--
-- PARAMETER:    for PGStateChange operations are used
--
--   pi_Anlage             - line of program
--   pi_P_StatusOld        - old (= current) state of program
--   pi_P_StatusNew        - new state of program to be set
--   pio_EK                - data of event from client, e.g. PG_ID, SubSystem
--                            'Ausloeser' must be filled
--   pio_EAttr_L           - more of event data from client
--
-- USAGE EXAMPLE:
--
-- HISTORY:     mme 27.04.2004 Erstellung
--               gs  04.04.08 outsourced gloDefPESPrj->gloDefPrj
--               hau 22.12.08 gloDefPES->gloDefPgPES
--               hau 02.12.09 use PGStateChange/-Handler (Rel. 4.06)
--               hau 18.12.09 all pre and post handler for PGStateChange
--                            without implementation deleted, if needed they
--                            must be created by the project
--               hau 21.12.09 interface to call calcP_Status2PG reduced to
--                             pi_PG and po_P_STATUS (no event context now)
--               gro 2012-03-13 renamed from kmpPgPESprj, moved to SEM
--               calvarez 10-03-2023 added
--
-- NAME CONVENTION for PGStateChange pre and post handler:
--                - prePGxxx or postPGxxx: for a general pre or post handler
--                  with xxx describing the new line sequence P_STATUS
--                - prePGxxx2yyy or postPGxxx2yyy for a specific pre or post
--                  handler with xxx describing the old (from) and yyy
--                  describing the new (to) line sequence P_STATUS
--
-- (PRJ) last update $Author: adixit $ $Date: 2023-10-13 00:10:59 +0530 (Fri, 13 Oct 2023) $ $Revision: 1181 $
-- (STD) last update #Author: SGrob # #Date: 2020-06-10 14:53:31 +0200 (Mi, 10 Jun 2020) # #Revision: 172279 #
--
-- ===========================================================================

-- Globale Konstanten
-- -----------------

-- Globale Typen
-- -------------

-- ===========================================================================
--
-- PROCEDURE:   checkPGFreigeben
--
-- DESCRIPTION: project specific check to determine if a PG can be released,
--              e.g. it might not be ok if the PG has no material items
--              assigend to it.
--
-- EXCEPTIONS:  PES/PGAendernPStatus
--
-- HISTORY:     mme 30.10.2007 First creation
--
-- ===========================================================================
PROCEDURE checkPGFreigeben (
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,   --> PG_ID, SubSystem
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
)
;

-- ===========================================================================

-- =========================================================================
--
-- PROCEDURE:    setPendingCoilsByGradeMix
--
-- DESCRIPTION:  Determine which slabs are affected by a grade transition between tundishes
--                and set PGRCHAR 'MIXED_COIL' values according to it
--
-- EXCEPTIONS:   none
--
-- HISTORY:      calvarez   26.09.2023 created
--
--==========================================================================
PROCEDURE setPendingCoilsByGradeMix(
  pi_sequence   IN    PG.PG_ID%TYPE
)
;
-- ===========================================================================
--
-- PROCEDURE:   handleChars4ProcessData
--
-- DESCRIPTION: Procedure to create the characteristics for PGZ and PGZA records  
--
-- HISTORY:     adixit   09.10.2023 created
--
-- ===========================================================================
PROCEDURE handleChars4ProcessData(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj, --> PG_ID/SubSystem
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);
-- ===========================================================================
--
-- PROCEDURE:   triggerPGProcessDataPES2L2
--
-- DESCRIPTION: Procedure to trigger ProcessDataPES2L2 for PG
--
-- HISTORY:     adixit   09.10.2023 created
--
-- ===========================================================================
PROCEDURE triggerPGProcessDataPES2L2(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj, --> PG_ID/SubSystem
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);
-- ===========================================================================
END kmpSEMPgPrx;