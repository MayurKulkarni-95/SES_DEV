CREATE OR REPLACE PACKAGE kmpSAPSDSalesOrdRcvPrj AS
-- =========================================================================
--              Copyright (C) 2015 PSI Metals
--
-- PACKAGE:     kmpSAPSDSalesOrdRcvPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegram SalesOrdRcv received from SAP
--
-- HISTORY:     ERP_SIBBNEXTRELEASE 2015-09-21 generated pre-code
--              fkayali 2015-september created
--
-- last update $Author: apatra $ $Date:: 2023-08-08 10:20:17 +0530 #$ $Revision: 664 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM         CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';
ORDERTYPE_SEND_OD  CONSTANT VARCHAR2(20)                := 'PO_TYPE' ;

-- Global types
-- ------------

-- list of deleted SOIs (TAP)
-- Usage: send confirmation for delete
TYPE typSOIDelete IS RECORD (
    Object           VARCHAR2(30)           -- value e.g. TAP
   ,OrderId          TAP.OrderId%TYPE
   ,OrderItemId      TAP.OrderItemId%TYPE
  );

TYPE typTabSOIDelete IS TABLE OF typSOIDelete INDEX BY BINARY_INTEGER;

-- Procedures overview
-- -------------------
--  PROCEDURE bookSalesOrdRcv
--  PROCEDURE errorSalesOrdRcv
--  PROCEDURE getAction4Receive

-- =========================================================================
--
-- PROCEDURE:    getAction4Receive
--
-- DESCRIPTION:  retrieves the Action for receiving the telegram SalesOrdRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'getAction4Receive'
--               - Condition   = {pio_EC.MessageType}='SalesOrdRcv'
--               - !!! SeqNo > SeqNo for default handler type 'kmpERPControlPrj.getAction4Receive'
--
-- HISTORY:      ERP_SIBBNEXTRELEASE 2015-09-21 generated pre-code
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
-- PROCEDURE:    bookSalesOrdRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               SalesOrdRcv
--
--               - In delete case try the interface to delete or to close
--                 releated POs and then set the Demand/DemandItem/DemandItemPos
--                 as logically deleted
--                 A message on DemandItem level is to be send as feedback to SAP
--               - deleted SOIs are collected in a global list vgtSOIDelete.
--                 For each entry in vgtSOIDelete a SalesOrdItemConfDelete
--                 message is triggered after SalesOrdRcv is completely handled
--               - Update Case on Sales Order level cases an overwirte the
--                 Demand entery, delete the exsting chars /Insert the new chars
--               - Update on the TAP Version cases an inserting of
--                 a new version of Demand Item (TAP) including all chars/analysis ..etc
--                 which are a icluded in the telegram
--               - If an Update on the TAUP can be not processed form OD or POL
--                 In this case the new version of TAUP/TAP will be market
--                 error and the old version still active
--
--
-- HISTORY:      fkayali 2015-09-30 created based on pre-generated code
--               wf      2017-08-19  added for text handling COM_ERPSIBB-1097
--
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookSalesOrdRcv(
  pi_tDEMAND                    IN     tabDEMAND.typTabRow
 ,pi_tDEMANDCHAR                IN     tabDEMANDCHAR.typTabRow
 ,pi_tDEMANDITEMANALYSIS        IN     tabDEMANDITEMANALYSIS.typTabRow
 ,pi_tDEMANDITEMCHAR            IN     tabDEMANDITEMCHAR.typTabRow
 ,pi_tDEMANDITEMPOSCHAR         IN     tabDEMANDITEMPOSCHAR.typTabRow
 ,pi_tMECHPROP                  IN     kmpERPDefPrj.typTabMECHPROP
 ,pi_tSOCHAR                    IN     kmpERPDefPrj.typTabSOCHAR
 ,pi_tSOIANALYSIS               IN     kmpERPDefPrj.typTabSOIANALYSIS
 ,pi_tSOIMECHPROP               IN     kmpERPDefPrj.typTabSOIMECHPROP
 ,pi_tSOITEMCHAR                IN     kmpERPDefPrj.typTabSOITEMCHAR
 ,pi_tSOITEMPOSCHAR             IN     kmpERPDefPrj.typTabSOITEMPOSCHAR
 ,pi_tTAP                       IN     tabTAP.typTabRow
 ,pi_tTAUP                      IN     tabTAUP.typTabRow
 ,pi_tSOTEXT                    IN     kmpERPDefPrj.typTabSOTEXT
 ,pi_tSOITEXT                   IN     kmpERPDefPrj.typTabSOITEXT
 ,pi_tSOISCHEDULETEXT           IN     kmpERPDefPrj.typTabSOISCHEDULETEXT
 ,pi_tERPTRANSITCHAR            IN     kmpERPDefPrj.typTabERPTRANSITCHAR
 ,pio_EC                        IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    errorSalesOrdRcv
--
-- DESCRIPTION:  error handling for telegram SalesOrdRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceiveError'
--
-- HISTORY:      ERP_SIBBNEXTRELEASE 2015-09-21 generated pre-code
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE errorSalesOrdRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
)
;

-- ============================================================================
--
-- PROCEDURE:    processSOItemChar
--
-- DESCRIPTION:  sets the characteristics of al sales order items characteristics
--               into related table structures
--
--               1. check mandatory fields which are configured in table
--                  DDSAP_ATTR (FlagIsMandatory=Y)
--               2. validating: get a valid PO Header Char List and
--                  write invalid Chars to ERP_ATTRERROR and
--                  reduce pi_tSOItemChar to the valid characteristics
--               3. process characteristics into TAP (sales order item)
--               4. process characteristics into DemandItemChar (sales order item char)
--               5. process characteristics into DemandItemAnalysis (sales order item analysis)
--
-- PRECONDITION: DDSAP_ATTR configuration for Objname used  to handle characteristics
--               e.g. <SAPSOICHAR> for steps 3,4  <SAPSOIANALYSIS> for step 5 if applicable
--
--               CharKey settings expected:
--               CharkeyPart1 = Order ID internal (AU_NR)
--               CharkeyPart2 = TAPVERSION
--
--
-- HISTORY:     fkayali 2015-10-06 created
--
-- @param pi_ObjName              object name used with processing
-- @param pi_tSOItemChar          table of sales order item characteristics
-- @param pio_tTAP                 Sales order items  filled by the message
-- @param pio_tDemandItemChar     table of name value pairs to sales order item filled by the message
-- @param pio_DemandItemAnalysis  PO target analysis data
-- @param pio_EC                  ERP_Control entry used with this message
--
-- @throws gloERR4ERP.ERPMsgVerifyError
--         - on invalid characteristics
--==========================================================================
PROCEDURE processSOItemChar(
  pi_ObjName               IN            DDSAP_ATTR.OBJNAME%TYPE
 ,pi_tSOItemChar           IN            entERPChar.typTabERPChar
 ,pio_tTAP                  IN OUT        tabTAP.typTabRow
 ,pio_tDemandItemChar      IN OUT        tabDemandItemChar.typTabRow
 ,pio_tDemandItemAnalysis  IN OUT        tabDemandItemAnalysis.typTabRow
 ,pio_EC                   IN OUT NOCOPY ERP_CONTROL%ROWTYPE
);

-- ============================================================================
--
-- PROCEDURE:    processSOChar
--
-- DESCRIPTION:  sets the characteristics of al sales order characteristics
--               into related table structures
--
--               1. check mandatory fields which are configured in table
--                  DDSAP_ATTR (FlagIsMandatory=Y)
--               2. validating: get a valid PO Header Char List and
--                  write invalid Chars to ERP_ATTRERROR and
--                  reduce pi_tSOItemChar to the valid characteristics
--               3. process characteristics into Demand (sales order )
--               4. process characteristics into DemandChar (sales order char)
--
-- PRECONDITION: DDSAP_ATTR configuration for Objname used  to handle characteristics
--               e.g. <SAPSOCHAR> for steps 3,4
--
--               CharKey settings expected:
--               CharkeyPart1 = Order ID internal (AU_NR)
--
--
-- HISTORY:     fkayali 2015-10-07 created
--
-- @param pi_ObjName              object name used with processing
-- @param pi_CharKey              sales order item char key reference of the characteristics to be processed
-- @param pi_tSOChar              table of sales order item characteristics
-- @param pio_Demand              Sales order item  filled by the message
-- @param pio_tDemandItemChar     table of name value pairs to sales order item filled by the message
-- @param pio_EC                  ERP_Control entry used with this message
--
-- @throws gloERR4ERP.ERPMsgVerifyError
--         - on invalid characteristics
--==========================================================================

PROCEDURE processSOChar(
  pi_ObjName               IN            DDSAP_ATTR.OBJNAME%TYPE
 ,pi_tSOChar               IN            entERPChar.typTabERPChar
 ,pio_tDemand              IN OUT        tabDEMAND.typtabRow
 ,pio_tDemandChar          IN OUT        tabDemandChar.typTabRow
 ,pio_EC                   IN OUT NOCOPY ERP_CONTROL%ROWTYPE
);

-- ============================================================================
--
-- PROCEDURE:    processSOItemPosChar
--
-- DESCRIPTION:  sets the characteristics of all sales order item positions into related table structures
--
--               1. check mandatory fields which are configured in table
--                  DDSAP_ATTR (FlagIsMandatory=Y)
--               2. validating: get a valid PO Header Char List and
--                  write invalid Chars to ERP_ATTRERROR and
--                  reduce pi_tSOItemPosChar to the valid characteristics
--               3. process characteristics into TAUP (sales order item position)
--               4. process characteristics into DemandItemPosChar (sales order item pos char)
--
-- PRECONDITION: DDSAP_ATTR configuration for Objname used to handle characteristics
--               e.g. <SAPSOIPosCHAR> for steps 3,4
--
--               CharKey settings expected:
--               CharkeyPart1 = Order ID internal (AU_NR)
--               CharkeyPart2 = TAPVERSION
--               CharkeyPart3 = PosNr
--
--
-- HISTORY:     fkayali 2015-10-07 created
--
-- @param pi_ObjName              object name used with processing
-- @param pi_CharKey              sales order item char key reference of the characteristics to be processed
-- @param pi_tSOItemPosChar       table of sales order item position characteristics
-- @param pio_TAUP                Sales order item  filled by the message
-- @param pio_tDemandItemPosChar  table of name value pairs to sales order item filled by the message
-- @param pio_EC                  ERP_Control entry used with this message
--
-- @throws gloERR4ERP.ERPMsgVerifyError
--         - on invalid characteristics
--==========================================================================
PROCEDURE processSOItemPosChar(
  pi_ObjName               IN            DDSAP_ATTR.OBJNAME%TYPE
 ,pi_tSOItemPosChar        IN            entERPChar.typTabERPChar
 ,pio_tTAUP                IN OUT       tabTAUP.typTabRow
 ,pio_tDemandItemPosChar   IN OUT        tabDemandItemPosChar.typTabRow
 ,pio_EC                   IN OUT NOCOPY ERP_CONTROL%ROWTYPE
);



-- =========================================================================
--
-- PROCEDURE:   processToDemandItemAnalysis
--
-- DESCRIPTION: processing of characteristics into DemandItemAnalysis table.
--
--              4 types of chemistry sets are supported:
--
--              ERPChar.NVALUEMIN: used for entAnalysis.ANA_REF_MIN
--              ERPChar.NVALUEAIM: used for entAnalysis.ANA_REF_AIM
--              ERPChar.NVALUEMAX: used for entAnalysis.ANA_REF_MAX
--              ERPChar.NVALUEAVG: used for ANA REF = 'AVG'
--
--              A set of chemistry darta is written only if one value  defined
--              for a set  is NOT NULL. E.g. A DemandItemAnalysis for
--              ANA_REF_MAX is returned only if at least one value in the
--              provided ERPCharstructure as  NVALUEMAX  is NOT NULL.
--
--              IF no Chemistry data are provided the pio_tDemandItemAnalysis
--              is returned empty.
--
--              IF just one of the 4 sets is provided, pio_tDemandItemAnalysis
--              is returned with one entry.
--
--              For all chemistry values a provided value = 0 is taken as a valid value.
--
--
-- PRECONDITION: For DemandItemAnalysis primary key  for sales order item:
--               DemandItemAnalysis.OrderIdInt = position 1 of the CharKey
--               DemandItemAnalysis.TAPVersion = position 2 of the CharKey
--
--
-- @param pi_DDSAPAttr     DDSAP_ATTR row entry mapping configuration for dynamic sql
-- @param pi_Char          ERP char structure containing the values to be added
-- @param pio_tDItemAnalysis table of DemandItemANALYSIS structures
--
--
-- HISTORY:     fkayali 2015-10-12 created
--
--
-- @param pi_ObjName           object name used with processing
-- @param pi_tChar             general characteristics list containing the analysis characteristics
-- @param pio_tTAP             Sales order item  filled by the message
-- @param pio_tDItemAnalysis   Array of PO chemistry structures, filled entries are
-- @param pio_EC               ERP_Control entry used with this message
--
-- @throws none
--
-- =========================================================================
PROCEDURE processToDemandItemAnalysis (
  pi_ObjName               IN            DDSAP_ATTR.OBJNAME%TYPE
 ,pi_tChar                 IN            entERPChar.typTabERPChar
 ,pio_tTAP                  IN OUT        tabTAP.typTabRow
 ,pio_tDemandItemAnalysis  IN OUT NOCOPY tabDemandItemAnalysis.typTabRow
 ,pio_EC                   IN OUT NOCOPY ERP_CONTROL%ROWTYPE
);

-- ============================================================================
--
-- PROCEDURE:    processSOIMechPropChar
--
-- DESCRIPTION:  sets the characteristics of the sales order items Michanical proprty group
--               into related table structures
--
--               1. check mandatory fields which are configured in table
--                  DDSAP_ATTR (FlagIsMandatory=Y)
--               2. validating: get a valid PO Header Char List and
--                  write invalid Chars to ERP_ATTRERROR and
--                  reduce pi_tSOItemChar to the valid characteristics
--               3. process characteristics into TAP (sales order item)
--               4. process characteristics into DemandItemChar
--                  (sales order item mechanical property char)
--
-- PRECONDITION: DDSAP_ATTR configuration for Objname used  to handle characteristics
--               e.g. <SAPSOIMECHPROP> for steps 3,4
--
--               CharKey settings expected:
--               CharkeyPart1 = Order ID internal (AU_NR)
--               CharkeyPart2 = TAPVERSION
--
--
-- HISTORY:     fkayali 2015-10-06 created
--
-- @param pi_ObjName              object name used with processing
-- @param pi_MechProp             table of mecanical property groups
-- @param pio_TAP                 Sales order items  filled by the message
-- @param pio_tDemandItemChar     table of name value pairs to sales order item filled by the message
-- @param pio_DemandItemAnalysis  PO target analysis data
-- @param pio_EC                  ERP_Control entry used with this message
--
-- @throws gloERR4ERP.ERPMsgVerifyError
--         - on invalid characteristics
--==========================================================================
PROCEDURE processSOIMechPropChar(
  pi_ObjName               IN            DDSAP_ATTR.OBJNAME%TYPE
 ,pi_tSOItemChar           IN            entERPChar.typTabERPChar
 ,pi_MechProp              IN            kmpERPDefPrj.typTabMechProp
 ,pio_tTAP                 IN OUT        tabTAP.typTabRow
 ,pio_tDemandItemChar      IN OUT        tabDemandItemChar.typTabRow
 ,pio_tDemandItemAnalysis  IN OUT        tabDemandItemAnalysis.typTabRow
 ,pio_EC                   IN OUT NOCOPY ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:    postSalesOrdRcv
--
-- DESCRIPTION:  post handling for telegram SalesOrdRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceive'
--
-- HISTORY:      ERP_SIBBNEXTRELEASE 2016-10-18  generated pre-code
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE postSalesOrdRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);
-- =========================================================================
--
-- PROCEDURE:    errorInfoSendSalesOrdRcv
--
-- DESCRIPTION:  sending error Information telegram to SAP in case of error
--               in processing SalesOrdRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceiveError'
--               - Condition    = {pio_EC.MESSAGETYPE}='SalesOrdRcv'
--
-- HISTORY:      fkayli  2017-08-24  created
--
-- @param
-- @param pio_EC                  ERP_Control entry used with this message
--
-- @throws       none
--
-- =========================================================================
PROCEDURE errorInfoSendSalesOrdRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);
-- ===========================================================================
--
-- PROCEDURE:   addPOType4SOI
--
-- DESCRIPTION: Add PO type of the sales order item to its characteristics.
--
-- HISTORY:     parul 2019-01-16 created
--
-- @param pi_tTAP          Sales order item filled by the message
-- @param pio_tSOItemChar  contains the name value pairs to sales order item filled by the message
--
-- ===========================================================================
PROCEDURE addPOType4SOI (
  pi_tTAP         IN      tabTAP.typTabRow,
  pio_tSOItemChar IN OUT  kmpERPDefPrj.typTabSOITEMCHAR
);

-- =========================================================================
END kmpSAPSDSalesOrdRcvPrj;
/

