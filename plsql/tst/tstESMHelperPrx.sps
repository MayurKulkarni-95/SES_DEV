CREATE OR REPLACE PACKAGE tstESMHelperPrX AS
-- ===========================================================================
--
-- Copyright (C) 2019 PSI Metals
--
-- PACKAGE:     tstESMHelperPrX
--
-- DESCRIPTION: Tools for Esmeralda tests.
--
-- HISTORY:     sbarreras 2023-08-31 created
--
-- last update $Author: sbarreras $ $Date:: 2023-09-11 15:00:24 +0530 #$ $Revision: 899 $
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
-- PROCEDURE:   sendScheduleDataSnd
--
-- DESCRIPTION: Prepare and process the ScheduleDataSnd message.
--
-- HISTORY:     sbarreras 2023-08-31 created
--
-- ===========================================================================
PROCEDURE sendScheduleDataSnd (
        pi_line IN PG.ANLAGE%TYPE,
        pio_Tlg IN OUT NOCOPY tlgESMPrx.TScheduleDataSnd
);


END tstESMHelperPrX;
