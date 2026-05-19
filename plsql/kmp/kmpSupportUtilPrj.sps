create or replace PACKAGE kmpSupportUtilPrj AS
-- ===========================================================================
--
-- PACKAGE:      kmpSupportUtilPrj
--
-- DESCRIPTION:  project specifc functions for support reporting
--
-- HISTORY:      Created: C. de Groot July 13, 2016 - CQ13382
--
-- ===========================================================================
--
-- Global constants
-- ----------------
DETAILED_LOGGING VARCHAR2(1 CHAR)   := glo.FLAG_YES;
SEND_EMAIL_ADDR  VARCHAR2(200 CHAR) := 'mani.saxena@arcelormittal.com';        --'mayur.kulkarni@arcelormittal.com';  -- 'MESFinishingSupport@HAMILTON.DOFASCO.CA';
SMTP_HOST        VARCHAR2(100 CHAR) := '10.253.19.10';           --'usenet.dofasco.ca';
SMTP_PORT        PLS_INTEGER        := 25;
OUTPUT_SERVERS   VARCHAR2(500 CHAR); -- := 'DOF-VMM-PSI01;DOF-VMM-PSI02;DOF-VML-PSI02'; -- Can be used to define which output servers to check
--
--
-- Global types
-- ------------
--
--
-- Global variables
-- ----------------
--
-- ===========================================================================
--
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: This function is used to run multiple procedures in this package
--              the reason for this procedure is so only one function needs to be
--              scheduled in glo_timer.
--              Note: If checks need to be performed at different times this function
--                    can't be used, it must be scheduled seperately in glo_timer
--
--
-- HISTORY:     Created: C. de Groot July 13, 2016 - CQ13382
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE dispatch(
  pi_Ide IN INTEGER := NULL,
  pi_Code IN Gloipc.typMesgCode := NULL,
  pi_Data IN Gloipc.typMesgBuf := NULL,
  pi_Sender IN Gloipc.typIPCName := NULL,
  pi_Prio IN INTEGER := NULL,
  pi_DTCreated IN DATE := NULL);

-- ===========================================================================
--
-- PROCEDURE:   sendMail
--
-- DESCRIPTION: Send an email to recipients with the specified message and subject
--
--
-- HISTORY:     Created: C. de Groot July 13, 2016 - CQ13382
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE sendMail(
  pi_EmailAddr    IN    VARCHAR2 := NULL,
  pi_Subject      IN    VARCHAR2 := NULL,
  pi_Msg          IN    VARCHAR2 := NULL
);

-- ===========================================================================
--
-- PROCEDURE:   executeUtilChecks
--
-- DESCRIPTION: Created a general procedure to loop through the SUPPORT_UTIL_INSTR table
--              and execute the queries in the table, format emails and send the emails
--              to the recipients specified in the table.
--
-- HISTORY:     Created: C. de Groot July 28, 2016 - CQ13382
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE executeUtilChecks(
  pi_GLO_TIMER_NAME        SUPPORT_UTIL_INSTR.GLO_TIMER_NAME%TYPE := NULL
);

-- ===========================================================================
--
-- PROCEDURE:   executePostPromotionChecks
--
-- DESCRIPTION: This procedure will run the Misc and TCQ checks and will send an
--              email to the specified email list, meant to be run after a promotion.
--
--              If the pi_checkType is empty or 'ALL' then it will execute both checks
--              pi_checkType can also be populated with MISC or TCQ to execute only one check
--
-- HISTORY:     Created: C. de Groot December 6, 2019 - FINMES-240
--
-- EXCEPTION:
--
--
-- ===========================================================================
PROCEDURE executePostPromotionChecks(
  pi_PromotionStartDate IN DATE
 ,pi_EmailAddr          IN VARCHAR2 DEFAULT NULL
 ,pi_checkType          IN VARCHAR2 DEFAULT 'ALL'
);

END kmpSupportUtilPrj;