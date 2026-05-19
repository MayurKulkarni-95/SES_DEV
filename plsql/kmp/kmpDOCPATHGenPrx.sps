CREATE OR REPLACE PACKAGE kmpDOCPATHGenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpDOCPATHGenPrx
--
-- DESCRIPTION: sending of telegramms for interface DOCPATH.
--
-- HISTORY:     Generated with version 5.24.0-metals Tue Aug 13 14:56:42 CEST 2024
--
-- last update $Author: a.bhattacharya $ $Date:: 2024-09-19 15:42:16 +0530 #$ $Revision: 10425 $
--
-- ===========================================================================

-- global constants
-- ----------------
SENDQUEUE  CONSTANT VARCHAR2(20)      := 'TCQ_DOCPATH_S';

-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:   sendDocPathReport
--
-- DESCRIPTION: Compose the message and send it to DocPath server.
--
-- HISTORY:     Generated on Tue Aug 13 14:56:42 CEST 2024
--
-- ===========================================================================
PROCEDURE sendDocPathReport(
  pi_ID          PSIDRUAUFTRAG.BEWNR%TYPE
);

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
-- DESCRIPTION: IPC-message error-handler GENTLG_DOCPATH.
--
--  %details%
--
-- HISTORY:     Generated on Tue Aug 13 14:56:42 CEST 2024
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

END kmpDOCPATHGenPrx;

