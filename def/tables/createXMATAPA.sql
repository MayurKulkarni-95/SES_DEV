-- Maaria 02 June 2023
-- This table is to store if the material is in APA

CREATE TABLE XMATAPA
(  ME_ID				NUMBER
  ,APADATE				DATE 
  ,USERIDCREATED 		VARCHAR2 (32)
  ,DTCREATED 			DATE
  ,USERIDUPDATED 		VARCHAR2 (32)
  ,DTUPDATED 			DATE
)
/
 
COMMENT ON TABLE  XMATAPA 			   IS 'PRJ: Table to store if material is APA';
COMMENT ON COLUMN XMATAPA.ME_ID	   	   IS 'PRJ: MAT ID';
COMMENT ON COLUMN XMATAPA.APADATE	   IS 'PRJ: Date of APA';
/
COMMENT ON COLUMN XMATAPA.USERIDUPDATED IS
'username reponsible for change, generally administrated by trigger';
/

COMMENT ON COLUMN XMATAPA.DTUPDATED IS
'change date of the data record, generally administrated by trigger';
/

COMMENT ON COLUMN XMATAPA.USERIDCREATED IS
'originator of the data record, generally administrated by trigger';
/

COMMENT ON COLUMN XMATAPA.DTCREATED IS
'creation date of the data record, generally administrated by trigger';
/

ALTER TABLE XMATAPA ADD
(
  CONSTRAINT PKXMATAPA
  PRIMARY KEY
  (
    ME_ID
  )
  ENABLE
)
/

-- generate trigger for audit columns
BEGIN
	gloGen.genStdTrigger2DbAutoDetect(pi_Table => 'XMATAPA');
END;
/

-- Generate DD for Object
BEGIN
  kmpDDGen.FILLDDOBJ(
     pi_MaskStr          =>  'XMATAPA'
    ,pi_DDSystem         =>  'PRJ-GUI'
  );
  COMMIT;
END;
/

-- Set additional DD configutations
UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'ME ID'		  ,DISPLAYNAMELONG = 'ME ID'	WHERE OBJNAME = 'XMATAPA' AND ATTRNAME = 'ME_ID'    AND LNGCODE = 'en';
UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'APA Date'	  ,DISPLAYNAMELONG = 'APA Date'	WHERE OBJNAME = 'XMATAPA' AND ATTRNAME = 'APADATE'  AND LNGCODE = 'en';
/


-- Gen tab package
BEGIN
  gloGen.genPack2Db(
   pi_ObjName => 'XMATAPA',
   pi_ProcName => NULL,
   pi_UserInitials => 'PRJ',
   pi_ApplException => FALSE,
   pi_Addons => '');
END;
/

-- Gen Online tables and mappings
BEGIN
  gloLog.disable;
  KMPDDGENONL.FILLDDONLTABS('XMATAPA');
  commit;
  gloLog.enable;
  KMPDDGTOMAPPERTOOLS.fillDDMappingPath('KMPDDGTOMAPCTX');
  kmpDDGTOMapGen.genMapContainer;
  COMMIT;
END;
/

-- Re-Compile
BEGIN
  gloAppPrj.initApp(pi_name => 'Recompile', pi_user => 'MA');
  gloToolsPrj.recompileInvalid;
  gloAppPrj.endApp(pi_name => 'Recompile');
END;
/
