CREATE OR REPLACE PACKAGE dlgMatPrx AS
-- =========================================================================
--
-- Copyright (C) 2020 PSI Metals
--
-- PACKAGE:     dlgMatPrx
--
-- DESCRIPTION: Handler for generic dialog actions in Material Management screen
--
-- HISTORY:     MAH 2023-06-02 created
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
-- DESCRIPTION:   Generic action for action id SETAPA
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
PROCEDURE handleSetAPA (
  pi_DlgContext IN TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:     checkSetAPA
--
-- DESCRIPTION:   Generic action for action id SETAPA
--
-- HISTORY:       MAH  2023-06-09 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkSetAPA (
  pi_DlgContext      IN TypRDlgContext4Metals
);

END dlgMatPrx;
--
/
