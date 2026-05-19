CREATE OR REPLACE PACKAGE kmpQMSemInterfacePrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpQMSemInterfacePrx
--
-- DESCRIPTION: Project specific package for PG related PTL generation.
--
-- HISTORY:     zliu 2023-08-25 created
--
-- last update $Author: zliu $ $Date:: 2023-09-01 12:38:47 +0530 #$ $Revision: 796 $
--
-- ===========================================================================

-- global constants
PGR_CHARNAME_SAMPLEFLAG    PGRCHAR.CHARNAME%TYPE := 'SAMPLE_FLAG';
PGR_CHARNAME_MIXEDCOIL     PGRCHAR.CHARNAME%TYPE := 'MIXED_COIL';
PGR_CHARNAME_LAST_SEQ      PGRCHAR.CHARNAME%TYPE := 'LAST_SEQUENCE';
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:    TriggerSamplePlanning
--
-- DESCRIPTION:  user exit to trigger sample planning in case of specific line schedule status change
--
-- HISTORY:      zliu  2023.08.23 created
--
-- ===========================================================================
PROCEDURE TriggerSamplePlanning(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,   --> PG_ID, SubSystem
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);

-- ===========================================================================
--
-- PROCEDURE:    TriggerPGRChar4QM
--
-- DESCRIPTION:  post QM operation for 'program release', create PGRChar template
--               for later usage.
--
-- HISTORIE:     zliu  29.06.06 Creation
--
-- ===========================================================================
PROCEDURE TriggerPGRChar4QM(
  pi_Anlage       IN      PG.Anlage%TYPE,
  pi_P_StatusOld  IN      PG.P_Status%TYPE,
  pi_P_StatusNew  IN      PG.P_Status%TYPE,
  pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj,   --> PG_ID, SubSystem
  pio_EAttr_L     IN OUT  gloDef.typEreignisAttr_L
);

-- ===========================================================================
END kmpQMSemInterfacePrx;