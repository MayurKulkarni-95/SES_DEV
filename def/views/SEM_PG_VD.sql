CREATE OR REPLACE FORCE VIEW SEM_PG_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- VIEW:        SEM_PG_VD
--
-- DESCRIPTION: -
--
-- HISTORY:     -
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-08-27 21:09:50 +0530 #$ $Revision: 759 $
-- (STD) last update #Author: SGrob # #Date:: 2016-11-10 14:38:51 +0100 ## #Revision: 116300 #
--
-- =========================================================================
    P.*,
    DECODE(P.P_STATUS,3,'Y',4,'Y',8,'Y',9,'Y','N') AS KZREACTIVE,
    DECODE(P.P_STATUS,
         0,1,--planned
         1,1,--stored
         2,1,--blocked
         3,2,--released
         4,2,--processing
         5,3,--deleted/finished
         6,2,--interrupted
         7,DECODE(S.Sys_KzZuSetzen, 'D', 3, 1),--canceled
         8,2,--preparing
         9,2,--activated
         1 --undefined
       ) AS DISP_STATUS,
    A.Anlagenart,
    DECODE(P.VERSIONLASTVAL, P.VERSION, P.VALSTATUS, 'V') AS VALSTATUSCOMP,
    T.PgFilterTemplateHeadId,
    Attachment.ATTNAME,
    Attachment.ATTFORMAT,
    Attachment.ATTID,
    Attachment.REFID,
    Attachment.ATTBINARY,
    Attachment.ATTBINARY IMAGE,
    Attachment.ATTTYPE,
    Attachment.ATTTEXT,
    Attachment.ATTPATH,
    Attachment.DESCRIPTION
  FROM
    PG P,
    Anlage A,
    PgFilterTemplateHead T,
    VLPgP_Status S,
    SEM_PGATTACHMENT_EDIT_VD Attachment
  WHERE (   P.Sys_Kz = 'A'
        OR (P.Sys_Kz = 'D' AND P.P_Status IN (5,7) AND P.Aenddatum > SYSDATE - 30))
   AND P.Anlage = A.Anlage
   AND P.Pg_Typ = 'PR'
   AND P.ScheduleTemplate = T.TemplateName (+)
   AND P.PG_ID = Attachment.PG_ID (+)
   AND (Attachment.ROWNO = 1 OR Attachment.ROWNO IS NULL)
   AND S.P_Status = P.P_Status
/

COMMENT ON TABLE SEM_PG_VD IS
'SEM: Active line programs'
/
DECLARE
  vObjName dd_obj.objname%type:= 'SEM_PG_VD' ;
  vTables varchar2(200):= 'PG,ANLAGE,PGFILTERTEMPLATEHEAD,GLO_ATTACHMENT';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName    => vObjName,
    pi_tabNameList => vTables,
    pi_ddsystem    => 'SEM-GUI',
    pi_PKList      => 'PG_ID');
  COMMIT;
END;
/
-- final NOP command
BEGIN NULL; END;
/
