CREATE OR REPLACE PACKAGE tstCalendarPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstCalendarPrx
--
-- DESCRIPTION: Calendar date related tests 
--
-- HISTORY:     mahmed 2023-06-15 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-15 20:42:02 +0530 #$ $Revision: 241 $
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
--  NAME:        tstGetProductionDate
--
--  DESCRIPTION: Test Production Date 
--
---- ============================================================================
-- %test
PROCEDURE tstGetProductionDateB6;

-- %test
PROCEDURE tstGetProductionDateA6;

-- %test
PROCEDURE tstGetProductionWeek1;

-- %test
PROCEDURE tstGetProductionWeek10;

-- %test
PROCEDURE tstGetAMWeekMW;

-- %test
PROCEDURE tstGetAMWeekT;

-- %test
PROCEDURE tstGetProductionMonth;
-- %test
PROCEDURE tstGetQuarter1;

-- %test
PROCEDURE tstGetQuarter2;

-- %test
PROCEDURE tstGetHalfYear1;

-- %test
PROCEDURE tstGetHalfYear2;

-- ============================================================================
END tstCalendarPrx;
