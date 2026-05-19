
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "AMSESTP"."AMS_REPARACIONES_VD" ("FA_NR", "ERSTELLDATUM", "FAU_SYS_KZ", "AG_ID", "AG_LFDNR", "ANLAGE", "ME_ID", "REALIZADO", "PG_ID", "REWORK_REASON", "REWORK_CUT_HEAD", "REWORK_CUT_CENTER", "REWORK_CUT_TAIL", "RN") AS 
  select reparaciones.fa_nr, 
       reparaciones.erstelldatum, 
       reparaciones.fau_sys_kz, 
       reparaciones.ag_id, 
       reparaciones.ag_lfdnr, 
       reparaciones.anlage, 
       reparaciones.me_id,
       reparaciones.realizado, 
       reparaciones.pg_id,
       kmpqmqdprx.getpostepcharvalue(reparaciones.fa_nr, reparaciones.ag_id, 'REWORK_REASON').cvalue     as rework_reason,
       kmpqmqdprx.getpostepcharvalue(reparaciones.fa_nr, reparaciones.ag_id, 'REWORK_CUT_HEAD').nvalue   as rework_cut_head,
       kmpqmqdprx.getpostepcharvalue(reparaciones.fa_nr, reparaciones.ag_id, 'REWORK_CUT_CENTER').nvalue as rework_cut_center,
       kmpqmqdprx.getpostepcharvalue(reparaciones.fa_nr, reparaciones.ag_id, 'REWORK_CUT_TAIL').nvalue   as rework_cut_tail,
       rownum as rn
from  
(select fau.fa_nr, 
       fau.erstelldatum, 
       fau.sys_kz fau_sys_kz, 
       fag.ag_id, 
       fag.ag_lfdnr, 
       fagvp.anlage, 
       mat.me_id,
       'N' as realizado, 
       pgz.pg_id
from fau,
     fag,
     fagvp, 
     mat,
     pgz
where fau.fa_nr = fag.fa_nr
  and fag.fa_nr = fagvp.fa_nr 
  and fag.ag_id = fagvp.ag_id
  and fau.fa_nr = mat.fa_nr
  and fag.fa_nr = pgz.fa_nr (+)
  and fag.ag_id = pgz.ag_id (+)
  and mat.me_id = pgz.me_id  (+)
  and pgz.sys_kz(+) = 'A'
  and fau.fa_typ  = 'NP'
  and fagvp.prio  = 0 -- just one line for one step for rework po
  and fag.f_status not in ('EA', 'ET', 'BP')--('bp', 'et')
  and fag.outweightact is null
  and fau.sys_kz = 'A'
  and fag.sys_kz = 'A'
  and fagvp.sys_kz = 'A'
  and mat.sys_kz = 'A'
union 
select fau.fa_nr, 
       fau.erstelldatum, 
       fau.sys_kz fau_sys_kz, 
       fag.ag_id, 
       fag.ag_lfdnr, 
       pj.anlage, 
       pj.me_idoutput me_id,
       'S' as realizado, 
       pj.pg_id
from productionjournal pj,
     fau,
     fag
where pj.fa_nr = fau.fa_nr
  and pj.fa_nr = fag.fa_nr
  and pj.ag_id = fag.ag_id
  and pj.pjtype   = 'TREATMENT'
  and fau.fa_typ  = 'NP'
  and (fag.f_status = 'BP' or fag.f_status = 'ET')) reparaciones;


  GRANT SELECT ON "AMSESTP"."AMS_REPARACIONES_VD" TO "R_AMSESTP_RO";
  GRANT DELETE ON "AMSESTP"."AMS_REPARACIONES_VD" TO "R_AMSESTP_RW";
  GRANT INSERT ON "AMSESTP"."AMS_REPARACIONES_VD" TO "R_AMSESTP_RW";
  GRANT SELECT ON "AMSESTP"."AMS_REPARACIONES_VD" TO "R_AMSESTP_RW";
  GRANT UPDATE ON "AMSESTP"."AMS_REPARACIONES_VD" TO "R_AMSESTP_RW";

  /
DECLARE
  VOBJNAME DD_OBJ.OBJNAME%TYPE:= 'AMS_REPARACIONES_VD' ;
  vTables varchar2(200):= 'FAU,FAG';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName    => vObjName,
    PI_TABNAMELIST => vTables,
    pi_entityName  => vObjName,
    pi_tableComment=> 'null',
    pi_DDSystem    => 'PES-S-GUI',
    PI_PKLIST      => 'ME_ID');

 /* UPDATE DD_ATTR SET flagispk='Y'
  WHERE objname='AMS_REPARACIONES_VD'
  AND attrname IN ('ME_ID'); */



  COMMIT;
  
  kmpDDGenOnl.fillDDOnlTabs('AMS_REPARACIONES_VD');

  COMMIT;
  

END;