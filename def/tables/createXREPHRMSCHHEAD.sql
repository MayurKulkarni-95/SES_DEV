-- =========================================================================
--              Copyright (C) 2019 PSI Metals
--
-- SCRIPT:      XREPHRMSCHHEAD.sql
--
-- DESCRIPTION: create table XREPHRMSCHHEAD and add columns/comments to it.
--              LineSequence resume report head information.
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
  vTableName := 'XREPHRMSCHHEAD';

  -- Start TABLE Drop / Create
  --
  gloDropExistingObject('TABLE', vTableName, 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tab' ||vTableName);
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER(vTableName);
  
  L_CreateCustomTableWithFirstColumn (
    vTableName
  , 'AMS LineSequence resume report head information. Used for coil and tundish resume.'
  , 'ID'
  , 'NUMBER'
  , 'Unique identification number of report');
  --
  -- END TABLE Drop / Create

  vColumnName    := 'SEQUENCE';
  vColumnComment := 'Identification of the line schedule header (PG pk)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(20 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'GRADES';
  vColumnComment := 'Comma separated different grades in the report';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(128 CHAR)', NULL
                        , vColumnComment);


  vColumnName    := 'REMARKS';
  vColumnComment := 'Comments on the report';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(512 CHAR)', NULL
                        , vColumnComment);
  
  vColumnName    := 'FORMAT';
  vColumnComment := 'Min and max target widths';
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
                        
  L_SetPK (vTableName, 'ID');

  -- gen trigger
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER(vTableName));

  -- Generate table package
    gloGen.genPack2Db (vTableName,'','GLOBAL');

END;
/

DECLARE
  vTableName VARCHAR2(30) := 'XREPHRMSCHHEAD';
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

  vTableName := 'XREPHRMSCHHEAD';

  tabDD_OBJ.sel(vTableName, vrDD_OBJ);
  kmpDDGen.fillDdObj(vrDD_OBJ.OBJNAME, vrDD_OBJ.DDSYSTEM
                    ,pi_FillGUI_ATTR   => TRUE
                    ,pi_FillVewRefs    => FALSE
                    ,pi_OverwriteText  => FALSE
                    );

  vColumnName := 'ID';
  vDisplayNameShort :='Id';
  vDisplayNameLong := 'Id';
  vDisplayHint := 'Id';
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
  vDisplayNameShort :='Sequence';
  vDisplayNameLong := 'Sequence';
  vDisplayHint := 'Identification of the line schedule header';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'GRADES';
  vDisplayNameShort :='Grades';
  vDisplayNameLong := 'Grades';
  vDisplayHint := 'Comma separated different grades in the report';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'REMARKS';
  vDisplayNameShort :='Remarks';
  vDisplayNameLong := 'Remarks';
  vDisplayHint := 'Comments on the report';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'fr'
               );
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'de'
               );

  vColumnName := 'FORMAT';
  vDisplayNameShort :='Format';
  vDisplayNameLong := 'Format';
  vDisplayHint := 'Min and max target widths';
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
 kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => 'XREPHRMSCHHEAD');
 END;
/

BEGIN NULL; END;