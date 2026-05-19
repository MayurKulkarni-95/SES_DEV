CREATE OR REPLACE PACKAGE kmpCopyDemandItemCharPrx AS
-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpCopyDemandItemCharPrx
--
-- DESCRIPTION: Functionalities involving post DemandItemChars booking for the SalesOrdRcv msg
--
-- HISTORY:     apatra 2023-08-09 created
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
-- =========================================================================
--
-- PROCEDURE:     CopyDemandItemChar
--
-- DESCRIPTION:   Post DemandItemChars booking for the SalesOrdRcv msg
--                if CHARNAMES passed as: PROTOCOLOA2C and VERSIONA2C
--                copy of the DemandItemChars takes place with respect to the CONCAT CValue
--                of the charnames PROTOCOLOA2C and VERSIONA2C
--
-- HISTORY:       apatra 2023-08-09 created
--
-- =========================================================================
PROCEDURE CopyDemandItemChar(
  pi_TAPAU_NR       IN     TAP.AU_NR%TYPE,
  pi_TAPVersion     IN     TAP.TAPVERSION%TYPE
);

END kmpCopyDemandItemCharPrx;
