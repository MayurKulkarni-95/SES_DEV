CREATE OR REPLACE PACKAGE dlgMatWeightPrx AS
-- =========================================================================
--
-- Copyright (C) 2020 PSI Metals
--
-- PACKAGE:     dlgMatWeightPrx
--
-- DESCRIPTION: Handler for generic dialog actions in Material Management screen
--
-- HISTORY:     MAH 2023-06-08 created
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
-- PROCEDURE:     handleSetAPA
--
-- DESCRIPTION:   Generic action for action id VALIDATEWEIGHT
--
-- HISTORY:       MAH  2023-05-09 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handleSettleInvalidWeight (
  pi_DlgContext IN TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);
-- =========================================================================
--
-- PROCEDURE:     checkWeight
--
-- DESCRIPTION:   Generic action for action id VALIDATEWEIGHT
--
-- HISTORY:       MAH  2023-06-12 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkWeight (
  pi_DlgContext      IN TypRDlgContext4Metals
);

END dlgMatWeightPrx;
--
/
