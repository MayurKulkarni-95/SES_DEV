CREATE OR REPLACE FORCE VIEW SEM_PGZA_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- VIEW:        SEM_PGZA_VD
--
-- DESCRIPTION: -
--
-- HISTORY:     -
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-10-02 14:30:51 +0530 #$ $Revision: 1095 $
-- (STD) last update #Author: SGrob # #Date:: 2020-05-07 12:13:39 +0200 ## #Revision: 170845 #
--
-- =========================================================================
    PGZA.*,
    PGZ.WERKSGUETE AS PGZGRADE,
    PG.VERSION PGVERSION,
    FAG.AgTyp,
    MAT.BEZEICHNUNG
  FROM
    PGZA,
    PGZ,
    PG,
    FAG,
    MAT
  WHERE PGZA.Pg_Id = PGZ.Pg_Id
   AND PGZA.Lfd_Zeile = PGZ.Lfd_Zeile
   AND PGZA.Lfd_Zeile_Sub = PGZ.Lfd_Zeile_Sub
   AND PGZ.Pg_Id = PG.Pg_Id
   AND (    PG.Sys_Kz = 'A'
        OR (PG.Sys_Kz = 'D' AND PG.P_Status = 5 AND PG.Aenddatum > SYSDATE - 30))
   AND PGZ.Lfd_Zeile > 0
   AND PGZA.Fa_Nr_Tgt = FAG.Fa_Nr (+)
   AND PGZA.Ag_Id_Tgt = FAG.Ag_Id (+)
   AND PGZA.ME_ID = MAT.Me_Id (+)
/

COMMENT ON TABLE SEM_PGZA_VD IS 
'SEM: Active line program output rows'
/
DECLARE
  vObjName dd_obj.objname%type:= 'SEM_PGZA_VD' ;
  vTables varchar2(200):= 'PGZA,FAG,MAT';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName    => vObjName,
    pi_tabNameList => vTables,
    pi_ddsystem    => 'SEM-GUI',
    pi_PKList      => 'PG_ID,LFD_ZEILE,LFD_ZEILE_SUB,LFD_NR_PGZA');
  COMMIT;
END;
/
BEGIN
  KMPDDGENONL.FILLDDONLTABS
  ( 
    PI_DD_OBJNAMES => 'SEM_PGZA_VD'
  );
  COMMIT;
END;
/
BEGIN NULL; END;
/



