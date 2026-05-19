-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      insertDDSAP_CFG2Tlg_SAP.sql
--
-- DESCRIPTION: insert statements to table DDSAP_CFG2Tlg.

--              NO overwrite of existing entries ! 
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

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('SalesOrdRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('SalesOrdRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPSDSalesOrdRcvPrj', NULL,'ARB', 'Y', 'Sales order data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=SalesOrdRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('CoilReturnRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('CoilReturnRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMMatAnnounceRcvPrj', NULL,'ARB', 'Y', 'Material announcement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=CoilReturnRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('LocationChangeRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('LocationChangeRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=LocationChangeRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('SOAssignRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('SOAssignRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=SOAssignRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('PrintRequestRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('PrintRequestRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=PrintRequestRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('StockOwnerChgRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('StockOwnerChgRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=StockOwnerChgRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('CoilLoadStatusRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('CoilLoadStatusRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=CoilLoadStatusRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('CoilShipmentRcv', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('CoilShipmentRcv', 'SAP', 'receive', 'TCQ_SAP_R', 'kmpSAPArbPrj', 'kmpSAPMMGoodsMvtRcvPrj', NULL,'ARB', 'Y', 'Goods movement data from SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=CoilShipmentRcv and DDSystem=SAP',' ');
  END IF;
END;
/

BEGIN 
  IF NOT tabDDSAP_CFG2TLG.exist('CoilStatusSnd', 'SAP')
  THEN 
    INSERT INTO DDSAP_CFG2TLG(TlgName, DDSystem, TlgKind, TCQName, HandlerPkgName, BusinessPkgName, ProcessName, ProcessType,  FlagIsActive, Description )
      VALUES ('CoilStatusSnd', 'SAP', 'send', 'TCQ_SAP_S', 'kmpSAPGenPrj', 'kmpSAPMMGoodsMvtCreateSndPrj', NULL,'GEN', 'Y', 'Goods movement create sent  to SAP ');
  ELSE
    gloLogPrj.info('No overwrite of TlgName=CoilStatusSnd and DDSystem=SAP',' ');
  END IF;
END;
/

-- =========================================================================
BEGIN
  -- add for process name and global environment tables  - NO overwriting of existing entries!
  kmpSIBBToolsGenIns.insForGLo(pi_DDSYSTEM => 'SAP');
 
  -- add default action = telegram name - NO overwriting of existing entries!
  kmpSIBBToolsGenIns.insDDSAP_Action2TlgDefault(pi_DDSYSTEM => 'SAP');
END;
/
-- =========================================================================
COMMIT;
BEGIN NULL; END;
/
