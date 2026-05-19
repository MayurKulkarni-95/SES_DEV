CREATE OR REPLACE PACKAGE kmpSampTmpl AS
-- ===========================================================================
--
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:      kmpSampPrj
--
-- DESCRIPTION:  project specifc functions of the sampling administration
--
-- HISTORY:      lnevrela 23.08.08 created
--
-- ===========================================================================
--
-- Local constants
-- ---------------
PACKNAME CONSTANT gloLog.typLocation := 'kmpSampTmpl.';
--
-- Local variables
-- ---------------

-- =========================================================================
--
-- PROCEDURE:   calculateAverageTestValues
--
-- DESCRIPTION: All MD tables named in table GLO_TimeBasedMD are processed.
--              For each MD table the following steps are done:
--              all entries in MD table with
--              - given status (GLO_TIMEBASEDMD.PreActiveState / .ActiveState and
--              - timestamp (DT2ACTIVATE / DT2DEACTIVATE) smaller or equal timestamp
--                from cyclic process (GLO_TIMER.DTStart)
--              will be activated or deactivated.
--
-- HISTORY:     hoe 04.12.2018 created
--
--              The following parameters are standard parameter via GLO_TIMER,
--              they are not used in this context
--
-- @param       pi_Id          ProcessId
-- @param       pi_Code        MsgCode
-- @param       pi_Data        Data
-- @param       pi_Sender      Sender
-- @param       pi_Prio        Priority
-- @param       pi_DTCreated   CreateDate
--
-- @throws none
--
-- =========================================================================
PROCEDURE calculateAverageTestValues(
  pi_SampMatId Samp_Mat.SampMatId%TYPE);

END kmpSampTmpl;
/