CREATE OR REPLACE PACKAGE gloIpcESMPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals GmbH
--
-- PACKAGE:     gloIpcESMPrx
--
-- DESCRIPTION: Project specific constants and services for the inter process
-- communication.
--
-- For each receiver process the following will be defined:
--
--  - Structure: typMesgBuf_<MODULE>
--       Sum of all parameters of messages which the process ist able to receive
--       process.
--
-- - Procedure: sendMesg_<PROCESSNAME>
--     Method for sending a message to this process.
--
-- - Procedure: konvMesgBuf_<PROCESSNAME>
--     Method to convert the message buffer of a received message into the
--     process specific structure.
--
-- For each message type there is a constant:
--                 IPC_MESGCODE_<MessageName>
--
-- ATTENTION: You may collect processes having similar tasks (e.g. interface
--  processes). You may also collect identical messages for different processes
--  in one message.
--
-- HISTORY:     Generated with version 5.24.1-metals Thu Jul 06 16:35:12 CEST 2023
--
-- last update $Author: fnaseri $ $Date:: 2018-03-16 14:38:05 +0100 #$ $Revision: 1848 $
--
-- ===========================================================================

-- global constants
-- ----------------
IPC_DEFAULT_PRIO        CONSTANT INTEGER := 5;
IPCCONSUMER             CONSTANT GLO_IPC.PROCESSNAME%TYPE := 'PSI_ESM_GEN';

-- global types
-- ------------
SUBTYPE typMesgCode IS gloIpc.typMesgCode;
SUBTYPE typIpcName  IS gloIpc.typIpcName;

-- global variables
-- ----------------

-- ---------------------------------------------------------------------------
-- ----- Constants and types for ipcConsumer process of module ESM
-- ---------------------------------------------------------------------------
IPC_MESGCODE_GENTLG_ESM CONSTANT typMesgCode := UPPER('GENTLG_ESM');

TYPE typMesgBuf_GENTLG_ESM IS RECORD
  (
     TlgId     typMesgCode,
--   <<< PRJ-CUSTOMIZE >>>
     vAnlage    PG.ANLAGE%TYPE
  );

-- messagecode and separate structure for every message, uncomment if needed
--   Message: ScheduleDataSnd - 
--  IPC_MESGCODE_ScheduleDataSnd           CONSTANT typMesgCode := 'ScheduleDataSnd';
--  TYPE typMesgBuf_ScheduleDataSnd IS RECORD
--    (
--       -- <<< PRJ-CUSTOMIZE >>>
--       vDummy1   VARCHAR2(1),
--       vDummy2   NUMBER
--    );
--   Message: MaterialDataSnd - 
--  IPC_MESGCODE_MaterialDataSnd           CONSTANT typMesgCode := 'MaterialDataSnd';
--  TYPE typMesgBuf_MaterialDataSnd IS RECORD
--    (
--       -- <<< PRJ-CUSTOMIZE >>>
--       vDummy1   VARCHAR2(1),
--       vDummy2   NUMBER
--    );

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_GENTLG_ESM
--
-- DESCRIPTION: Sends a message to the ipcConsumer process for module ESM.
--
-- @param pi_MesgCode Code of the message
-- @param pi_MesgBuf  Content of the message
-- @param po_Prio     Proiority for sending IPC
--
-- ===========================================================================
PROCEDURE sendMesg_GENTLG_ESM (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GENTLG_ESM,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO
);

-- ===========================================================================
--
-- PROCEDURE:    convMesgBuf_GENTLG_ESM
--
-- DESCRIPTION: Converts the message buffer of IPC to the destination structure.
--
--  Extracts the elements of the message buffer and stores them in the
--  appropriate structure.
--
-- @param pi_MesgBuf  content of packed message
-- @param po_MesgBuf  output structure
--
-- ===========================================================================
PROCEDURE convMesgBuf_GENTLG_ESM (
  pi_MesgBuf            IN  gloIpc.typMesgBuf,
  po_MesgBuf            OUT NOCOPY typMesgBuf_GENTLG_ESM
);

-- ===========================================================================

END gloIpcESMPrx;
