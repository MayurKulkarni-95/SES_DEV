CREATE OR REPLACE FORCE VIEW SEM_PGATTACHMENT_EDIT_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        SEM_PGATTACHMENT_EDIT_VD
--
-- DESCRIPTION: View for the gloAttachments for the PG.
--
-- HISTORY:     rsalt 2023-08-27 created
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-08-31 20:45:41 +0530 #$ $Revision: 793 $
--
-- =========================================================================
  AR.PG_ID,
  AR.REFID,
  AR.REFCATEGORY,
  ROW_NUMBER() OVER (PARTITION BY AR.PG_ID ORDER BY AR.DTCREATED) AS ROWNO,
  A.ATTNAME,
  A.ATTFORMAT,
  A.ATTID,
  A.ATTBINARY,
  A.ATTBINARY IMAGE,
  A.ATTTYPE,
  A.ATTTEXT,
  A.ATTPATH,
  A.DESCRIPTION,  
  A.ATTR1,
  A.ATTR2,
  A.ATTR3,
  A.SCOPE,
  A.SYS_KZ,
  A.SEARCHWORDS,
  A.USERIDCREATED,
  A.DTCREATED,
  A.USERIDUPDATED,
  A.DTUPDATED,
  A.UPDATECOUNTER
  FROM GLO_ATTACHMENTREF AR, GLO_ATTACHMENT A
 WHERE AR.AttId = A.AttId
   AND AR.SYS_KZ = 'A'
   AND AR.RefCategory = gloAttachment.getPGAttachment
/

DECLARE
  vObjName dd_obj.objname%type:= 'SEM_PGATTACHMENT_EDIT_VD';
  vTables varchar2(200):= 'GLO_ATTACHMENTREF,GLO_ATTACHMENT';
BEGIN
-- Attentation: make sure that the columns REFCATEGORY (PGZREMARK) and
-- ATTTYPE (TEXT) have default values from the DD.

  gloGen.genInsteadTrigger2Db(
    pi_ObjName      => vObjName,
    pi_ProcName     => NULL,
    pi_PackageName  => 'dlgSEMPrx',
    pi_Tables       => 'GLO_ATTACHMENT GLO_ATTACHMENTREF',
    pi_PreBlock     => 'IF UPDATING THEN '||
                       '  tabGLO_Attachment.sel(:old.AttId, vNewRec1);'||
                       '  tabGLO_AttachmentRef.sel(:old.RefId, vNewRec2);'||
                       --'                 pi_ForUpdate => TRUE); '||
                       'END IF; ',
    -- special parameter settings to allow usage of common ins/upd/sel
    -- methods also for use-case specific attachment views
    -- (by avoiding dependency to the view in API of ins/upd/del and by using
    -- a common suffix for ins/upd/del via common alias with pi_ShortObjName)
    -- => Note: if you want to use special ins/upd/del methods for a
    --          use-case specific GLO_Attachment view (e.g. MatRemark_VD),
    --          then comment the following 2 lines and check/set pi_PackageName
    --          to call the specific dlg-Package
    pi_ShortObjName      => 'SEM_PGATTACHMENT_VD',
    pi_PassTableRecsOnly => TRUE
  );

  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_EntityName   => 'GLO_ATTACHMENT',
    pi_ddsystem     => 'SEM-GUI',
    pi_PKList       => 'ATTID');

  UPDATE DD_ATTR SET VALUEDEFAULT = 'BINARY' WHERE OBJNAME = vObjName AND ATTRNAME = 'ATTTYPE';
  UPDATE DD_ATTR SET VALUEDEFAULT = gloAttachment.getPGAttachment WHERE OBJNAME = vObjName AND ATTRNAME = 'REFCATEGORY';
  UPDATE DD_ATTR SET FLAGISREQUIRED = 'N' WHERE OBJNAME = vObjName AND ATTRNAME = 'ATTID';
  UPDATE DD_ATTR SET ATTRSOURCE = 'TRANSIENT' WHERE OBJNAME = vObjName AND ATTRNAME = 'IMAGE';
  UPDATE DDGUI_ATTR SET FOREIGNKEY = 'PES-S-GUI::SEM_PGATTACHMENT_VD|ATTID' WHERE OBJNAME = vObjName AND ATTRNAME = 'ATTID';
  UPDATE DDGUI_ATTR SET FOREIGNKEY = 'CORE::PG|PG_ID' WHERE OBJNAME = vObjName AND ATTRNAME = 'PG_ID';
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'N', FLAGINEDIT = 'N'  WHERE OBJNAME = vObjName;
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y', FLAGINEDIT = 'Y', EDITORDER = 10 WHERE OBJNAME = vObjName AND ATTRNAME = 'ATTNAME';
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y', FLAGINEDIT = 'Y', EDITORDER = 20, WIDGETTYPE= 'IMAGE' WHERE OBJNAME = vObjName AND ATTRNAME = 'IMAGE';
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'N', FLAGINEDIT = 'Y', EDITORDER = 30 WHERE OBJNAME = vObjName AND ATTRNAME = 'ATTFORMAT';
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y', FLAGINEDIT = 'Y', EDITORDER = 40 WHERE OBJNAME = vObjName AND ATTRNAME = 'DESCRIPTION';
  UPDATE DD_OBJTEXT SET DISPLAYNAMELONG = 'Attachments', DISPLAYNAMESHORT = 'Attachments', DISPLAYHINT= 'Attachments' WHERE OBJNAME = vObjName AND LNGCODE = 'en';  

  kmpDDGenOnl.fillDDOnlTabs (pi_DD_ObjNames  => vObjName);

  COMMIT;
END;
/

COMMENT ON TABLE SEM_PGATTACHMENT_EDIT_VD IS
'SEM: View for the gloAttachments for the PG'
/
