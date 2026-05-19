-- =========================================================================
--              Copyright (C) 2019 PSI Metals
--
-- SCRIPT:      XREPHRMCOILSCHDETAIL.sql
--
-- DESCRIPTION: create table XREPHRMCOILSCHDETAIL and add columns/comments to it.
--              LineSequence coil resume report detail information.
--
-- last update $Author: calvarez $ $Date: 2023-10-03 20:46:22 +0530 (Tue, 03 Oct 2023) $Revision:  $
--
-- HISTORY:    Carlos Suarez  created
--
-- =========================================================================
DECLARE
  vTableName      VARCHAR2(30);
  vColumnName     VARCHAR2(30);
  vColumnComment  VARCHAR2(2000);

-- =========================================================================
  PROCEDURE L_AddColumnComment (pi_table    VARCHAR2
                              , pi_column   VARCHAR2
                              , pi_comment  VARCHAR2 )
  IS
    vCmd   VARCHAR2(2000);
  BEGIN
    vCmd := 'COMMENT ON COLUMN '||
                       pi_table           || '.'    ||
                       pi_column          || ' IS ''' ||
                       pi_comment || '''';
    EXECUTE IMMEDIATE vCmd;

  END L_AddColumnComment;
-- =========================================================================
PROCEDURE L_ModifyColumn( pi_table    VARCHAR2
                        , pi_column   VARCHAR2
                        , pi_datatype VARCHAR2
                        , pi_extras   VARCHAR2 := NULL)
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(200);
  BEGIN
    SELECT COUNT(*)
    INTO   vCount
    FROM   USER_TAB_COLS
    WHERE  TABLE_NAME  = pi_table
    AND    COLUMN_NAME = pi_column;
    IF vCount = 1 THEN
      vCmd := 'ALTER TABLE ' || pi_table || ' MODIFY (' || pi_column || ' '||
                                pi_datatype || ' ' || pi_extras || ')';
      EXECUTE IMMEDIATE vCmd;
    END IF;
  END;
-- =========================================================================
  PROCEDURE L_AddColumnAndComment ( pi_table    VARCHAR2
                                  , pi_column   VARCHAR2
                                  , pi_datatype VARCHAR2
                                  , pi_extras   VARCHAR2 := NULL
                                  , pi_comment  VARCHAR2)
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(200);
  BEGIN
    SELECT COUNT(*)
    INTO   vCount
    FROM   USER_TAB_COLS
    WHERE  TABLE_NAME  = pi_table
    AND    COLUMN_NAME = pi_column;
    IF vCount = 0 THEN
      vCmd := 'ALTER TABLE ' || pi_table || ' ADD (' || pi_column || ' ' || pi_datatype || ' ' || pi_extras || ')';
      EXECUTE IMMEDIATE vCmd;
    ELSE
      L_ModifyColumn(pi_table, pi_column, pi_datatype, pi_extras);
    END IF;
    L_AddColumnComment (pi_table, pi_column, pi_comment);
  END L_AddColumnAndComment;
-- =========================================================================
PROCEDURE L_RemoveColumn(pi_table VARCHAR2, pi_column VARCHAR2)
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(200);
  BEGIN
    SELECT COUNT(*)
    INTO   vCount
    FROM   USER_TAB_COLS
    WHERE  TABLE_NAME  = pi_table
    AND    COLUMN_NAME = pi_column;
    IF vCount = 1 THEN
      vCmd := 'ALTER TABLE ' || pi_table || ' DROP (' || pi_column || ')';
      EXECUTE IMMEDIATE vCmd;
    END IF;
  END;

-- =========================================================================
  PROCEDURE L_CreateCustomTableWithFirstColumn (
                  pi_table VARCHAR2
                , pi_tableComment VARCHAR2
                , pi_ColumnName VARCHAR2
                , pi_ColumnType VARCHAR2
                , pi_ColumnComment VARCHAR2
                )
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(2000);
  BEGIN
    IF NOT gloTools.tableExists(UPPER(pi_table)) THEN
      -- create table
      vCmd := 'CREATE TABLE '|| pi_table||' ( ' ||pi_ColumnName ||
              ' ' || pi_ColumnType || ' )';
      EXECUTE IMMEDIATE vCmd;
    END IF;
    L_AddColumnComment (pi_table, pi_ColumnName
                      , pi_ColumnComment);

    vCmd :='COMMENT ON TABLE '|| pi_table || ' IS ''' ||
                       pi_tableComment || '''';

    EXECUTE IMMEDIATE vCmd;

  END L_CreateCustomTableWithFirstColumn;

-- =========================================================================
  PROCEDURE L_SetPK (
                  pi_table VARCHAR2
                , pi_pkColumns VARCHAR2
                )
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(2000);
  BEGIN
    IF gloTools.objectExists('XPK'||UPPER(pi_table), null) THEN
      vCmd := 'ALTER TABLE '          || pi_table|| ' ' ||
              'DROP CONSTRAINT ( XPK' ||UPPER(pi_table);
      EXECUTE IMMEDIATE vCmd;
    END IF;
    vCmd := 'ALTER TABLE '        || pi_table ||
            ' ADD CONSTRAINT XPK' || pi_table ||
            ' PRIMARY KEY ( '||pi_pkColumns||' ) USING INDEX';
    EXECUTE IMMEDIATE vCmd;
  END L_SetPK;
-- =========================================================================


BEGIN
  vTableName := 'XREPHRMCOILSCHDETAIL';

  -- Start TABLE Drop / Create
  --
  gloDropExistingObject('TABLE', vTableName, 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tab' ||vTableName);
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER(vTableName);

  L_CreateCustomTableWithFirstColumn (
    vTableName
  , 'AMS LineSequence coil resume report detail information'
  , 'REPID'
  , 'NUMBER'
  , 'Unique identification number of report');
  --
  -- END TABLE Drop / Create

  vColumnName    := 'POSITION';
  vColumnComment := 'Position in the report';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(4)', NULL
                        , vColumnComment);

  vColumnName    := 'COILTGT';
  vColumnComment := 'Target coil. Sequence, tundish and coil ids';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(12 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'GRADE';
  vColumnComment := 'Heat Grade';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(4 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'RESIDLEV';
  vColumnComment := 'Residual level';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(64 CHAR)', NULL
                        , vColumnComment);
  
  vColumnName    := 'PLANNEDWIDTH';
  vColumnComment := 'Planned width in millimeters ';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(24,6)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'PLANNEDLENGTH';
  vColumnComment := 'Planned length in meters';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(24,6)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'DUEWEEK';
  vColumnComment := 'Due date (week number)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(2)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'ORDERSTEP';
  vColumnComment := 'Identification of production order step (both parts of its primary key hyphen separated)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(32 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'OUTWIDTHTGT';
  vColumnComment := 'Target width in m';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER', NULL
                        , vColumnComment);    

  vColumnName    := 'LOWERWIDTHTOLERANCE';
  vColumnComment := 'Lower width tolerance in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER', NULL
                        , vColumnComment);

  vColumnName    := 'HIGHERWIDTHTOLERANCE';
  vColumnComment := 'Higher width tolerance in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER', NULL
                        , vColumnComment);                        

  vColumnName    := 'SLABTHICKNESSTGT';
  vColumnComment := 'Target thickness for the slab in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,3)', NULL
                        , vColumnComment);    
                        
  vColumnName    := 'ORDERTHICKNESSTGT';
  vColumnComment := 'Target thickness for the order in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,3)', NULL
                        , vColumnComment);    

  vColumnName    := 'LOWERTHICKNESSTOLERANCE';
  vColumnComment := 'Lower thickness tolerance in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(6,3)', NULL
                        , vColumnComment);

  vColumnName    := 'HIGHERTHICKNESSTOLERANCE';
  vColumnComment := 'Higher thickness tolerance in mm';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(6,3)', NULL
                        , vColumnComment);

  vColumnName    := 'QUALITY';
  vColumnComment := 'Target quality grade within quality standard (e.g. S355MC)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(12 CHAR)', NULL
                        , vColumnComment);                        

  vColumnName    := 'QSTANDARD';
  vColumnComment := 'Standard for quality';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(24 CHAR)', NULL
                        , vColumnComment);
                      
  vColumnName    := 'SURFASPECT';
  vColumnComment := 'Surface aspect';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(2)', NULL
                        , vColumnComment);
                         
  vColumnName    := 'ADHESCODE';
  vColumnComment := 'Adhesion code';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(2)', NULL
                        , vColumnComment);
                                                
  vColumnName    := 'FINISHEROUTTEMP';
  vColumnComment := 'Finisher out temperature';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(4)', NULL
                        , vColumnComment);

  vColumnName    := 'WINDINGOUTTEM';
  vColumnComment := 'Winding out temperature and laminar flow code';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(9CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'NOCOILSTGT';
  vColumnComment := 'Target number of coils';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(8,0)', NULL
                        , vColumnComment);                        

  vColumnName    := 'OUTWEIGHTMIN';
  vColumnComment := 'Minimum weight of single output material in kgs';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(6,2)', NULL
                        , vColumnComment); 

  vColumnName    := 'OUTWEIGHTMAX';
  vColumnComment := 'Maximum weight of single output material in kgs';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(6,2)', NULL
                        , vColumnComment); 

  vColumnName    := 'SINGLEOUTWEIGHTTGT';
  vColumnComment := 'Target weight of single output in kgs';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(6,2)', NULL
                        , vColumnComment);    

  vColumnName    := 'TOTALOUTWEIGHTTGT';
  vColumnComment := 'Target weight of total output in kgs';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(8,2)', NULL
                        , vColumnComment);    

  vColumnName    := 'PACKCODE';
  vColumnComment := 'Packing code';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(8 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'TRACTION';
  vColumnComment := 'Results of traction tests';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(28 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'RESILIENCE';
  vColumnComment := 'Results of resilience tests';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(8 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'SOLDTO';
  vColumnComment := 'Requesting customer';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(64 CHAR)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'SOLDTOCODE';
  vColumnComment := 'Code of the requesting customer';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(64 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'SHIPTO';
  vColumnComment := 'Destination this order will be shipped to';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(64 CHAR)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'SHIPTOCODE';
  vColumnComment := 'Code of the destination this order will be shipped to';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(64 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'ORDERLINEREM';
  vColumnComment := 'Order line observations. Concatenation of variable, fixed, and manually inserted values';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(512 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'MIXREM';
  vColumnComment := 'Mixing observations. Concatrnation of manually inserted, fixed and variale values';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(254 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'TRIALREM';
  vColumnComment := 'Observation indicating if the order requires trial';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(128 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'ENDUSEREM';
  vColumnComment := 'End use observations. Concatenation of different fields calculated in order dressing';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(512 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'COILREM';
  vColumnComment := 'Coil observations regarding trimming, flattening and pickling';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(128 CHAR)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'USERIDCREATED';
  vColumnComment := 'originator of the data record';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(32 CHAR)', NULL
                        , vColumnComment);
                        
  vColumnName    := 'DTCREATED';
  vColumnComment := 'creation date of the data record';
  L_AddColumnAndComment ( vTableName, vColumnName, 'DATE', NULL
                        , vColumnComment);
                        
  vColumnName    := 'USERIDUPDATED';
  vColumnComment := 'username reponsible for change';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(32 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'DTUPDATED';
  vColumnComment := 'change date of the data record';
  L_AddColumnAndComment ( vTableName, vColumnName, 'DATE', NULL
                        , vColumnComment);                         
                        
  L_SetPK (vTableName, 'REPID, POSITION');

  -- gen trigger
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER(vTableName));

  -- Generate table package
    gloGen.genPack2Db (vTableName,'','GLOBAL');

END;
/

DECLARE
  vTableName VARCHAR2(30) := 'XREPHRMCOILSCHDETAIL';
  vrDD_OBJ DD_OBJ%ROWTYPE;
BEGIN
  kmpDDGen.fillDdObj( pi_MaskStr        => vTableName
                    , pi_DDSystem       => 'PRJ-GUI'
                    , pi_FillGUI_ATTR   => TRUE
                    , pi_FillVewRefs    => FALSE
                    , pi_OverwriteText  => FALSE
                    );
 
  DELETE FROM DD_ATTR WHERE Objname = vTableName AND FLAGISACTIVE ='N';

  kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => vTableName);
END;
/
--============================================================================

DECLARE
  vrDD_OBJ          DD_OBJ%ROWTYPE;
  vTableName        VARCHAR2(30);
  vColumnName       DD_ATTRTEXT.ATTRNAME%TYPE;
  vDisplayNameShort DD_ATTRTEXT.DISPLAYNAMESHORT%TYPE;
  vDisplayNameLong  DD_ATTRTEXT.DISPLAYNAMELONG%TYPE;
  vDisplayHint      DD_ATTRTEXT.DISPLAYHINT%TYPE;
  vLangCode         DD_ATTRTEXT.LNGCODE%TYPE := NULL;


-- =========================================================================
PROCEDURE L_SetAttrText( pi_table        DD_ATTRTEXT.OBJNAME%TYPE
                       , pi_attrName     DD_ATTRTEXT.ATTRNAME%TYPE
                       , pi_displayShort DD_ATTRTEXT.DISPLAYNAMESHORT%TYPE
                       , pi_displayLong  DD_ATTRTEXT.DISPLAYNAMELONG%TYPE
                       , pi_displayHint  DD_ATTRTEXT.DISPLAYHINT%TYPE
                       , pi_lngCode      DD_ATTRTEXT.LNGCODE%TYPE := 'en'
                       , pi_ddSystem     DD_ATTRTEXT.DDSYSTEM%TYPE :='CORE'
                       )
  IS
    vCount INTEGER;
    vCmd   VARCHAR2(200);
  BEGIN
      MERGE INTO DD_ATTRTEXT tgt USING (
      SELECT UNISTR(pi_table) OBJNAME
           , UNISTR(pi_attrName) ATTRNAME
           , UNISTR(pi_displayShort) DISPLAYNAMESHORT
           , UNISTR(pi_displayLong) DISPLAYNAMELONG
           , UNISTR(pi_displayHint) DISPLAYHINT
           , UNISTR(pi_lngCode) LNGCODE
           , UNISTR(pi_ddSystem) DDSYSTEM
      FROM dual) src ON (     tgt.OBJNAME  = src.OBJNAME
                          AND tgt.ATTRNAME = src.ATTRNAME
                          AND tgt.LNGCODE  = src.LNGCODE )
      WHEN not matched THEN INSERT ( tgt.OBJNAME, tgt.ATTRNAME, tgt.DISPLAYNAMESHORT,
                                     tgt.DISPLAYNAMELONG, tgt.DISPLAYHINT, tgt.DDSYSTEM, tgt.LNGCODE )
                            VALUES ( src.OBJNAME, src.ATTRNAME, src.DISPLAYNAMESHORT
                                   , src.DISPLAYNAMELONG, src.DISPLAYHINT, src.DDSYSTEM, src.LNGCODE )

      WHEN matched    THEN UPDATE SET tgt.DISPLAYNAMESHORT = src.DISPLAYNAMESHORT
                                    , tgt.DISPLAYNAMELONG = src.DISPLAYNAMELONG
                                    , tgt.DISPLAYHINT = src.DISPLAYHINT
                                    , tgt.DDSYSTEM = src.DDSYSTEM;
  END;

-- =========================================================================

BEGIN

  vTableName := 'XREPHRMCOILSCHDETAIL';

  tabDD_OBJ.sel(vTableName, vrDD_OBJ);
  kmpDDGen.fillDdObj(vrDD_OBJ.OBJNAME, vrDD_OBJ.DDSYSTEM
                    ,pi_FillGUI_ATTR   => TRUE
                    ,pi_FillVewRefs    => FALSE
                    ,pi_OverwriteText  => FALSE
                    );

  vColumnName := 'REPID';
  vDisplayNameShort :='RepId';
  vDisplayNameLong := 'Report Id';
  vDisplayHint := 'Report Id';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'COILTGT';
  vDisplayNameShort :='Heat Id';
  vDisplayNameLong := 'Heat Id';
  vDisplayHint := 'Planned Heat Id';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );
               
  vColumnName := 'POSITION';
  vDisplayNameShort :='Position in the report';
  vDisplayNameLong := 'Position in the report';
  vDisplayHint := 'Position in the report';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );               

  vColumnName := 'GRADE';
  vDisplayNameShort :='Grade';
  vDisplayNameLong := 'Grade';
  vDisplayHint := 'Heat Grade';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'PLANNEDWIDTH';
  vDisplayNameShort :='Planned Width';
  vDisplayNameLong := 'Planned Width';
  vDisplayHint := 'Planned width in millimeters';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );
               
  vColumnName := 'PLANNEDLENGTH';
  vDisplayNameShort :='Planned Length';
  vDisplayNameLong := 'Planned Length';
  vDisplayHint := 'Planned length in meters';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'ORDERSTEP';
  vDisplayNameShort :='Order Step';
  vDisplayNameLong := 'Order Step';
  vDisplayHint := 'Identification of production order step';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );               

  vColumnName := 'OUTWIDTHTGT';
  vDisplayNameShort :='Out Width Tgt';
  vDisplayNameLong := 'Out Width Target';
  vDisplayHint := 'Target width in m';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'LOWERWIDTHTOLERANCE';
  vDisplayNameShort :='Lower Width Tolerance';
  vDisplayNameLong := 'Lower Width Tolerance';
  vDisplayHint := 'Lower width tolerance in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );               

  vColumnName := 'HIGHERWIDTHTOLERANCE';
  vDisplayNameShort :='Higher Width Tolerance';
  vDisplayNameLong := 'Higher Width Tolerance';
  vDisplayHint := 'Higher width tolerance in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'SLABTHICKNESSTGT';
  vDisplayNameShort :='Slab Thickness Tgt';
  vDisplayNameLong := 'Slab Thickness Target';
  vDisplayHint := 'Slab target thickness in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );
               
  vColumnName := 'ORDERTHICKNESSTGT';
  vDisplayNameShort :='Order Thickness Tgt';
  vDisplayNameLong := 'Order Thickness Target';
  vDisplayHint := 'Order target thickness in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'LOWERTHICKNESSTOLERANCE';
  vDisplayNameShort :='Lower Thickness Tolerance';
  vDisplayNameLong := 'Lower Thickness Tolerance';
  vDisplayHint := 'Lower Thickness Tolerance in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'HIGHERTHICKNESSTOLERANCE';
  vDisplayNameShort :='Higher Thickness Tolerance';
  vDisplayNameLong := 'Higher Thickness Tolerance';
  vDisplayHint := 'Higher Thickness tolerance in mm';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'QUALITY';
  vDisplayNameShort :='Quality';
  vDisplayNameLong := 'Quality';
  vDisplayHint := 'Target quality grade within quality standard ';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'QSTANDARD';
  vDisplayNameShort :='Quality Standard';
  vDisplayNameLong := 'Quality Standard';
  vDisplayHint := 'Standard for quality';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'NOCOILSTGT';
  vDisplayNameShort :='Number of coils tgt';
  vDisplayNameLong := 'Number of coils tgt';
  vDisplayHint := 'Target number of coils';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'OUTWEIGHTMIN';
  vDisplayNameShort :='Out Weight Min';
  vDisplayNameLong := 'Out Weight Minimum';
  vDisplayHint := 'Minimum weight of single output material in kgs';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'OUTWEIGHTMAX';
  vDisplayNameShort :='Out Weight Max';
  vDisplayNameLong := 'Out Weight Maximum';
  vDisplayHint := 'Maximum weight of single output material in kgs';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'SINGLEOUTWEIGHTTGT';
  vDisplayNameShort :='Single Out Weight Tgt';
  vDisplayNameLong := 'Single Out Weight Target';
  vDisplayHint := 'Target weight of single output in kgs';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'TOTALOUTWEIGHTTGT';
  vDisplayNameShort :='Total Out Weight Tgt';
  vDisplayNameLong := 'Total Out Weight Target';
  vDisplayHint := 'Target weight of total output in kgs';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'TRACTION';
  vDisplayNameShort :='Traction tests results';
  vDisplayNameLong := 'Traction tests results';
  vDisplayHint := 'Traction tests results';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'RESILIENCE';
  vDisplayNameShort :='Resilience tests results';
  vDisplayNameLong := 'Resilience tests results';
  vDisplayHint := 'Resilience tests results';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );


  vColumnName := 'SOLDTO';
  vDisplayNameShort :='Sold To';
  vDisplayNameLong := 'Sold To';
  vDisplayHint := 'Requesting customer';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'SOLDTOCODE';
  vDisplayNameShort :='Sold To Code';
  vDisplayNameLong := 'Sold To Code';
  vDisplayHint := 'Code of the requesting customer';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'SHIPTO';
  vDisplayNameShort :='Ship to';
  vDisplayNameLong := 'Ship to';
  vDisplayHint := 'Destination this order will be shipped to';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'SHIPTOCODE';
  vDisplayNameShort :='Ship to code';
  vDisplayNameLong := 'Ship to code';
  vDisplayHint := 'Code of the destination this order will be shipped to';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

               
  COMMIT;
END;
/


BEGIN
 kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => 'XREPHRMCOILSCHDETAIL');
 END;
/

BEGIN NULL; END;