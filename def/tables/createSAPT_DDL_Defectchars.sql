-- ==================== SAPT_ZDefectRcv ====================
prompt SAPT_ZDefectRcv ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZDefectRcv'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZDefectRcv(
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
       ,CountDefectChars      NUMBER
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

COMMENT ON COLUMN SAPT_ZDefectRcv.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZDefectRcv IS
'Material defects'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.COUNT_DEFECT IS
'Number of  defects to defect identification'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.FEKAT IS
'Defect catalog type for material problem'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.FEGRP IS
'Defect code group - for  material problem'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.FECOD IS
'Defect problem code'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.DEFECTVAL IS
'Defect valuation, value e.g. 04=serious, 03=normal, 02=slight, 01=tiny'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.XPOS_START IS
'Defect location start position  to length'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.XPOS_END IS
'Defect location end position  to length'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.YPOS_START IS
'Defect location start position  to width'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.YPOS_END IS
'Defect location end position  to width'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.REMARK IS
'Free information to the defect (optionally)'
/
COMMENT ON COLUMN SAPT_ZDefectRcv.CountDefectChars IS
'count for DefectChars items'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZDefectRcv_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZDefectRcv ADD (
      CONSTRAINT SAPT_ZDefectRcv_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZDefectRcv_BI
BEFORE  INSERT ON SAPT_ZDefectRcv
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefectRcv')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZDefectRcv'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefectRcv')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZDefectRcv')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'zxu'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZDefectRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZDefectRcv
                         ON SAPT_ZDefectRcv(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZDefectRcv'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZDefectRcv
                         ON SAPT_ZDefectRcv(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/

-- ==================== SAPT_ZDefectChars ====================
prompt SAPT_ZDefectChars ...

BEGIN
  IF NOT gloTools.tableExists(UPPER('SAPT_ZDefectChars'))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE SAPT_ZDefectChars(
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
       ,ATNAM      VARCHAR2(30)
       ,ATWRT      VARCHAR2(30)
       ,ATWTB      VARCHAR2(30)
       ,ATNUM      NUMBER
       ,ATFLV      NUMBER
       ,ATFLB      NUMBER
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

COMMENT ON COLUMN SAPT_ZDefectChars.USERIDCREATED IS
 'originator of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectChars.DTCREATED IS
 'creation date of the data record, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectChars.USERIDUPDATED IS
 'username reponsible for change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectChars.DTUPDATED IS
 'date of last change, generally administrated by trigger'
/
COMMENT ON COLUMN SAPT_ZDefectChars.DTARCHIVED IS
 'given time for archival storage'
/
COMMENT ON COLUMN SAPT_ZDefectChars.UPDATECOUNTER IS
 'update-counter for optimistic locking'
/
COMMENT ON COLUMN SAPT_ZDefectChars.SIBBID IS
'artificial key generated from sequence no SIBBID_SQ'
/
COMMENT ON COLUMN SAPT_ZDefectChars.TlgMsgId IS
'telegram MsgId used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefectChars.TlgEnqDate IS
'telegram eqeue date used in TCQ'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ControlId IS
'ControlId is reference to table ERP_CONTROL'
/
COMMENT ON TABLE SAPT_ZDefectChars IS
'Material defects'
/
COMMENT ON COLUMN SAPT_ZDefectChars.MATERIAL IS
'Material master number'
/
COMMENT ON COLUMN SAPT_ZDefectChars.BATCH IS
'Batch number'
/
COMMENT ON COLUMN SAPT_ZDefectChars.PLANT IS
'Plant'
/
COMMENT ON COLUMN SAPT_ZDefectChars.COUNT_DEFECT IS
'Number of  defects to defect identification'
/
COMMENT ON COLUMN SAPT_ZDefectChars.FEKAT IS
'Defect catalog type for material problem'
/
COMMENT ON COLUMN SAPT_ZDefectChars.FEGRP IS
'Defect code group - for  material problem'
/
COMMENT ON COLUMN SAPT_ZDefectChars.FECOD IS
'Defect problem code'
/
COMMENT ON COLUMN SAPT_ZDefectChars.DEFECTVAL IS
'Defect valuation, value e.g. 04=serious, 03=normal, 02=slight, 01=tiny'
/
COMMENT ON COLUMN SAPT_ZDefectChars.XPOS_START IS
'Defect location start position  to length'
/
COMMENT ON COLUMN SAPT_ZDefectChars.XPOS_END IS
'Defect location end position  to length'
/
COMMENT ON COLUMN SAPT_ZDefectChars.YPOS_START IS
'Defect location start position  to width'
/
COMMENT ON COLUMN SAPT_ZDefectChars.YPOS_END IS
'Defect location end position  to width'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATNAM IS
'Characteristic name'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATWRT IS
'Characteristic value  (alphanumeric only)'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATWTB IS
'Characteristic value description (for information)'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATNUM IS
'Characteristic value  (numeric only)'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATFLV IS
'Range from (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZDefectChars.ATFLB IS
'Range to (floating point value) - NULL if ATNUM or ATWRT is used'
/
COMMENT ON COLUMN SAPT_ZDefectChars.REMARK IS
'Free information to the defect (optionally)'
/
-- set primary key
BEGIN
  IF NOT gloSIBBTools.constraintExists(UPPER('SAPT_ZDefectChars_PK')) THEN
    EXECUTE IMMEDIATE 'ALTER TABLE SAPT_ZDefectChars ADD (
      CONSTRAINT SAPT_ZDefectChars_PK
      PRIMARY KEY ( SIBBID )
      NOT DEFERRABLE
      USING INDEX
      )';

  END IF;
END;
/

-- trigger _BI (before insert) for SIBBID
CREATE OR REPLACE TRIGGER SAPT_ZDefectChars_BI
BEFORE  INSERT ON SAPT_ZDefectChars
FOR EACH ROW
BEGIN
  IF INSERTING AND :new.SIBBID IS NULL THEN
    SELECT SIBBID_SQ.nextVal INTO :new.SIBBID FROM dual ;
  END IF;
END;
/
-- generate STAMP trigger
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefectChars')) THEN
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER('SAPT_ZDefectChars'));
  END IF;
END;
/
-- generate tab package
BEGIN
  IF gloTools.tableExists(UPPER('SAPT_ZDefectChars')) THEN
    gloGen.genPack2Db (
           pi_ObjName      => UPPER('SAPT_ZDefectChars')
          ,pi_ProcName     => NULL
          ,pi_UserInitials => 'zxu'
          ,pi_Addons       => NULL);
  END IF;
END;
/
-- basic indices
BEGIN
  IF NOT gloTools.objectExists (UPPER('C_SAPT_ZDefectChars'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX C_SAPT_ZDefectChars
                         ON SAPT_ZDefectChars(ControlId ASC)';
  END IF;
  IF NOT gloTools.objectExists (UPPER('T_SAPT_ZDefectChars'), 'INDEX') THEN
    EXECUTE IMMEDIATE 'CREATE INDEX T_SAPT_ZDefectChars
                         ON SAPT_ZDefectChars(TlgMsgId ASC, TlgEnqDate ASC)';
  END IF;
END;
/
