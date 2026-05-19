CREATE OR REPLACE PACKAGE kmpRD4PSIMDODSyncPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpRD4PSIMDODSyncPrx
--
-- DESCRIPTION: Synchronize RD4PSI Masterdata to Order dressing 
--
--
-- ===========================================================================

-- global constants
   GENERALE_ELEM CONSTANT VARCHAR2(20):='GENERAL_ELEM';
-- ---------------

-- global types
-- ---------------

-- global variables
-- ---------------

-- ===========================================================================
--
-- PROCEDURE:   syncdomain
--
-- DESCRIPTION: Syncronize Domains from FM 2 OD
--
-- ===========================================================================
PROCEDURE syncDomainFM2OD(    
    pi_DomainName    VARCHAR2);
-- ===========================================================================
--
-- PROCEDURE:   syncTestTypeFM2OD
--
-- DESCRIPTION: Syncronise Test types from FM 2 OD
--
-- ===========================================================================
PROCEDURE syncTestTypeFM2OD(    
    pi_TestType   VARCHAR2, 
    pi_InstrType  VARCHAR2);
-- ===========================================================================
--
-- PROCEDURE:   syncTestCharFM2OD
--
-- DESCRIPTION: Syncronise Test characteristic from FM 2 OD
--
-- ===========================================================================
PROCEDURE syncTestCharFM2OD(    
    pi_Characteristic   VARCHAR2);
-- ===========================================================================
--
-- PROCEDURE:   syncInstrTypeFM2OD
--
-- DESCRIPTION: Syncronise Test Instruction type from FM 2 OD
--
-- ===========================================================================
PROCEDURE syncInstrTypeFM2OD(    
    pi_InstrTypeID   VARCHAR2,
    pi_InstrTypeDesc VARCHAR2);

    
END kmpRD4PSIMDODSyncPrx;