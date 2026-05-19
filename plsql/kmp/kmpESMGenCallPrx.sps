CREATE OR REPLACE PACKAGE kmpESMGenCallPrx AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     kmpTlgSLSxESMGenPrx
--
-- DESCRIPTION: Sending of IPC message for interface ESM.
--
-- HISTORY:     Generated with version 5.24.1-metals Thu Jul 06 16:35:12 CEST 2023
--
-- last update $Author: fnaseri $ $Date:: 2018-03-16 14:38:05 +0100 #$ $Revision: 1848 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:   callSendScheduleDataSnd
--
-- DESCRIPTION: asynchronous call for creation of telegram ScheduleDataSnd.
--
-- HISTORY:     Generated on Thu Jul 06 16:35:12 CEST 2023
--
-- ===========================================================================
PROCEDURE callSendScheduleDataSnd(
   pi_Anlage    IN     PG.ANLAGE%TYPE
)
;
-- ===========================================================================
--
-- PROCEDURE:   callSendMaterialDataSnd
--
-- DESCRIPTION: asynchronous call for creation of telegram MaterialDataSnd.
--
-- HISTORY:     Generated on Thu Jul 06 16:35:12 CEST 2023
--
-- ===========================================================================
PROCEDURE callSendMaterialDataSnd(
   pi_Anlage    IN     PG.ANLAGE%TYPE
)
;


END kmpESMGenCallPrx;

