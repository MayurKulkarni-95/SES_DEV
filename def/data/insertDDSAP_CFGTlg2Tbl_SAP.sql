-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      insertDDSAP_CFGTlg2Tbl_SAP.sql
--
-- DESCRIPTION: insert statements to table DDSAP_CFGTlg2Tbl
--              if row does not exist.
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
-- TRUNCATE TABLE DDSAP_CFGTLG2TBL DROP STORAGE;
-- /

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_Header', 'receive', 'ZSalesOrderData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSalesOrder', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSalesOrder', 'receive', 'ZSalesOrderData', 'sales order main structure', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSalesOrder, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSalesOrdItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSalesOrdItem', 'receive', 'ZSalesOrderData', 'sales order item', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSalesOrdItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSalesOrdItemChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSalesOrdItemChar', 'receive', 'ZSalesOrderData', 'Sales order item characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSalesOrdItemChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIMechanProp', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIMechanProp', 'receive', 'ZSalesOrderData', 'Mechanical properties characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIMechanProp, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIMechanPropChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIMechanPropChar', 'receive', 'ZSalesOrderData', 'Sales order item mechanical properties characteristic', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIMechanPropChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIAnalysisElem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIAnalysisElem', 'receive', 'ZSalesOrderData', 'Chemical analysis elements', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIAnalysisElem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOISchedule', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOISchedule', 'receive', 'ZSalesOrderData', 'Sales order item sub position', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOISchedule, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIScheduleChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIScheduleChar', 'receive', 'ZSalesOrderData', 'Sales order item schedule characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIScheduleChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIScheduleText', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIScheduleText', 'receive', 'ZSalesOrderData', 'Sales order item schedule free text or hyplerlink to a file', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIScheduleText, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSOIText', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSOIText', 'receive', 'ZSalesOrderData', 'sales order item free texts or hyperlink to a file', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSOIText, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSalesOrdChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSalesOrdChar', 'receive', 'ZSalesOrderData', 'sales order characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSalesOrdChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_ZSalesOrdText', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_ZSalesOrdText', 'receive', 'ZSalesOrderData', 'sales order free texts or hyperlink to a file', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_ZSalesOrdText, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SalesOrdRcv', 'SAPT_SalesOrdRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SalesOrdRcv', 'SAPT_SalesOrdRcv', 'receive', 'ZSalesOrderData', 'Sales order data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SalesOrdRcv, TblName=SAPT_SalesOrdRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_Header', 'receive', 'ZMatAnnounce', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_ZMatAnnounceItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_ZMatAnnounceItem', 'receive', 'ZMatAnnounce', 'Table of announced material', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_ZMatAnnounceItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_ZMatBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_ZMatBatchChar', 'receive', 'ZMatAnnounce', 'Material Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_ZMatBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_ZDefect', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_ZDefect', 'receive', 'ZMatAnnounce', 'List of defect records to material', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_ZDefect, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_ZMatAnalysis', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_ZMatAnalysis', 'receive', 'ZMatAnnounce', 'Analysis chemical elements data for material units', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_ZMatAnalysis, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilReturnRcv', 'SAPT_CoilReturnRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilReturnRcv', 'SAPT_CoilReturnRcv', 'receive', 'ZMatAnnounce', 'Material announcement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilReturnRcv, TblName=SAPT_CoilReturnRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('LocationChangeRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('LocationChangeRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=LocationChangeRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('LocationChangeRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('LocationChangeRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=LocationChangeRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('LocationChangeRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('LocationChangeRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=LocationChangeRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('LocationChangeRcv', 'SAPT_LocationChangeRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('LocationChangeRcv', 'SAPT_LocationChangeRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=LocationChangeRcv, TblName=SAPT_LocationChangeRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SOAssignRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SOAssignRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SOAssignRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SOAssignRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SOAssignRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SOAssignRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SOAssignRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SOAssignRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SOAssignRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('SOAssignRcv', 'SAPT_SOAssignRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('SOAssignRcv', 'SAPT_SOAssignRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=SOAssignRcv, TblName=SAPT_SOAssignRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('PrintRequestRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('PrintRequestRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=PrintRequestRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('PrintRequestRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('PrintRequestRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=PrintRequestRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('PrintRequestRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('PrintRequestRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=PrintRequestRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('PrintRequestRcv', 'SAPT_PrintRequestRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('PrintRequestRcv', 'SAPT_PrintRequestRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=PrintRequestRcv, TblName=SAPT_PrintRequestRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('StockOwnerChgRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('StockOwnerChgRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=StockOwnerChgRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('StockOwnerChgRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('StockOwnerChgRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=StockOwnerChgRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('StockOwnerChgRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('StockOwnerChgRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=StockOwnerChgRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('StockOwnerChgRcv', 'SAPT_StockOwnerChgRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('StockOwnerChgRcv', 'SAPT_StockOwnerChgRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=StockOwnerChgRcv, TblName=SAPT_StockOwnerChgRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilLoadStatusRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilLoadStatusRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilLoadStatusRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilLoadStatusRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilLoadStatusRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilLoadStatusRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilLoadStatusRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilLoadStatusRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilLoadStatusRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilLoadStatusRcv', 'SAPT_CoilLoadStatusRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilLoadStatusRcv', 'SAPT_CoilLoadStatusRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilLoadStatusRcv, TblName=SAPT_CoilLoadStatusRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilShipmentRcv', 'SAPT_Header', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilShipmentRcv', 'SAPT_Header', 'receive', 'ZGoodsMvtData', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilShipmentRcv, TblName=SAPT_Header, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilShipmentRcv', 'SAPT_ZGMItem', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilShipmentRcv', 'SAPT_ZGMItem', 'receive', 'ZGoodsMvtData', 'Goods movement record', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilShipmentRcv, TblName=SAPT_ZGMItem, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilShipmentRcv', 'SAPT_ZBatchChar', 'receive')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilShipmentRcv', 'SAPT_ZBatchChar', 'receive', 'ZGoodsMvtData', 'Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilShipmentRcv, TblName=SAPT_ZBatchChar, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilShipmentRcv', 'SAPT_CoilShipmentRcv', 'receive')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilShipmentRcv', 'SAPT_CoilShipmentRcv', 'receive', 'ZGoodsMvtData', 'Goods movement data from SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilShipmentRcv, TblName=SAPT_CoilShipmentRcv, TlgKind=receive',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilStatusSnd', 'SAPT_Header', 'send')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilStatusSnd', 'SAPT_Header', 'send', 'ZGoodsMvtCreate', 'Header', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilStatusSnd, TblName=SAPT_Header, TlgKind=send',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilStatusSnd', 'SAPT_ZGMItem', 'send')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilStatusSnd', 'SAPT_ZGMItem', 'send', 'ZGoodsMvtCreate', 'Goods movement items', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilStatusSnd, TblName=SAPT_ZGMItem, TlgKind=send',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilStatusSnd', 'SAPT_ZBatchChar', 'send')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilStatusSnd', 'SAPT_ZBatchChar', 'send', 'ZGoodsMvtCreate', 'Option: include Batch characteristics', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilStatusSnd, TblName=SAPT_ZBatchChar, TlgKind=send',' ');
  END IF;
END;
/

BEGIN
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilStatusSnd', 'SAPT_ZDefect', 'send')
  THEN
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilStatusSnd', 'SAPT_ZDefect', 'send', 'ZGoodsMvtCreate', 'Option: include: List of defect records to material', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilStatusSnd, TblName=SAPT_ZDefect, TlgKind=send',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CfgTlg2Tbl.exist('CoilStatusSnd', 'SAPT_CoilStatusSnd', 'send')
  THEN 
    INSERT INTO DDSAP_CFGTLG2TBL(TlgName, TblName, TlgKind, SAPTlgName, Description, DDSystem)
    VALUES ('CoilStatusSnd', 'SAPT_CoilStatusSnd', 'send', 'ZGoodsMvtCreate', 'Goods movement create sent  to SAP', 'SAP');
  ELSE
    gloLogPrj.info('Duplicates not generated TlgName=CoilStatusSnd, TblName=SAPT_CoilStatusSnd, TlgKind=send',' ');
  END IF;
END;
/

COMMIT;
BEGIN NULL; END;
/
