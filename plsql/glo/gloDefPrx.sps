CREATE OR REPLACE PACKAGE gloDefPrx AS
-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     gloDefPrx
--
-- DESCRIPTION: Project specific constants
--
-- last update $Author: rsalt $ $Date:: 2023-09-15 19:54:17 +0530 #$ $Revision: 950 $
--
-- =========================================================================

-- global constants
-- ----------------
OWNER_SESTAO    CONSTANT MAT.XOWNER%TYPE := '9360';
OWNER_COMET     CONSTANT MAT. XOWNER%TYPE := '1000';


-- Constants for MAT_ST
MATMASTER_HRC01               CONSTANT MAT_ST.TYP%TYPE := 'HRC01';  -- Hot Rolled Coil


-- Orderkind definitions (DEMAND)
-- based on VLORDERKIND, max. 10 characters
ORDERKIND_CA               CONSTANT VLORDERKIND.ORDERKIND%TYPE:='CA';  -- Dummy Orders

-- Ordertype definitions (TAP)
-- based on VLORDERTYPE, max. 20 characters
ORDERTYPE_CA               CONSTANT VLORDERTYPE.ORDERTYPE%TYPE:='CA';  -- Dummy Orders 

-- DemandType definitions (TAUP)
-- based on VLDEMANDTYPE, max. 20 characters
DEMANDTYPE_CA             CONSTANT VLDEMANDTYPE.DEMANDTYPE%TYPE:='CA';  -- Dummy Orders 

-- Additional sample flag for PGZ 
CHARNAME_SAMPLE_FLAG      CONSTANT PGRCHAR.CHARNAME%TYPE := 'SAMPLE_FLAG';
-- Mixed grade slab/coil for PGZ 
CHARNAME_MIXED_COIL       CONSTANT PGRCHAR.CHARNAME%TYPE := 'MIXED_COIL';
-- Last slab of casting sequence for PGZ 
CHARNAME_LAST_SEQUENCE    CONSTANT PGRCHAR.CHARNAME%TYPE := 'LAST_SEQUENCE';


-- global types
-- ------------

-- global variables
-- -----------------
-- =========================================================================

END gloDefPrx;
--
/
