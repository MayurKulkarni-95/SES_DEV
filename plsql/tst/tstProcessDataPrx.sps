CREATE OR REPLACE PACKAGE tstProcessDataPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstProcessDataPrx
--
-- DESCRIPTION: ProcessData related tests 
--
-- HISTORY:     adixit 2023-09-14 created
--
-- last update $Author: adixit $ $Date:: 2023-10-16 18:12:52 +0530 #$ $Revision: 1210 $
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
-- PROCEDURE:   tstProcessDataCharCreation
--
-- DESCRIPTION: Test Process Data Char Creation 
--
-- ============================================================================
-- %test
PROCEDURE tstProcessDataCharCreation;

-- ============================================================================
END tstProcessDataPrx;
