CREATE OR REPLACE PACKAGE 
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-26 15:28:37 +0530 #$ $Revision: 318 $
-- (STD) last update #Author: lkaiserova # #Date:: 2018-03-19 13:29:30 +0100 ## #Revision: 32659 #
dlgDemandCharPrj AS
-- =========================================================================
--
-- Copyright (C) 2014 PSI Metals
--
-- PACKAGE:     dlgDemandCharPrj
--
-- DESCRIPTION: routines for CHAR based structures of DM component.
--
-- HISTORY:     lkaiserova 08-10-2016 created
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
-- FUNCTION:    getDemandChars
--
-- DESCRIPTION: return all DEMAND related characteristics defined in DD
--              for the specified DEMAND.
--              To be used in Views.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION getDemandChars (
  pi_orderId   IN  DEMAND.ORDERID%TYPE
 ,pi_Debug     IN  INTEGER := 0
)
RETURN TypTGenericChar;

-- =========================================================================
--
-- FUNCTION:    getDemandItemChars
--
-- DESCRIPTION: return all TAP related characteristics defined in DD
--              for the specified TAP.
--              To be used in Views.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION getDemandItemChars (
  pi_orderId   IN  TAP.AU_NR%TYPE
 ,pi_version   IN  TAP.TAPVERSION%TYPE
 ,pi_Debug     IN  INTEGER := 0
)
RETURN TypTGenericChar;

-- =========================================================================
--
-- FUNCTION:    getDemandItemPosChars
--
-- DESCRIPTION: return all TAUP related characteristics defined in DD
--              for the specified TAUP.
--              To be used in Views.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION getDemandItemPosChars (
  pi_orderId   IN  TAUP.AU_NR%TYPE
 ,pi_version   IN  TAUP.TAPVERSION%TYPE
 ,pi_upos      IN  TAUP.UPOS_NR%TYPE
 ,pi_Debug     IN  INTEGER := 0
)
RETURN TypTGenericChar;

-- =========================================================================
--
-- PROCEDURE:   check4EditDemandChars
--
-- DESCRIPTION: Check, if it is allowed to edit DEMAND chars.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE check4EditDemandChars(
  pi_orderId      IN  DEMAND.ORDERID%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   check4EditDemandItemChars
--
-- DESCRIPTION: Check, if it is allowed to edit TAP chars.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE check4EditDemandItemChars(
  pi_orderId      IN  TAP.AU_NR%TYPE
 ,pi_version      IN  TAP.TAPVERSION%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   check4EditDemandItemPosChars
--
-- DESCRIPTION: Check, if it is allowed to edit TAUP chars.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE check4EditDemandItemPosChars(
  pi_orderId      IN  TAUP.AU_NR%TYPE
 ,pi_version      IN  TAUP.TAPVERSION%TYPE
 ,pi_upos         IN  TAUP.UPOS_NR%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandChars
--
-- DESCRIPTION: Save the given DEMAND related characteristics.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandChars (
  pi_orderId   IN  DEMAND.ORDERID%TYPE
 ,pi_tChar     IN  TypTGenericChar       -- contains all CHARS, but only changed ones are saved
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandItemChars
--
-- DESCRIPTION: Save the given TAP related characteristics.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandItemChars (
  pi_orderId   IN  TAP.AU_NR%TYPE
 ,pi_version   IN  TAP.TAPVERSION%TYPE
 ,pi_tChar     IN  TypTGenericChar       -- contains all CHARS, but only changed ones are saved
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandItemPosChars
--
-- DESCRIPTION: Save the given TAUP related characteristics.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandItemPosChars (
  pi_orderId   IN  TAUP.AU_NR%TYPE
 ,pi_version   IN  TAUP.TAPVERSION%TYPE
 ,pi_upos      IN  TAUP.UPOS_NR%TYPE
 ,pi_tChar     IN  TypTGenericChar       -- contains all CHARS, but only changed ones are saved
);

-- =========================================================================
END dlgDemandCharPrj;
/
