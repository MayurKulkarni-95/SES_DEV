-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      SAPT_DDL.sql
--
-- DESCRIPTION: create table statements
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
-- [OPTION:] kmpERPCleanUp.resetSIBBID_SQ;


-- ==================== SAPT_SalesOrdRcv ====================
prompt SAPT_SalesOrdRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_SalesOrdRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_SalesOrdRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountSalesOrder      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_SalesOrdRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_SalesOrdRcv IS
'Sales order data from SAP'
/
COMMENT ON COLUMN SAPT_SalesOrdRcv.CountSalesOrder IS
'count for SalesOrder items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_SalesOrdRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_SalesOrdRcv ADD (
      CONSTRAINT SAPT_SalesOrdRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_SalesOrdRcv_BI
BEFORE  INSERT ON SAPT_SalesOrdRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_SalesOrdRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_SalesOrdRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_SalesOrdRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_SalesOrdRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_SalesOrdRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_SalesOrdRcv
                         ON SAPT_SalesOrdRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_SalesOrdRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_SalesOrdRcv
                         ON SAPT_SalesOrdRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_Header ====================
prompt SAPT_Header ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_Header'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_Header(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,TLGNAME      VARCHAR2(30)
       ,TLGID      VARCHAR2(255)
       ,DATESEND      VARCHAR2(10)
       ,TIMESEND      VARCHAR2(8)
       ,SENDER      VARCHAR2(10)
       ,RECEIVER      VARCHAR2(10)
       ,TLGNAMEREF      VARCHAR2(30)
       ,TLGIDREF      VARCHAR2(255)
       ,STATUS      VARCHAR2(3)
       ,ERRORID      VARCHAR2(25)
       ,ERRINFO      VARCHAR2(255)
       ,FREEUSE1      VARCHAR2(80)
       ,FREEUSE2      VARCHAR2(80)
       ,FREEUSE3      VARCHAR2(80)
       ,FREEUSE4      VARCHAR2(80)
       ,FREEUSE5      VARCHAR2(80)
       ,XCONTROLID      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_Header.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_Header.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_Header.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_Header.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_Header.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_Header.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_Header.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_Header.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_Header.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_Header.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_Header IS
'General  header to messages'
/
COMMENT ON COLUMN SAPT_Header.TLGNAME IS
'PSIintegrationTelegram Name'
/
COMMENT ON COLUMN SAPT_Header.TLGID IS
'unique Telegram ID'
/
COMMENT ON COLUMN SAPT_Header.DATESEND IS
'Send date YYYY-MM-DD'
/
COMMENT ON COLUMN SAPT_Header.TIMESEND IS
'Send time HH24:MI:SS'
/
COMMENT ON COLUMN SAPT_Header.SENDER IS
'Logical System Sender'
/
COMMENT ON COLUMN SAPT_Header.RECEIVER IS
'Logical System Receiver'
/
COMMENT ON COLUMN SAPT_Header.TLGNAMEREF IS
'PSIintegrationTelegram Name of the original telegram'
/
COMMENT ON COLUMN SAPT_Header.TLGIDREF IS
'unique Telegram ID of the original telegram'
/
COMMENT ON COLUMN SAPT_Header.STATUS IS
'Status,values:OK, NOK'
/
COMMENT ON COLUMN SAPT_Header.ERRORID IS
'Error ID PSImetals or ErrorID of the target system'
/
COMMENT ON COLUMN SAPT_Header.ERRINFO IS
'Error Info from PSImetals or Error Info of the  target system'
/
COMMENT ON COLUMN SAPT_Header.FREEUSE1 IS
'Free text'
/
COMMENT ON COLUMN SAPT_Header.FREEUSE2 IS
'Free text'
/
COMMENT ON COLUMN SAPT_Header.FREEUSE3 IS
'Free text'
/
COMMENT ON COLUMN SAPT_Header.FREEUSE4 IS
'Free text'
/
COMMENT ON COLUMN SAPT_Header.FREEUSE5 IS
'Free text'
/
COMMENT ON COLUMN SAPT_Header.XCONTROLID IS
'PSImetals Control ID: mandatory value on response messages to PSImetals  and populated by the same value of the  message header received'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_Header_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_Header ADD (
      CONSTRAINT SAPT_Header_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_Header_BI
BEFORE  INSERT ON SAPT_Header
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_Header')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_Header'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_Header')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_Header')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_Header'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_Header
                         ON SAPT_Header(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_Header'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_Header
                         ON SAPT_Header(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSalesOrder ====================
prompt SAPT_ZSalesOrder ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSalesOrder'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSalesOrder(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,VBTYP      VARCHAR2(2)
       ,AUART      VARCHAR2(4)
       ,ERNAM      VARCHAR2(12)
       ,ERDAT      VARCHAR2(10)
       ,AEDAT      VARCHAR2(10)
       ,SPART      VARCHAR2(40)
       ,VKBUR      VARCHAR2(40)
       ,VSBED      VARCHAR2(40)
       ,KUNNR      VARCHAR2(10)
       ,VDATU      VARCHAR2(10)
       ,GUEEN      VARCHAR2(10)
       ,vFunction      VARCHAR2(1)
       ,CountSalesOrdItem      NUMBER
       ,CountSalesOrdChar      NUMBER
       ,CountSalesOrdText      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSalesOrder.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSalesOrder IS
'Sales order header'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.VBELN IS
'Contract/client order/sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.VBTYP IS
'Type of sales document'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.AUART IS
'Order kind of the sales order'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.ERNAM IS
'Contract/order creator'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.ERDAT IS
'Date of contract/order creation'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.AEDAT IS
'Date of last change'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.SPART IS
'Products sector'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.VKBUR IS
'Sales department'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.VSBED IS
'Shipment conditions'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.KUNNR IS
'Ordered by customer'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.VDATU IS
'Target delivery date'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.GUEEN IS
'end date of contract validity'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.vFunction IS
'Functionality with the message, values: I=create (insert), U=change(update), D=cancel, C=close,  N=no changes'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.CountSalesOrdItem IS
'count for SalesOrdItem items'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.CountSalesOrdChar IS
'count for SalesOrdChar items'
/
COMMENT ON COLUMN SAPT_ZSalesOrder.CountSalesOrdText IS
'count for SalesOrdText items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSalesOrder_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSalesOrder ADD (
      CONSTRAINT SAPT_ZSalesOrder_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSalesOrder_BI
BEFORE  INSERT ON SAPT_ZSalesOrder
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrder')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSalesOrder'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrder')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSalesOrder')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSalesOrder'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSalesOrder
                         ON SAPT_ZSalesOrder(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSalesOrder'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSalesOrder
                         ON SAPT_ZSalesOrder(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSalesOrdItem ====================
prompt SAPT_ZSalesOrdItem ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSalesOrdItem'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSalesOrdItem(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,ERDAT      VARCHAR2(10)
       ,ERZET      VARCHAR2(8)
       ,USERNAME      VARCHAR2(12)
       ,UDATE      VARCHAR2(10)
       ,UTIME      VARCHAR2(8)
       ,MATNR      VARCHAR2(18)
       ,CLASS      VARCHAR2(20)
       ,MENG      NUMBER
       ,EDATU      VARCHAR2(10)
       ,WMENG      NUMBER
       ,UNTTO      NUMBER
       ,UEBTO      NUMBER
       ,ISOCODE      VARCHAR2(20)
       ,CUOBJ      VARCHAR2(10)
       ,ABGRU      VARCHAR2(2)
       ,PZSP      VARCHAR2(1)
       ,ROUTE      VARCHAR2(20)
       ,vFunction      VARCHAR2(1)
       ,CountSalesOrdItemChars      NUMBER
       ,CountSOIMechanProp      NUMBER
       ,CountSOIAnalysisElem      NUMBER
       ,CountSOISchedule      NUMBER
       ,CountSOIText      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSalesOrdItem.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSalesOrdItem IS
'Sales order item'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.POSNR IS
'Contract/sales order item number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ERDAT IS
'Date of entry creation'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ERZET IS
'Time of entry creation'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.USERNAME IS
'Author name for a change in the change document'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.UDATE IS
'Creation date for the change document'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.UTIME IS
'Time of change'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.MATNR IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CLASS IS
'Configuration class'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.MENG IS
'Open Quanitity (not used)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.EDATU IS
'Delivery date  (primary should be use SOISchedule, optional only for cases when SAP cannot handle SOISchedule structure)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.WMENG IS
'Delivery quantity (primary should be use SOISchedule, optional only for cases when SAP cannot handle SOISchedule structure)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.UNTTO IS
'Tolerance minus to quantity for delivery'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.UEBTO IS
'Tolerance plus to quantity for delivery'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ISOCODE IS
'Unit of measurement for contract/order position'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CUOBJ IS
'Position configuration key'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ABGRU IS
'Reason for rejection of quotations and sales orders'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.PZSP IS
'Flag for order closing, value X=yes says close the order, otherwise NULL'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.ROUTE IS
'Route'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.vFunction IS
'Functionality with the message, values: I=create (insert), U=change(update), D=cancel, C=close , H= hold (set order issue), R= release (release from hold), N=no changes'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CountSalesOrdItemChars IS
'count for SalesOrdItemChars items'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CountSOIMechanProp IS
'count for SOIMechanProp items'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CountSOIAnalysisElem IS
'count for SOIAnalysisElem items'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CountSOISchedule IS
'count for SOISchedule items'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItem.CountSOIText IS
'count for SOIText items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSalesOrdItem_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSalesOrdItem ADD (
      CONSTRAINT SAPT_ZSalesOrdItem_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSalesOrdItem_BI
BEFORE  INSERT ON SAPT_ZSalesOrdItem
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdItem')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSalesOrdItem'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdItem')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSalesOrdItem')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSalesOrdItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSalesOrdItem
                         ON SAPT_ZSalesOrdItem(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSalesOrdItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSalesOrdItem
                         ON SAPT_ZSalesOrdItem(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSalesOrdItemChar ====================
prompt SAPT_ZSalesOrdItemChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSalesOrdItemChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSalesOrdItemChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(200)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSalesOrdItemChar IS
'Sales order Item characteristics'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATNAM IS
'Characteristic name (target value)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSalesOrdItemChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSalesOrdItemChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSalesOrdItemChar ADD (
      CONSTRAINT SAPT_ZSalesOrdItemChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSalesOrdItemChar_BI
BEFORE  INSERT ON SAPT_ZSalesOrdItemChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdItemChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSalesOrdItemChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdItemChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSalesOrdItemChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSalesOrdItemChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSalesOrdItemChar
                         ON SAPT_ZSalesOrdItemChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSalesOrdItemChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSalesOrdItemChar
                         ON SAPT_ZSalesOrdItemChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIMechanProp ====================
prompt SAPT_ZSOIMechanProp ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIMechanProp'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIMechanProp(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,TESTNAME      VARCHAR2(70)
       ,VARIANTID      NUMBER
       ,CountSOIMechanPropChar      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIMechanProp.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIMechanProp IS
'Sales order Item mechanical properties'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.POSNR IS
'Contract/order position number'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.TESTNAME IS
'Instance id'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.VARIANTID IS
'Variant ID /Sample ID'
/
COMMENT ON COLUMN SAPT_ZSOIMechanProp.CountSOIMechanPropChar IS
'count for SOIMechanPropChar items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIMechanProp_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIMechanProp ADD (
      CONSTRAINT SAPT_ZSOIMechanProp_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIMechanProp_BI
BEFORE  INSERT ON SAPT_ZSOIMechanProp
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIMechanProp')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIMechanProp'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIMechanProp')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIMechanProp')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIMechanProp'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIMechanProp
                         ON SAPT_ZSOIMechanProp(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIMechanProp'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIMechanProp
                         ON SAPT_ZSOIMechanProp(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIMechanPropChar ====================
prompt SAPT_ZSOIMechanPropChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIMechanPropChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIMechanPropChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,TESTNAME      VARCHAR2(70)
       ,VARIANTID      NUMBER
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(200)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIMechanPropChar IS
'Sales order Item mechanical properties characteristics'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.TESTNAME IS
'Instance id'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.VARIANTID IS
'Variant ID /Sample ID'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATNAM IS
'Characteristic name (target value)'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSOIMechanPropChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIMechanPropChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIMechanPropChar ADD (
      CONSTRAINT SAPT_ZSOIMechanPropChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIMechanPropChar_BI
BEFORE  INSERT ON SAPT_ZSOIMechanPropChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIMechanPropChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIMechanPropChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIMechanPropChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIMechanPropChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIMechanPropChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIMechanPropChar
                         ON SAPT_ZSOIMechanPropChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIMechanPropChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIMechanPropChar
                         ON SAPT_ZSOIMechanPropChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIAnalysisElem ====================
prompt SAPT_ZSOIAnalysisElem ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIAnalysisElem'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIAnalysisElem(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,QUALIFIER      VARCHAR2(3)
       ,vElement      VARCHAR2(30)
       ,VALMAX      NUMBER
       ,VALAIM      NUMBER
       ,VALMIN      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIAnalysisElem IS
'Sales order item analysis (chemical element values)'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.QUALIFIER IS
'Analysis qualifier'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.vElement IS
'Chemical element name or formula name'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.VALMAX IS
'Maximum value'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.VALAIM IS
'Target value'
/
COMMENT ON COLUMN SAPT_ZSOIAnalysisElem.VALMIN IS
'Minimum value'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIAnalysisElem_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIAnalysisElem ADD (
      CONSTRAINT SAPT_ZSOIAnalysisElem_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIAnalysisElem_BI
BEFORE  INSERT ON SAPT_ZSOIAnalysisElem
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIAnalysisElem')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIAnalysisElem'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIAnalysisElem')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIAnalysisElem')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIAnalysisElem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIAnalysisElem
                         ON SAPT_ZSOIAnalysisElem(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIAnalysisElem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIAnalysisElem
                         ON SAPT_ZSOIAnalysisElem(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOISchedule ====================
prompt SAPT_ZSOISchedule ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOISchedule'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOISchedule(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,UPOSNR      VARCHAR2(8)
       ,EDATU      VARCHAR2(10)
       ,WMENG      NUMBER
       ,CountSOIScheduleChar      NUMBER
       ,CountSOIScheduleText      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOISchedule.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOISchedule IS
'Sales order scheduling agreement'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.POSNR IS
'Contract/order position number'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.UPOSNR IS
'Sales order item schedule number'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.EDATU IS
'Delivery date'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.WMENG IS
'Delivery quantity'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.CountSOIScheduleChar IS
'count for SOIScheduleChar items'
/
COMMENT ON COLUMN SAPT_ZSOISchedule.CountSOIScheduleText IS
'count for SOIScheduleText items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOISchedule_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOISchedule ADD (
      CONSTRAINT SAPT_ZSOISchedule_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOISchedule_BI
BEFORE  INSERT ON SAPT_ZSOISchedule
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOISchedule')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOISchedule'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOISchedule')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOISchedule')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOISchedule'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOISchedule
                         ON SAPT_ZSOISchedule(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOISchedule'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOISchedule
                         ON SAPT_ZSOISchedule(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIScheduleChar ====================
prompt SAPT_ZSOIScheduleChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIScheduleChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIScheduleChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,UPOSNR      VARCHAR2(8)
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(200)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIScheduleChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIScheduleChar IS
'sales order scheduling agreement characteristics'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.UPOSNR IS
'Sales order item schedule number  (unique per call)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATNAM IS
'Characteristic name (target value)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIScheduleChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIScheduleChar ADD (
      CONSTRAINT SAPT_ZSOIScheduleChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIScheduleChar_BI
BEFORE  INSERT ON SAPT_ZSOIScheduleChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIScheduleChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIScheduleChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIScheduleChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIScheduleChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIScheduleChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIScheduleChar
                         ON SAPT_ZSOIScheduleChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIScheduleChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIScheduleChar
                         ON SAPT_ZSOIScheduleChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIScheduleText ====================
prompt SAPT_ZSOIScheduleText ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIScheduleText'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIScheduleText(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,UPOSNR      VARCHAR2(8)
       ,TEXTOBJECT      VARCHAR2(10)
       ,TEXTNAME      VARCHAR2(70)
       ,TEXTID      VARCHAR2(10)
       ,TEXTLANGUAGE      VARCHAR2(2)
       ,TEXTFORMAT      VARCHAR2(3)
       ,TEXTLINE      VARCHAR2(132)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIScheduleText.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIScheduleText IS
'Sales order item schedule free text'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.UPOSNR IS
'Sales order item schedule number  (unique per call)'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTOBJECT IS
'Object used with the text'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTNAME IS
'Text-Name'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTID IS
'Text-ID'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTLANGUAGE IS
'Language code'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTFORMAT IS
'Format value for LINK = HY , for TEXT any value or NULL'
/
COMMENT ON COLUMN SAPT_ZSOIScheduleText.TEXTLINE IS
'Textline - free text or complete link  with path to a file'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIScheduleText_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIScheduleText ADD (
      CONSTRAINT SAPT_ZSOIScheduleText_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIScheduleText_BI
BEFORE  INSERT ON SAPT_ZSOIScheduleText
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIScheduleText')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIScheduleText'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIScheduleText')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIScheduleText')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIScheduleText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIScheduleText
                         ON SAPT_ZSOIScheduleText(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIScheduleText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIScheduleText
                         ON SAPT_ZSOIScheduleText(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSOIText ====================
prompt SAPT_ZSOIText ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSOIText'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSOIText(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,POSNR      VARCHAR2(8)
       ,TEXTOBJECT      VARCHAR2(10)
       ,TEXTNAME      VARCHAR2(70)
       ,TEXTID      VARCHAR2(10)
       ,TEXTLANGUAGE      VARCHAR2(2)
       ,TEXTFORMAT      VARCHAR2(3)
       ,TEXTLINE      VARCHAR2(132)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSOIText.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIText.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIText.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIText.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSOIText.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSOIText.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSOIText.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSOIText.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIText.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSOIText.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSOIText IS
'Sales order item free text'
/
COMMENT ON COLUMN SAPT_ZSOIText.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIText.POSNR IS
'Contract/order position number related to sales order number'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTOBJECT IS
'Object used with the text'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTNAME IS
'Text-Name'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTID IS
'Text-ID'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTLANGUAGE IS
'Language code'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTFORMAT IS
'Format value for LINK = HY , for TEXT any value or NULL'
/
COMMENT ON COLUMN SAPT_ZSOIText.TEXTLINE IS
'Textline - free text or complete link  with path to a file'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSOIText_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSOIText ADD (
      CONSTRAINT SAPT_ZSOIText_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSOIText_BI
BEFORE  INSERT ON SAPT_ZSOIText
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIText')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSOIText'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSOIText')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSOIText')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSOIText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSOIText
                         ON SAPT_ZSOIText(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSOIText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSOIText
                         ON SAPT_ZSOIText(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSalesOrdChar ====================
prompt SAPT_ZSalesOrdChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSalesOrdChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSalesOrdChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(200)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSalesOrdChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSalesOrdChar IS
'Sales order characteristics'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATNAM IS
'Characteristic name (target value)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZSalesOrdChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSalesOrdChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSalesOrdChar ADD (
      CONSTRAINT SAPT_ZSalesOrdChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSalesOrdChar_BI
BEFORE  INSERT ON SAPT_ZSalesOrdChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSalesOrdChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSalesOrdChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSalesOrdChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSalesOrdChar
                         ON SAPT_ZSalesOrdChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSalesOrdChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSalesOrdChar
                         ON SAPT_ZSalesOrdChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZSalesOrdText ====================
prompt SAPT_ZSalesOrdText ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZSalesOrdText'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZSalesOrdText(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,VBELN      VARCHAR2(10)
       ,TEXTOBJECT      VARCHAR2(10)
       ,TEXTNAME      VARCHAR2(70)
       ,TEXTID      VARCHAR2(10)
       ,TEXTLANGUAGE      VARCHAR2(2)
       ,TEXTFORMAT      VARCHAR2(3)
       ,TEXTLINE      VARCHAR2(132)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZSalesOrdText.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZSalesOrdText IS
'Sales order free text l'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.VBELN IS
'Contract/client order/ sales order number'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTOBJECT IS
'Object used with the text'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTNAME IS
'Text-Name'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTID IS
'Text-ID'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTLANGUAGE IS
'Language code'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTFORMAT IS
'Format value for LINK = HY , for TEXT any value or NULL'
/
COMMENT ON COLUMN SAPT_ZSalesOrdText.TEXTLINE IS
'Textline - free text or complete link  with path to a file'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZSalesOrdText_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZSalesOrdText ADD (
      CONSTRAINT SAPT_ZSalesOrdText_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZSalesOrdText_BI
BEFORE  INSERT ON SAPT_ZSalesOrdText
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdText')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZSalesOrdText'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZSalesOrdText')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZSalesOrdText')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZSalesOrdText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZSalesOrdText
                         ON SAPT_ZSalesOrdText(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZSalesOrdText'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZSalesOrdText
                         ON SAPT_ZSalesOrdText(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_CoilReturnRcv ====================
prompt SAPT_CoilReturnRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_CoilReturnRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_CoilReturnRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountAnnounceItems      NUMBER
       ,CountMatBatchChars      NUMBER
       ,CountDefects      NUMBER
       ,CountMatAnalysis      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_CoilReturnRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_CoilReturnRcv IS
'Material announcement data from SAP'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.CountAnnounceItems IS
'count for AnnounceItems items'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.CountMatBatchChars IS
'count for MatBatchChars items'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.CountDefects IS
'count for Defects items'
/
COMMENT ON COLUMN SAPT_CoilReturnRcv.CountMatAnalysis IS
'count for MatAnalysis items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_CoilReturnRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_CoilReturnRcv ADD (
      CONSTRAINT SAPT_CoilReturnRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_CoilReturnRcv_BI
BEFORE  INSERT ON SAPT_CoilReturnRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilReturnRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_CoilReturnRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilReturnRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_CoilReturnRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_CoilReturnRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_CoilReturnRcv
                         ON SAPT_CoilReturnRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_CoilReturnRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_CoilReturnRcv
                         ON SAPT_CoilReturnRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZMatAnnounceItem ====================
prompt SAPT_ZMatAnnounceItem ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZMatAnnounceItem'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZMatAnnounceItem(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MOVE_TYPE      VARCHAR2(3)
       ,MATERIAL      VARCHAR2(18)
       ,BATCH      VARCHAR2(10)
       ,PLANT      VARCHAR2(4)
       ,STGE_LOC      VARCHAR2(4)
       ,STCK_TYPE      VARCHAR2(1)
       ,SPEC_STOCK      VARCHAR2(1)
       ,MATERIAL_TYPE      VARCHAR2(4)
       ,CUSTOMER      VARCHAR2(10)
       ,SALES_ORDER      VARCHAR2(10)
       ,SALES_ORDER_ITEM      VARCHAR2(6)
       ,VENDOR      VARCHAR2(10)
       ,PURCH_ORDER_NUMBER      VARCHAR2(10)
       ,PURCH_ORDER_ITEM      VARCHAR2(6)
       ,QUANTITY      NUMBER
       ,BASE_UOM      VARCHAR2(20)
       ,SHIPPING_DATE      VARCHAR2(10)
       ,SHIPPING_TIME      VARCHAR2(8)
       ,PLANNED_ARRIVAL_DATE      VARCHAR2(10)
       ,DELIVERYNUMBER      VARCHAR2(10)
       ,DELIVERYITEM      VARCHAR2(6)
       ,ORDER_NUMBER      VARCHAR2(12)
       ,OPERATION_NUMBER      VARCHAR2(4)
       ,MEANSOFTRANSPORT      VARCHAR2(20)
       ,MEANSOFTRANSPTYPE      VARCHAR2(12)
       ,PSIFIELD      VARCHAR2(20)
       ,PSIROW      VARCHAR2(10)
       ,PSISLOT      VARCHAR2(10)
       ,PSILAYERNR      NUMBER
       ,PSILAYERFROMBOTTOM      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZMatAnnounceItem.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZMatAnnounceItem IS
'Material announced details'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.MOVE_TYPE IS
'Move type'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.MATERIAL IS
'Material number'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.BATCH IS
'Batch'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.STGE_LOC IS
'Storage location'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.STCK_TYPE IS
'Stock type, e.g. B = blocked, Q= quality, F= free stock'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SPEC_STOCK IS
'Special stock e.g. K = vendor consignment , W= customer consignment stock'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.MATERIAL_TYPE IS
'Material Type'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.CUSTOMER IS
'customer number if applicable'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SALES_ORDER IS
'Sales order'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SALES_ORDER_ITEM IS
'Sales order item'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.VENDOR IS
'Vendor'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PURCH_ORDER_NUMBER IS
'Purchasing order'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PURCH_ORDER_ITEM IS
'Purchasing order item'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.QUANTITY IS
'Quantity'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.BASE_UOM IS
'Base unit'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SHIPPING_DATE IS
'Shipping date'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.SHIPPING_TIME IS
'Shipping time'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PLANNED_ARRIVAL_DATE IS
'Expected arrival date e.g. Delivery date of the Purchase Order  in SAP'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.DELIVERYNUMBER IS
'Delivery number'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.DELIVERYITEM IS
'Delivery item'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.ORDER_NUMBER IS
'Optionally: SAP Order number for allocation'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.OPERATION_NUMBER IS
'Optionally: SAP Operation number for allocation'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.MEANSOFTRANSPORT IS
'Optionally: means of transport identification e.g. license plate ID , wagon number'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.MEANSOFTRANSPTYPE IS
'Optionally: type of the means of transport e.g. TRUCK, TRAILER, WAGON, RAIL'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PSIFIELD IS
'Optionally: PSI yard layout reference to the storage field'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PSIROW IS
'Optionally: PSI yard layout reference to the row in a storage field'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PSISLOT IS
'Optionally: PSI yard Layout reference to the slot of a piece in a row of a field'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PSILAYERNR IS
'Optionally:PSI layer of a piece of material within a yard/location, counted from the bottom. If not existent, then 0.'
/
COMMENT ON COLUMN SAPT_ZMatAnnounceItem.PSILAYERFROMBOTTOM IS
'Optionally: PSI layer of a piece in the pile, counted from the bottom (position from bottom)'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZMatAnnounceItem_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZMatAnnounceItem ADD (
      CONSTRAINT SAPT_ZMatAnnounceItem_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZMatAnnounceItem_BI
BEFORE  INSERT ON SAPT_ZMatAnnounceItem
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatAnnounceItem')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZMatAnnounceItem'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatAnnounceItem')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZMatAnnounceItem')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZMatAnnounceItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZMatAnnounceItem
                         ON SAPT_ZMatAnnounceItem(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZMatAnnounceItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZMatAnnounceItem
                         ON SAPT_ZMatAnnounceItem(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZMatBatchChar ====================
prompt SAPT_ZMatBatchChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZMatBatchChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZMatBatchChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MATERIAL      VARCHAR2(18)
       ,BATCH      VARCHAR2(10)
       ,DELIVERYNUMBER      VARCHAR2(10)
       ,DELIVERYITEM      VARCHAR2(6)
       ,PLANT      VARCHAR2(4)
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(30)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZMatBatchChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZMatBatchChar IS
'Batch characteristics  for material announced'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.DELIVERYNUMBER IS
'Delivery number'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.DELIVERYITEM IS
'Delivery item'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATNAM IS
'Characteristic name'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZMatBatchChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZMatBatchChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZMatBatchChar ADD (
      CONSTRAINT SAPT_ZMatBatchChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZMatBatchChar_BI
BEFORE  INSERT ON SAPT_ZMatBatchChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatBatchChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZMatBatchChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatBatchChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZMatBatchChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZMatBatchChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZMatBatchChar
                         ON SAPT_ZMatBatchChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZMatBatchChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZMatBatchChar
                         ON SAPT_ZMatBatchChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZDefect ====================
prompt SAPT_ZDefect ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZDefect'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZDefect(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MATERIAL      VARCHAR2(18)
       ,BATCH      VARCHAR2(10)
       ,PLANT      VARCHAR2(4)
       ,COUNT_DEFECT      NUMBER
       ,FEKAT      VARCHAR2(1)
       ,FEGRP      VARCHAR2(8)
       ,FECOD      VARCHAR2(4)
       ,DEFECTVAL      VARCHAR2(4)
       ,XPOS_START      NUMBER
       ,XPOS_END      NUMBER
       ,YPOS_START      NUMBER
       ,YPOS_END      NUMBER
       ,REMARK      VARCHAR2(250)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZDefect.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefect.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefect.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefect.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefect.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZDefect.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZDefect.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZDefect.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefect.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefect.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZDefect IS
'Material defects'
/
COMMENT ON COLUMN SAPT_ZDefect.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZDefect.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZDefect.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZDefect.COUNT_DEFECT IS
'Number of  defects to defect identification'
/
COMMENT ON COLUMN SAPT_ZDefect.FEKAT IS
'Defect catalog type for material problem'
/
COMMENT ON COLUMN SAPT_ZDefect.FEGRP IS
'Defect code group - for  material problem'
/
COMMENT ON COLUMN SAPT_ZDefect.FECOD IS
'Defect problem code'
/
COMMENT ON COLUMN SAPT_ZDefect.DEFECTVAL IS
'Defect valuation, value e.g. 04=serious, 03=normal, 02=slight, 01=tiny'
/
COMMENT ON COLUMN SAPT_ZDefect.XPOS_START IS
'Defect location start position  to length'
/
COMMENT ON COLUMN SAPT_ZDefect.XPOS_END IS
'Defect location end position  to length'
/
COMMENT ON COLUMN SAPT_ZDefect.YPOS_START IS
'Defect location start position  to width'
/
COMMENT ON COLUMN SAPT_ZDefect.YPOS_END IS
'Defect location end position  to width'
/
COMMENT ON COLUMN SAPT_ZDefect.REMARK IS
'Free information to the defect (optionally)'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZDefect_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZDefect ADD (
      CONSTRAINT SAPT_ZDefect_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZDefect_BI
BEFORE  INSERT ON SAPT_ZDefect
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefect')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZDefect'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefect')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZDefect')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZDefect'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZDefect
                         ON SAPT_ZDefect(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZDefect'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZDefect
                         ON SAPT_ZDefect(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZMatAnalysis ====================
prompt SAPT_ZMatAnalysis ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZMatAnalysis'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZMatAnalysis(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MATERIAL      VARCHAR2(18)
       ,BATCH      VARCHAR2(10)
       ,PLANT      VARCHAR2(4)
       ,vElement      VARCHAR2(30)
       ,VALMAX      NUMBER
       ,VALAIM      NUMBER
       ,VALMIN      NUMBER
       ,VALAVG      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZMatAnalysis.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZMatAnalysis IS
'Analysis chemical elements data for material units'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.vElement IS
'Chemical element name e.g. the symbol of the Periodic Table of the Elements'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.VALMAX IS
'Maximum value'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.VALAIM IS
'Target value'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.VALMIN IS
'Minimum value'
/
COMMENT ON COLUMN SAPT_ZMatAnalysis.VALAVG IS
'Average value'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZMatAnalysis_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZMatAnalysis ADD (
      CONSTRAINT SAPT_ZMatAnalysis_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZMatAnalysis_BI
BEFORE  INSERT ON SAPT_ZMatAnalysis
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatAnalysis')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZMatAnalysis'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZMatAnalysis')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZMatAnalysis')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZMatAnalysis'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZMatAnalysis
                         ON SAPT_ZMatAnalysis(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZMatAnalysis'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZMatAnalysis
                         ON SAPT_ZMatAnalysis(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_LocationChangeRcv ====================
prompt SAPT_LocationChangeRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_LocationChangeRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_LocationChangeRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_LocationChangeRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_LocationChangeRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_LocationChangeRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_LocationChangeRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_LocationChangeRcv ADD (
      CONSTRAINT SAPT_LocationChangeRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_LocationChangeRcv_BI
BEFORE  INSERT ON SAPT_LocationChangeRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_LocationChangeRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_LocationChangeRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_LocationChangeRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_LocationChangeRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_LocationChangeRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_LocationChangeRcv
                         ON SAPT_LocationChangeRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_LocationChangeRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_LocationChangeRcv
                         ON SAPT_LocationChangeRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZGMItem ====================
prompt SAPT_ZGMItem ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZGMItem'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZGMItem(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MATERIAL      VARCHAR2(18)
       ,PLANT      VARCHAR2(4)
       ,STGE_LOC      VARCHAR2(4)
       ,BATCH      VARCHAR2(10)
       ,MOVE_TYPE      VARCHAR2(3)
       ,STCK_TYPE      VARCHAR2(1)
       ,SPEC_STOCK      VARCHAR2(1)
       ,VENDOR      VARCHAR2(10)
       ,CUSTOMER      VARCHAR2(10)
       ,SALES_ORD      VARCHAR2(10)
       ,S_ORD_ITEM      VARCHAR2(6)
       ,VAL_TYPE      VARCHAR2(10)
       ,PO_NUMBER      VARCHAR2(10)
       ,PO_ITEM      VARCHAR2(6)
       ,NO_MORE_GR      VARCHAR2(1)
       ,ITEM_TEXT      VARCHAR2(50)
       ,COSTCENTER      VARCHAR2(10)
       ,ORDERID      VARCHAR2(12)
       ,RESERV_NO      VARCHAR2(10)
       ,RES_ITEM      VARCHAR2(4)
       ,MOVE_MAT      VARCHAR2(18)
       ,MOVE_PLANT      VARCHAR2(4)
       ,MOVE_STLOC      VARCHAR2(4)
       ,MOVE_BATCH      VARCHAR2(10)
       ,MOVE_VAL_TYPE      VARCHAR2(10)
       ,MVT_IND      VARCHAR2(1)
       ,MOVE_REAS      VARCHAR2(4)
       ,REF_DATE      VARCHAR2(10)
       ,ACTIVITY      VARCHAR2(4)
       ,PROD_DATE      VARCHAR2(10)
       ,DELIV_NUMB_TO_SEARCH      VARCHAR2(10)
       ,DELIV_ITEM_TO_SEARCH      VARCHAR2(6)
       ,VENDRBATCH      VARCHAR2(15)
       ,SU_PL_STCK_1      NUMBER
       ,ST_UN_QTYY_1_ISO      VARCHAR2(3)
       ,LINE_ID      VARCHAR2(10)
       ,QUANTITY      NUMBER
       ,BASE_UOM      VARCHAR2(20)
       ,BOLNR      VARCHAR2(18)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZGMItem.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZGMItem.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZGMItem.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZGMItem.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZGMItem.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZGMItem.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZGMItem.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZGMItem.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZGMItem.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZGMItem.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZGMItem IS
'Goods movement data to and from SAP  (selected items of SAP BAPI2017_GM_ITEM_CREATE)'
/
COMMENT ON COLUMN SAPT_ZGMItem.MATERIAL IS
'Material number'
/
COMMENT ON COLUMN SAPT_ZGMItem.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZGMItem.STGE_LOC IS
'Storage location'
/
COMMENT ON COLUMN SAPT_ZGMItem.BATCH IS
'Batch'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_TYPE IS
'Movement  type'
/
COMMENT ON COLUMN SAPT_ZGMItem.STCK_TYPE IS
'Stock type, e.g. B = blocked, Q= quality, F= free stock'
/
COMMENT ON COLUMN SAPT_ZGMItem.SPEC_STOCK IS
'Special stock e.g. K = vendor consignment , W= customer consignment stock'
/
COMMENT ON COLUMN SAPT_ZGMItem.VENDOR IS
'Vendor'
/
COMMENT ON COLUMN SAPT_ZGMItem.CUSTOMER IS
'Customer'
/
COMMENT ON COLUMN SAPT_ZGMItem.SALES_ORD IS
'Sales order'
/
COMMENT ON COLUMN SAPT_ZGMItem.S_ORD_ITEM IS
'Sales order item'
/
COMMENT ON COLUMN SAPT_ZGMItem.VAL_TYPE IS
'Valuation Type'
/
COMMENT ON COLUMN SAPT_ZGMItem.PO_NUMBER IS
'Purchasing order'
/
COMMENT ON COLUMN SAPT_ZGMItem.PO_ITEM IS
'Purchasing order item'
/
COMMENT ON COLUMN SAPT_ZGMItem.NO_MORE_GR IS
'no more goods receipt'
/
COMMENT ON COLUMN SAPT_ZGMItem.ITEM_TEXT IS
'Text of GM'
/
COMMENT ON COLUMN SAPT_ZGMItem.COSTCENTER IS
'Cost Center'
/
COMMENT ON COLUMN SAPT_ZGMItem.ORDERID IS
'Order number'
/
COMMENT ON COLUMN SAPT_ZGMItem.RESERV_NO IS
'Reservation number'
/
COMMENT ON COLUMN SAPT_ZGMItem.RES_ITEM IS
'Reservation item'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_MAT IS
'Target material number'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_PLANT IS
'Target plant'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_STLOC IS
'Target storage location'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_BATCH IS
'Target batch'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_VAL_TYPE IS
'valuation type of transfer batch'
/
COMMENT ON COLUMN SAPT_ZGMItem.MVT_IND IS
'Movement indicator e.g. F for goods receipt'
/
COMMENT ON COLUMN SAPT_ZGMItem.MOVE_REAS IS
'Movement reason'
/
COMMENT ON COLUMN SAPT_ZGMItem.REF_DATE IS
'Reference date'
/
COMMENT ON COLUMN SAPT_ZGMItem.ACTIVITY IS
'Operation/Activity Number (VORNR)'
/
COMMENT ON COLUMN SAPT_ZGMItem.PROD_DATE IS
'Production date'
/
COMMENT ON COLUMN SAPT_ZGMItem.DELIV_NUMB_TO_SEARCH IS
'Delivery number'
/
COMMENT ON COLUMN SAPT_ZGMItem.DELIV_ITEM_TO_SEARCH IS
'Delivery item'
/
COMMENT ON COLUMN SAPT_ZGMItem.VENDRBATCH IS
'Vendor batch number'
/
COMMENT ON COLUMN SAPT_ZGMItem.SU_PL_STCK_1 IS
'Number of storage units to be placed Into storage'
/
COMMENT ON COLUMN SAPT_ZGMItem.ST_UN_QTYY_1_ISO IS
'ISO code for unit of measurement'
/
COMMENT ON COLUMN SAPT_ZGMItem.LINE_ID IS
'Line ID production'
/
COMMENT ON COLUMN SAPT_ZGMItem.QUANTITY IS
'Quantity'
/
COMMENT ON COLUMN SAPT_ZGMItem.BASE_UOM IS
'Base unit of measurement for quantity'
/
COMMENT ON COLUMN SAPT_ZGMItem.BOLNR IS
'Bill of lading number'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZGMItem_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZGMItem ADD (
      CONSTRAINT SAPT_ZGMItem_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZGMItem_BI
BEFORE  INSERT ON SAPT_ZGMItem
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZGMItem')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZGMItem'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZGMItem')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZGMItem')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZGMItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZGMItem
                         ON SAPT_ZGMItem(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZGMItem'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZGMItem
                         ON SAPT_ZGMItem(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZBatchChar ====================
prompt SAPT_ZBatchChar ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZBatchChar'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZBatchChar(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,MATERIAL      VARCHAR2(18)
       ,BATCH      VARCHAR2(10)
       ,PLANT      VARCHAR2(4)
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(200)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
       ,UNIT      VARCHAR2(20)
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_ZBatchChar.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZBatchChar.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZBatchChar.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZBatchChar.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZBatchChar.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZBatchChar.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZBatchChar.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZBatchChar.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZBatchChar.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZBatchChar IS
'Batch characteristics'
/
COMMENT ON COLUMN SAPT_ZBatchChar.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZBatchChar.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZBatchChar.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATNAM IS
'Characteristic name'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZBatchChar.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZBatchChar.UNIT IS
'Unit'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZBatchChar_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZBatchChar ADD (
      CONSTRAINT SAPT_ZBatchChar_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZBatchChar_BI
BEFORE  INSERT ON SAPT_ZBatchChar
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZBatchChar')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZBatchChar'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZBatchChar')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZBatchChar')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZBatchChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZBatchChar
                         ON SAPT_ZBatchChar(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZBatchChar'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZBatchChar
                         ON SAPT_ZBatchChar(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_SOAssignRcv ====================
prompt SAPT_SOAssignRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_SOAssignRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_SOAssignRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_SOAssignRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_SOAssignRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_SOAssignRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_SOAssignRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_SOAssignRcv ADD (
      CONSTRAINT SAPT_SOAssignRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_SOAssignRcv_BI
BEFORE  INSERT ON SAPT_SOAssignRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_SOAssignRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_SOAssignRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_SOAssignRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_SOAssignRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_SOAssignRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_SOAssignRcv
                         ON SAPT_SOAssignRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_SOAssignRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_SOAssignRcv
                         ON SAPT_SOAssignRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_PrintRequestRcv ====================
prompt SAPT_PrintRequestRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_PrintRequestRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_PrintRequestRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_PrintRequestRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_PrintRequestRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_PrintRequestRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_PrintRequestRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_PrintRequestRcv ADD (
      CONSTRAINT SAPT_PrintRequestRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_PrintRequestRcv_BI
BEFORE  INSERT ON SAPT_PrintRequestRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_PrintRequestRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_PrintRequestRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_PrintRequestRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_PrintRequestRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_PrintRequestRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_PrintRequestRcv
                         ON SAPT_PrintRequestRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_PrintRequestRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_PrintRequestRcv
                         ON SAPT_PrintRequestRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_StockOwnerChgRcv ====================
prompt SAPT_StockOwnerChgRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_StockOwnerChgRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_StockOwnerChgRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_StockOwnerChgRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_StockOwnerChgRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_StockOwnerChgRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_StockOwnerChgRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_StockOwnerChgRcv ADD (
      CONSTRAINT SAPT_StockOwnerChgRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_StockOwnerChgRcv_BI
BEFORE  INSERT ON SAPT_StockOwnerChgRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_StockOwnerChgRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_StockOwnerChgRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_StockOwnerChgRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_StockOwnerChgRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_StockOwnerChgRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_StockOwnerChgRcv
                         ON SAPT_StockOwnerChgRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_StockOwnerChgRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_StockOwnerChgRcv
                         ON SAPT_StockOwnerChgRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_CoilLoadStatusRcv ====================
prompt SAPT_CoilLoadStatusRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_CoilLoadStatusRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_CoilLoadStatusRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_CoilLoadStatusRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_CoilLoadStatusRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_CoilLoadStatusRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_CoilLoadStatusRcv ADD (
      CONSTRAINT SAPT_CoilLoadStatusRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_CoilLoadStatusRcv_BI
BEFORE  INSERT ON SAPT_CoilLoadStatusRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilLoadStatusRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_CoilLoadStatusRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilLoadStatusRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_CoilLoadStatusRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_CoilLoadStatusRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_CoilLoadStatusRcv
                         ON SAPT_CoilLoadStatusRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_CoilLoadStatusRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_CoilLoadStatusRcv
                         ON SAPT_CoilLoadStatusRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_CoilShipmentRcv ====================
prompt SAPT_CoilShipmentRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_CoilShipmentRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_CoilShipmentRcv(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_CoilShipmentRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_CoilShipmentRcv IS
'Goods movement data from SAP'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_CoilShipmentRcv.CountBatchChars IS
'count for BatchChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_CoilShipmentRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_CoilShipmentRcv ADD (
      CONSTRAINT SAPT_CoilShipmentRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_CoilShipmentRcv_BI
BEFORE  INSERT ON SAPT_CoilShipmentRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilShipmentRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_CoilShipmentRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilShipmentRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_CoilShipmentRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_CoilShipmentRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_CoilShipmentRcv
                         ON SAPT_CoilShipmentRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_CoilShipmentRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_CoilShipmentRcv
                         ON SAPT_CoilShipmentRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_CoilStatusSnd ====================
prompt SAPT_CoilStatusSnd ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_CoilStatusSnd'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_CoilStatusSnd(
        SIBBID        NUMBER
       ,TlgMsgId      VARCHAR2(20)
       ,TlgEnqDate    DATE
       ,ControlId     NUMBER
       ,GM_CODE      VARCHAR2(10)
       ,PSTNG_DATE      VARCHAR2(10)
       ,DOC_DATE      VARCHAR2(10)
       ,MATERIALDOCUMENT      VARCHAR2(10)
       ,MATDOCUMENTYEAR      VARCHAR2(4)
       ,CountGMItems      NUMBER
       ,CountBatchChars      NUMBER
       ,CountDefects      NUMBER
       ,USERIDCREATED VARCHAR2(32)
       ,DTCREATED     DATE
       ,USERIDUPDATED VARCHAR2(32)
       ,DTUPDATED     DATE
       ,DTARCHIVED    DATE
       ,UPDATECOUNTER NUMBER(8,0)
       )';

  END IF;
END;
/

COMMENT ON COLUMN SAPT_CoilStatusSnd.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_CoilStatusSnd IS
'Goods movement create sent  to SAP'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.GM_CODE IS
'goods movement code'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.PSTNG_DATE IS
'Posting date'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.DOC_DATE IS
'Document date'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.MATERIALDOCUMENT IS
'material document identification'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.MATDOCUMENTYEAR IS
'material document year'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.CountGMItems IS
'count for GMItems items'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.CountBatchChars IS
'count for BatchChars items'
/
COMMENT ON COLUMN SAPT_CoilStatusSnd.CountDefects IS
'count for Defects items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_CoilStatusSnd_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_CoilStatusSnd ADD (
      CONSTRAINT SAPT_CoilStatusSnd_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_CoilStatusSnd_BI
BEFORE  INSERT ON SAPT_CoilStatusSnd
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilStatusSnd')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_CoilStatusSnd'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_CoilStatusSnd')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_CoilStatusSnd')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'apatra'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_CoilStatusSnd'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_CoilStatusSnd
                         ON SAPT_CoilStatusSnd(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_CoilStatusSnd'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_CoilStatusSnd
                         ON SAPT_CoilStatusSnd(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/
-- =========================================================================
BEGIN kmpSIBBTools.addGeneratedTablesToDDCore(pi_DDSYSTEM => 'SAP'); END;
/
-- =========================================================================
COMMIT;
BEGIN NULL; END;
/
