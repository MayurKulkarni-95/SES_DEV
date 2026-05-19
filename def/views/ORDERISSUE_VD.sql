CREATE OR REPLACE FORCE VIEW ORDERISSUE_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2013 PSI Metals
--
-- VIEW:        ORDERISSUE_VD.sql
--
-- DESCRIPTION: Production Order issue overview
--
--   Attention: The View should be called
--                - for FAU relation with FA_NRKey = <FA_NR>
--                - for TAP/TAUP relation with AU_NR=<AU_NR>/TAPVersion=<TAPversion>/
--                  (UPos_Nr=<UPos_nr>) and FA_NRKey IS NULL
--
-- HISTORY:     2013-06-04 moer create
--
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-21 13:58:05 +0530 #$ $Revision: 270 $
-- (STD) last update #Author: sbulanca # #Date:: 2014-07-14 17:35:09 +0200 ## #Revision: 75933 #
--
-- =========================================================================
    F.FA_NR FA_NRKey,
    O.ORDERISSUEID,
    O.ORDERISSUETYPE,
    O.REFTYPE,
    O.AU_NR,
    O.TAPVERSION,
    O.UPOS_NR,
    O.FA_NR,
    O.POS,
    O.FLAGISBLOCKING,
    O.REMARK,
    O.WORKFLOWSTATUS,
    O.SEVERITY,
    O.QUANTITYAFFECTED,
    O.ISSUEREASON,
    O.DTSETTLED,
    O.REMARKSETTLED,
    O.SYSTEM,
    O.USERIDCREATED,
    O.DTCREATED,
    O.USERIDUPDATED,
    O.DTUPDATED,
    O.DTARCHIVED,
    O.UPDCOUNTER
  FROM
    ORDERISSUE O, FAU F
  WHERE O.SYS_KZ = 'A'
    AND (   (O.RefType='FAU'  AND O.FA_NR=F.FA_NR)
         OR (O.RefType='TAP'  AND O.AU_NR=F.AU_NR AND O.TAPVersion=F.TAPVersion)
         OR (O.RefType='TAUP' AND O.AU_NR=F.AU_NR AND O.TAPVersion=F.TAPVersion AND O.UPos_Nr=F.UPos_Nr)
        )
UNION
SELECT
    NULL FA_NRKey,
    O.ORDERISSUEID,
    O.ORDERISSUETYPE,
    O.REFTYPE,
    O.AU_NR,
    O.TAPVERSION,
    O.UPOS_NR,
    O.FA_NR,
    O.POS,
    O.FLAGISBLOCKING,
    O.REMARK,
    O.WORKFLOWSTATUS,
    O.SEVERITY,
    O.QUANTITYAFFECTED,
    O.ISSUEREASON,
    O.DTSETTLED,
    O.REMARKSETTLED,
    O.SYSTEM,
    O.USERIDCREATED,
    O.DTCREATED,
    O.USERIDUPDATED,
    O.DTUPDATED,
    O.DTARCHIVED,
    O.UPDCOUNTER
  FROM
    ORDERISSUE O, TAP T
  WHERE O.SYS_KZ = 'A'
    AND (   (O.RefType='TAP'  AND O.AU_NR=T.AU_NR AND O.TAPVersion=T.TAPVersion)
         OR (O.RefType='TAUP' AND O.AU_NR=T.AU_NR AND O.TAPVersion=T.TAPVersion)
        )
ORDER BY 2 ASC
/

BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => 'ORDERISSUE_VD',
    pi_tabNameList  => 'ORDERISSUE,FAU,TAP',
    pi_tableComment => 'POL: Order issue information ## Auftragssperren/-Freigaben �bersicht',
    pi_ddsystem     => 'POL-GUI',
    pi_PKList       => 'ORDERISSUEID' );
  COMMIT;
END;
/
BEGIN NULL; END;
/



