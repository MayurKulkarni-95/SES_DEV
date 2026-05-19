-- =========================================================================
--              Copyright (C) 2019 PSI Metals
--
-- SCRIPT:      XDCPC.sql
--
-- DESCRIPTION: create table XDCPC and add columns/comments to it.
--              Possibles ranges of width and thickness for each family/grade/quality.
--
-- last update $Author: mani.saxena $ $Date: 2025-11-04 21:03:50 +0530 (Tue, 04 Nov 2025) $Revision:  $
--
-- HISTORY:    Susana Barreras 2023-08-28 created
--             sbarreras       2024-05-30 modified structure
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
  vTableName := 'XDCPC';

  -- Start TABLE Drop / Create
  --
  gloDropExistingObject('TABLE', vTableName, 'CASCADE CONSTRAINTS');
  gloDropExistingObject('PACKAGE', 'tab' ||vTableName);
  DELETE FROM GLO_GenTriggerConf WHERE TableName = UPPER(vTableName);

  L_CreateCustomTableWithFirstColumn (
    vTableName
  , 'AMS DCPC (Design of Quality of Product/Client) master data is used to determine the possibles width and thickness ranges for a grade/quality'
  , 'SERNO'
  , 'NUMBER(7)'
  , 'Serial No');
  --
  -- END TABLE Drop / Create
  vColumnName    := 'GRADE';
  vColumnComment := 'Steel Grade';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(500 CHAR)', NULL
                        , vColumnComment);  
						
  vColumnName    := 'QUALITY';
  vColumnComment := 'Quality of the material';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(30 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'FORMAT';
  vColumnComment := 'Format of the material (Black Coil or Pickled Coil)';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(2 CHAR)', NULL
                        , vColumnComment);

  vColumnName    := 'MINWIDTH';
  vColumnComment := 'Minimum width';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,0)', NULL
                        , vColumnComment);

  vColumnName    := 'MAXWIDTH';
  vColumnComment := 'Maximum width';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,0)', NULL
                        , vColumnComment);

  vColumnName    := 'MINTHICKNESS';
  vColumnComment := 'Minimum thickness';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,3)', NULL
                        , vColumnComment);

  vColumnName    := 'MAXTHICKNESS';
  vColumnComment := 'Maximum thickness';
  L_AddColumnAndComment ( vTableName, vColumnName, 'NUMBER(5,3)', NULL
                        , vColumnComment);

  vColumnName    := 'FEASIBILITY';
  vColumnComment := 'Feasibility';
  L_AddColumnAndComment ( vTableName, vColumnName, 'VARCHAR2(3 CHAR)', NULL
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
                        
  L_SetPK (vTableName, 'SERNO');	

  -- gen trigger
    gloGen.genStdTrigger2DbAutoDetect(pi_Table => UPPER(vTableName));

  -- Generate table package
    gloGen.genPack2Db (vTableName,'','GLOBAL');

END;
/

DECLARE
  vTableName VARCHAR2(30) := 'XDCPC';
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

  vTableName := 'XDCPC';

  tabDD_OBJ.sel(vTableName, vrDD_OBJ);
  kmpDDGen.fillDdObj(vrDD_OBJ.OBJNAME, vrDD_OBJ.DDSYSTEM
                    ,pi_FillGUI_ATTR   => TRUE
                    ,pi_FillVewRefs    => FALSE
                    ,pi_OverwriteText  => FALSE
                    );

  vColumnName       := 'GRADE';
  vDisplayNameShort := 'Grade';
  vDisplayNameLong  := 'Grade';
  vDisplayHint      := 'Cast grade';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'Grado';
  vDisplayNameLong  := 'Grado';
  vDisplayHint      := 'Grado';               
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'QUALITY';
  vDisplayNameShort := 'Quality';
  vDisplayNameLong  := 'Quality';
  vDisplayHint      := 'Quality of the material';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'Calidad';
  vDisplayNameLong  := 'Calidad';
  vDisplayHint      := 'Calidad del material';                 
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'FORMAT';
  vDisplayNameShort := 'Format';
  vDisplayNameLong  := 'Format';
  vDisplayHint      := 'Format of the material (black coil or pickled coil)';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'Formato';
  vDisplayNameLong  := 'Formato';
  vDisplayHint      := 'Formato (bobina negra o decapada)';                
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'MINWIDTH';
  vDisplayNameShort := 'Min. width';
  vDisplayNameLong  := 'Minimum width';
  vDisplayHint      := 'Minimun width acceptable for the range thickness';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'AnchoMin';
  vDisplayNameLong  := 'Ancho mínimo';
  vDisplayHint      := 'Ancho mínimo aceptable';               
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'MAXWIDTH';
  vDisplayNameShort := 'Max. width';
  vDisplayNameLong  := 'Maximum width';
  vDisplayHint      := 'Maximun width acceptable for the range thickness';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'AnchoMax';
  vDisplayNameLong  := 'Ancho máximo';
  vDisplayHint      := 'Ancho máximo aceptable';                
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'MINTHICKNESS';
  vDisplayNameShort := 'Min. thickness';
  vDisplayNameLong  := 'Minimum thickness';
  vDisplayHint      := 'Minimun thickness range';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'EspesorMin';
  vDisplayNameLong  := 'Espesor mínimo';
  vDisplayHint      := 'Espesor mínimo aceptable';                 
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'MAXTHICKNESS';
  vDisplayNameShort := 'Max. thickness';
  vDisplayNameLong  := 'Maximum thickness';
  vDisplayHint      := 'Maximun thickness range';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'EspesorMax';
  vDisplayNameLong  := 'Espesor máximo';
  vDisplayHint      := 'Espesor máximo aceptable';                 
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  vColumnName       := 'FEASIBILITY';
  vDisplayNameShort := 'Feasibility';
  vDisplayNameLong  := 'Feasibility';
  vDisplayHint      := 'Feasibility';
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'en'
               );
  vDisplayNameShort := 'Viabilidad';
  vDisplayNameLong  := 'Viabilidad';
  vDisplayHint      := 'Viabilidad';               
  L_SetAttrText( pi_table    => vTableName, pi_attrName => vColumnName, pi_displayShort => vDisplayNameShort, pi_displayLong => vDisplayNameLong, pi_displayHint => vDisplayHint
               , pi_lngCode  => 'es'
               );

  COMMIT;
END;
/


BEGIN
 kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => 'XDCPC');
END;
/

BEGIN NULL; END;