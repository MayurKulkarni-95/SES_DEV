CREATE OR REPLACE PACKAGE kmpSEMPgPickledCoilPrx AS
-- ===========================================================================
--
-- Copyright (C) 2017 PSI Metals
--
-- PACKAGE:     kmpSEMPgPickledCoilPrx
--
-- HISTORY:     lgs 2023-11-17 created
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-15 11:12:51 +0530 #$ $Revision: 29122 $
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
-- PROCEDURE:   checkMandatoryData
--
-- DESCRIPTION: Check mandatory conditions to be met before sending the message
--
-- HISTORY:         mzietara 2024-11-28 created
--
-- pi_PG_ID         Line schedule ID
--
-- ===========================================================================
PROCEDURE checkMandatoryData (
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
  );

-- ===========================================================================
--
-- PROCEDURE:   handleChars4ProcessData
--
-- DESCRIPTION: Procedure to create the characteristics for PGZ and PGZA records  
--
-- HISTORY:     lgs 2023-11-17 created
--
-- ===========================================================================
PROCEDURE handleChars4ProcessData(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);

-- ===========================================================================
--
-- PROCEDURE:   triggerPGProcessDataPES2L2
--
-- DESCRIPTION: Procedure to trigger ProcessDataPES2L2 for PG
--
-- HISTORY:     lgs 2023-11-17 created
--
-- ===========================================================================
PROCEDURE triggerPGProcessDataPES2L2(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);

-- ===========================================================================
END kmpSEMPgPickledCoilPrx;
