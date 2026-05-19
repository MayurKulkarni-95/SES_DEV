CREATE OR REPLACE PACKAGE tstHeatProcessStateL22PESPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstHeatProcessStateL22PESPrx
--
-- DESCRIPTION: Heat Process State related tests 
--
-- HISTORY:     adixit 2023-08-14 created
--
-- last update $Author: adixit $ $Date:: 2023-10-16 12:47:03 +0530 #$ $Revision: 1208 $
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
-- PROCEDURE:   tstHeatCreation
--
-- DESCRIPTION: Test Process State for Heat creation
--
-- ============================================================================
-- %test
PROCEDURE tstHeatCreation;

-- ============================================================================
--
-- PROCEDURE:   tstHeatUpdate
--
-- DESCRIPTION: Test Process State for Heat Update
--
-- ============================================================================
-- %test
PROCEDURE tstHeatUpdate;

-- ============================================================================
END tstHeatProcessStateL22PESPrx;
