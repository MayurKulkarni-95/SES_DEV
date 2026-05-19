CREATE OR REPLACE PACKAGE kmpESMGenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpESMGenPrx
--
-- DESCRIPTION: sending of telegramms for interface ESM.
--
-- HISTORY:     Generated with version 5.24.1-metals Thu Jul 06 16:35:12 CEST 2023
--
-- last update $Author: HBrieger $ $Date:: 2018-03-20 15:16:15 +0100 #$ $Revision: 1880 $
--
-- ===========================================================================

-- global constants
-- ----------------
SENDQUEUE  CONSTANT VARCHAR2(20)      := 'TCQ_ESM_S';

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
-- PROCEDURE:   handleScheduleDataSnd
--
-- DESCRIPTION: processing data for telegram ScheduleDataSnd
--
-- @param pi_Code       IPC message code (name) of this IPC
-- @param pi_Data       Data of this IPC
--
-- @throws none
--
-- ===========================================================================
PROCEDURE handleScheduleDataSnd(
  pi_Anlage    IN     PG.ANLAGE%TYPE
)
;

-- ===========================================================================
--
-- PROCEDURE:   handleMaterialDataSnd
--
-- DESCRIPTION: processing data for telegram MaterialDataSnd 
--
-- @param pi_Code       IPC message code (name) of this IPC
-- @param pi_Data       Data of this IPC
--
-- @throws none
--
-- ===========================================================================
PROCEDURE handleMaterialDataSnd(
  pi_Anlage    IN     PG.ANLAGE%TYPE
)
;

-- ===========================================================================
--
-- PROCEDURE:   onError
--
-- DESCRIPTION: IPC-message error-handler GENTLG_ESM.
--
--  %details%
--
-- HISTORY:     Generated on Thu Jul 06 16:35:12 CEST 2023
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

END kmpESMGenPrx;

