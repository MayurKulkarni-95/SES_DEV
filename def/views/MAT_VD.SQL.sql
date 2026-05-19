  CREATE OR REPLACE FORCE EDITIONABLE VIEW MAT_VD AS 
  SELECT
-- =========================================================================
--
-- Copyright (C) 2011 PSI Metals GmbH
--
-- VIEW:        MAT_VD
--
-- DESCRIPTION: Materials for material overview.
--
-- HISTORY:     mk  created
--
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-30 19:28:09 +0530 #$ $Revision: 371 $
-- (STD) last update #Author: njoneleit # #Date:: 2022-10-04 13:41:17 +0200 ## #Revision: 196179 #
--
-- =========================================================================
    M."ME_ID",M."TYP",M."BEZEICHNUNG",M."P_STATUS",M."FA_NR",M."AG_ID",M."DTEINGESETZT",M."PLAN_DURATION",M."EREIGNISIDLAST",M."KZGESPERRT",M."SPERRGRUND",M."DEFECTINFO",M."ERPWERK",M."ERPMATERIALNR",M."ERPCHARGENR",M."ERPLAGERORT",M."ERPLAGE",M."BEREICH",M."FA_NRIST",M."AU_NRIST",M."TAPVERSIONACT",M."UPOS_NRIST",M."KUNDENNRIST",M."KUNDENTEXTIST",M."PGBEZEICHNUNGIST",M."PGZBEZEICHNUNGIST",M."BEMERKUNG",M."BESTANDSART",M."ANZ_STUECKE",M."BREITE",M."DICKE",M."LAENGE",M."GEW",M."GEWBRUTTO",M."DIAGONALE",M."INNENDM",M."FORMAT",M."DICHTE",M."LETZTE_BEARB",M."MATART",M."KZVERPACKT",M."VERPACKUNGSSCHLUESSEL",M."FLAGNOTRANSPORT",M."KZVERBUND",M."BUNDLETYPE",M."ME_IDVERBUND",M."POSINVERBUND",M."KZRUECKLIEFERUNG",M."BEWERTUNGTECHNISCH",M."MATGENEALOGYID",M."PRODUCTIONSTATE",M."PRODUCTCLASS",M."ORT_PHYS",M."BEREIT_AB",M."E_ANZ_SOLL",M."E_GEW_SOLL",M."E_ANZ_BIL_SOLL",M."E_GEW_BIL_SOLL",M."E_ANZ_BIL_IST",M."E_GEW_BIL_IST",M."EGEWSTUECKMIN",M."EGEWSTUECKMAX",M."SP_STATUS",M."CMPL_STATUS",M."DYN_KZ",M."LIEFERANTID",M."LIEFERANTMATERIALNR",M."FOLGEANLAGE",M."KZVERSANDHALLE",M."KZGEOELT",M."KZSPALTBAND",M."KZEMPFINDLICH",M."ACHSEKZ",M."DTERFASST",M."DTERZEUGT",M."DATENHERKUNFT",M."STOCKOWNER",M."HEATNO",M."MGNODEID",M."SCOPE",M."SYS_KZ",M."VERSION",M."PESNEXTDESTINATION",M."WTMNEXTDESTINATION",M."EREIGNISIDLASTPRODUCTION",M."BATCHID",M."TMPREWORKPOID",M."LENGTHGROSS",M."HEIGHTGROSS",M."WIDTHGROSS",M."LENGTHMIN",M."LENGTHMAX",M."LENGTHDEFAULT",M."WEIGHTDEFAULT",M."THICKNESSDEFAULT",M."AU_NRPLAN",M."UPOS_NRPLAN",M."MAT_ST_ID",M."MAT_ST_VERSION",M."SUB_NR",M."GRADE",M."GRADECHEMISTRY",M."QGRADE",M."QSTANDARD",M."PLANMATNO",M."CHSTATUS",M."KZSIM",M."AMOUNTUNITKIND",M."COUPLINGME_ID",M."COUPLINGLOTID",M."LOTID",M."FLAGISJOINEDCOIL",M."NUMCOILPARTS",M."WIDTHHEAD",M."WIDTHTAIL",M."THICKNESSHEAD",M."THICKNESSTAIL",M."GRADEHEAD",M."GRADETAIL",M."FLAGHASMATSHAPE",M."SECTIONHEIGHT",M."SECTIONWIDTH",M."DTBOOKEDOUT",M."DTRETURNED",M."PROXYPOID",M."PROXYPOSTEPID",M."PROXYLINEID",M."DTCHARGEDPROXYLINE",M."CAMPAIGNID",M."ERPDELIVERYNR",M."ERPDELIVERYITEMNR",M."SPECIALSTOCKTYPE",M."ERSTELLER",M."ERSTELLDATUM",M."AENDERER",M."AENDDATUM",M."ARCHIVDATUM",M."UPDATEZAEHLER",M."SYSTEM",M."ERPPURCHORDERID",M."ERPPURCHORDITEMID", M."XPROCESSWEIGHT",
    M."XCOMMERCIALWEIGHT", M."XAPADATE",
    PO.MasterPOId,
    POStep.AGTYP,
    ProxyPOStep.AGTYP AS ProxyPOStepType,
    CAST(DECODE (NVL(M.LAENGE,0), 0, NULL, M.GEW / M.LAENGE * 1000) AS NUMBER(24,6)) WeightPerMeter,
    L.FELDBEZ,
    L.REIHEBEZ,
    L.PLATZBEZ,
    L.LAGENR,
    L.LVU,
    L.LVO,
    L.PIL,
    LOT.LOTNAME,
    L.LOCATIONID LOCATION,--DEPRECATED!!
    L.LOCATIONID,
    L.LOCATIONDISPTEXT,
    FELD.HALLEBEZ,
    Z.PG_ID,
    CASE WHEN(SELECT COUNT(*) FROM MATFEHLER WHERE ME_ID = M.ME_ID 
        AND FLAGISACTIVE = 'Y' AND FEHLERTYP = 'CommercialWeight')>0  
        THEN 'Y' ELSE 'N' END COMMERCIALWEIGHTINVALID
  FROM
    MAT M,
    LAGER L,
    LOT,
    FAU PO,
    FAG POStep,
    FAG ProxyPOStep,
    FELD,
    PGZ Z,
    VLMATTYP MT
  WHERE NVL(M.ME_IDVERBUND,M.ME_ID) = L.ME_ID (+)
    AND M.FA_NR = PO.FA_NR (+)
    AND M.FA_NR = POStep.FA_NR (+)
    AND M.AG_ID = POStep.AG_ID (+)
    AND M.PROXYPOID = ProxyPOStep.FA_NR (+)
    AND M.PROXYPOSTEPID = ProxyPOStep.AG_ID (+)
    AND M.LOTID = LOT.LOTID (+)
    AND L.FELDBEZ = FELD.FELDBEZ (+)
    AND M.ME_ID = Z.ME_ID (+)
    AND M.FA_NR = Z.FA_NR (+)
    AND M.AG_ID = Z.AG_ID (+)
    AND Z.SYS_KZ(+) = 'A'
    AND Z.P_STATUS(+) NOT IN ('E', 'U', 'X')
    AND MT.MATTYP = M.TYP
    AND MT.MATBASETYPE != 'EQUIP'
/
   COMMENT ON COLUMN "MAT_VD"."ME_ID" IS 'MAT: ALS/PES/WTM: unique, if applicable, artificial material identification';
   COMMENT ON COLUMN "MAT_VD"."TYP" IS 'MAT: Reference to technological material classification or type of the material (defined in table VLMATTYP): e.g. S(melt), BR(slab), RG(ring), WB(hot strip), KB (cold strip).It is used in order do discern piece dimension.';
   COMMENT ON COLUMN "MAT_VD"."BEZEICHNUNG" IS 'MAT: ALS/PES/WTM: appellation of the material, can be composed redundantly from single terms';
   COMMENT ON COLUMN "MAT_VD"."P_STATUS" IS 'MAT: Material status, e.g. plan-piece(PL)/production-piece(PR)/consumed(VE)/booked out(WE); used by e.g. PES, PPL,WTM';
   COMMENT ON COLUMN "MAT_VD"."FA_NR" IS 'MAT: Identification of the production order which is concerned with material';
   COMMENT ON COLUMN "MAT_VD"."AG_ID" IS 'MAT: unique identification of the production step within the production order, no semantics concerning the sequence or the kind of the processing step';
   COMMENT ON COLUMN "MAT_VD"."DTEINGESETZT" IS 'MAT: date/time of the last usage in an aggregate(difference between in front of  or inside the aggregate)';
   COMMENT ON COLUMN "MAT_VD"."PLAN_DURATION" IS 'MAT: APS: target working duration of the MAT in the current production step (at the line set by FAG.PRIO (FAGVP) with 100 percent degree of utilisation). Is set from outside and regarded in APS only if PROC_START (=Mat.DTEingesetzt) set.';
   COMMENT ON COLUMN "MAT_VD"."EREIGNISIDLAST" IS 'MAT: unique Id of the last material event';
   COMMENT ON COLUMN "MAT_VD"."KZGESPERRT" IS 'MAT: lock indicator (dependant on project whether this is only tagged with yes/no or further itemized.';
   COMMENT ON COLUMN "MAT_VD"."SPERRGRUND" IS 'MAT: WTM: reason for locking';
   COMMENT ON COLUMN "MAT_VD"."DEFECTINFO" IS 'MAT: semicolon separated list of active defect types';
   COMMENT ON COLUMN "MAT_VD"."ERPWERK" IS 'MAT: assigned plant in the superposed ERP-system';
   COMMENT ON COLUMN "MAT_VD"."ERPMATERIALNR" IS 'MAT: Material number (sort, grade, quality, steel brand) of the superposed ERP-system for classifying material or additives';
   COMMENT ON COLUMN "MAT_VD"."ERPCHARGENR" IS 'MAT: Unique identification of the material while communicating with the superposed ERP system (batch)';
   COMMENT ON COLUMN "MAT_VD"."ERPLAGERORT" IS 'MAT: storage place, managed by ERP, most of the time only relevant in case MAT is advised or booked up';
   COMMENT ON COLUMN "MAT_VD"."ERPLAGE" IS 'MAT: second level of the storage place, managed by ERP (position on the truck, in the cradle etc.), most of the time only relevant in case MAT is advised or booked up';
   COMMENT ON COLUMN "MAT_VD"."BEREICH" IS 'MAT: (logical) area: e.g. steelwork, rolling mill, wire mill';
   COMMENT ON COLUMN "MAT_VD"."FA_NRIST" IS 'MAT: unique identification of the last PO, is also kept in disconnected state';
   COMMENT ON COLUMN "MAT_VD"."AU_NRIST" IS 'MAT: identification of the last customer order, is also kept in disconnected state';
   COMMENT ON COLUMN "MAT_VD"."TAPVERSIONACT" IS 'MAT: version of AU_NRIST';
   COMMENT ON COLUMN "MAT_VD"."UPOS_NRIST" IS 'MAT: identification of the last customer order sub position, is also kept in disconnected state';
   COMMENT ON COLUMN "MAT_VD"."KUNDENNRIST" IS 'MAT: last customer number (consumer), is also kept in disconnected state';
   COMMENT ON COLUMN "MAT_VD"."KUNDENTEXTIST" IS 'MAT: appellation of the customer, is also kept in disconnected state';
   COMMENT ON COLUMN "MAT_VD"."PGBEZEICHNUNGIST" IS 'MAT: appellation of the last program (local identifier or naming which is specific to the application) through witch the material has run.';
   COMMENT ON COLUMN "MAT_VD"."PGZBEZEICHNUNGIST" IS 'MAT: appellation of the last program (local identifier or naming which is specific to the application) through witch the material has run.';
   COMMENT ON COLUMN "MAT_VD"."BEMERKUNG" IS 'MAT: free text';
   COMMENT ON COLUMN "MAT_VD"."BESTANDSART" IS 'MAT: WTM/PES: type of material stock(e.g. blocked stock, scrap';
   COMMENT ON COLUMN "MAT_VD"."ANZ_STUECKE" IS 'MAT: pieces of material,  during piece tracking always 1';
   COMMENT ON COLUMN "MAT_VD"."BREITE" IS 'MAT: geometry in millimeters (width)';
   COMMENT ON COLUMN "MAT_VD"."DICKE" IS 'MAT: geometry in millimeters (thickness)';
   COMMENT ON COLUMN "MAT_VD"."LAENGE" IS 'MAT: geometry in millimeters (length)';
   COMMENT ON COLUMN "MAT_VD"."GEW" IS 'MAT: net weight in kilograms';
   COMMENT ON COLUMN "MAT_VD"."GEWBRUTTO" IS 'MAT: gross weight of a packed material in kilograms';
   COMMENT ON COLUMN "MAT_VD"."DIAGONALE" IS 'MAT: diagonal or external diameter (geometry in millimeters)';
   COMMENT ON COLUMN "MAT_VD"."INNENDM" IS 'MAT: inner diameter (geometry in millimeters)';
   COMMENT ON COLUMN "MAT_VD"."FORMAT" IS 'MAT: format of material - square, round etc.';
   COMMENT ON COLUMN "MAT_VD"."DICHTE" IS 'MAT: density in g/cm3 (specific weight)';
   COMMENT ON COLUMN "MAT_VD"."LETZTE_BEARB" IS 'MAT: point in time of the last editing by the production';
   COMMENT ON COLUMN "MAT_VD"."MATART" IS 'MAT: WTM/PES: kind of material/product group';
   COMMENT ON COLUMN "MAT_VD"."KZVERPACKT" IS 'MAT: WTM/PES: material is packed (J/N)';
   COMMENT ON COLUMN "MAT_VD"."VERPACKUNGSSCHLUESSEL" IS 'MAT: WTM/PES: package-key';
   COMMENT ON COLUMN "MAT_VD"."FLAGNOTRANSPORT" IS 'MAT: PES/WTM: Flag that indicates whether WTM may transport the material (N) or not (Y)';
   COMMENT ON COLUMN "MAT_VD"."KZVERBUND" IS 'MAT: Is the piece of material a (separable) compound of several material pieces?';
   COMMENT ON COLUMN "MAT_VD"."BUNDLETYPE" IS 'MAT: Type of bundle (SSB or MSB). For a single step bundle (SSB) all inner material units and the bundle are allocated to the same PO step. A multi-step bundle (MSB) is never allocated to a step, only the inner material units are.';
   COMMENT ON COLUMN "MAT_VD"."ME_IDVERBUND" IS 'MAT: only for parts of the compound: reference to the actual compound';
   COMMENT ON COLUMN "MAT_VD"."POSINVERBUND" IS 'MAT: only for parts of the compound: position inside the actual compound';
   COMMENT ON COLUMN "MAT_VD"."KZRUECKLIEFERUNG" IS 'MAT: german boolean: J or N';
   COMMENT ON COLUMN "MAT_VD"."BEWERTUNGTECHNISCH" IS 'MAT: quality specification (e.q. 1A, 2B, SC...)';
   COMMENT ON COLUMN "MAT_VD"."MATGENEALOGYID" IS 'MAT: Deprecated';
   COMMENT ON COLUMN "MAT_VD"."PRODUCTIONSTATE" IS 'MAT: semikolon separated list of values describing  treatments of material as used in the project. E.g. cold roll, edge trim, oil, annealing';
   COMMENT ON COLUMN "MAT_VD"."PRODUCTCLASS" IS 'MAT: classification for material to the productions process, e.g. raw material =RM, semi-finished matrial= SF, finished material=FM';
   COMMENT ON COLUMN "MAT_VD"."ORT_PHYS" IS 'MAT: current physical location (determination UEZ currentlocation to usage location, if maintained [REP=74])';
   COMMENT ON COLUMN "MAT_VD"."BEREIT_AB" IS 'MAT: APS: accessible from .. time-value)';
   COMMENT ON COLUMN "MAT_VD"."E_ANZ_SOLL" IS 'MAT: APS: =0 if p_status = PR, else (p_status = PL): target number of originally scheduled input pieces (this value does not change)';
   COMMENT ON COLUMN "MAT_VD"."E_GEW_SOLL" IS 'MAT: APS: =0 if p_status = PR, else (p_status = PL): target weight of originally scheduled input pieces (this value does not change)';
   COMMENT ON COLUMN "MAT_VD"."E_ANZ_BIL_SOLL" IS 'MAT: APS: currently not needed!';
   COMMENT ON COLUMN "MAT_VD"."E_GEW_BIL_SOLL" IS 'MAT: APS: =0 if p_status = PR, else (p_status = PL): at creation = 0, target weight of originally scheduled input pieces, later to be incremented by connection (single value is not interpretable!)';
   COMMENT ON COLUMN "MAT_VD"."E_ANZ_BIL_IST" IS 'MAT: APS: currently not needed!';
   COMMENT ON COLUMN "MAT_VD"."E_GEW_BIL_IST" IS 'MAT: APS: =0 if p_status = PR, else (p_status = PL): at creation = 0, later to be incremented by connection (single value is not interpretable!)';
   COMMENT ON COLUMN "MAT_VD"."EGEWSTUECKMIN" IS 'MAT: minimum weight per unit of the input material';
   COMMENT ON COLUMN "MAT_VD"."EGEWSTUECKMAX" IS 'MAT: maximum weight per unit of the input material';
   COMMENT ON COLUMN "MAT_VD"."SP_STATUS" IS 'MAT: APS: blocking status [ complement of values from SV to"MAT_SP_STATUS" - in the SV-entries permitted at the second character! Value range for 1st character is not to be changed ]';
   COMMENT ON COLUMN "MAT_VD"."CMPL_STATUS" IS 'MAT: APS:  free-for-completion-status  [ complement of values from SV to "MAT_CMPL_STATUS" - in the SV-entries permitted at the second character! Value range for 1st character is not to be changed ]';
   COMMENT ON COLUMN "MAT_VD"."DYN_KZ" IS 'MAT: APS/ALS: mode of the dynamic stock adjustage [values in DYN_LAG , SV - no change of the contents is allowed';
   COMMENT ON COLUMN "MAT_VD"."LIEFERANTID" IS 'MAT: WTM: supplier STD: standard attribute for target finding';
   COMMENT ON COLUMN "MAT_VD"."LIEFERANTMATERIALNR" IS 'MAT: WTM: material number of the supplier';
   COMMENT ON COLUMN "MAT_VD"."FOLGEANLAGE" IS 'MAT: WTM: concrete line (aggregate) of a type of line (aggregate group), e.g. SGA1 for SGA. The usage of APS must be congruent to entries in SVA.';
   COMMENT ON COLUMN "MAT_VD"."KZVERSANDHALLE" IS 'MAT: WTM: material must be transported to the delivery hall (J/N)';
   COMMENT ON COLUMN "MAT_VD"."KZGEOELT" IS 'MAT: WTM: oiled (J/N): optional attribute for target finding';
   COMMENT ON COLUMN "MAT_VD"."KZSPALTBAND" IS 'MAT: WTM: slit strip (J/N) OPT: optional attribute for target finding';
   COMMENT ON COLUMN "MAT_VD"."KZEMPFINDLICH" IS 'MAT: WTM: label for delicate material, must not be deposited on the outer seating  (J/N)';
   COMMENT ON COLUMN "MAT_VD"."ACHSEKZ" IS 'MAT: WTM: direction of the material peace/package: W= horizontal S=orthographic, OPT:optional attribute for solution';
   COMMENT ON COLUMN "MAT_VD"."DTERFASST" IS 'MAT: last acquisition of the material at this storage place (e.g. at stock transfer, inventory)';
   COMMENT ON COLUMN "MAT_VD"."DTERZEUGT" IS 'MAT: WTM: date and time of the material creation in the line';
   COMMENT ON COLUMN "MAT_VD"."DATENHERKUNFT" IS 'MAT: material piece derivation: WRK and BDE. Different datas will be updated, if master datas are messaged from higher level systems.';
   COMMENT ON COLUMN "MAT_VD"."STOCKOWNER" IS 'MAT: Defines if a material belongs to the superposed ERP system or to PSImetals PES, or is known in both systems. values: ERP, PES, ERP_PES';
   COMMENT ON COLUMN "MAT_VD"."HEATNO" IS 'MAT: PESsolid: heat number/heat name';
   COMMENT ON COLUMN "MAT_VD"."MGNODEID" IS 'MAT: Pointer to current node entry in materials genealogy (table MG_Node';
   COMMENT ON COLUMN "MAT_VD"."SCOPE" IS 'MAT: APS: logical scope of application for segmentation of the data volume';
   COMMENT ON COLUMN "MAT_VD"."SYS_KZ" IS 'MAT: dataset status (deleted etc.) [APS/ALS: value-changing  from SV to "SYS_KZ" for SV-entries is not allowed! ]';
   COMMENT ON COLUMN "MAT_VD"."VERSION" IS 'MAT: intelligent version counter with respect to APS/ALS';
   COMMENT ON COLUMN "MAT_VD"."PESNEXTDESTINATION" IS 'MAT: Next destination (PES scope)';
   COMMENT ON COLUMN "MAT_VD"."WTMNEXTDESTINATION" IS 'MAT: Next logistical destination provided by WTM (via destination finding matrix configuration: result is a zone/field name, which is saved as a material attribute here)';
   COMMENT ON COLUMN "MAT_VD"."EREIGNISIDLASTPRODUCTION" IS 'MAT: PES: Unique Id of the last material event of type production (Bearbeitung)';
   COMMENT ON COLUMN "MAT_VD"."BATCHID" IS 'MAT: Identifiaktion of the batch the material belongs to';
   COMMENT ON COLUMN "MAT_VD"."TMPREWORKPOID" IS 'MAT: ID of intermediate rework order';
   COMMENT ON COLUMN "MAT_VD"."LENGTHGROSS" IS 'MAT: Gross length mm';
   COMMENT ON COLUMN "MAT_VD"."HEIGHTGROSS" IS 'MAT: Gross height/thickness mm';
   COMMENT ON COLUMN "MAT_VD"."WIDTHGROSS" IS 'MAT: Gross width mm';
   COMMENT ON COLUMN "MAT_VD"."LENGTHMIN" IS 'MAT: Minimum length of a material within a bulk mm; used by e.g. PES for bulk handling';
   COMMENT ON COLUMN "MAT_VD"."LENGTHMAX" IS 'MAT: Maximum length of a material within a bulk mm; used by e.g. PES for bulk handling';
   COMMENT ON COLUMN "MAT_VD"."LENGTHDEFAULT" IS 'MAT: Default average length of one material within a bulk mm; used by e.g. PES for bulk handling';
   COMMENT ON COLUMN "MAT_VD"."WEIGHTDEFAULT" IS 'MAT: Default average weight of one material within a bulk kg; used by e.g. PES for bulk handling';
   COMMENT ON COLUMN "MAT_VD"."THICKNESSDEFAULT" IS 'MAT: Default average thickness of one material within a bulk mm; used by e.g. PES for bulk handling';
   COMMENT ON COLUMN "MAT_VD"."AU_NRPLAN" IS 'MAT: Material is planned for sales/customer order; optional reference to table TAP/TAUP';
   COMMENT ON COLUMN "MAT_VD"."UPOS_NRPLAN" IS 'MAT: Material is planned for sales/customer order item; optional reference to table TAP/TAUP';
   COMMENT ON COLUMN "MAT_VD"."MAT_ST_ID" IS 'MAT: reference to the master-dataset (material template)';
   COMMENT ON COLUMN "MAT_VD"."MAT_ST_VERSION" IS 'MAT: reference to the version of the master-dataset (material template)';
   COMMENT ON COLUMN "MAT_VD"."SUB_NR" IS 'MAT: reference to the sub number of the master-dataset (material template)';
   COMMENT ON COLUMN "MAT_VD"."GRADE" IS 'MAT: Grade before hot rolling: chemistry grade + process conditions; refers to material master of type GR';
   COMMENT ON COLUMN "MAT_VD"."GRADECHEMISTRY" IS 'MAT: Chemistry grade; grade key of the chemical composition; refers to material master of type S';
   COMMENT ON COLUMN "MAT_VD"."QGRADE" IS 'MAT: Target grade within Q-Standard (e.g. X70); used by e.g. PES (=>dlgGAMatQMPESprj)';
   COMMENT ON COLUMN "MAT_VD"."QSTANDARD" IS 'MAT: Target quality standard (norm) for produced material (e.g. API-5L, ASTM-516, ...); used by e.g. PES (=>dlgGAMatQMPESprj)';
   COMMENT ON COLUMN "MAT_VD"."PLANMATNO" IS 'MAT: Unique identification of a planned material depend on type in attribut MAT.TYP; used e.g. by SMP';
   COMMENT ON COLUMN "MAT_VD"."CHSTATUS" IS 'MAT: treatment status - CAN=Arrived, CEIN=Treatment started, NIL=Not arrived at facility; used e.g. by SMP';
   COMMENT ON COLUMN "MAT_VD"."KZSIM" IS 'MAT: Y= this material is used for testing and simulation; used e.g. by SMP';
   COMMENT ON COLUMN "MAT_VD"."AMOUNTUNITKIND" IS 'MAT: the unit kind for a amount of this material';
   COMMENT ON COLUMN "MAT_VD"."COUPLINGME_ID" IS 'MAT: Reference to the ID of the assigned coupling';
   COMMENT ON COLUMN "MAT_VD"."COUPLINGLOTID" IS 'MAT: Reference to the LOT of the assigned coupling';
   COMMENT ON COLUMN "MAT_VD"."LOTID" IS 'MAT: Reference to the current active lot';
   COMMENT ON COLUMN "MAT_VD"."FLAGISJOINEDCOIL" IS 'MAT: Y for joined coils, else N';
   COMMENT ON COLUMN "MAT_VD"."NUMCOILPARTS" IS 'MAT: For joined coils: number of coil parts contained';
   COMMENT ON COLUMN "MAT_VD"."WIDTHHEAD" IS 'MAT: Material width at head of material';
   COMMENT ON COLUMN "MAT_VD"."WIDTHTAIL" IS 'MAT: Material width at tail of material';
   COMMENT ON COLUMN "MAT_VD"."THICKNESSHEAD" IS 'MAT: Material thickness at head of material';
   COMMENT ON COLUMN "MAT_VD"."THICKNESSTAIL" IS 'MAT: Material thickness at tail of material';
   COMMENT ON COLUMN "MAT_VD"."GRADEHEAD" IS 'MAT: Metal grade at head of material';
   COMMENT ON COLUMN "MAT_VD"."GRADETAIL" IS 'MAT: Metal grade at tail of material';
   COMMENT ON COLUMN "MAT_VD"."FLAGHASMATSHAPE" IS 'MAT: Y if material geometry is described in database table MATSHAPE, else N';
   COMMENT ON COLUMN "MAT_VD"."SECTIONHEIGHT" IS 'MAT: Height of section';
   COMMENT ON COLUMN "MAT_VD"."SECTIONWIDTH" IS 'MAT: Width of Section';
   COMMENT ON COLUMN "MAT_VD"."DTBOOKEDOUT" IS 'MAT: PES: Will be set if P_Status change to AU';
   COMMENT ON COLUMN "MAT_VD"."DTRETURNED" IS 'MAT: PES: Will be set if material will returned from cutomer';
   COMMENT ON COLUMN "MAT_VD"."PROXYPOID" IS 'MAT: Reference to the POId of the Proxy-POStep';
   COMMENT ON COLUMN "MAT_VD"."PROXYPOSTEPID" IS 'MAT: Reference to the POStepId of the Proxy-POStep';
   COMMENT ON COLUMN "MAT_VD"."PROXYLINEID" IS 'MAT: Reference to the Proxy-Line';
   COMMENT ON COLUMN "MAT_VD"."DTCHARGEDPROXYLINE" IS 'MAT: Timestamp when the material was charged to the Proxy-Line.';
   COMMENT ON COLUMN "MAT_VD"."CAMPAIGNID" IS 'MAT: ID of the Campaign where this material can be assigned to';
   COMMENT ON COLUMN "MAT_VD"."ERPDELIVERYNR" IS 'MAT: Delivery number provided by an superposed ERP-system';
   COMMENT ON COLUMN "MAT_VD"."ERPDELIVERYITEMNR" IS 'MAT: Delivery number provided by an superposed ERP-system';
   COMMENT ON COLUMN "MAT_VD"."SPECIALSTOCKTYPE" IS 'MAT: Special stock type for the material e.g. indicator for consignment or tolling materials see table VLSpecicialStockType';
   COMMENT ON COLUMN "MAT_VD"."ERSTELLER" IS 'MAT: Originator of the data record, generally administrated by trigger';
   COMMENT ON COLUMN "MAT_VD"."ERSTELLDATUM" IS 'MAT: Creation date of the data record, generally administrated by trigger';
   COMMENT ON COLUMN "MAT_VD"."AENDERER" IS 'MAT: User name responsible for last change, generally administrated by trigger';
   COMMENT ON COLUMN "MAT_VD"."AENDDATUM" IS 'MAT: Date of last change, generally administrated by trigger';
   COMMENT ON COLUMN "MAT_VD"."ARCHIVDATUM" IS 'MAT: Given time for archival storage';
   COMMENT ON COLUMN "MAT_VD"."UPDATEZAEHLER" IS 'MAT: Update counter for optimistic locking';
   COMMENT ON COLUMN "MAT_VD"."SYSTEM" IS 'MAT: Subsystem or system identification or application section e.g BASE4ORA, PESMD, WTM, etc.';
   COMMENT ON COLUMN "MAT_VD"."ERPPURCHORDERID" IS 'MAT: Purchase order identification of the superposed ERP system';
   COMMENT ON COLUMN "MAT_VD"."ERPPURCHORDITEMID" IS 'MAT: Purchase order item number of the superposed ERP system';
   COMMENT ON COLUMN "MAT_VD"."MASTERPOID" IS 'FAU: For MasterPO: The own FA_NR. For mPO: related MasterPO';
   COMMENT ON COLUMN "MAT_VD"."AGTYP" IS 'FAG: PO step type';
   COMMENT ON COLUMN "MAT_VD"."WEIGHTPERMETER" IS 'MAT: Relation between weight and length ## Bziehung zwischen Gewicht und Laenge';
   COMMENT ON COLUMN "MAT_VD"."FELDBEZ" IS 'LAGER: unique name of the storage field';
   COMMENT ON COLUMN "MAT_VD"."REIHEBEZ" IS 'LAGER: row in a storage field. In special fields at least one default row is existent';
   COMMENT ON COLUMN "MAT_VD"."PLATZBEZ" IS 'LAGER: yard of a piece in a row of a field.';
   COMMENT ON COLUMN "MAT_VD"."LAGENR" IS 'LAGER: WTM: layer of a piece of material within a location, counted from the bottom. If not existent, then 0.';
   COMMENT ON COLUMN "MAT_VD"."LVU" IS 'LAGER: layer of a piece in the pile, counted from the bottom (position from bottom)';
   COMMENT ON COLUMN "MAT_VD"."LVO" IS 'LAGER: layer of a piece, e.g. in the pile or cradle, counted from the top (position from top)';
   COMMENT ON COLUMN "MAT_VD"."PIL" IS 'LAGER: WTM: position within the layer (left, right, center)';
   COMMENT ON COLUMN "MAT_VD"."LOTNAME" IS 'LOT: PES: Lot name. E.g. from an external system.';
   COMMENT ON COLUMN "MAT_VD"."LOCATIONID" IS 'LAGER: Combined id of the storage location';
   COMMENT ON COLUMN "MAT_VD"."LOCATIONDISPTEXT" IS 'LAGER: Display text of the storage location';
   COMMENT ON COLUMN "MAT_VD"."HALLEBEZ" IS 'FELD: exact appellation of the hall of yard';
   COMMENT ON COLUMN "MAT_VD"."PG_ID" IS 'PGZ: Identification (PK) of the line schedule header; created from 10-digit sequence (0-left-paded).'
;
--
-- !! Attention !!
-- Existing DD entries in tables DD_ATTR/DD_ATTRTEXT/DDGUI_ATTR for above
-- view will be overwritten by execution kmpDDToolsPrj.postViewCreation
-- (previous call: gloToolsPRJ.GenViewComm_postViewIntoDD_2DB).
-- If there are necessary special DD-configuration for the view needed, please
-- append single UPDATEs in this script after the generation call
--
BEGIN

  kmpDDToolsPrj.postViewCreation
  (
    PI_VIEWNAME     => 'MAT_VD',
    PI_TABNAMELIST  => 'MAT, LAGER, FAU, FAG, PGZ, LOT, FELD',
    PI_DDSYSTEM     => 'PES-S-GUI',
    pi_PKList       => 'ME_ID'
  );
  COMMIT;
END;
/

BEGIN
  gloGen.GenInsteadTrigger2Db(
   pi_ObjName      => 'MAT_VD',
   pi_Tables       => 'MAT',
   pi_ProcName     => NULL,
   pi_PackageName  => 'dlgMatPESPrj',
   pi_UserInitials => 'PES');
   COMMIT;
END;
/
BEGIN NULL; END;
/