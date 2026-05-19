CREATE TABLE XERP_ACCOUNT_GRP_MAPPING
(  ERP_TYPE				VARCHAR2(10)
  ,DESCENDANT			VARCHAR2(10) 
  ,USERIDCREATED 	VARCHAR2 (32)
  ,DTCREATED 			DATE
  ,USERIDUPDATED 	VARCHAR2 (32)
  ,DTUPDATED 			DATE
)
/
 
COMMENT ON TABLE  XERP_ACCOUNT_GRP_MAPPING 			   IS 'PRJ: Table to store the account group mapping';
COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.ERP_TYPE	   	   IS 'PRJ: ERP customer type from leverage';
COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.DESCENDANT	   IS 'PRJ: possible descendants against one erp customer type(customer category)';
/
COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.USERIDUPDATED IS
'username reponsible for change, generally administrated by trigger';
/

COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.DTUPDATED IS
'change date of the data record, generally administrated by trigger';
/

COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.USERIDCREATED IS
'originator of the data record, generally administrated by trigger';
/

COMMENT ON COLUMN XERP_ACCOUNT_GRP_MAPPING.DTCREATED IS
'creation date of the data record, generally administrated by trigger';
/

ALTER TABLE XERP_ACCOUNT_GRP_MAPPING ADD
(
  CONSTRAINT PKXERP_ACCOUNT_GRP_MAPPING
  PRIMARY KEY
  (
    ERP_TYPE,
    DESCENDANT
  )
  ENABLE
)
/

-- generate trigger for audit columns
BEGIN
	gloGen.genStdTrigger2DbAutoDetect(pi_Table => 'XERP_ACCOUNT_GRP_MAPPING');
END;
/

GRANT SELECT ON ERP_CUSTOMER TO PPC WITH GRANT OPTION;
GRANT SELECT ON XERP_ACCOUNT_GRP_MAPPING TO PPC WITH GRANT OPTION;
/