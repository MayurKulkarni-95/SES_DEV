create or replace PACKAGE kmpREAPERMATERIALGenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpREAPERMATERIALGenPrx
--
-- DESCRIPTION: sending of telegramms for interface REAPERMATERIAL.
--
-- HISTORY:     Generated with version 5.24.0-metals Thu Jul 11 11:32:59 IST 2024
--
-- last update $Author: s.das $ $Date:: 2024-08-21 11:55:35 +0530 #$ $Revision: 9201 $
--
-- ===========================================================================

-- global constants
-- ----------------
SENDQUEUE  CONSTANT VARCHAR2(25)      := 'TCQ_REAPER_MATERIAL_S';

-- global types
-- ------------

-- global variables
-- ----------------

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
-- DESCRIPTION: IPC-message error-handler GENTLG_REAPERMATERIAL.
--
--  %details%
--
-- HISTORY:     Generated on Thu Jul 11 11:32:59 IST 2024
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

END kmpREAPERMATERIALGenPrx;
