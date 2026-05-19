CREATE OR REPLACE PACKAGE entMatApaPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entMatApaPrx
--
-- DESCRIPTION:  Business Logic  for action id SETAPA
--
-- HISTORY:     MAH 2023-06-06 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-28 20:10:50 +0530 #$ $Revision: 349 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------
-- =========================================================================
--
-- PROCEDURE:     setAPA
--
-- DESCRIPTION:   Business Logic for action id SETAPA - to add APA
--
-- HISTORY:       MAH  2023-06-06 Created
--
-- =========================================================================
PROCEDURE SetAPA (
  pi_ME_ID IN MAT.ME_ID%TYPE,
  pi_APADATE IN Date := sysdate
  );

-- =========================================================================
--
-- PROCEDURE:     RemoveAPA
--
-- DESCRIPTION:   Business Logic for action id SETAPA - to remove APA
--
-- HISTORY:       MAH  2023-06-09 Created
--
-- =========================================================================
PROCEDURE RemoveAPA (
  pi_ME_ID IN MAT.ME_ID%TYPE
  );

-- =========================================================================
--
-- PROCEDURE:     validateSetApa
--
-- DESCRIPTION:   Business Logic  for action id SETAPA - to Validate adding APA
--
-- =========================================================================
PROCEDURE validateSetApa (
	pi_ME_ID IN MAT.ME_ID%TYPE
);

-- =========================================================================
--
-- PROCEDURE:     validateRemoveApa
--
-- DESCRIPTION:    Business Logic  for action id SETAPA - to Validate removing APA
--
-- HISTORY:       MAH  2023-06-06 Created
--
-- =========================================================================
PROCEDURE validateRemoveApa (
	pi_ME_ID IN MAT.ME_ID%TYPE
);

END entMatApaPrx;


