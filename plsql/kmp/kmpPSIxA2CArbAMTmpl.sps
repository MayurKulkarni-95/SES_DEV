CREATE OR REPLACE PACKAGE kmpPSIxA2CArbAMTmpl AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals 
--
-- PACKAGE:     kmpPSIxA2CArbAMTmpl
--
-- DESCRIPTION: Telegrammprocessing for interface PSIxA2C.
--
-- HISTORY:     Generated with version 5.24.0-metals Fri Jun 30 15:17:10 CST 2023
--
-- last update $Author: mani.saxena $ $Date:: 2026-04-09 18:13:24 +0530 #$ $Revision: 36389 $
--
-- ===========================================================================

-- global constants
-- ---------------
RECEIVEQUEUE  CONSTANT VARCHAR2(20)      := 'TCQ_A2C_R';

-- global types
-- ---------------

-- global variables
-- ---------------

-- ===========================================================================
--
-- PROCEDURE:   processFCReqA2C2PSI
--
-- DESCRIPTION: Request data from A2C .
--
--  
--
-- HISTORY:     Generated on Fri Jun 30 15:17:10 CST 2023
--
-- @param pi_TlgType  Type (name) of the telegram
-- @param pi_TlgData  Payload of the telegram
-- @param pi_Date     Date/time when the telegram was enqueued
--
-- @throws none
--
-- ===========================================================================
PROCEDURE processFCReqA2C2PSI(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
);
-- ===========================================================================
--
-- PROCEDURE:   processPDReqA2C2PSI
--
-- DESCRIPTION: PDReqA2C2PSI .
--
--  
--
-- HISTORY:     Generated on Fri Jun 30 15:17:10 CST 2023
--
-- @param pi_TlgType  Type (name) of the telegram
-- @param pi_TlgData  Payload of the telegram
-- @param pi_Date     Date/time when the telegram was enqueued
--
-- @throws none
--
-- ===========================================================================
PROCEDURE processPDReqA2C2PSI(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
);

-- ===========================================================================
-- PROCEDURE:   ErrorHandler
--
-- DESCRIPTION: General error handler.
--
-- HISTORY:     Generated on Fri Jun 30 15:17:10 CST 2023
--
-- @param pi_TlgType  Type (name) of the telegram
-- @param pi_TlgData  Payload of the telegram
-- @param pi_Date     Date/time when the telegram was enqueued
--
-- @throws none
--
-- ===========================================================================
PROCEDURE ErrorHandler(
  pi_SQLCode IN INTEGER,
  pi_ErrMesg IN VARCHAR2,
  pi_TlgType IN gloTlg.typTlgType,
  pi_Data IN gloTlg.typTlgData,
  pi_DTCreated IN DATE
);

END kmpPSIxA2CArbAMTmpl;

