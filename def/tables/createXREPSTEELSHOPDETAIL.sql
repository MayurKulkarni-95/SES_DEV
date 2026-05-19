-- =========================================================================
--              Copyright (C) 2019 PSI Metals
--
-- SCRIPT:      XREPSTEELSHOPDETAIL.sql
--
-- DESCRIPTION: create table XREPSTEELSHOPDETAIL and add columns/comments to it.
--              Steel Shop report detail information.
--
-- last update $Author: calvarez $ $Date: 2023-10-03 20:48:34 +0530 (Tue, 03 Oct 2023) $Revision:  $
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
  vTableName := 'XREPSTEELSHOPDETAIL';

  -- Start TABLE Drop / Create
  --
  gloDropExistingObject('TABLE', vTableName, 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tab' ||vTableName);
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER(vTableName);

  L_CreateCustomTableWithFirstColumn (
    vTableName
  , 'AMS Steel shop report detail information'
  , 'REPID'
  , 'NUMBER'
  , 'Unique identification number of report');
  --
  -- END TABLE Drop / Create
  
  vColumnName    := 'SEQUENCE';
  vColumnComment := 'Identification of the line schedule header (PG pk)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(20 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'TUNDISHID';
  vColumnComment := 'Tundish Id';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR(4 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'GRADE';
  vColumnComment := 'Heat Grade';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(4 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'SURFQUAL';
  vColumnComment := 'Surface quality';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(2)', NULL
                        , vColumnComment);

  vColumnName    := 'RESIDLEV';
  vColumnComment := 'Residual level';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(2)', NULL
                        , vColumnComment);                        
                        
  vColumnName    := 'COPPERTGT';
  vColumnComment := 'Copper percentaje target';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(4)', NULL
                        , vColumnComment);                     
                     
  vColumnName    := 'COPPERFAIL';
  vColumnComment := 'Copper percentaje at which the order is considered unmet';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(4)', NULL
                        , vColumnComment);
                         
  vColumnName    := 'COPPERREJ';
  vColumnComment := 'Copper percentaje at which the order is rejected';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(4)', NULL
                        , vColumnComment);
                                                                        
  vColumnName    := 'PLANNEDWIDTH';
  vColumnComment := 'Planned width in millimeters ';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(24,6)', NULL
                        , vColumnComment);
                        
--  vColumnName    := '?';
--  vColumnComment := 'creation date of the data record';
--  L_AddColumnAndComment ( vTableName, vColumnName, 'DATE', NULL
--                        , vColumnComment);                     

  vColumnName    := 'CLIENT';
  vColumnComment := 'Requesting customer';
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
                        
  L_SetPK (vTableName, 'REPID, TUNDISHID');

  -- gen trigger
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER(vTableName));

  -- Generate table package
    gloGen.genPack2Db (vTableName,'','GLOBAL');

END;
/

DECLARE
  vTableName VARCHAR2(30) := 'XREPSTEELSHOPDETAIL';
  vrDD_OBJ DD_OBJ%ROWTYPE;
BEGIN
--  tabDD_OBJ.sel(vTableName, vrDD_OBJ);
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

  vTableName := 'XREPSTEELSHOPDETAIL';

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

  vColumnName := 'SEQUENCE';
  vDisplayNameShort :='Line schedule header id';
  vDisplayNameLong := 'Line schedule header id';
  vDisplayHint := 'Identification of the line schedule header (PG pk)';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );
               
  vColumnName := 'TUNDISHID';
  vDisplayNameShort :='Tundish Id';
  vDisplayNameLong := 'Tundish Id';
  vDisplayHint := 'Tundish Id';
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
               
  vColumnName := 'SURFQUAL';
  vDisplayNameShort :='Surface queality';
  vDisplayNameLong := 'Surface queality';
  vDisplayHint := 'Surface queality';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'RESIDLEV';
  vDisplayNameShort :='Residual level';
  vDisplayNameLong := 'Residual level';
  vDisplayHint := 'Residual level';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );    

  vColumnName := 'COPPERTGT';
  vDisplayNameShort :='Copper target';
  vDisplayNameLong := 'Copper target';
  vDisplayHint := 'Copper percentaje target';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );  

  vColumnName := 'COPPERFAIL';
  vDisplayNameShort :='Copper failed';
  vDisplayNameLong := 'Copper failed';
  vDisplayHint := 'Copper percentaje failed';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );  

  vColumnName := 'COPPERREJ';
  vDisplayNameShort :='Copper rejected';
  vDisplayNameLong := 'Copper rejected';
  vDisplayHint := 'Copper percentaje rejected';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );  

  vColumnName := 'CLIENT';
  vDisplayNameShort :='Client';
  vDisplayNameLong := 'Client';
  vDisplayHint := 'Client';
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
 kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => 'XREPSTEELSHOPDETAIL');
 END;
/

BEGIN NULL; END;