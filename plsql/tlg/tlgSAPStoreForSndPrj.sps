CREATE OR REPLACE PACKAGE tlgSAPStoreForSndPrj
AS
-- =========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     tlgSAPStoreForSndPrj
--
-- DESCRIPTION: read data from SAPT_tables and 
--              set to telegram structures sent to SAP.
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
-- PROCEDURE:    storeCoilStatusSnd
-- 
-- DESCRIPTION:  store the data from SAPT_tables related to CoilStatusSnd
--               to po_Tlg for CoilStatusSnd.
-- 
-- HISTORY:      generated
-- 
-- @param pi_ControlId  ERP_CONTROL ControlId of the message
-- @param po_Tlg        message structure CoilStatusSnd
--
-- @throws none
--
-- =========================================================================
PROCEDURE storeCoilStatusSnd( 
  pi_ControlId IN  ERP_CONTROL.CONTROLID%TYPE 
 ,po_Tlg       OUT NOCOPY tlgSAPxPSIPrj.TCoilStatusSnd
)
;
-- =========================================================================
-- 
-- PROCEDURE:   store
-- 
-- DESCRIPTION: calls the store<TlgName> function and prepare serialized tlg data.
-- 
-- 
--              Generated for PSIintegration Version 4.5.7 or greater
-- 

-- HISTORY:     zxu 2024-04-02 10:40:33 generated 
--
-- 
-- @param pi_ControlId  ERP_CONTROL ControlId of the message
-- @param pi_MsgType    message name of the send message
-- @param po_TlgData    serialized telegram data
--
-- @throws none
--
-- =========================================================================
PROCEDURE store(
  pi_ControlId IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_MsgType   IN  VARCHAR2
 ,po_TlgData   OUT NOCOPY tc_csvbuf2.TBuffer
)
;


-- =========================================================================
END tlgSAPStoreForSndPrj;
