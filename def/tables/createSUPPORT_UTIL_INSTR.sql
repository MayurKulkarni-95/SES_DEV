CREATE TABLE SUPPORT_UTIL_INSTR(	
  SUPPORT_UTIL_INSTR_ID         NUMBER
 ,SUPPORT_UTIL_INSTR_SHORT_DESC VARCHAR2(100 CHAR)
 ,SUPPORT_UTIL_INSTR_LONG_DESC  VARCHAR2(500 CHAR)
 ,SUPPORT_UTIL_EMAIL_ADDR_TEXT  VARCHAR2(500 CHAR)
 ,PRE_TABLE_TEXT                VARCHAR2(4000 CHAR)
 ,POST_TABLE_TEXT               VARCHAR2(4000 CHAR)
 ,EMAIL_SUBJECT_TEXT            VARCHAR2(100 CHAR)
 ,QUERY_TEXT                    VARCHAR2(4000 CHAR)
 ,ACTV_FLG                      VARCHAR2(1 CHAR)
 ,GLO_TIMER_NAME                VARCHAR2(20 CHAR)
 ,ERSTELLER                     VARCHAR2(32 CHAR)
 ,ERSTELLDATUM                  DATE
 ,AENDERER                      VARCHAR2(32 CHAR)
 ,AENDDATUM                     DATE
 ,ARCHIVDATUM                   DATE
 ,CONSTRAINT PK_SUPPORT_UTIL_INSTR PRIMARY KEY (SUPPORT_UTIL_INSTR_ID)
 ,CONSTRAINT ACTIVE_FLAG_CHECK CHECK (ACTV_FLG IN ('Y', 'N')) ENABLE);

COMMENT ON COLUMN SUPPORT_UTIL_INSTR.SUPPORT_UTIL_INSTR_ID         IS 'Table''s unique identifier';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.SUPPORT_UTIL_INSTR_SHORT_DESC IS 'Short description';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.SUPPORT_UTIL_INSTR_LONG_DESC  IS 'Long description';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.SUPPORT_UTIL_EMAIL_ADDR_TEXT  IS 'Recipient email addresses, seperated by '';''';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.PRE_TABLE_TEXT                IS 'Text that will be displayed in the email before the query results';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.POST_TABLE_TEXT               IS 'Text that will be displayed in the email after the query results';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.EMAIL_SUBJECT_TEXT            IS 'The subject line of the email';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.QUERY_TEXT                    IS 'The query for information to be displayed in table format, NOTE: cannot end with '';''';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.ACTV_FLG                      IS 'Determines if this utility check is active ''Y'' or ''N''';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.GLO_TIMER_NAME                IS 'Name of associated GLO_TIMER that the report will run on.';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.ERSTELLER                     IS 'Identification of creator of this table row';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.ERSTELLDATUM                  IS 'Date and time of creation of this table row';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.AENDERER                      IS 'User identifier of individual responsible for last record change';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.AENDDATUM                     IS 'Date and time of last record change';
COMMENT ON COLUMN SUPPORT_UTIL_INSTR.ARCHIVDATUM                   IS 'Date and time of archival storage';
COMMENT ON TABLE SUPPORT_UTIL_INSTR                                IS 'PRJ: Support Utility Instruction table for database monitoring';

CREATE OR REPLACE TRIGGER SUPPORT_UTIL_INSTR_STAMP
BEFORE INSERT OR UPDATE ON SUPPORT_UTIL_INSTR
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    :new.ERSTELLDATUM := SYSDATE;
    :new.ERSTELLER := gloEnv.getUserId;
    :new.AENDDATUM := NULL;
    :new.AENDERER := NULL;
  -- archive date has been changed
  ELSIF  (:new.ARCHIVDATUM IS NOT NULL AND (
          :old.ARCHIVDATUM IS NULL OR :old.ARCHIVDATUM <> :new.ARCHIVDATUM)) THEN
    :new.ERSTELLDATUM := :old.ERSTELLDATUM;
    :new.AENDDATUM := :old.AENDDATUM;
    :new.ERSTELLER := :old.ERSTELLER;
    :new.AENDERER := :old.AENDERER;
  ELSE
    :new.ERSTELLDATUM := :old.ERSTELLDATUM;
    :new.AENDDATUM := SYSDATE;
    :new.ERSTELLER := :old.ERSTELLER;
    :new.AENDERER := gloEnv.getUserId;
    :new.ARCHIVDATUM := :old.ARCHIVDATUM;
  END IF;
END;


/
ALTER TRIGGER SUPPORT_UTIL_INSTR_STAMP ENABLE;