CREATE OR REPLACE PACKAGE kmpCheckForGPQSPrx AS
-- ===========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- PACKAGE:      kmpCheckForGPQS
--
-- DESCRIPTION:
--
-- HISTORY:      lnevrela 2023/8/22 Created
--
-- ===========================================================================
--
-- Lokale Konstanten
-- -----------------
--
-- Lokale Typen
-- ------------
--
-- Lokale Variablen

PROCEDURE onFirstMatAllocation(
  pio_MatActionCtx    IN OUT  kmpPES.typMatActionPESCtx);
    
-- =========================================================================
--
-- FUNCTION:   isLineEquippedGPQSOL 
--
-- DESCRIPTION: Check if material is allocated for the first time
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isLineEquippedGPQSOL (
  pi_MeId    IN  ANLAGE%ROWTYPE)
  RETURN VARCHAR2;
  
-- =========================================================================
--
-- FUNCTION:   isFirstAllocMU
--
-- DESCRIPTION: Check if material is allocated for the first time
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================

FUNCTION isFirstAllocMU(
  pi_MeId    IN  MATEREIGNIS.ME_ID%TYPE)
  RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:   isMU4Reallocation
--
-- DESCRIPTION: Check if material is re-allocated
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================

FUNCTION isMU4Reallocation(
  pi_MeId    IN  MATEREIGNIS.ME_ID%TYPE)
  RETURN VARCHAR2;
  
-- =========================================================================
--
-- PROCEDURE:   isL2QualPendingMU
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isL2QualPendingMU(
  pi_MeId        IN  MAT.ME_ID%TYPE)
  RETURN VARCHAR2;
    
-- =========================================================================
--
-- PROCEDURE:   isReady4QualMU
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isReady4QualMU(
  pi_MeId        IN  MAT.ME_ID%TYPE)
  RETURN VARCHAR2;
  
-- =========================================================================
--
-- FUNCTION:   isExistsBlocking
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isExistsBlocking(
  pi_MeId        IN  MAT.ME_ID%TYPE,
  pi_FehlerType  IN  VLFEHLERTYP.FEHLERTYP%TYPE)
  RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:   isMatUpdate4GPQS
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isMatUpdate4GPQS(
  pi_MeId  IN  MAT.ME_ID%TYPE,
  pi_Fau   IN  FAU%ROWTYPE)
  RETURN VARCHAR2;
  
-- =========================================================================
--
-- PROCEDURE:   isChangeIPlan4GPQS
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION isChangeIPlan4GPQS(
  pi_MeId  IN  MAT.ME_ID%TYPE,
  pi_Fau   IN  FAU%ROWTYPE)
  RETURN VARCHAR2;
    
-- =========================================================================
--
-- PROCEDURE:   IsMUReady4FinalRelease
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION IsMUReady4FinalRelease(
  pi_MeId  IN  MAT.ME_ID%TYPE,
  pi_Fau   IN  FAU%ROWTYPE)
  RETURN VARCHAR2;
      
-- =========================================================================
--
-- PROCEDURE:   getNextGPQSMessage
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION getNextGPQSMessage(
  pi_MeId         IN  MAT.ME_ID%TYPE,
  pi_TriggerEvent  IN  XGPQSPWTLGSEQ.TriggerEvent%TYPE)
  RETURN VARCHAR2;
        
-- =========================================================================
--
-- PROCEDURE:   getNextGPQSMessageName
--
-- DESCRIPTION: Check if material is blocked
--
-- HISTORY:     lnevrela 2023/8/22 Created
--
-- =========================================================================
FUNCTION getNextGPQSMessageName(
  pi_MeId  IN  MAT.ME_ID%TYPE,
  pi_Fau   IN  XGPQSPWTLGSEQ.MessageType%TYPE)
  RETURN VARCHAR2;
  
END kmpCheckForGPQSPrx;
/