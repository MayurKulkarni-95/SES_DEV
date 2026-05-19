-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- SCRIPT:      createXWORKPLAN
--
-- DESCRIPTION: Table to store project specific information for Pickling Workplan
--
--
-- HISTORY:     msarkar 2025-04-28 created
--
-- last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- ===========================================================================
DECLARE
  vTableName CONSTANT VARCHAR2(30) := 'XWORKPLAN';
  vRetVal   BOOLEAN; -- used when dropping table
  vReason   VARCHAR2(1000); -- used when dropping table
BEGIN
  IF NOT gloTools.tableExists(UPPER(vTableName))
  THEN
    EXECUTE IMMEDIATE 'CREATE TABLE '||vTableName||'(
      PRODUCTION_DATE DATE NOT NULL
       )';
  END IF;

  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'MESSAGE','VARCHAR2(250 CHAR)','Message','Y');
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'USERIDCREATED',' VARCHAR2(32 CHAR)','Originator of the data record, generally administrated by trigger'); 
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'DTCREATED',' DATE','Creation date of the data record, generally administrated by trigger'); 
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'USERIDUPDATED',' VARCHAR2(32 CHAR)','User name responsible for last change, generally administrated by trigger'); 
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'DTUPDATED',' DATE','Date of last change, generally administrated by trigger'); 
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'DTARCHIVED',' DATE','Given time for archival storage');
  gloToolsDbAMTmpl.addOrModifyColumn(vTableName,'UPDATECOUNTER',' NUMBER(8,0)','Update counter for optimistic locking'); 
  
  IF NOT gloSIBBTools.constraintExists(UPPER(vTableName||'_PK')) THEN
      EXECUTE IMMEDIATE 'ALTER TABLE '||vTableName||' ADD (
        CONSTRAINT '||vTableName||'_PK
        PRIMARY KEY (
            PRODUCTION_DATE
      )
        NOT DEFERRABLE
        USING INDEX
        )';
  END IF;         
END;
/
CREATE UNIQUE INDEX UNIQUE_ENTRY_DATE_ONLY_IDX
ON XWORKPLAN (TRUNC(PRODUCTION_DATE));
/
DECLARE
  vTableName CONSTANT VARCHAR2(30) := 'XWORKPLAN';
BEGIN
  IF gloTools.tableExists(UPPER(vTableName)) THEN
      gloGen.genPack2Db( pi_ObjName => vTableName
                    , pi_ProcName => NULL
                    , pi_UserInitials => 'ms'
                    , pi_ApplException => FALSE
                    , pi_Addons => NULL
                    );
  END IF;
END;
/
BEGIN NULL; END;
/
CREATE OR REPLACE EDITIONABLE TRIGGER "XWORKPLAN_STAMP" 
BEFORE  INSERT OR UPDATE ON XWORKPLAN
FOR EACH ROW
-- generated with gloGen.genStdTrigger at 2023-03-26 02:02:19 Client IP(10.250.243.147) Host(WORK\MT-AMSESTP) OS-User(amsestp)
-- data for generation saved to table GLO_GenTriggerConf (if generated successfully)
BEGIN
  -- check if trigger processing should be stop here (e.g. when archiving)
  IF gloEnvPrj.skipTriggerProcessing(pi_callingObject=>'XWORKPLAN_STAMP') THEN RETURN; END IF;
  IF INSERTING THEN
    :new.DTCREATED := SYSDATE;
    :new.USERIDCREATED := gloEnv.getUserId;
    :new.DTUPDATED := :new.DTCREATED;
	--:new.PRODUCTION_DATE := :new.DTUPDATED;
    :new.USERIDUPDATED := gloEnv.getUserId;
    :new.UPDATECOUNTER := 0;
  ELSE
    :new.DTCREATED := :old.DTCREATED;
    :new.DTUPDATED := SYSDATE;
	--:new.PRODUCTION_DATE := :new.DTUPDATED;
    :new.USERIDCREATED := :old.USERIDCREATED;
    :new.USERIDUPDATED := gloEnv.getUserId;
    :new.DTARCHIVED := :old.DTARCHIVED;
    IF :old.UPDATECOUNTER < 99999999 THEN
      :new.UPDATECOUNTER := NVL(:old.UPDATECOUNTER,0) + 1;
    ELSE
      :new.UPDATECOUNTER := 1;
    END IF;
  END IF;
END;
/
ALTER TRIGGER "XWORKPLAN_STAMP" ENABLE;
/
DECLARE
    vCnt      INTEGER;
BEGIN
    SELECT COUNT(*) INTO vCnt FROM XWORKPLAN;
    IF vCnt = 0 THEN
    INSERT INTO XWORKPLAN (PRODUCTION_DATE, MESSAGE) VALUES (SYSDATE - 1, 'Enter daily message here');
       COMMIT;
     END IF;
END;
/
COMMENT ON TABLE XWORKPLAN IS
'PPL: Table for daily message containing the Work Plan for the Manufacturing Plant.'
/
