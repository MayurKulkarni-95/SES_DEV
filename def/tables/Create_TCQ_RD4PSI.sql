-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      tcq_msgloc
--
-- DESCRIPTION: Create the queues for the RD4PSI interface
--
-- HISTORY:     cve 2023-03-31 created
--
-- last update $Author: a.mukherjee $ $Date:: 2024-10-10 15:02:00 +0530 #$ $Revision: 11232 $
--
-- ===========================================================================

-- Script trigger/tc_Trigger.sql has to be run after adding a queue.
set serveroutput on size 1000000 FORMAT TRUNCATED
set linesize 255
set pagesize 64

DECLARE
  TABLE_ALREADY_EXIST   EXCEPTION;
  PRAGMA                EXCEPTION_INIT(TABLE_ALREADY_EXIST , -00955);

  --------------------------------------------------------------------------------------------------
  -- CONFIGURE FOR TABLE GENERATION
  --------------------------------------------------------------------------------------------------
  DO_CLEANUP       CONSTANT BOOLEAN      := FALSE;                              -- when true drop old data
  PROC_PREFIX      CONSTANT VARCHAR2(12) := 'PSI_';                             -- project initials
  NAME             CONSTANT VARCHAR2(20) := 'RD4PSI';                           -- It will show between the prefix and direction
  CREATE_R                  BOOLEAN      := TRUE;                               -- set TRUE to generate TCQ_YYY_R table
  TABLE_COMMENT_R           VARCHAR2(80) := 'Incoming messages from '||NAME;    -- comments to be used for table _R
  CREATE_S                  BOOLEAN      := FALSE;                               -- set TRUE to generate TCQ_YYY_S table
  TABLE_COMMENT_S           VARCHAR2(80) := 'Outgoing messages to '||NAME;      -- comments to be used for table _S
  CREATE_A                  BOOLEAN      := FALSE;                               -- set TRUE to generate TCQ_YYY_A table
  TABLE_COMMENT_A           VARCHAR2(80) := 'Anw messages from '||NAME;         -- comments to be used for table _A
  ----------------------------------------------------------------------------------------------------

BEGIN
  -- -----------------------------------------------------------------------------------------------
  -- TCQ_NAME_R
  -- -----------------------------------------------------------------------------------------------
  DECLARE
    vQueue     VARCHAR2(32) := 'TCQ_'||NAME||'_R';
    vProcName  VARCHAR2(32) := PROC_PREFIX||NAME||'_ARB'; --Standard
    vCmd       VARCHAR2(1024);
  BEGIN
    IF CREATE_R THEN
      IF DO_CLEANUP THEN
        tc_qadm.drop_queue(vQueue);
        delete from glo_env where procname=vProcName;
      END IF;
      BEGIN
      --  /* Those entries should be inserted with installMasterData4GloARTEMIS.sql auto-generate by the excel file
        -- configuration initial entries for GLO_ENV
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'tlgConsumer.queue', vQueue, 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOLOG_LOGLEVEL', '9', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'tlgConsumer.logToSource', 'Y', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'OPTIMIZER_MODE', 'CHOOSE', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOENV_TEMPLATE_PROCNAME', 'TEMPLATE_PSI_TLGCONSUMER', 'PRJMD' );
      --  */
        -- configuration entries for GLO_PROC
        INSERT INTO GLO_PROC (PROCNAME) VALUES (vProcName);
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          DBMS_OUTPUT.PUT_LINE('GLO_ENV entries for '||vProcName||' do already exist');
      END;
      TC_QADM.CREATE_QUEUE
      (
        Queue_Name => vQueue,
        Queue_Type => tc_qadm.INSDEL_QUEUE,
        Num_Entries => 100000,
        Comment => TABLE_COMMENT_R,
        Auto_Overwrite => 'Y',
        Payload_Type => 'CLOB'
      );
    END IF;

  EXCEPTION
    WHEN TABLE_ALREADY_EXIST THEN
      DBMS_OUTPUT.PUT_LINE('Queue '||vQueue||' does already exists');
  END;


  -- -----------------------------------------------------------------------------------------------
  -- TCQ_NAME_S
  -- -----------------------------------------------------------------------------------------------
  DECLARE
    vQueue     VARCHAR2(32) := 'TCQ_'||NAME||'_S';
    vProcName  VARCHAR2(32) := PROC_PREFIX||NAME||'_GEN'; --Standard
    vCmd       VARCHAR2(1024);
  BEGIN
    IF CREATE_S THEN
      IF DO_CLEANUP THEN
        tc_qadm.drop_queue(vQueue);
        delete from glo_env where procname=vProcName;
      END IF;
      BEGIN
      
        /* Those entries should be inserted with installMasterData4GloARTEMIS.sql auto-generate by the excel file
        -- configuration initial entries for GLO_ENV
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOENV_TEMPLATE_PROCNAME', 'TEMPLATE_PSI_IPCCONSUMER', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOLOG_LOGLEVEL', '9', 'PRJMD' );
        */
        -- configuration entries for GLO_PROC
        INSERT INTO GLO_PROC (PROCNAME) VALUES (vProcName);
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          DBMS_OUTPUT.PUT_LINE('GLO_ENV entries for '||vProcName||' do already exist');
      END;
      TC_QADM.CREATE_QUEUE
      (
        Queue_Name => vQueue,
        Queue_Type => tc_qadm.INSDEL_QUEUE,
        Num_Entries => 100000,
        Comment => TABLE_COMMENT_S,
        Auto_Overwrite => 'Y',
        Payload_Type => 'CLOB'
      );
    END IF;
  EXCEPTION
    WHEN TABLE_ALREADY_EXIST THEN
      DBMS_OUTPUT.PUT_LINE('Queue '||vQueue||' does already exists');
  END;

  -- -----------------------------------------------------------------------------------------------
  -- TCQ_NAME_A
  -- -----------------------------------------------------------------------------------------------
  DECLARE
    vQueue     VARCHAR2(32) := 'TCQ_'||NAME||'_A';
    vProcName  VARCHAR2(32) := PROC_PREFIX||NAME||'_A_ARB'; --Standard
    vCmd       VARCHAR2(1024);
  BEGIN
    IF CREATE_A THEN
      IF DO_CLEANUP THEN
        tc_qadm.drop_queue(vQueue);
        delete from glo_env where procname=vProcName;
      END IF;
      BEGIN
        /* Those entries should be inserted with installMasterData4GloARTEMIS.sql auto-generate by the excel file
        -- configuration initial entries for GLO_ENV
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'tlgConsumer.queue', vQueue, 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOLOG_LOGLEVEL', '9', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'tlgConsumer.logToSource', 'Y', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'OPTIMIZER_MODE', 'CHOOSE', 'PRJMD' );
        INSERT INTO GLO_ENV (PROCNAME, NAME, VALUE, SYSTEM) VALUES (vProcName, 'GLOENV_TEMPLATE_PROCNAME', 'TEMPLATE_PSI_TLGCONSUMER', 'PRJMD' );
        */
        -- configuration entries for GLO_PROC
        INSERT INTO GLO_PROC (PROCNAME) VALUES (vProcName);
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          DBMS_OUTPUT.PUT_LINE('GLO_ENV entries for '||vProcName||' do already exist');
      END;
      TC_QADM.CREATE_QUEUE
      (
        Queue_Name => vQueue,
        Queue_Type => tc_qadm.INSDEL_QUEUE,
        Num_Entries => 100000,
        Comment => TABLE_COMMENT_A,
        Auto_Overwrite => 'Y',
        Payload_Type => 'CLOB'
      );
    END IF;

  EXCEPTION
    WHEN TABLE_ALREADY_EXIST THEN
      DBMS_OUTPUT.PUT_LINE('Queue '||vQueue||' does already exists');
  END;

  -- -----------------------------------------------------------------------------------------------
  -- add new column SUBQUEUE for IFACE when not already exist
  -- -----------------------------------------------------------------------------------------------
  BEGIN
    FOR rec IN (SELECT QUEUE_NAME FROM TC_QUEUES WHERE QUEUE_NAME NOT IN
                  (SELECT TABLE_NAME FROM USER_TAB_COLS WHERE COLUMN_NAME='SUBQUEUE') )
    LOOP
      BEGIN
        EXECUTE IMMEDIATE 'ALTER TABLE ' || rec.QUEUE_NAME || ' ADD ('
          || ' SUBQUEUE VARCHAR2(30))';
      EXCEPTION
       WHEN OTHERS THEN NULL;
      END;

    END LOOP;
  END;

  -- -----------------------------------------------------------------------------------------------
  -- add error triggers when not already exist
  -- -----------------------------------------------------------------------------------------------
  BEGIN
    FOR rec IN (SELECT QUEUE_NAME FROM TC_QUEUES WHERE  QUEUE_NAME NOT IN
                  (SELECT TABLE_NAME FROM USER_TRIGGERS WHERE TRIGGER_NAME LIKE 'TCQ_%_ERROR') )
    LOOP
      BEGIN
        EXECUTE IMMEDIATE 'CREATE OR REPLACE'
          || ' TRIGGER ' || rec.QUEUE_NAME || '_ERROR' || CHR(13)
          || ' BEFORE  UPDATE OF ERRORINFO ON '|| rec.QUEUE_NAME || CHR(13)
          || ' FOR EACH ROW' || CHR(13)
          || ' BEGIN' || CHR(13)
          || '   IF :new.ERRORINFO IS NOT NULL AND :new.STATE = 2 THEN' || CHR(13)
          || '     :new.STATE := -2;' || CHR(13)
          || '  END IF;' || CHR(13)
          || ' END;' || CHR(13);
      EXCEPTION
        WHEN OTHERS THEN NULL;
      END;

    END LOOP;
  END;

  -- -----------------------------------------------------------------------------------------------
  -- create indexes
  -- -----------------------------------------------------------------------------------------------
  BEGIN
    FOR rec IN (SELECT QUEUE_NAME FROM TC_QUEUES)
    LOOP
      BEGIN
        EXECUTE IMMEDIATE 'CREATE'
          || ' INDEX ' || rec.QUEUE_NAME || '_MSGTYPE_IDX ON ' || rec.QUEUE_NAME || CHR(13)
          || '(MSGTYPE)'||CHR(13)
          || 'TABLESPACE USERS' || CHR(13) || CHR(13);
      EXCEPTION
       WHEN OTHERS THEN NULL;
      END;
      BEGIN
        EXECUTE IMMEDIATE 'CREATE'
          || ' INDEX ' || rec.QUEUE_NAME || '_ATTR1_IDX ON ' || rec.QUEUE_NAME || CHR(13)
          || '(ATTR1)'||CHR(13)
          || 'TABLESPACE USERS' || CHR(13) || CHR(13);
      EXCEPTION
       WHEN OTHERS THEN NULL;
      END;
      BEGIN
        EXECUTE IMMEDIATE 'CREATE'
          || ' INDEX ' || rec.QUEUE_NAME || '_ATTR2_IDX ON ' || rec.QUEUE_NAME || CHR(13)
          || '(ATTR2)'||CHR(13)
          || 'TABLESPACE USERS' || CHR(13) || CHR(13);
      EXCEPTION
       WHEN OTHERS THEN NULL;
      END;
      BEGIN
        EXECUTE IMMEDIATE 'CREATE'
          || ' INDEX ' || rec.QUEUE_NAME || '_ATTR3_IDX ON ' || rec.QUEUE_NAME || CHR(13)
          || '(ATTR3)'||CHR(13)
          || 'TABLESPACE USERS' || CHR(13) || CHR(13);
      EXCEPTION
       WHEN OTHERS THEN NULL;
      END;
    END LOOP;
  END;
   COMMIT;
END;
/
-- Insert GLO_TLGDISP
Insert into GLO_TLGDISP (PROCNAME,SENDER,TLGID,ISACTIVE,HANDLER,ERRORHANDLER,USERCOMMENT,RETRYCOUNTMAX,RETRYSLEEP,SYSTEM) values ('PSI_RD4PSI_ARB','RD4PSI','EXT2PSI','Y','KmpRD4PSIArbAMTmpl.processRD4PSI2PSI','KmpRD4PSIArbAMTmpl.ErrorHandler','handler for RD4PSI2PSI',null,null,'PRJMD');
Insert into GLO_TLGDISP (PROCNAME,SENDER,TLGID,ISACTIVE,HANDLER,ERRORHANDLER,USERCOMMENT,RETRYCOUNTMAX,RETRYSLEEP,SYSTEM) values ('PSI_RD4PSI_ARB','RD4PSI','HeaderTlg','Y','KmpRD4PSIArbAMTmpl.processHeaderTlg','KmpRD4PSIArbAMTmpl.ErrorHandler','handler for HeaderTlg',null,null,'PRJMD');
/
COMMIT
/