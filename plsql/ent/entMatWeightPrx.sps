CREATE OR REPLACE PACKAGE entMatWeightPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entMatWeightPrx
--
-- DESCRIPTION: 
--
-- HISTORY:     MAH 2023-06-08 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-22 18:08:53 +0530 #$ $Revision: 302 $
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
-- PROCEDURE:     ProcessWeightSelected
--
-- DESCRIPTION:   Generic action for action id VALIDATEWEIGHT
--
-- HISTORY:       MAH  2023-06-08 Created
--
-- =========================================================================
PROCEDURE ProcessWeightSelected (
  pio_MatPrjRec     IN OUT  gloDefPrj.TypMatprjRec,
	pio_EK            IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- =========================================================================
--
-- PROCEDURE:     CommercialWeightSelected
--
-- DESCRIPTION:   Generic action for action id VALIDATEWEIGHT
--
-- HISTORY:       MAH  2023-06-08 Created
--
-- =========================================================================
PROCEDURE CommercialWeightSelected (
  pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
	pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
  );

END entMatWeightPrx;


