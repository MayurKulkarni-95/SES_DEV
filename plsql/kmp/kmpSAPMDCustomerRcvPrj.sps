CREATE OR REPLACE PACKAGE kmpSAPMDCustomerRcvPrj AS
-- =========================================================================
--              Copyright (C) 2016 PSI Metals
--
-- PACKAGE:     kmpSAPMDCustomerRcvPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegram CustomerRcv received from SAP
--
-- HISTORY:     SIBB 2016-06-20 21:45 generated
--
-- (PRJ) last update $Author: zan $ $Date:: 2024-11-22 20:49:29 +0530 #$ $Revision: 12982 $
-- (STD) last update #Author: WFritze # #Date:: 2017-06-04 19:15:58 +0200 ## #Revision: 125465 #
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE bookCustomerRcv
--  PROCEDURE errorCustomerRcv
--  PROCEDURE getAction4Receive

-- =========================================================================
--
-- PROCEDURE:    getAction4Receive
--
-- DESCRIPTION:  retrieves the Action for receiving the telegram CustomerRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'getAction4Receive'
--               - Condition   = {pio_EC.MessageType}='CustomerRcv'
--               - !!! SeqNo > SeqNo for default handler type 'kmpERPControlPrj.getAction4Receive'
--
-- HISTORY:      SIBB 2016-06-20 generated pre-code -- <<< SIBB-CUSTOMIZE >>>
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE getAction4Receive(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    bookCustomerRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               CustomerRcv
--
-- HISTORY:      SIBB 2016-06-20 generated
--               wf   2016-06-20 coded
--
-- @param        generated
--
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookCustomerRcv(
  pi_tERP_CUSTOMER              IN     tabERP_CUSTOMER.typTabRow
 ,pi_tCustomerChar              IN     kmpERPDefPrj.typTabCustomerChar
 ,pio_EC                        IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    errorCustomerRcv
--
-- DESCRIPTION:  error handling for telegram CustomerRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceiveError'
--
-- HISTORY:      SIBB 2016-06-20 generated
--               wf   2016-06-20 coded
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE errorCustomerRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    postCustomerRcv
--
-- DESCRIPTION:  post handling for telegram CustomerRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceive'
--
-- HISTORY:      ERP_SIBBNEXTRELEASE 2016-10-18 15:35 generated pre-code -- <<< SIBB-CUSTOMIZE >>>
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE postCustomerRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:   processCustomerChar
--
-- DESCRIPTION: sets customer characteristics into ERP_Customer structure
--
--               Objects are generally tested for existance if pi_ObjName
--               does not exist default SAPGRADECHAR is taken.
--
-- PRECONDITION: verify for mandatory values must be done previously !
--               DDSAP_ATTR configuration for Objname used to handle
--               characteristics    e.g <SAPCUSTCHAR>
--
--
-- HISTORY:      wf 2017-05-08 created
--
-- @param pi_tCustomerChar           table of customer data characteristics to handle
-- @param pio_tERP_CUSTOMER          ERP_Customer table structure filled by the message
-- @param pio_EC                     ERP_CONTROL entry of processing
-- @param pi_ObjName                 object name used with Characteristic processing
--                                   Default: gloDefERPPrj.OBJ_SAPGRADECHAR
--
-- @throws gloERR4ERP.ERPCharErrorExists
--         - if an error occured on processing characteristics
--
-- =========================================================================
PROCEDURE processCustomerChar(
  pi_tCustomerChar          IN      entERPChar.typTabERPChar
 ,pio_tERP_CUSTOMER         IN OUT  tabERP_CUSTOMER.typTabRow
 ,pio_EC                    IN OUT  NOCOPY ERP_CONTROL%ROWTYPE
 ,pi_ObjName                IN      DDSAP_ATTR.OBJNAME%TYPE
                                       DEFAULT gloDefERPPrj.OBJ_SAPCUSTCHAR
);


-- =========================================================================
--
-- PROCEDURE:   syncCustomer2OD
--
-- DESCRIPTION: call OD procedure to sync the customer data with OD
--
-- HISTORY:         fnij 2021-09-30 created
--
-- @param pio_tERP_CUSTOMER          ERP_Customer table structure filled by the message
-- @param pio_EC                     ERP_CONTROL entry of processing
--
-- @throws  none
--
-- =========================================================================
PROCEDURE syncCustomer2OD(
   pi_tERP_CUSTOMER              IN     ERP_CUSTOMER%ROWTYPE
 , pio_EC                        IN OUT ERP_CONTROL%ROWTYPE
);

-- ===========================================================================
--
-- FUNCTION: isCustomerTypeValid  
--
-- DESCRIPTION: Check if the customer type from telegram is valid 
--
--          <version> <author> <date> <change comment>
-- HISTORY: 000 zan 05.07.2024  created       
--
-- ===========================================================================
FUNCTION isCustomerTypeValid (vCustType IN VARCHAR2)
RETURN BOOLEAN;



-- =========================================================================
END kmpSAPMDCustomerRcvPrj;
