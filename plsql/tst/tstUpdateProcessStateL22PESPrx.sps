CREATE OR REPLACE PACKAGE tstUpdateProcessStateL22PESPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstUpdateProcessStateL22PESPrx
--
-- DESCRIPTION: Update Process State related tests 
--
-- HISTORY:     lgs 2023-10-19 created
--
-- last update $Author: lgoulart $ $Date:: 2023-10-24 07:30:04 +0530 #$ $Revision: 1267 $
--
-- ===========================================================================
--%suite
--%suitepath(tstCommon)
--%rollback(auto)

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
-- PROCEDURE:   tstHeatUpdateCharacteristics
--
-- DESCRIPTION: Test Process State for Heat Update verifying its characteristics
--
-- ============================================================================
-- %test
PROCEDURE tstHeatUpdateCharacteristics;

-- ============================================================================
END tstUpdateProcessStateL22PESPrx;
