create or replace PACKAGE dlgQDViewPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     dlgQDViewPrx
--
-- DESCRIPTION: Project specific view for QD.
--
-- HISTORY:     zliu 2023-12-20 created
--
-- last update $Author: carlos $ $Date:: 2024-02-29 17:04:41 +0530 #$ $Revision: 3228 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------
TYPE reworkStep_L IS TABLE OF XQD_REWORK_VD%ROWTYPE;  

-- global variables
vgEventContext           gloDefPrj.typEreigniskontextPrj;
vgReworkSteps            reworkStep_L;

-- ----------------

-- ===========================================================================
--
-- PROCEDURE:   initEK
--
-- DESCRIPTION: initialize event context.
--
-- HISTORY:     zliu 2023-12-29 created
--
-- @throws none
--
-- ===========================================================================
PROCEDURE initEK;

--===========================================================================
--
-- PROCEDURE:    updXQD_OTHERDATA_VD
--
-- DESCRIPTION:  this method updates a record for the given values.
--
-- EXCEPTION:    none
--
-- HISTORY:      zliu 2018-01-19 created
--
--===========================================================================
PROCEDURE updXQD_OTHERDATA_VD (
  pi_Old                 IN  XQD_OTHERDATA_VD%ROWTYPE,
  pi_New                 IN  XQD_OTHERDATA_VD%ROWTYPE
);

--===========================================================================
--
-- PROCEDURE:    updXQD_RESULT_VD
--
-- DESCRIPTION:  this method updates a record for the given values.
--
-- EXCEPTION:    none
--
-- HISTORY:      zliu 2018-01-19 created
--
--===========================================================================
PROCEDURE updXQD_RESULT_VD (
  pi_Old                 IN  XQD_RESULT_VD%ROWTYPE,
  pi_New                 IN  XQD_RESULT_VD%ROWTYPE
);

--===========================================================================
--
-- PROCEDURE:    updXQD_DIMENSION_VD
--
-- DESCRIPTION:  this method updates a record for the given values.
--
-- EXCEPTION:    none
--
-- HISTORY:      zliu 2018-01-19 created
--
--===========================================================================
PROCEDURE updXQD_DIMENSION_VD (
  pi_Old                 IN  XQD_DIMENSION_VD%ROWTYPE,
  pi_New                 IN  XQD_DIMENSION_VD%ROWTYPE
);

--===========================================================================
--
-- PROCEDURE:    updXQD_DEFECT_VD
--
-- DESCRIPTION:  this method updates a record for the given values.
--
-- EXCEPTION:    none
--
-- HISTORY:      zliu 2018-01-19 created
--
--===========================================================================
PROCEDURE updXQD_DEFECT_VD (
  pi_Old                 IN  XQD_DEFECT_VD%ROWTYPE,
  pi_New                 IN  XQD_DEFECT_VD%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:    updXQD_REWORK_VD
--
-- DESCRIPTION:  this method creates a rework with given steps.
--
-- EXCEPTION:    none
--
-- HISTORY:      calvarez 2024-02-19 created
--
--===========================================================================
PROCEDURE updXQD_REWORK_VD (
  pi_Old                  IN  XQD_REWORK_VD%ROWTYPE,
  pi_New                  IN  XQD_REWORK_VD%ROWTYPE,
  pi_isLast               BOOLEAN := FALSE
);
END dlgQDViewPrx;