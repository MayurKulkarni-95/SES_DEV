CREATE OR REPLACE PACKAGE kmpKLIPGenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpKLIPGenPrx
--
-- DESCRIPTION: sending of telegramms for interface KLIP.
--
-- HISTORY:     Generated with version 5.24.1-metals Tue Apr 23 13:01:25 CEST 2024
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-17 13:46:36 +0530 #$ $Revision: 29236 $
--
-- ===========================================================================

-- global constants
-- ----------------
SENDQUEUE  CONSTANT VARCHAR2(20)      := 'TCQ_KLIP_S';

-- global types
-- ------------

-- global variables
-- ----------------


-- ===========================================================================
--
-- PROCEDURE:   handleProdReport2AMCorpSnd
--
-- DESCRIPTION: Processing data to telegram ProdReport2AMCorp
--
--  
--
-- HISTORY:     Generated on 2024-04-15 (Nuria)
--
-- @param pi_CurDate         Current date to generate the report
-- ===========================================================================
PROCEDURE handleMaterialDataKLIPSnd(pi_Anlage IN FAGVP.ANLAGE%TYPE);
-- ===========================================================================
--
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: general dispatcher.
--
-- @param pi_Id         Unique number of this IPC
-- @param pi_Code       IPC message code (name) of this IPC
-- @param pi_Data       Data of this IPC
-- @param pi_Sender     Name of the process which sent this IPC
-- @param pi_Prio       Priority of the IPC
-- @param pi_DtCreated  Date/time when the IPC was sent
--
-- @throws none
--
-- ===========================================================================
PROCEDURE dispatch(
  pi_Ide IN INTEGER,
  pi_Code IN gloIPC.typMesgCode,
  pi_Data IN gloIPC.typMesgBuf,
  pi_Sender IN gloIPC.typIPCName,
  pi_Prio IN INTEGER,
  pi_DTCreated IN DATE
)
;

-- ===========================================================================
--
-- PROCEDURE:   onError
--
-- DESCRIPTION: IPC-message error-handler GENTLG_KLIP.
--
--  %details%
--
-- HISTORY:     Generated on Tue Apr 23 13:01:25 CEST 2024
--
-- @param pi_SQLCode    SQL-Error-Code wich occured in IPC-handling
-- @param pi_ErrText    Error text derived from SQL-Error or exception
--
-- @throws none
--
-- ===========================================================================
PROCEDURE onError (
  pi_SQLCode      IN      INTEGER,
  pi_ErrText      IN      VARCHAR2
);

END kmpKLIPGenPrx;

