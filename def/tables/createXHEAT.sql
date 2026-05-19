CREATE TABLE XHEAT
(  
   PG_ID			      VARCHAR2(20 CHAR)
  ,LFD_ZEILE		    NUMBER(4,0)
  ,TUNDISHSEQID     NUMBER(4,0)
  ,HEATPOSITION     NUMBER(4,0)
  ,HEATID           VARCHAR2(8 CHAR)
  ,REMARKS          VARCHAR2(512 CHAR)
  ,HEATWEIGHT       NUMBER
  ,HEATGRADE        VARCHAR2(80 CHAR)
  ,STATUS           VARCHAR2(30 CHAR)
  ,USERIDCREATED 	  VARCHAR2 (32)
  ,DTCREATED 			  DATE
  ,USERIDUPDATED 	  VARCHAR2 (32)
  ,DTUPDATED 			  DATE
)
/

COMMENT ON TABLE  XHEAT               IS 'PRJ: Table to store details of the planned Heat';
COMMENT ON COLUMN XHEAT.PG_ID         IS 'Line schedule id';
COMMENT ON COLUMN XHEAT.LFD_ZEILE     IS 'Sequence Number';
COMMENT ON COLUMN XHEAT.TUNDISHSEQID  IS 'Tundish Id';
COMMENT ON COLUMN XHEAT.HEATPOSITION  IS 'Position of the Heat in the Tundish';
COMMENT ON COLUMN XHEAT.HEATID        IS 'Planned Heat Id';
COMMENT ON COLUMN XHEAT.REMARKS       IS 'Remarks';
COMMENT ON COLUMN XHEAT.HEATWEIGHT    IS 'Heat Weight';
COMMENT ON COLUMN XHEAT.HEATGRADE     IS 'Heat Grade';
COMMENT ON COLUMN XHEAT.STATUS        IS 'Status of the Heat';
COMMENT ON COLUMN XHEAT.USERIDUPDATED IS 'username reponsible for change';
COMMENT ON COLUMN XHEAT.DTUPDATED     IS 'change date of the data record';
COMMENT ON COLUMN XHEAT.USERIDCREATED IS 'originator of the data record';
COMMENT ON COLUMN XHEAT.DTCREATED     IS 'creation date of the data record';

ALTER TABLE XHEAT ADD
(
  CONSTRAINT PKXHEAT
  PRIMARY KEY  (PG_ID,LFD_ZEILE) ENABLE
)
/

ALTER TABLE XHEAT ADD 
  CONSTRAINT AK_TUNDISHSEQID_HEATPOSITION UNIQUE (TUNDISHSEQID, HEATPOSITION) ENABLE
/

-- generate trigger for audit columns
BEGIN
	gloGen.genStdTrigger2DbAutoDetect(pi_Table => 'XHEAT');
END;
/

-- Generate DD for Object
BEGIN
  kmpDDGen.FILLDDOBJ(
     pi_MaskStr          =>  'XHEAT'
    ,pi_DDSystem         =>  'PRJ-GUI'
  );

  UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = DISPLAYHINT, DISPLAYNAMELONG = DISPLAYHINT WHERE OBJNAME = 'XHEAT' AND LENGTH(DISPLAYHINT) <= 30;
  UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Heat Position', DISPLAYNAMELONG = 'Heat Position' WHERE OBJNAME = 'XHEAT' AND ATTRNAME = 'HEATPOSITION';

  kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => 'XHEAT');

  COMMIT;
END;
/

-- Gen tab package
BEGIN
  gloGen.genPack2Db(
   pi_ObjName => 'XHEAT',
   pi_ProcName => NULL,
   pi_UserInitials => 'PRJ',
   pi_ApplException => FALSE,
   pi_Addons => '');
END;
/