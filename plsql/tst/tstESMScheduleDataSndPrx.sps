CREATE OR REPLACE PACKAGE tstESMScheduleDataSndPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstESMScheduleDataSndPrx
--
-- DESCRIPTION: Esmeralda ScheduleDataSnd telegram tests 
--
-- HISTORY:     sbarreras 2023-08-30 created
--
-- last update $Author: sbarreras $ $Date:: 2023-09-11#$Revision: 001 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ============================================================================
--
--  NAME:        beforeEach
--
--  DESCRIPTION: setup the environment before each tests
--
---- ============================================================================
-- %beforeEach
PROCEDURE beforeEach;

-- ============================================================================
--
-- PROCEDURE:   tstCreationScheduleDataSnd
--
-- DESCRIPTION: Test creation of a ScheduleDataSnd message
--
-- ============================================================================
-- %test
PROCEDURE tstCreationScheduleDataSnd;

-- ============================================================================
END tstESMScheduleDataSndPrx;
