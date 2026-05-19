 

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" ("ME_ID", "FECLAMIN", "PRODDATE", "TURNO_DE", "TURNO_HA", "COIL_ID", "LINEA", "CODPEDLA", "CODGRADE", "CODCLACA", "NUMANCHO", "NUMESPES", "CODNORMA", "CODCOLN2", "PCTN2CAR", "PCTN2MAN", "PCTN2SIL", "PCTN2FOS", "PCTN2AZU", "PCTN2ALT", "PCTN2ALS", "PCTN2COB", "PCTN2NIQ", "PCTN2CRO", "PCTN2MOL", "PCTN2EST", "PCTN2CAL", "PCTN2NIT", "PCTN2VAN", "PCTN2NIO", "PCTN2TIT", "PCTN2BOR", "NUMTRARE_YS2", "NUMTRARE_YS5", "NUMTRARE_YSH", "NUMTRARE_YSL", "NUMTRARM", "NUMTRACA", "NUMANCSI", "NUMESPSI", "CODFLESI", "CODGCUSI", "NUMTEMHT", "NUMTEMTA", "NUMTEMBO", "TIEMPOHT", "OBSERVAC", "CANPESCO", "CANBASPR", "CANRECOR", "CODDEF1", "CODMOD1", "CODDEF2", "CODMOD2", "CODDEF3", "CODMOD3", "CODDEF4", "CODMOD4", "CODDEF5", "CODMOD5", "CODDEF6", "CODMOD6", "CODDEF7", "CODMOD7", "CODDEF8", "CODMOD8", "CODDEF9", "CODMOD9", "CODDEF10", "CODMOD10", "CODDEF11", "CODMOD11", "CODDEF12", "CODMOD12", "CODDEF13", "CODMOD13", "CODDEF14", "CODMOD14", "CODDEF15", "CODMOD15", "DEFECTO", "CODESTIN", "CODESTFI", "FECACEPT", "CODPEDAS", "INDEMICE", "NUMCERTI", "FECENAPA", "OBSERVBO", "FECALTSI", "CODUSUAL", "FECMODSI", "CODUSUMO", "CODUBICA", "NEMUBICA", "PCTN2ARS", "PCTN2CBL", "PCTN2CIR", "PCTN2ZIN", "PCTN2ANT", "PCTN2CE1", "PCTN2CE2", "PCTN2CE3", "PCTN2CE4", "PCTN2CAS", "PCTN2BOS", "PCTN2PLO", "PCTN2SEL", "PCTN2WOL", "PCTN2MAG", "PCTN2TEL", "PCTN2LAN", "PCTN2BIS", "PCTN2LI1", "PCTN2LI2", "PCTN2LI3", "PCTN2LI4", "NUMESPOB", "CODCLTSI", "DENCLTSI", "CODCLTSO", "DENCLTSO", "DIFANCHO", "CODPLAN2", "NUMPOBJ1", "NUMPOBJ2", "NUMPACT1", "NUMPACT2", "CODDECAQ", "CODDECPR", "CODDECDI", "CODDECMC", "CODDECVI", "ENSAYO_H", "CODTIPCE", "NUMVELOC", "NUMDIRRE", "NIVRECOL", "NIVREBOB", "INDCLTSA", "FIRSTCAU", "SECONCAU", "DENSANEO1", "CANSANMT1", "CANSANCE1", "CANSANCO1", "DENREPAR1", "INDSANRE1", "DENSANEO2", "CANSANMT2", "CANSANCE2", "CANSANCO2", "DENREPAR2", "INDSANRE2", "DENSANEO3", "CANSANMT3", "CANSANCE3", "CANSANCO3", "DENREPAR3", "INDSANRE3", "CODNORMI", "FECDESCL", "DENTRCUS", "DENTRSUP", "DENSFCPC", "CODCLACI", "DEINDESL", "DEINDESR", "CODNORSP", "CODCALSP", "PCTN2TIE", "BOB_ENSA", "BOB_AVAL", "BOBCALSU", "PEDCALSU", "NUMTOEDO", "NUMTOEEO", "CODGRADP", "FAMNORMA", "FAMNORMI", "INDTRADI", "DENCAUSA", "FECSEMCO", "NUMESPED", "UFSESTAO", "ELEMQUI1", "ELEMQUI2", "ELEMQUI3", "ELEMQUI4", "INDENRES", "RE_VA1", "RE_VA2", "RE_VA3", "RE_AVG", "RE_TMP", "RE_ESP", "NUMTUBAP", "NUMCASAD", "LENGTHBO", "NUMDIAEX", "SHIP_APR", "CODPDSAP", "CODINDBO", "NUMBOBIN", "REV_AUTO", "USU_AUTO", "REV_CALI", "USU_CALI", "CODBOBIN", "CANEMCO2", "PORCCHAT", "XCARBDES") AS 
  select mat.me_id me_id,
        (select dvalue from  matchar where charname = 'PRODUCTION_DATI' and me_id = mat.me_id) feclamin,
        kmpCalendarPrx.getProductionDay(pi_date => (select dvalue from  matchar where charname = 'PRODUCTION_DATI' and me_id = mat.me_id), pi_work_UTC => 'Y') prodDate,
        kmpamsfgenericprx.turno_desde(mat.letzte_bearb) turno_de,
        kmpamsfgenericprx.turno_hasta(mat.letzte_bearb) turno_ha,
        mat.bezeichnung coil_id,
        substr(mat.xslabid,1,1) linea,
        --(select cvalue from  matchar where charname = 'PROD_ORDER_ID' and me_id = mat.me_id) codpedla,
        (select cvalue from  matchar where charname = 'HR_FA_NR' and me_id = mat.me_id) codpedla, -- Se coge de la planificación, no del telegrama qeu viene de Nivel 2.
        mat.grade codgrade,
        mat.xcalidad  codclaca,
        mat.breite numancho,
        mat.dicke numespes,
        entmatprx.getquality(mat.me_id) codnorma,
        mat.heatno codcoln2,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_C') pctn2car,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_MN') pctn2man,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_SI') pctn2sil,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_P') pctn2fos,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_S') pctn2azu,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_AL') pctn2alt,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_AM') pctn2als,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_CU') pctn2cob,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_NI') pctn2niq,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_CR')  pctn2cro,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_MO') pctn2mol,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_SN') pctn2est,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_CA')  pctn2cal,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_N') pctn2nit,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_V') pctn2van,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_NB')  pctn2nio,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_TI') pctn2tit,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_B')  pctn2bor,
        ccmmtr.l2_rp02  numtrare_ys2,
        ccmmtr.l2_rp05 numtrare_ys5,
        ccmmtr.l2_reh numtrare_ysh,
        ccmmtr.l2_rel numtrare_ysl,
        ccmmtr.l2_rm numtrarm,
        ccmmtr.l2_a numtraca,
        xdv.width_insp  numancsi,
        xdv.thickness_insp numespsi,
        xdv.crown_lo codflesi,
        xdv.crown_lm codgcusi,
        (select nvalue from matchar where me_id =  mat.me_id and charname = 'ENTRY_TEMP_AVG') numtemht,
        (select nvalue from matchar where me_id =  mat.me_id and charname = 'STRIP_TEMP_AVG') numtemta,
        (select nvalue from matchar where me_id =  mat.me_id and charname = 'COIL_TEMP_AVG') numtembo,
        (to_char(round(((select dvalue from  matchar where charname = 'PRODUCTION_DATI' and me_id = mat.me_id)-(select dvalue from  matchar where charname = 'DATI_SLAB_CUT' and me_id = mat.me_id))*24*60))) tiempoht,
        xrv.remark observac,
        mat.xcommercialweight canpesco,
        mat.xprocessweight canbaspr,
        (select round(gewoutput,2)
         from productionjournal
         where me_idinput = mat.me_id
           and agtyp = 'REP'
         order by erstelldatum desc fetch first 1 row only) canrecor,
        kmpamsfgenericprx.cod_defecto(mat.me_id,1)      coddef1,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,1)  codmod1,
        kmpamsfgenericprx.cod_defecto(mat.me_id,2)      coddef2,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,2)  codmod2,
        kmpamsfgenericprx.cod_defecto(mat.me_id,3)      coddef3,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,3)  codmod3,
        kmpamsfgenericprx.cod_defecto(mat.me_id,4)      coddef4,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,4)  codmod4,
        kmpamsfgenericprx.cod_defecto(mat.me_id,5)      coddef5,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,5)  codmod5,
        kmpamsfgenericprx.cod_defecto(mat.me_id,6)      coddef6,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,6)  codmod6,
        kmpamsfgenericprx.cod_defecto(mat.me_id,7)      coddef7,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,7)  codmod7,
        kmpamsfgenericprx.cod_defecto(mat.me_id,8)      coddef8,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,8)  codmod8,
        kmpamsfgenericprx.cod_defecto(mat.me_id,9)      coddef9,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,9)  codmod9,
        kmpamsfgenericprx.cod_defecto(mat.me_id,10)     coddef10,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,10) codmod10,
        kmpamsfgenericprx.cod_defecto(mat.me_id,11)     coddef11,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,11) codmod11,
        kmpamsfgenericprx.cod_defecto(mat.me_id,12)     coddef12,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,12) codmod12,
        kmpamsfgenericprx.cod_defecto(mat.me_id,13)     coddef13,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,13) codmod13,
        kmpamsfgenericprx.cod_defecto(mat.me_id,14)     coddef14,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,14) codmod14,
        kmpamsfgenericprx.cod_defecto(mat.me_id,15)     coddef15,
        kmpamsfgenericprx.cod_mod_defecto(mat.me_id,15) codmod15,
        RTRIM(REGEXP_REPLACE(kmpamsfgenericprx.cod_defecto(mat.me_id,1)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,2)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,3)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,4)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,5)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,6)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,7)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,8)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,9)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,10)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,11)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,12)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,13)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,14)||';'||
		kmpamsfgenericprx.cod_defecto(mat.me_id,15),';{2;}', ';'),';')
		defecto,
        '' codestin, -- Han pedido desde calidad que se mantengan sin valor
        '' codestfi, -- Han pedido desde calidad que se mantengan sin valor
        '' fecacept, -- Han pedido desde calidad que introduzca el valor de fecenapa, como ese valor se saca en otro campo por ahora lo dejo en blanco
        --kmpfauprx.getsalesordernumber(po.masterpoid) codpedas,
        po.masterpoid codpedas,
        '' indemice, -- A la espera de que se desarrolle el tema de los certificados.
        '' numcerti, -- A la espera de que se desarrolle el tema de los certificados.
        mat.xapadate fecenapa,
        mat.bemerkung observbo,
        to_char(mat.erstelldatum,'dd/mm/rrrr hh24:mi:ss') fecaltsi,
        mat.ersteller codusual,
        to_char(mat.aenddatum,'dd/mm/rrrr hh24:mi:ss')  fecmodsi,
        mat.aenderer codusumo,
        lager.feldbez codubica,
        lager.locationdisptext nemubica,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_AS') pctn2ars,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_CO') pctn2cbl,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_ZR') pctn2cir,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_ZN') pctn2zin,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_SB') pctn2ant,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'CEQ_1') pctn2ce1,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'CEQ_2') pctn2ce2,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'CEQ_3') pctn2ce3,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'CEQ_4') pctn2ce4,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_CA_S') pctn2cas,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_B_S') pctn2bos,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_PB') pctn2plo,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_SE') pctn2sel,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_W') pctn2wol,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'El_MG') pctn2mag,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_TE') pctn2tel,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_LA') pctn2lan,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'EL_BI') pctn2bis,
        (select nvalue from matchar where me_id =  xheat.me_id and charname = 'SPARE_1') pctn2li1,
        (select nvalue from matchar where me_id =  xheat.me_id and charname = 'SPARE_2') pctn2li2,
        (select nvalue from matchar where me_id =  xheat.me_id and charname = 'SPARE_3') pctn2li3,
        (select nvalue from matchar where me_id =  xheat.me_id and charname = 'SPARE_4') pctn2li4,
        (select nvalue
         from posteplinechar
        where charname = 'THICKNESS_ROLL_TGT'
          and poid = (select cvalue
                        from  matchar
                        where charname = 'HR_FA_NR'  -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
                           and me_id = mat.me_id)) numespob,
        (select cvalue from pochar where charname = 'CODSHPTO' and poid = po.masterpoid) codcltsi,
        (select cvalue from pochar where charname = 'SHIPTO' and poid = po.masterpoid) dencltsi,
        (select cvalue from pochar where charname = 'CODSLDTO' and poid = po.masterpoid) codcltso,
        (select cvalue from pochar where charname = 'SOLDTO' and poid = po.masterpoid) dencltso,
        ((select nvalue from  matchar where charname = 'STRIP_WIDTH_AVG' and me_id = mat.me_id) - nvl(po_hr.outwidthtgt,0) ) difancho,
        nvl(mat.xslabid,'colada planchon de partida') codplan2,
        (select nvalue from  matchar where charname = 'PRESS_HDR1_SP' and me_id = mat.me_id) numpobj1,
        (select nvalue from  matchar where charname = 'PRESS_HDR2_SP' and me_id = mat.me_id) numpobj2,
        (select nvalue from  matchar where charname = 'PRESS_HDR1_ACT' and me_id = mat.me_id) numpact1,
        (select nvalue from  matchar where charname = 'PRESS_HDR2_ACT' and me_id = mat.me_id) numpact2,
        (select  substr(cvalue,3,1) from matchar where me_id = mat.me_id and charname = 'QUALITY_STATUS') coddecaq,
        (select  substr(cvalue,4,1) from matchar where me_id = mat.me_id and charname = 'QUALITY_STATUS') coddecpr,
        (select  substr(cvalue,5,1) from matchar where me_id = mat.me_id and charname = 'QUALITY_STATUS') coddecdi,
        (select  substr(cvalue,6,1) from matchar where me_id = mat.me_id and charname = 'QUALITY_STATUS') coddecmc,
        (select  substr(cvalue,7,1) from matchar where me_id = mat.me_id and charname = 'QUALITY_STATUS') coddecvi,
        kmpamsfgenericprx.ensayo_programado(pgz.me_id) ensayo_h,
        (select vl.description
         from pochar po,
              vlgeneralelem vl
         where po.cvalue = vl.key
           and vl.dd_domainname = 'ZA_PRD_MILCER'
           and po.charname = 'CP_MILLCERTTYPE'
           and po.poid = po.masterpoid) codtipce,
        (select nvalue from  matchar where charname = 'FRAME_SPEED_FINAL' and me_id = mat.me_id) numveloc,
        ccmmtr.samp_direction   numdirre,
        (select cvalue from  matchar where charname = 'RESIDUALLEVEL' and me_id = xheat.me_id) nivrecol,
        (select cvalue from  matchar where charname = 'RESIDUALLEVEL' and me_id = mat.me_id) nivrebob,
        decode((select cvalue from pochar where charname = 'CODESERCA' and poid = po.masterpoid),'1','S','N') indcltsa,
        (select fehlertyp from matfehler where me_id = mat.me_id and xflag_1achoice = 'Y' and rownum = 1) firstcau,
        (select fehlertyp from matfehler where me_id = mat.me_id and xflag_2achoice = 'Y' and rownum = 1) seconcau,
        rework1.rework_reason densaneo1,
        rework1.rework_cut_head cansanmt1,
        rework1.rework_cut_center cansance1,
        rework1.rework_cut_tail  cansanco1,
        rework1.anlage  denrepar1,
        rework1.flag_done indsanre1,
        rework2.rework_reason densaneo2,
        rework2.rework_cut_head cansanmt2,
        rework2.rework_cut_center cansance2,
        rework2.rework_cut_tail  cansanco2,
        rework2.anlage  denrepar2,
        rework2.flag_done indsanre2,
        rework3.rework_reason densaneo3,
        rework3.rework_cut_head cansanmt3,
        rework3.rework_cut_center cansance3,
        rework3.rework_cut_tail  cansanco3,
        rework3.anlage  denrepar3,
        rework3.flag_done indsanre3,
        kmpcharauxprx.getpocharcvalue((select cvalue from matchar where charname = 'HR_FA_NR' and matchar.me_id = mat.me_id),'CP_STGRNAME') codnormi, -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
        (select erstelldatum
         from matfehler
         where me_id = mat.me_id
           and substr(fehlertyp,1,1) in ('1','2')
         order by erstelldatum, recordid asc
         fetch first 1 rows only) fecdescl, -- Fecha en la que la bobina ha quedado fuera de pedido.
        (select cvalue from pochar where charname = 'CP_PRIMARYFURTHERPROCESSING' and poid = po.masterpoid) dentrcus,
        (select cvalue from pochar where charname = 'CP_FURTHERSURFPROCESSING' and poid = po.masterpoid) dentrsup,
        (select cvalue from pochar where charname = 'CP_SFCPLUSCCDD' and poid = po.masterpoid) "densfcpc",
        kmpcharauxprx.getpocharcvalue((select cvalue from matchar where charname = 'HR_FA_NR' and matchar.me_id = mat.me_id),'CLASE_CALIDAD') codclaci, -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
        (select cvalue
         from pochar
         where charname = 'CP_THKTOLSEVERITYCD' and poid =(select cvalue from  matchar where charname = 'HR_FA_NR' and me_id = mat.me_id)) deindesl, -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
        (select decode(substr(cvalue,1,2),'EN',null,'TOLERANCIAS RESTRINGIDAS '||cvalue) from pochar where charname = 'CP_THKTOLSEVERITYCD' and poid = po.masterpoid) deindesr,
        (select cvalue from pochar where charname = 'CP_STGRNAME' and poid = po.masterpoid) codnorsp,
        (select cvalue from pochar where charname = 'CP_STGRSTDNAME' and poid = po.masterpoid) codcalsp,
        kmpamsfgenericprx.elemquinvalue(mat.me_id,'TIEFF') pctn2tie,
        (select decode(count('1'),0,null,'S')
         from qmtestlot tl, testinstructionhead th
         where tl.testinstructionid = th.testinstructionid
           and tl.matid = mat.me_id
           and tl.flagkeymat = 'Y'
           and th.qmoperation not in ('CHEM.001', 'INSP', 'QCH', 'QD')) bob_ensa,
        (select decode(count('1'),0,null,'S')
         from qmtestlot
         where matid <> mat.me_id
           and inspectionlotid in  (select inspectionlotid
                                    from qmtestlot tl, testinstructionhead th
                                    where tl.testinstructionid = th.testinstructionid
                                      and tl.matid = mat.me_id
                                      and tl.flagkeymat = 'Y'
                                      and th.qmoperation not in ('CHEM.001', 'INSP', 'QCH', 'QD'))) bob_aval,
        (select cvalue from matchar where charname = 'SURFACE_ASPECT' and matchar.me_id = mat.me_id) bobcalsu,
        (select cvalue
         from pochar
         where charname = 'SURFACE_ASPECT' and poid =(select cvalue from  matchar where charname = 'HR_FA_NR' and me_id = mat.me_id)) pedcalsu, -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
        (select nvalue from pochar  where charname = 'CP_THKTOLMINUS' and poid = po.masterpoid) numtoedo,
        (select nvalue from pochar  where charname = 'CP_THKTOLPLUS' and poid = po.masterpoid) numtoeeo,
        --(select cvalue from  matchar where charname = 'STEELGRADE' and me_id = mat.me_id) codgradp,
        mat.gradechemistry codgradp,
        (select cvalue from pochar  where charname = 'CP_STGRFAMILY' and poid = po.masterpoid) famnorma,
        (select cvalue
         from pochar
         where charname = 'CP_STGRFAMILY'
           and poid = (select cvalue from  matchar where charname = 'HR_FA_NR' and me_id = mat.me_id)) famnormi, -- Reemplazado 'HR_FA_NR' por 'PROD_ORDER_ID'
        kmpsamppesprx.gettraction(pgz.me_id) indtradi,
        xrv.reason4nathick_main dencausa,
        (select cvalue from pochar  where charname = 'FECSEMCO' and poid = po.masterpoid) fecsemco,
        po.outthicknesstgtgeo numesped,
        (select cvalue from pochar where charname = 'USO_FINAL_SESTAO' and poid = po.masterpoid) ufsestao,
        (substr(kmpreruleprx.is_chem_result_in_range(mat.me_id),1,instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 1)-1)) elemqui1, -- Primer elemento quimico fuera de rango
        (substr(kmpreruleprx.is_chem_result_in_range(mat.me_id),instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 1) + 1, (instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 2))- instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 1) - 1)) elemqui2, -- Segundo elemento quimico fuera de rango
        (substr(kmpreruleprx.is_chem_result_in_range(mat.me_id),instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 2) + 1, (instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 3))- instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 2) - 1)) elemqui3, -- Tercer elemento quimico fuera de rango
        (substr(kmpreruleprx.is_chem_result_in_range(mat.me_id),instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 3) + 1, (instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 4))- instr(kmpreruleprx.is_chem_result_in_range(mat.me_id), ';', 1, 3) - 1)) elemqui4, -- Cuarto elemento quimico fuera de rango
        kmpsamppesprx.getResilience(pgz.me_id) indenres,
        ccmmre.charp_v1 re_va1,
        ccmmre.charp_v2 re_va2,
        ccmmre.charp_v3 re_va3,
        ccmmre.charp_avg re_avg,
        ccmmre.samp_temp re_tmp,
        ccmmre.samp_thick re_esp,
        decode((select nvalue from matchar where me_id =  mat.me_id and charname = 'NO_PIPES'),9,'SI','NO') numtubap,
        (select cvalue from pochar where charname = 'CASCARILLA_ADHERENTE' and poid = po.masterpoid) numcasad,
        mat.laenge lengthbo,
        mat.diagonale numdiaex,
        (select case
                when cvalue not in ('01','02','03','34') then null -- 01(Pedido normal), 02(Pedido de prueba), 03(Pedido urgente) y 34(Pedido disponible con transformación)
                     else (select cvalue from pochar where charname = 'SHIPTO' and poid = po.masterpoid)
                end case
        from pochar
        where charname = 'TIPEDCLI' and poid = po.masterpoid) ship_apr,
        (select cvalue from pochar where charname = 'CODPDSAP' and poid = po.masterpoid) codpdsap,
        decode((select cvalue from pochar where charname = 'TP_EDGETRIMMEDINLASTTOOLCD' and poid = po.masterpoid),'IMP','Y','N') codindbo,
        (select nvalue from  matchar where charname = 'COILER_NR' and me_id = mat.me_id) numbobin,
        kmpamsfgenericprx.revisado_departamento(mat.me_id,'AutoControlTech','V') rev_auto,
        kmpamsfgenericprx.revisado_departamento(mat.me_id,'AutoControlTech','U') usu_auto,
        kmpamsfgenericprx.revisado_departamento(mat.me_id,'QualityTech','V') rev_cali,
        kmpamsfgenericprx.revisado_departamento(mat.me_id,'QualityTech','U') usu_cali,
        substr(mat.me_id, 1, length(mat.me_id) - 1) codbobin,
        (select nvalue from  matchar where charname = 'TOTEMCO2' and me_id = mat.me_id) canemco2,
        (select nvalue from  matchar where charname = 'SCRAP_PERCENTAGE' and me_id = mat.me_id) porcchat,
        nvl((select cvalue from pochar where charname = 'XCARB_TYPE' and poid = po.masterpoid),'Normal') xcarbdes
from mat,                                        -- Materiales
     xheat,                                      -- Coladas
     lager,                                      -- Ubicaciones
     pgz,                                        -- Planificaciones
     xqd_mech_tensile_vd ccmmtr,                 -- Características mecánicas traccion.
     xqd_result_vd xrv,                          -- Datos de la pantalla de calidad (si realentiza mucho se podría tirar contra la tabla xmat_qd).
     xqd_mech_toughness_vd ccmmre,               -- Características mecánicas resiliencia.
     xqd_dimension_vd xdv,                       -- Dimensiones
     (select fau.masterpoid,
             fau.fa_nr,
             fau.outthicknesstgtgeo
      from fau,
           tap
      where fau.au_nr = tap.au_nr
        and fau.tapversion = tap.tapversion) po, -- Ordenes de producción.
     (select fa_nr, outwidthtgt
     from fag
     where agtyp = 'HR') po_hr,                  -- Campos referentes a las Ordenes de producción en el STEEP HR del pedido real.
     (select a.me_id, a.rework_reason,
             a.rework_cut_head,
             a.rework_cut_center,
             a.rework_cut_tail,
             a.anlage,
             a.realizado flag_done
      from (select  ams_reparaciones_vd.*,
                    row_number() over (partition by ams_reparaciones_vd.me_id order by  ams_reparaciones_vd.rn asc)  numero
            from ams_reparaciones_vd) a
      where a.numero = 1) rework1,               -- Datos referentes al primer rework.
     (select b.me_id, b.rework_reason,
             b.rework_cut_head,
             b.rework_cut_center,
             b.rework_cut_tail,
             b.anlage,
             b.realizado flag_done
      from (select  ams_reparaciones_vd.*,
                    row_number() over (partition by  ams_reparaciones_vd.me_id order by  ams_reparaciones_vd.rn asc)  numero
            from ams_reparaciones_vd) b
      where b.numero = 2) rework2,               -- Datos referentes al segundo rework.
     (select c.me_id, c.rework_reason,
             c.rework_cut_head,
             c.rework_cut_center,
             c.rework_cut_tail,
             c.anlage,
             c.realizado flag_done
      from (select  ams_reparaciones_vd.*,
                    row_number() over (partition by  ams_reparaciones_vd.me_id order by  ams_reparaciones_vd.rn asc)  numero
            from ams_reparaciones_vd) c
      where c.numero = 3) rework3                -- Datos referentes al tercer rework.
where mat.heatno = xheat.heatid (+)
  and nvl(mat.me_idverbund,mat.me_id) = lager.me_id (+)
  and po.masterpoid = po_hr.fa_nr (+)
  and mat.fa_nr = po.fa_nr (+)
  and mat.me_id = pgz.me_id (+)
  and mat.fa_nr = pgz.fa_nr (+)
  and mat.ag_id = pgz.ag_id (+)
  and mat.me_id = ccmmtr.me_id (+)
  and ccmmtr.samp_direction (+) = 'L'  -- En el volcado sólo se visualizan las longitudinales
  and mat.me_id = ccmmre.me_id (+)
  and mat.me_id = xrv.me_id (+)
  and mat.me_id = rework1.me_id (+)
  and mat.me_id = rework2.me_id (+)
  and mat.me_id = rework3.me_id (+)
  and mat.me_id = xdv.me_id (+)
  and pgz.sys_kz(+) = 'A'
  and pgz.p_status(+) not in ('E', 'U', 'X')
  and mat.erpmaterialnr = 'HR-BL-6'
  and nvl(mat.kzsim, 'N') = 'N' -- Que no sea un material simulado/virtual
  and mat.typ = 'RG';

   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ME_ID" IS 'MAT: ALS/PES/WTM: unique, if applicable, artificial material identification';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECLAMIN" IS 'Fecha de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PRODDATE" IS 'Día Productivo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."TURNO_DE" IS 'Turno desde';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."TURNO_HA" IS 'Turno hasta';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."COIL_ID" IS 'Código de bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."LINEA" IS 'Línea en la que se ha fabricado la bobina ("A" o "B")';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODPEDLA" IS 'Pedido-partida de laminacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODGRADE" IS 'Grado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCLACA" IS 'Clase-calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMANCHO" IS 'Ancho real de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMESPES" IS 'Espesor real de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODNORMA" IS 'Código de norma (calidad acb). Es el del pedido de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCOLN2" IS 'Código de colada n2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CAR" IS 'Carbono';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2MAN" IS 'Manganeso';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2SIL" IS 'Silicio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2FOS" IS 'Fosforo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2AZU" IS 'Azufre';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2ALT" IS 'Aluminio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2ALS" IS 'Al. soluble';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2COB" IS 'Cobre';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2NIQ" IS 'Niquel';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CRO" IS 'Cromo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2MOL" IS 'Molibdeno';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2EST" IS 'Estaño';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CAL" IS 'Calcio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2NIT" IS 'Nitrogeno';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2VAN" IS 'Vanadio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2NIO" IS 'Niobio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2TIT" IS 'Titanio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2BOR" IS 'Boro';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRARE_YS2" IS 'Límite elástico YS2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRARE_YS5" IS 'Límite elástico YS5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRARE_YSH" IS 'Límite elástico YSH';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRARE_YSL" IS 'Límite elástico YSL';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRARM" IS 'Carga rotura';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTRACA" IS 'Traccion a (%)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMANCSI" IS 'Ancho bob. sistematica (en mm.)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMESPSI" IS 'Espesor bob. sistematica (mm)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODFLESI" IS 'Resultado flecha sistematica';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODGCUSI" IS 'Resultado cuña sistematica';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTEMHT" IS 'Temp. salida horno tunel (°c)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTEMTA" IS 'Temp. salida tren acabador (°c)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTEMBO" IS 'Temperatura bobinado (°c)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."TIEMPOHT" IS 'Tiempo en el horno tunel (en minutos)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."OBSERVAC" IS 'Observaciones de calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANPESCO" IS 'Peso comercial en kg.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANBASPR" IS 'Peso real bascula proceso en kg.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANRECOR" IS 'Peso tras último recorte en kg.(';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF1" IS 'Código de defecto 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD1" IS 'Código de modificación de defecto 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF2" IS 'Código de defecto 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD2" IS 'Código de modificación de defecto 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF3" IS 'Código de defecto 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD3" IS 'Código de modificación de defecto 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF4" IS 'Código de defecto 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD4" IS 'Código de modificación de defecto 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF5" IS 'Código de defecto 5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD5" IS 'Código de modificación de defecto 5';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF6" IS 'Código de defecto 6';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD6" IS 'Código de modificación de defecto 6';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF7" IS 'Código de defecto 7';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD7" IS 'Código de modificación de defecto 7';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF8" IS 'Código de defecto 8';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD8" IS 'Código de modificación de defecto 8';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF9" IS 'Código de defecto 9';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD9" IS 'Código de modificación de defecto 9';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF10" IS 'Código de defecto 10';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD10" IS 'Código de modificación de defecto 10';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF11" IS 'Código de defecto 11';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD11" IS 'Código de modificación de defecto 11';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF12" IS 'Código de defecto 12';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD12" IS 'Código de modificación de defecto 12';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF13" IS 'Código de defecto 13';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD13" IS 'Código de modificación de defecto 13';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF14" IS 'Código de defecto 14';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD14" IS 'Código de modificación de defecto 14';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDEF15" IS 'Código de defecto 15';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODMOD15" IS 'Código de modificación de defecto 15';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DEFECTO" IS 'Código de defecto para todos los defectos ';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODESTIN" IS 'Estado incial';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODESTFI" IS 'Estado final';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECACEPT" IS 'Fecha de aceptación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODPEDAS" IS 'Pedido partida real (al que está asignado la bobina)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDEMICE" IS 'Ind. de certificado emitido';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMCERTI" IS 'Numero de certificado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECENAPA" IS 'Fecha de entrada en apa csi';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."OBSERVBO" IS 'Observaciones de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECALTSI" IS 'Fecha de alta en el sistema';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODUSUAL" IS 'Codigo de usuario del alta';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECMODSI" IS 'Fecha modificación en el sistema';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODUSUMO" IS 'Código usuario modificación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODUBICA" IS 'Codigo de ubicacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NEMUBICA" IS 'Denominacion de la ubicacion';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2ARS" IS 'Arsenico';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CBL" IS 'Cobalto';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CIR" IS 'Circonio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2ZIN" IS 'Cinc';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2ANT" IS 'Antimonio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CE1" IS 'Carbono eq 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CE2" IS 'Carbono eq 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CE3" IS 'Carbono eq 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CE4" IS 'Carbono eq 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2CAS" IS 'Ca. soluble';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2BOS" IS 'Boro soluble';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2PLO" IS 'Plomo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2SEL" IS 'Selenio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2WOL" IS 'Wolframio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2MAG" IS 'Magnesio';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2TEL" IS 'Teluro';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2LAN" IS 'Lantano';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2BIS" IS 'Bismuto';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2LI1" IS 'Libre 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2LI2" IS 'Libre 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2LI3" IS 'Libre 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2LI4" IS 'Libre 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMESPOB" IS 'Espesor objetivo (mm.) de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCLTSI" IS 'Código cliente destinatario (ship_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENCLTSI" IS 'Denominacion del código cliente destinatario (ship_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCLTSO" IS 'Código cliente solicitante (sold_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENCLTSO" IS 'Denominacion del código cliente solicitante (sold_to)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DIFANCHO" IS 'Diferencia de ancho entre lo que viene como media de n2 y el del pedido al que está asignado la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODPLAN2" IS 'Codigo de planchon de nivel2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMPOBJ1" IS 'Presión del descascarillador cabezal 1 objetivo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMPOBJ2" IS 'Presión del descascarillador cabezal 2 objetivo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMPACT1" IS 'Presión del descascarillador cabezal 1 real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMPACT2" IS 'Presión del descascarillador cabezal 2 real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDECAQ" IS 'Decisión química a nivel de colada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDECPR" IS 'Código decisión de proceso';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDECDI" IS 'Código decisión dimensional';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDECMC" IS 'Código decisión mecánica';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODDECVI" IS 'Código inspección visual';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ENSAYO_H" IS 'Bobina con ensayo programado (E si tienen ensayo programado)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODTIPCE" IS 'Codigo tipo certificado';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMVELOC" IS 'Velocidad del media planchón/colada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMDIRRE" IS 'Direccion de numtrare (barreta)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NIVRECOL" IS 'Nivel residual colada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NIVREBOB" IS 'Nivel residual bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDCLTSA" IS 'Partner';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FIRSTCAU" IS 'Causa 1ª no ajustada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."SECONCAU" IS 'Causa 2ª calidad';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENSANEO1" IS 'Denominación de causa de saneo del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANMT1" IS 'Metros a sanear en cabeza del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCE1" IS 'Metros a sanear en el centro del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCO1" IS 'Metros a sanear en cola del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENREPAR1" IS 'Denominación de lugar de reparación del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDSANRE1" IS 'Indicador de saneo realizado del primer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENSANEO2" IS 'Denominación de causa de saneo del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANMT2" IS 'Metros a sanear en cabeza del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCE2" IS 'Metros a sanear en el centro del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCO2" IS 'Metros a sanear en cola del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENREPAR2" IS 'Denominación de lugar de reparación del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDSANRE2" IS 'Indicador de saneo realizado del segundo rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENSANEO3" IS 'Denominación de causa de saneo del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANMT3" IS 'Metros a sanear en cabeza del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCE3" IS 'Metros a sanear en el centro del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANSANCO3" IS 'Metros a sanear en cola del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENREPAR3" IS 'Denominación de lugar de reparación del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDSANRE3" IS 'Indicador de saneo realizado del tercer rework';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODNORMI" IS 'Código de norma inicial (calidad acb inicial)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECDESCL" IS 'Fecha de desclasificación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENTRCUS" IS 'First_treatment_of_the_customer del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENTRSUP" IS 'Descripción de tratamiento superficial del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENSFCPC" IS 'SFC+C del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCLACI" IS 'Clase calidad incial';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DEINDESL" IS 'Descripción del espesor del pedido de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DEINDESR" IS 'Descripción del espesor del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODNORSP" IS 'Código de norma SAP (QU01). Es el del pedido real.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODCALSP" IS 'Código de calidad SAP (QU02). Es el del pedido real.';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PCTN2TIE" IS 'Titanio Efectivo';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."BOB_ENSA" IS 'Bobina con ensayo físico (S si tiene ensayo) programado o manual';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."BOB_AVAL" IS 'Bobina que avala a otras bobinas("S" o nulo)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."BOBCALSU" IS 'Aspecto superficial de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PEDCALSU" IS 'Aspecto superficial del pedido de laminación';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTOEDO" IS 'Tolerancia espesor defecto objetivo (mm)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTOEEO" IS 'Tolerancia espesor exceso objetivo (mm)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODGRADP" IS 'Grado colada programada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FAMNORMA" IS 'Familia de norma (calidad ACB)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FAMNORMI" IS 'Familia de norma inicial (calidad ACB)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDTRADI" IS 'Indicativo de muestreo tracción y dirección de tracción';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."DENCAUSA" IS 'Descripción de la causa (desvio espesor en el excel)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."FECSEMCO" IS 'Semana compromiso (SS)';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMESPED" IS 'Espesor del pedido real';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."UFSESTAO" IS 'Uso final Sestao';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ELEMQUI1" IS 'Elemento químico desencajado 1';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ELEMQUI2" IS 'Elemento químico desencajado 2';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ELEMQUI3" IS 'Elemento químico desencajado 3';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."ELEMQUI4" IS 'Elemento químico desencajado 4';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."INDENRES" IS 'Indicador de ensayo de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_VA1" IS 'Valor 1 de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_VA2" IS 'Valor 2 de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_VA3" IS 'Valor 3 de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_AVG" IS 'Media de lo valores de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_TMP" IS 'Temperatura de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."RE_ESP" IS 'Espesor de resiliencia';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMTUBAP" IS 'Número de tubos de apertura. si 9 devolverá "SI", sino "NO"';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMCASAD" IS 'Cascarilla Adherente';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."LENGTHBO" IS 'Longitud de la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMDIAEX" IS 'Diámetro exterior';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."SHIP_APR" IS 'Cliente de aprovechamiento';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODPDSAP" IS 'Código de pedido de SAP';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODINDBO" IS 'Código de indicador de bordes';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."NUMBOBIN" IS 'Número de bobinadora';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."REV_AUTO" IS '1 si está revisado por autocontrol, sino 0';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."USU_AUTO" IS 'Nombre del usuario de autocontrol que ha revisado la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."REV_CALI" IS '1 si está revisado por calidad, sino 0';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."USU_CALI" IS 'Nombre del usuario de calidad que ha revisado la bobina';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CODBOBIN" IS 'Bobina planificada';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."CANEMCO2" IS 'Kg co2/thrc';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."PORCCHAT" IS '% Chatarra';
   COMMENT ON COLUMN "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"."XCARBDES" IS 'Descripción larga del tipo de xcarb';
   COMMENT ON TABLE "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD"  IS 'null';


  GRANT DELETE ON "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" TO "R_AMSESTP_RW";
  GRANT INSERT ON "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" TO "R_AMSESTP_RW";
  GRANT SELECT ON "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" TO "R_AMSESTP_RW";
  GRANT UPDATE ON "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" TO "R_AMSESTP_RW";
  GRANT SELECT ON "AMSESTP"."AMS_VOLC_BOB_NEGRAS_VD" TO "R_AMSESTP_RO";
/
DECLARE
  VOBJNAME DD_OBJ.OBJNAME%TYPE:= 'AMS_VOLC_BOB_NEGRAS_VD' ;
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


update DD_OBJTEXT set DISPLAYNAMELONG ='Volcado de bobinas negras',DISPLAYNAMESHORT ='Volcado de bobinas negras',DISPLAYHINT ='Volcado de bobinas negras'where OBJNAME ='AMS_VOLC_BOB_NEGRAS_VD' and LNGCODE in ('en');
  COMMIT;
  
  kmpDDGenOnl.fillDDOnlTabs('AMS_VOLC_BOB_NEGRAS_VD');

  COMMIT;
  

END;