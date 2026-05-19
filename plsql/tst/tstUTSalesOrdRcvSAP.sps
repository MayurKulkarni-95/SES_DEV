CREATE OR REPLACE PACKAGE tstUTSalesOrdRcvSAP AS
-- %suite()
-- %suitepath(ERP_SIBB)
-- %rollback(auto)
-- =========================================================================
--
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     tstUTSalesOrdRcvSAP
--
-- DESCRIPTION: Package for testing ERP SIBB SAPSTD Sales Order Rcv message
--
--
-- HISTORY:     fkayali 2018-05-15 created
--
-- last update $Author: apatra $ $Date:: 2023-10-24 19:43:12 +0530 #$ $Revision: 1284 $
--
-- =========================================================================

-- global constants
-- ----------------
--
-- global types
-- ------------

-- global variables
-- -----------------

-- ============================================================================
--
--  NAME:        beforeAll
--
--  DESCRIPTION: setup the environment for all tests (happens once in the very beginning)
--
-- ============================================================================
--%beforeAll
PROCEDURE beforeAll;

-- ============================================================================
--
--  NAME:        beforeEach
--
--  DESCRIPTION: setup the environment for each test (happens before each test)
--
-- ============================================================================
--%beforeEach
PROCEDURE beforeEach;

-- ============================================================================
--
--  NAME:        afterAll
--
--  DESCRIPTION: clean up the environment after all tests are done (happens once)
--
-- ============================================================================
--%afterAll
PROCEDURE afterAll;

-- ============================================================================
--
--  NAME:        afterEach
--
--  DESCRIPTION: clean up the environment after each test (happens after each test)
--
-- ============================================================================
--%afterEach
PROCEDURE afterEach;

-- %test
PROCEDURE SalesOrdRcv;

-- %test
PROCEDURE testSalesOrderPOL2OD;

-- =========================================================================
END tstUTSalesOrdRcvSAP;

