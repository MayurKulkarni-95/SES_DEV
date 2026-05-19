-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      Drop_SAPT.sql
--
-- DESCRIPTION: drop table statements to SAPT_tables
--              if exists related tab-packages is dropped aswell.
-- 
-- GENERATING INFORMATION:
--              workbook used: TlgSAPxPSI.xls
--              workbook.module version: 1.1 2023-06-20
--              Project: AMSESTP
--              generating tools location:
--              C:\Project\Project_AMSESTP\trunk\projects\amsestp\src\tlg\SIBB_tools\tdlSIBB.xla (V 10.9)
--              C:\Project\Project_AMSESTP\trunk\projects\amsestp\src\tlg\SIBB_tools\tamgenSIBB.properties
--
-- last update $Author: apatra $ $Date:: 2023-06-20 18:44:52 +0530 #$ $Revision: 261 $
--
-- HISTORY:     apatra 2023-06-20 15:12:16 generated 
--
-- =========================================================================
prompt drop to SAPT_SalesOrdRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_SalesOrdRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_SalesOrdRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_SalesOrdRcv');
END;
/
--
prompt drop to SAPT_Header ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_Header', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_Header');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_Header');
END;
/
--
prompt drop to SAPT_ZSalesOrder ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSalesOrder', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSalesOrder');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSalesOrder');
END;
/
--
prompt drop to SAPT_ZSalesOrdItem ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSalesOrdItem', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSalesOrdItem');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSalesOrdItem');
END;
/
--
prompt drop to SAPT_ZSalesOrdItemChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSalesOrdItemChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSalesOrdItemChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSalesOrdItemChar');
END;
/
--
prompt drop to SAPT_ZSOIMechanProp ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIMechanProp', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIMechanProp');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIMechanProp');
END;
/
--
prompt drop to SAPT_ZSOIMechanPropChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIMechanPropChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIMechanPropChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIMechanPropChar');
END;
/
--
prompt drop to SAPT_ZSOIAnalysisElem ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIAnalysisElem', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIAnalysisElem');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIAnalysisElem');
END;
/
--
prompt drop to SAPT_ZSOISchedule ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOISchedule', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOISchedule');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOISchedule');
END;
/
--
prompt drop to SAPT_ZSOIScheduleChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIScheduleChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIScheduleChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIScheduleChar');
END;
/
--
prompt drop to SAPT_ZSOIScheduleText ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIScheduleText', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIScheduleText');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIScheduleText');
END;
/
--
prompt drop to SAPT_ZSOIText ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSOIText', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSOIText');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSOIText');
END;
/
--
prompt drop to SAPT_ZSalesOrdChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSalesOrdChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSalesOrdChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSalesOrdChar');
END;
/
--
prompt drop to SAPT_ZSalesOrdText ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZSalesOrdText', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZSalesOrdText');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZSalesOrdText');
END;
/
--
prompt drop to SAPT_CoilReturnRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_CoilReturnRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_CoilReturnRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_CoilReturnRcv');
END;
/
--
prompt drop to SAPT_ZMatAnnounceItem ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZMatAnnounceItem', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZMatAnnounceItem');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZMatAnnounceItem');
END;
/
--
prompt drop to SAPT_ZMatBatchChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZMatBatchChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZMatBatchChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZMatBatchChar');
END;
/
--
prompt drop to SAPT_ZDefect ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZDefect', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZDefect');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZDefect');
END;
/
--
prompt drop to SAPT_ZMatAnalysis ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZMatAnalysis', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZMatAnalysis');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZMatAnalysis');
END;
/
--
prompt drop to SAPT_LocationChangeRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_LocationChangeRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_LocationChangeRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_LocationChangeRcv');
END;
/
--
prompt drop to SAPT_ZGMItem ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZGMItem', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZGMItem');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZGMItem');
END;
/
--
prompt drop to SAPT_ZBatchChar ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_ZBatchChar', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_ZBatchChar');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_ZBatchChar');
END;
/
--
prompt drop to SAPT_SOAssignRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_SOAssignRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_SOAssignRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_SOAssignRcv');
END;
/
--
prompt drop to SAPT_PrintRequestRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_PrintRequestRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_PrintRequestRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_PrintRequestRcv');
END;
/
--
prompt drop to SAPT_StockOwnerChgRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_StockOwnerChgRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_StockOwnerChgRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_StockOwnerChgRcv');
END;
/
--
prompt drop to SAPT_CoilLoadStatusRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_CoilLoadStatusRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_CoilLoadStatusRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_CoilLoadStatusRcv');
END;
/
--
prompt drop to SAPT_CoilShipmentRcv ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_CoilShipmentRcv', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_CoilShipmentRcv');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_CoilShipmentRcv');
END;
/
--
prompt drop to SAPT_CoilStatusSnd ...
BEGIN 
  gloDropExistingObject('TABLE', 'SAPT_CoilStatusSnd', 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tabSAPT_CoilStatusSnd');
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER('SAPT_CoilStatusSnd');
END;
/
--

-- =========================================================================
BEGIN kmpSIBBTools.delGeneratedTablesFromDDCore(pi_DDSYSTEM => 'SAP'); END;
/
-- =========================================================================
COMMIT;
BEGIN NULL; END;
/
