create or replace PACKAGE kmpOD2FMMasterDataPrx AS
-- ===========================================================================
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:      kmpOD2FMMasterDataPrx
--
-- DESCRIPTION:  Read master data from OD and mantain it into Factory Model tables
--
-- HISTORY:      Calvarez 5-16-2024 created
--
--
-- ===========================================================================
--
-- Global constants
-- ----------------
--
-- Global types
-- ------------
--
-- Global variables
-- ----------------
--
-- ===========================================================================
--
-- PROCEDURE:   updateMD
--
-- DESCRIPTION: reads MD from OD and mantains FM tables.
--
--
-- HISTORY:     calvarez 2024-05-15 created
--
-- ===========================================================================
PROCEDURE updateMD;

-- =========================================================================
--
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Dispatcher for cyclic update events
--
-- HISTORY:     sbarreras 2024-06-05 created
--
-- =========================================================================
PROCEDURE dispatch (
  pi_Id            IN      NUMBER,
  pi_Code          IN      gloIPC.typMesgCode,
  pi_Data          IN      gloIPC.typMesgBuf,
  pi_Sender        IN      gloIPC.typIPCName,
  pi_Prio          IN      INTEGER,
  pi_DtCreated     IN      DATE
);

-- ===========================================================================
--
-- PROCEDURE:   DefaultErrorHandler
--
-- DESCRIPTION: IPC-message error-handler for the cyclic process 
--
-- @param pi_SQLCode    SQL-Error-Code wich occured in IPC-handling
-- @param pi_ErrText    Error text derived from SQL-Error or exception
--
-- @throws none
--
-- ===========================================================================
PROCEDURE DefaultErrorHandler (
  pi_SQLCode      IN      INTEGER,
  pi_ErrText      IN      VARCHAR2
);

END kmpOD2FMMasterDataPrx;