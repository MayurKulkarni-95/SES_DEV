
CREATE OR REPLACE FORCE EDITIONABLE VIEW "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" ("ME_ID", "FECLAMIN", "NUMSECUE", "CODBOBPL", "COIL_ID", "P_ENTRADA", "P_SALIDA", "CODPEDLA", "CODCLACA", "CAL_ACB", "NUMANCHO", "NUMESPES", "LONG_CAL", "CODDEF1", "CODMOD1", "CODDEF2", "CODMOD2", "CODDEF3", "CODMOD3", "CODDEF4", "CODMOD4", "CODDEF5", "CODMOD5", "CODDEF6", "CODMOD6", "CODDEF7", "CODMOD7", "CODDEF8", "CODMOD8", "CODDEF9", "CODMOD9", "CODDEF10", "CODMOD10", "CODDEF11", "CODMOD11", "CODDEF12", "CODMOD12", "CODDEF13", "CODMOD13", "CODDEF14", "CODMOD14", "CODDEF15", "CODMOD15", "DEFECTO", "OBS_PED", "OBS_BOB_DECAPADA", "OBS_CALIDAD", "OBS_BOB_NEGRA", "INDSKINP", "CODACEIT", "CANMINGR", "CANMAXGR", "NUMTRARE_YS2", "NUMTRARE_YS5", "NUMTRARE_YSH", "NUMTRARE_YSL", "NUMTRARM", "NUMTRACA", "NUMRUGOS", "CODESTAD", "FECACEPT", "CODPEDAS", "CODEMBFL", "CODTIPCE", "NUMCERTI", "FECENAPA", "CODUBICA", "NEMUBICA", "CODCLTFI", "DENCLTFI", "CODCLTSO", "DENCLTSO", "CODBOBN2", "CANRESAL", "NUMDIAIN", "INPWCTY", "OUTWCTY", "AVGSCAB", "MAXSCAB", "AVGSKPA", "FECSEMCO", "FIRSTCAU", "SECONCAU", "CODCOLN2", "CODNORSP", "CODCALSP", "BOBCALSU", "PEDCALSU", "NUMTOEDO", "NUMTOEEO", "FAMNORMA", "NUMESPED", "UFSESTAO", "DENSANEO", "CANSANMT", "CANSANCE", "CANSANCO", "DENREPAR", "LENGTHBO", "NUMDIAEX", "CODPLAN2", "CODPDSAP", "CANEMCO2", "PORCCHAT") AS 
  select mat_decapada.me_id me_id,
        (select dvalue from  matchar where charname = 'PRODUCTION_DATI' and me_id = mat_decapada.me_id) feclamin,
        '' numsecue,
        entmatprx.getprogrampickledno(mat_decapada.me_id) codbobpl,
        mat_decapada.bezeichnung coil_id,
        pj.gewinput p_entrada,
        pj.gewoutput p_salida,
        (select cvalue from  matchar where charname = 'PROD_ORDER_ID' and me_id = mat_decapada.me_id) codpedla, 
        mat_decapada.xcalidad  codclaca,
        entmatprx.getquality(mat_decapada.me_id) cal_acb,
        mat_decapada.breite numancho,
        mat_decapada.dicke numespes,
        (round((nvl(mat_decapada.xcommercialweight,mat_decapada.xprocessweight)*1000)/(mat_decapada.breite*mat_decapada.dicke*gloparameterprj.getdensitydefault),0)) long_cal,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,1)      coddef1, 
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,1)  codmod1,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,2)      coddef2,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,2)  codmod2,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,3)      coddef3,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,3)  codmod3,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,4)      coddef4,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,4)  codmod4,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,5)      coddef5,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,5)  codmod5,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,6)      coddef6,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,6)  codmod6,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,7)      coddef7,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,7)  codmod7,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,8)      coddef8,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,8)  codmod8,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,9)      coddef9,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,9)  codmod9,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,10)     coddef10,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,10) codmod10,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,11)     coddef11,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,11) codmod11,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,12)     coddef12,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,12) codmod12,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,13)     coddef13,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,13) codmod13,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,14)     coddef14,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,14) codmod14,
        kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,15)     coddef15,
        kmpamsfgenericprx.cod_mod_defecto(mat_decapada.me_id,15) codmod15,
       RTRIM(REGEXP_REPLACE(kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,1)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,2)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,3)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,4)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,5)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,6)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,7)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,8)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,9)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,10)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,11)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,12)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,13)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,14)||';'||
		kmpamsfgenericprx.cod_defecto(mat_decapada.me_id,15),';{2;}', ';'),';')
		defecto,
        '' obs_ped,
        mat_decapada.bemerkung obs_bob_decapada,
        xrv.remark obs_calidad,
        mat_negra.bemerkung obs_bob_negra,
        (select decode(nvalue,'Y','S','N') from pochar where charname = 'CP_SKINPASSPROCESSCD' and poid = po.masterpoid) indskinp,
        entmatprx.getoilingcode (mat_decapada.me_id) codaceit,
        (select nvalue from pochar where charname = 'CP_OILQTYCHOICE1MIN' and poid = po.masterpoid) canmingr,
        (select nvalue from pochar where charname = 'CP_OILQTYCHOICE1MAX' and poid = po.masterpoid) canmaxgr,
        ccmmtr.l2_rp02  numtrare_ys2, 
        ccmmtr.l2_rp05 numtrare_ys5,
        ccmmtr.l2_reh numtrare_ysh,
        ccmmtr.l2_rel numtrare_ysl,
        ccmmtr.l2_rm numtrarm,    
        ccmmtr.l2_a numtraca, 
        '' numrugos, -- Han pedido desde calidad que se mantengan sin valor
        '' codestad, -- Han pedido desde calidad que se mantengan sin valor
        '' fecacept, -- Han pedido desde calidad que introduzca el valor de fecenapa, como ese valor se saca en otro campo por ahora lo dejo en blanco
        po.masterpoid codpedas,
        nvl((select cvalue from matchar where charname = 'CP_PACKCD' and matchar.me_id = mat_decapada.me_id),kmpqmdefecttestmodprx.getpocharfrommat(mat_decapada.me_id,'CP_PACKCD')) codembfl,
        (select vl.description
         from pochar po,
              vlgeneralelem vl 
         where po.cvalue = vl.key
           and vl.dd_domainname = 'ZA_PRD_MILCER'
           and po.charname = 'CP_MILLCERTTYPE'
           and po.poid = po.masterpoid) codtipce,
        '' numcerti, -- A la espera de que se desarrolle el tema de los certificados.
        mat_decapada.xapadate fecenapa,
        lager.feldbez codubica,
        lager.locationdisptext nemubica,
        (select cvalue from pochar where charname = 'CODSHPTO' and poid = po.masterpoid) codcltsi,  
        (select cvalue from pochar where charname = 'SHIPTO' and poid = po.masterpoid) dencltsi,    
        (select cvalue from pochar where charname = 'CODSLDTO' and poid = po.masterpoid) codcltso,  
        (select cvalue from pochar where charname = 'SOLDTO' and poid = po.masterpoid) dencltso,         
        mat_negra.bezeichnung codbobn2,
        mat_decapada.gewbrutto canresal, 
        mat_decapada.innendm numdiain,
        (select nvalue from  matchar where charname = 'INPUT_WASH_CTY' and me_id = mat_decapada.me_id) inpwcty,
        (select nvalue from  matchar where charname = 'OUTPUT_WASH_CTY' and me_id = mat_decapada.me_id) outwcty,
        (select nvalue from  matchar where charname = 'AVG_SCABREAK_ELON' and me_id = mat_decapada.me_id) avgscab,
        (select nvalue from  matchar where charname = 'MAX_SCABREAK_ELON' and me_id = mat_decapada.me_id) maxscab,
        (select nvalue from  matchar where charname = 'AVG_SKPASS_ELON' and me_id = mat_decapada.me_id) avgskpa,
        (select cvalue from pochar  where charname = 'FECSEMCO' and poid = po.masterpoid) fecsemco,
        (select fehlertyp from matfehler where me_id = mat_decapada.me_id and xflag_1achoice = 'Y' and rownum = 1) firstcau,
        (select fehlertyp from matfehler where me_id = mat_decapada.me_id and xflag_2achoice = 'Y' and rownum = 1) seconcau,
        mat_decapada.heatno codcoln2,
        (select cvalue from pochar where charname = 'CP_STGRNAME' and poid = po.masterpoid) codnorsp,
        (select cvalue from pochar where charname = 'CP_STGRSTDNAME' and poid = po.masterpoid) codcalsp,
        (select cvalue from matchar where charname = 'SURFACE_ASPECT' and matchar.me_id = mat_decapada.me_id) bobcalsu,
        (select cvalue 
         from pochar  
         where charname = 'SURFACE_ASPECT' and poid =(select cvalue from  matchar where charname = 'PROD_ORDER_ID' and me_id = mat_decapada.me_id)) pedcalsu,
        (select nvalue from pochar  where charname = 'CP_THKTOLMINUS' and poid = po.masterpoid) numtoedo,
        (select nvalue from pochar  where charname = 'CP_THKTOLPLUS' and poid = po.masterpoid) numtoeeo,
        (select cvalue from pochar  where charname = 'CP_STGRFAMILY' and poid = po.masterpoid) famnorma,
        po.outthicknesstgtgeo numesped,
        (select cvalue from pochar where charname = 'USO_FINAL_SESTAO' and poid = po.masterpoid) ufsestao,      
        rework.rework_reason densaneo,
        rework.rework_cut_head cansanmt,
        rework.rework_cut_center cansance,
        rework.rework_cut_tail cansanco, 
        rework.anlage denrepar,
        mat_decapada.laenge lengthbo,
        mat_decapada.diagonale numdiaex,
        nvl(mat_decapada.xslabid,'colada planchon de partida') codplan2,
        (select cvalue from pochar where charname = 'CODPDSAP' and poid = po.masterpoid) codpdsap,
        (select nvalue from  matchar where charname = 'TOTEMCO2' and me_id = mat_decapada.me_id) canemco2,
        (select nvalue from  matchar where charname = 'SCRAP_PERCENTAGE' and me_id = mat_decapada.me_id) porcchat
from mat mat_decapada,                         -- Bobina decapada
     mat mat_negra,                            -- Bobina negra correspondiente a la bobina decapada
     xheat,                                    -- Coladas
     lager,                                    -- Ubicaciones
     xqd_mech_tensile_vd ccmmtr,               -- Características mecánicas traccion de la bobina negra.
     xqd_result_vd xrv,                        -- Datos de la pantalla de calidad (si realentiza mucho se podría tirar contra la tabla xmat_qd).
     productionjournal pj,                     -- Diario de producción    
     (select fau.masterpoid,
             fau.fa_nr,
             fau.outthicknesstgtgeo
      from fau, 
           tap
      where fau.au_nr = tap.au_nr 
      and fau.tapversion = tap.tapversion) po, -- Ordenes de producción
      (select a.me_id, a.rework_reason,  
             a.rework_cut_head,  
             a.rework_cut_center,  
             a.rework_cut_tail,  
             a.anlage,   
             decode(a.flag_done,'Y','S','N') flag_done
      from (select  xqd_rework_vd.*,
                    row_number() over (partition by xqd_rework_vd.me_id order by  xqd_rework_vd.rn asc)  numero
            from xqd_rework_vd
            where xqd_rework_vd.fa_nr <> 'NEW') a
      where a.numero = 1) rework               -- Primero de los rework         
where substr(mat_decapada.me_id,1,length(mat_decapada.me_id) - 2) = mat_negra.me_id
  and mat_decapada.heatno = xheat.heatid (+)
  and nvl(mat_decapada.me_idverbund,mat_decapada.me_id) = lager.me_id (+)
  and mat_decapada.me_id = xrv.me_id (+)
  and mat_decapada.fa_nr = po.fa_nr (+)
  and mat_negra.me_id = ccmmtr.me_id (+)  
  and mat_decapada.me_id = rework.me_id(+)
  and mat_negra.me_id = pj.me_idinput (+)
  and mat_decapada.me_id = pj.me_idoutput (+)
  and mat_decapada.erpmaterialnr = 'HR-PI-6' 
  and nvl(mat_decapada.kzsim, 'N') = 'N' -- Que no sea un material simulado/virtual
  and mat_decapada.typ = 'RG';

   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."ME_ID" IS 'MAT: ALS/PES/WTM: unique, if applicable, artificial material identification';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FECLAMIN" IS 'Fecha de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMSECUE" IS 'Número de programa';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODBOBPL" IS 'Número de bobina dentro del programa';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."COIL_ID" IS 'Código de bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."P_ENTRADA" IS 'Peso de entrada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."P_SALIDA" IS 'Peso de salida';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODPEDLA" IS 'Pedido-partida de laminacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODCLACA" IS 'Clase-calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CAL_ACB" IS 'Calidad ACB';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMANCHO" IS 'Ancho real de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMESPES" IS 'Espesor real de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."LONG_CAL" IS 'Longitud calculada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF1" IS 'Código de defecto 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD1" IS 'Código de modificación de defecto 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF2" IS 'Código de defecto 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD2" IS 'Código de modificación de defecto 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF3" IS 'Código de defecto 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD3" IS 'Código de modificación de defecto 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF4" IS 'Código de defecto 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD4" IS 'Código de modificación de defecto 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF5" IS 'Código de defecto 5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD5" IS 'Código de modificación de defecto 5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF6" IS 'Código de defecto 6';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD6" IS 'Código de modificación de defecto 6';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF7" IS 'Código de defecto 7';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD7" IS 'Código de modificación de defecto 7';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF8" IS 'Código de defecto 8';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD8" IS 'Código de modificación de defecto 8';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF9" IS 'Código de defecto 9';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD9" IS 'Código de modificación de defecto 9';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF10" IS 'Código de defecto 10';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD10" IS 'Código de modificación de defecto 10';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF11" IS 'Código de defecto 11';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD11" IS 'Código de modificación de defecto 11';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF12" IS 'Código de defecto 12';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD12" IS 'Código de modificación de defecto 12';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF13" IS 'Código de defecto 13';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD13" IS 'Código de modificación de defecto 13';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF14" IS 'Código de defecto 14';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD14" IS 'Código de modificación de defecto 14';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODDEF15" IS 'Código de defecto 15';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODMOD15" IS 'Código de modificación de defecto 15';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."DEFECTO" IS 'AMS_VOLC_BOB_NEGRAS_VD: Código de defecto para todos los defectos ';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."OBS_PED" IS 'Observaciones del pedido';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."OBS_BOB_DECAPADA" IS 'Observaciones de la bobina decapada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."OBS_CALIDAD" IS 'Observaciones de calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."OBS_BOB_NEGRA" IS 'Observaciones de la bobina negra';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."INDSKINP" IS 'Skinpasado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODACEIT" IS 'Código de aceitado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANMINGR" IS 'Gramaje mínimo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANMAXGR" IS 'Gramaje máximo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRARE_YS2" IS 'Límite elástico YS2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRARE_YS5" IS 'Límite elástico YS5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRARE_YSH" IS 'Límite elástico YSH';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRARE_YSL" IS 'Límite elástico YSL';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRARM" IS 'Carga rotura';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTRACA" IS 'Traccion a (%)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMRUGOS" IS 'Rugosidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODESTAD" IS 'Estado de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FECACEPT" IS 'Fecha de Aceptación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODPEDAS" IS 'Pedido partida real (al que está asignado la bobina)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODEMBFL" IS 'Código de embalaje';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODTIPCE" IS 'Tipo de certificado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMCERTI" IS 'Numero de certificado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FECENAPA" IS 'Fecha de entrada en APA';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODUBICA" IS 'Codigo de ubicacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NEMUBICA" IS 'Denominacion de la ubicacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODCLTFI" IS 'Código cliente final (ship_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."DENCLTFI" IS 'Denominacion del código cliente final (ship_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODCLTSO" IS 'Código cliente solicitante (sold_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."DENCLTSO" IS 'Denominacion del código cliente solicitante (sold_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODBOBN2" IS 'Código de bobina negra';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANRESAL" IS 'Peso final expedido';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMDIAIN" IS 'Diámetro interior';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."INPWCTY" IS 'Conductividad agua Etapa 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."OUTWCTY" IS 'Conductividad agua Etapa 5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."AVGSCAB" IS 'A.B.T. alargamiento medio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."MAXSCAB" IS 'A.B.T. alargamiento máximo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."AVGSKPA" IS 'Skinpass alargamiento medio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FECSEMCO" IS 'Semana compromiso (SS)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FIRSTCAU" IS 'Causa 1ª no ajustada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."SECONCAU" IS 'Causa 2ª calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODCOLN2" IS 'Código de colada n2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODNORSP" IS 'Código de norma SAP (QU01). Es el del pedido real.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODCALSP" IS 'Código de calidad SAP (QU02). Es el del pedido real.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."BOBCALSU" IS 'Aspecto superficial de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."PEDCALSU" IS 'Aspecto superficial del pedido de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTOEDO" IS 'Tolerancia espesor defecto objetivo (mm)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMTOEEO" IS 'Tolerancia espesor exceso objetivo (mm)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."FAMNORMA" IS 'Familia de norma (calidad ACB)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMESPED" IS 'Espesor del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."UFSESTAO" IS 'Uso final Sestao';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."DENSANEO" IS 'Denominación de causa de saneo del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANSANMT" IS 'Metros a sanear en cabeza del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANSANCE" IS 'Metros a sanear en el centro del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANSANCO" IS 'Metros a sanear en cola del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."DENREPAR" IS 'Denominación de lugar de reparación del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."LENGTHBO" IS 'Longitud de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."NUMDIAEX" IS 'Diámetro exterior';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODPLAN2" IS 'Codigo de planchon de nivel2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CODPDSAP" IS 'Código de pedido de SAP';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."CANEMCO2" IS 'Kg co2/thrc';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"."PORCCHAT" IS '% Chatarra';
   COMMENT ON TABLE "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD"  IS 'Volcado de bobinas decapadas';


  GRANT DELETE ON "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" TO "R_AMSESTP_RW";
  GRANT INSERT ON "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" TO "R_AMSESTP_RW";
  GRANT SELECT ON "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" TO "R_AMSESTP_RW";
  GRANT UPDATE ON "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" TO "R_AMSESTP_RW";
  GRANT SELECT ON "AMSESTP"."AMS_VOLC_BOB_DECAPADAS_VD" TO "R_AMSESTP_RO";
/
DECLARE
  VOBJNAME DD_OBJ.OBJNAME%TYPE:= 'AMS_VOLC_BOB_DECAPADAS_VD' ;
  vTables varchar2(200):= 'MAT,FAG,LAGER';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName    => vObjName,
    PI_TABNAMELIST => vTables,
    pi_entityName  => vObjName,
    pi_tableComment=> 'null',
    pi_DDSystem    => 'PES-S-GUI',
    PI_PKLIST      => 'ME_ID');

 /* UPDATE DD_ATTR SET flagispk='Y'
  WHERE objname='AMS_VOLC_BOB_NEGRAS_VD'
  AND attrname IN ('ME_ID'); */

 update DD_OBJTEXT set DISPLAYNAMELONG ='Volcado de bobinas decapadas',DISPLAYNAMESHORT ='Volcado de bobinas decapadas',DISPLAYHINT ='Volcado de bobinas decapadas'where OBJNAME ='AMS_VOLC_BOB_DECAPADAS_VD' and LNGCODE in ('en');

  COMMIT;
  
  kmpDDGenOnl.fillDDOnlTabs('AMS_VOLC_BOB_DECAPADAS_VD');

  COMMIT;
  

END;