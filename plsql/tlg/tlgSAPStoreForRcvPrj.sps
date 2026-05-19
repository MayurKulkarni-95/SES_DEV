CREATE OR REPLACE PACKAGE tlgSAPStoreForRcvPrj
AS
-- =========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     tlgSAPStoreForRcvPrj
--
-- DESCRIPTION: store telegram data received from SAP
--              into database SAPT_tables.
--
--              NOTE: string values are trimmed
--
-- GENERATING INFORMATION:
--              workbook used: TlgSAPxPSI.xls
--              workbook.module version: 1.1 2024-04-02
--              Project: AMSESTP
--              generating tools location:
--              C:\Psi_prj\AMSETP\amlumbccode\branches\dev\projects\amfe-template\src\tlg\tdlSIBB.xla (V 10.9)
--              C:\Psi_prj\AMSETP\amlumbccode\branches\dev\projects\amsestp\src\tlg\SIBB_tools\tamgenSIBB.properties
--
-- last update $Author: zhanbo $ $Date:: 2024-05-10 19:27:48 +0530 #$ $Revision: 5477 $
--
-- HISTORY:     zxu 2024-04-02 10:40:33 generated 
--
-- =========================================================================
-- =========================================================================
-- 
-- PROCEDURE:   storeSalesOrdRcv
-- 
-- DESCRIPTION: store the information from telegram SalesOrdRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageSalesOrdRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeSalesOrdRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TSalesOrdRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeCoilReturnRcv
-- 
-- DESCRIPTION: store the information from telegram CoilReturnRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageCoilReturnRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeCoilReturnRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TCoilReturnRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeLocationChangeRcv
-- 
-- DESCRIPTION: store the information from telegram LocationChangeRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageLocationChangeRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeLocationChangeRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TLocationChangeRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeSOAssignRcv
-- 
-- DESCRIPTION: store the information from telegram SOAssignRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageSOAssignRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeSOAssignRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TSOAssignRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storePrintRequestRcv
-- 
-- DESCRIPTION: store the information from telegram PrintRequestRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messagePrintRequestRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storePrintRequestRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TPrintRequestRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeStockOwnerChgRcv
-- 
-- DESCRIPTION: store the information from telegram StockOwnerChgRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageStockOwnerChgRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeStockOwnerChgRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TStockOwnerChgRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeCoilLoadStatusRcv
-- 
-- DESCRIPTION: store the information from telegram CoilLoadStatusRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageCoilLoadStatusRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeCoilLoadStatusRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TCoilLoadStatusRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeCoilShipmentRcv
-- 
-- DESCRIPTION: store the information from telegram CoilShipmentRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageCoilShipmentRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeCoilShipmentRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TCoilShipmentRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;
-- =========================================================================
-- 
-- PROCEDURE:   storeMatAnnounceRcv
-- 
-- DESCRIPTION: store the information from telegram MatAnnounceRcv
--              into related SAPT_tables.
-- 
-- HISTORY:     generated
-- 
-- @param pi_ControlId   ERP_CONTROL ControlId of the message
-- @param pi_TlgMsgID    message ID as provided by TCQ for receive
-- @param pi_TlgEnq_Date enqueue date into TCQ receive of messageMatAnnounceRcv
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeMatAnnounceRcv( 
  pi_Tlg         IN tlgSAPxPSIPrj.TMatAnnounceRcv
 ,pi_ControlId   IN NUMBER
 ,pi_TlgMsgID    IN VARCHAR2
 ,pi_TlgEnq_Date IN DATE
)
;

-- =========================================================================
END tlgSAPStoreForRcvPrj;
