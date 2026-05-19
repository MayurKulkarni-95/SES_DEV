CREATE OR REPLACE PACKAGE kmpESMArbPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpESMArbPrx
--
-- DESCRIPTION: Telegrammprocessing for interface ESM.
--
-- HISTORY:     Generated with version 5.24.1-metals Thu Jul 06 16:35:12 CEST 2023
--
-- last update $Author: HBrieger $ $Date:: 2018-03-20 15:16:15 +0100 #$ $Revision: 1880 $
--
-- ===========================================================================

-- global constants
-- ---------------
RECEIVEQUEUE  CONSTANT VARCHAR2(20)      := 'TCQ_ESM_R';

-- global types
-- ---------------

-- global variables
-- ---------------

-- ===========================================================================
--
-- PROCEDURE:   processLineSeqDataToMES
--
-- DESCRIPTION: .
--
--  
--
-- HISTORY:     Generated on Thu Jul 06 16:35:12 CEST 2023
--
-- @param pi_TlgType  Type (name) of the telegram
-- @param pi_TlgData  Payload of the telegram
-- @param pi_Date     Date/time when the telegram was enqueued
--
-- @throws none
--
-- ===========================================================================
PROCEDURE processLineSeqDataToMES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
);

-- ===========================================================================
-- PROCEDURE:   ErrorHandler
--
-- DESCRIPTION: General error handler.
--
-- HISTORY:     Generated on Thu Jul 06 16:35:12 CEST 2023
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

END kmpESMArbPrx;

