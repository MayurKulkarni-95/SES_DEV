create or replace PACKAGE kmpPAMPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpPAMPrx
--
-- DESCRIPTION: get a Value from pam_mv_header,pam_mv_data tables
--
-- HISTORY:     gs 2025-09-19 created
--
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
--
-- FUNCTION:    getMVDataValue
--
-- DESCRIPTION: get a Value using pam_mv_header using Mat reference
--
-- HISTORY:     Gokul 2025-09-11 MESSE-1188 created
--
-- @param       pi_ME_ID  pam_mv_header.PV_NAME

-- @return      pam_mv_data.value
--
-- @throws      none
--
-- ===========================================================================
 
 FUNCTION getMVDataValue (
  pi_ME_ID    IN  mat.me_id%TYPE,
  pi_PV_NAME  IN  pam_mv_header.PV_NAME%TYPE
)
RETURN pam_mv_data.value%TYPE;

-- ===========================================================================
END kmpPAMPrx;--
