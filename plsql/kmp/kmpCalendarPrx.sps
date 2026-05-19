CREATE OR REPLACE PACKAGE kmpCalendarPrx AS
-- =========================================================================
--
-- Copyright (C) 2020 PSI Metals
--
-- PACKAGE:     kmpCalendarPrx
--
-- DESCRIPTION: Calendar information related to each date
--
-- HISTORY:     MAH 2023-06-15 created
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
-- FUNCTION:     getProductionDate
--
-- DESCRIPTION:   production day
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================
  FUNCTION getProductionDate
  (p_date IN DATE := SYSDATE) RETURN DATE;

-- =========================================================================
--
-- FUNCTION:     getProductionWeek
--
-- DESCRIPTION:   production Week
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================

FUNCTION getProductionWeek
(p_date IN DATE := SYSDATE) RETURN VARCHAR2;

-- =========================================================================
--
-- FUNCTION:     getAMWeek
--
-- DESCRIPTION:   AM Week
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================

FUNCTION getAMWeek
(p_date IN DATE := SYSDATE) RETURN VARCHAR2;

-- =========================================================================
--
-- FUNCTION:     getProductionMonth
--
-- DESCRIPTION:   Production Month
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================

FUNCTION getProductionMonth 
(p_date IN DATE := SYSDATE) RETURN VARCHAR2;

-- =========================================================================
--
-- FUNCTION:     quarter
--
-- DESCRIPTION:   Month Quater
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================
FUNCTION getQuarter
(p_date IN DATE := SYSDATE) RETURN VARCHAR2;

-- =========================================================================
--
-- FUNCTION:     halfYearly
--
-- DESCRIPTION:   Half Year
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================
FUNCTION getHalfYear
(p_date IN DATE := SYSDATE) RETURN VARCHAR2;

END kmpCalendarPrx;
