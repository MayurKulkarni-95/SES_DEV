CREATE OR REPLACE FORCE VIEW SEM_PGZ_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- VIEW:        SEM_PGZ_VD
--
-- DESCRIPTION: Basic SEM view to show sequenced materials and orders (PGZ)
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-08-16 23:04:05 +0530 #$ $Revision: 703 $
-- (STD) last update #Author: SGrob # #Date:: 2020-09-21 12:52:47 +0200 ## #Revision: 176257 #
--
-- =========================================================================
    PGZ.PG_ID,
    PGZ.LFD_ZEILE,
    PGZ.LFD_ZEILE_SUB,
    PGZ.P_STATUS,
    PGZ.PGZTYP,
    PGZ.FA_NR,
    PGZ.AG_ID,
    PGZ.ME_ID,
    PGZ.ANLAGE,
    PGZ.ANLAGE_SUB,
    PGZ.PGZBEZEICHNUNG,
    PGZ.POS,
    PGZ.GEWICHT,
    PGZ.ME_P_STATUS,
    PGZ.ME_TYP,
    PGZ.WERKSGUETE,
    PGZ.SEQUENZ_NR,
    PGZ.CHARGEN_NR,
    PGZ.COIL_BLOCK_ID,
    PGZ.SETUPTIME,
    PGZ.BEMERKUNG,
    PGZ.LAUFZEIT,
    PGZ.ME_ID_HIST,
    PGZ.VD_GEWICHTSOLL,
    PGZ.VD_TMBEZ,
    PGZ.VD_TMTYP,
    PGZ.DTVERLADUNG,
    PGZ.PG_IDREF,
    PGZ.LFD_ZEILEREF,
    PGZ.LFD_ZEILE_SUBREF,
    PGZ.ZONEID,
    PGZ.SETUPTYPE,
    PGZ.VALSTATUS,
    PGZ.VALCODE,
    PGZ.VALTEXT,
    PGZ.LINEIDFURNACE,
    PGZ.SUBLINEIDFURNACE,
    PGZ.SUBLINEIDFURNACEIMPOSED,
    PGZ.SCOPE,
    PGZ.SYS_KZ,
    PGZ.VERSION,
    PGZ.ERSTELLER,
    PGZ.ERSTELLDATUM,
    PGZ.AENDERER,
    PGZ.AENDDATUM,
    PGZ.ARCHIVDATUM,
    PGZ.UPDATEZAEHLER,
    PGZ.SYSTEM,
    PGZ.InWeightAct,
    PGZ.OutWeightAct,
    PG.VERSION               PGVERSION,
    DECODE(PG.P_STATUS,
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
    MAT.BEZEICHNUNG,
    M.BREITE,
    M.DICKE,
    M.LAENGE,
    M.GEW,
    M.DIAGONALE,
    M.ANZ_STUECKE,
    M.HEATNO,
    M.GRADE,
    M.GRADECHEMISTRY,
    M.P_STATUS AS MATP_STATUS,
    MAT.BEMERKUNG AS MATBEMERKUNG,
    LAGER.FELDBEZ,
    LAGER.REIHEBEZ,
    LAGER.PLATZBEZ,
    LAGER.LAGENR,
    LAGER.LVO,
    FAU.ErpFA_Nr,
    FAU.AU_Nr,
    FAU.UPos_Nr,
    FAG.TERMIN_VON,
    FAG.TERMIN_SOLL,
    FAG.TERMIN_BIS,
    FAG.TERMIN_EINPLANUNG,
    FAG.INWEIGHTTGT,
    FAG.INWEIGHTMIN,
    FAG.INWEIGHTMAX,
    FAG.INWIDTHTGT,
    FAG.INWIDTHMIN,
    FAG.INWIDTHMAX,
    FAG.INTHICKNESSTGT,
    FAG.INTHICKNESSMIN,
    FAG.INTHICKNESSMAX,
    FAG.INLENGTHTGT,
    FAG.INLENGTHMIN,
    FAG.INLENGTHMAX,
    FAG.INOUTERDIATGT,
    FAG.INOUTERDIAMIN,
    FAG.INOUTERDIAMAX,
    FAG.OUTWEIGHTTGT,
    FAG.OUTWEIGHTMIN,
    FAG.OUTWEIGHTMAX,
    FAG.OUTWIDTHTGT,
    FAG.OUTWIDTHMIN,
    FAG.OUTWIDTHMAX,
    FAG.OUTTHICKNESSTGT,
    FAG.OUTTHICKNESSMIN,
    FAG.OUTTHICKNESSMAX,
    FAG.OUTLENGTHTGT,
    FAG.OUTLENGTHMIN,
    FAG.OUTLENGTHMAX,
    FAG.OUTOUTERDIATGT,
    FAG.OUTOUTERDIAMIN,
    FAG.OUTOUTERDIAMAX,
    FAGVP.Anlage AS ANLAGEPRIO,
    CASE WHEN FIX.LFD_ZEILELASTFIXED < 0 THEN 'Y' WHEN PGZ.LFD_ZEILE < FIX.LFD_ZEILELASTFIXED OR (PGZ.LFD_ZEILE = FIX.LFD_ZEILELASTFIXED AND PGZ.LFD_ZEILE_SUB <= FIX.LFD_ZEILE_SUBLASTFIXED) THEN 'Y' ELSE 'N' END AS FLAGFIXED,
    NVL(CHARS.WIDTHMIN4BAR, 0) WIDTHMIN4BAR,
    NVL(CHARS.WIDTHMAX4BAR, 3000) WIDTHMAX4BAR,
    NVL(CHARS.THICKNESSMIN4BAR, 0) THICKNESSMIN4BAR,
    NVL(CHARS.THICKNESSMAX4BAR, 300) THICKNESSMAX4BAR,
    FC.AgTyp AS AgTypCurrent,
    FAG.AgTyp AS AgTypScheduled,
    XHEAT.TUNDISHSEQID,
    XHEAT.HEATPOSITION,
    XHEAT.HEATID,
    XHEAT.REMARKS,
    XHEAT.HEATWEIGHT,
    XHEAT.HEATGRADE
  FROM
    PGZ,
    PG,
    (SELECT P.Pg_Id, M.* FROM Pg P, TABLE(kmpSEMViewFn.getMatForPg(P.Pg_Id)) M) M,
    MAT,
    LAGER,
    FAU,
    FAG,
    FAG FC,
    FAGVP,
    SEM_PGFIXED_V FIX,
    VLPgP_Status S,    
    ( SELECT * FROM ( SELECT PGID, CHARNAME, NVALUE FROM PGCHAR )
        PIVOT ( MAX(NVALUE) FOR CHARNAME IN ( 'WIDTHMIN4BAR' WIDTHMIN4BAR, 'WIDTHMAX4BAR' WIDTHMAX4BAR, 'THICKNESSMIN4BAR' THICKNESSMIN4BAR, 'THICKNESSMAX4BAR' THICKNESSMAX4BAR ) )
    ) CHARS,
    XHEAT
  WHERE PGZ.Pg_Id = PG.Pg_Id
    AND (   PG.Sys_Kz = 'A'
        OR (PG.Sys_Kz = 'D' AND PG.P_Status IN (5, 7) AND PG.Aenddatum > SYSDATE - 30))
    AND M.Pg_Id (+) = Pgz.Pg_Id
    AND M.Me_Id (+) = Pgz.Me_Id
    AND Mat.Me_Id (+) = Pgz.Me_Id
    AND (Pgz.Lfd_Zeile_Sub > 0
         OR Pg.Anlage IN (SELECT SUBSTR(KEY,8) FROM Glo_Classification WHERE CategoryName = 'LinesShowingOrderRows'))
    AND LAGER.Me_Id (+) = MAT.Me_Id
    AND FAU.FA_Nr (+) = Pgz.FA_Nr
    AND FAG.Fa_Nr (+) = PGZ.Fa_Nr
    AND FAG.Ag_Id (+) = PGZ.Ag_Id
    AND FAGVP.Fa_Nr (+) = FAG.Fa_Nr
    AND FAGVP.Ag_Id (+) = FAG.Ag_Id
    AND FAGVP.Prio (+) = FAG.Prio
    AND FIX.Pg_Id (+) = PG.Pg_Id
    AND S.P_Status = PG.P_Status
    AND PGZ.Pg_Id = CHARS.PGID (+)
    AND FC.Fa_Nr (+) = MAT.Fa_Nr
    AND FC.Ag_Id (+) = MAT.Ag_Id
    AND PGZ.PG_ID = XHEAT.PG_ID(+)
    AND PGZ.LFD_ZEILE = XHEAT.LFD_ZEILE(+)
/
COMMENT ON TABLE SEM_PGZ_VD IS
'SEM: Active line program rows'
/
DECLARE
  vObjName dd_obj.objname%type:= 'SEM_PGZ_VD' ;
  vTables varchar2(200):= 'PG,PGZ,MAT,LAGER,FAG,FAGVP,FAU,XHEAT';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName    => vObjName,
    pi_tabNameList => vTables,
    pi_entityName  => 'PGZ',
    pi_ddsystem    => 'SEM-GUI',
    pi_PKList      => 'PG_ID,LFD_ZEILE,LFD_ZEILE_SUB');
  COMMIT;
END;
/
BEGIN
  KMPDDGENONL.FILLDDONLTABS
  (
    PI_DD_OBJNAMES => 'SEM_PGZ_VD'
  );
  COMMIT;
END;
/
BEGIN NULL; END;
/



