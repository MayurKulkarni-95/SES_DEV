CREATE OR REPLACE PACKAGE tstMatAPAPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstMatAPAPrx
--
-- DESCRIPTION: Production related tests 
--
-- HISTORY:     mahmed 2023-06-08 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-30 20:47:34 +0530 #$ $Revision: 373 $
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
--  NAME:        tstSetAPA
--
--  DESCRIPTION: Test setAPA 
--
---- ============================================================================
-- %test
PROCEDURE tstSetAPA;

-- ============================================================================
--
-- PROCEDURE:   tstValidateSetAPA
--
-- DESCRIPTION: Test creation for Validating APA
--
-- ============================================================================
-- %test
PROCEDURE tstValidateSetAPA;

-- ============================================================================
--
-- PROCEDURE:   tstValidateRemoveAPA1
--
-- DESCRIPTION: Test removal for APA
--
-- ============================================================================
-- %test
PROCEDURE tstValidateRemoveAPA1;

-- ============================================================================
--
-- PROCEDURE:   tstValidateRemoveAPA2
--
-- DESCRIPTION: Test removal for APA
--
-- ============================================================================
-- %test
PROCEDURE tstValidateRemoveAPA2;

-- ============================================================================
--
-- PROCEDURE:   tstValidateRemoveAPA3
--
-- DESCRIPTION: Test removal for APA
--
-- ============================================================================
-- %test
PROCEDURE tstValidateRemoveAPA3;

-- ============================================================================
--
-- PROCEDURE:   tstValidateRemoveAPA4
--
-- DESCRIPTION: Test removal for APA
--
-- ============================================================================
-- %test
PROCEDURE tstValidateRemoveAPA4;

-- ============================================================================
END tstMatAPAPrx;
