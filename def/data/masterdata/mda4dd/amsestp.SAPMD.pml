/**
 * Generated model by DD export
 * DB Url: jdbc:oracle:thin:@//s-afe-psi-dev03.europe.mittalco.com:1521/psi-o03-dev.europe.mittalco.com
 * User: amsestp
 * last change: $Author: mkoziel $ on $Date:: 2024-03-29 15:48:03 +0530 #$ $Revision: 4056 $
 */
model DD
{
    public class ERP_MATERIALGROUP
    {
    }

    public class ERP_STORAGE
    {
    }

    public class ERP_WORKCENTER
    {
    }

    public class GLO_CLASSIFICATION
    {
        public java.Object ERPSubSystemReceive...SUBSYSTEM$0040$SAP
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPSubSystemReceive",
                KEY="SUBSYSTEM@SAP",
                POS=1,
                SYSTEM="SAP"
            ) >>;
        public java.Object ERPSubSystemReceive...SUBSYSTEM$0040$SAPMR
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPSubSystemReceive",
                KEY="SUBSYSTEM@SAPMR",
                POS=3,
                SYSTEM="SAP"
            ) >>;
        public java.Object ERPSubSystemReceive...SUBSYSTEM$0040$SAPR
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPSubSystemReceive",
                KEY="SUBSYSTEM@SAPR",
                POS=2,
                SYSTEM="SAP"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$FT
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@FT",
                POS=6,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$M
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@M",
                POS=2,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$MM
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@MM",
                POS=4,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$cm
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@cm",
                POS=8,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$ft
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@ft",
                POS=5,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$km
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@km",
                POS=7,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$m
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@m",
                POS=1,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Length...UNIT$0040$mm
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Length",
                KEY="UNIT@mm",
                POS=3,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Piece...UNIT$0040$PCE
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Piece",
                KEY="UNIT@PCE",
                POS=2,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Piece...UNIT$0040$PCS
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Piece",
                KEY="UNIT@PCS",
                POS=2,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Piece...UNIT$0040$PCT
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Piece",
                KEY="UNIT@PCT",
                POS=1,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Piece...UNIT$0040$pcs
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Piece",
                KEY="UNIT@pcs",
                POS=2,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$KG
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@KG",
                POS=2,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$KGM
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@KGM",
                POS=3,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$LB
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@LB",
                POS=8,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$TO
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@TO",
                POS=5,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$TON
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@TON",
                POS=6,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$g
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@g",
                POS=9,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$kg
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@kg",
                POS=1,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$lb
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@lb",
                POS=7,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$oz
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@oz",
                POS=10,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPUnit4Weight...UNIT$0040$t
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="ERPUnit4Weight",
                KEY="UNIT@t",
                POS=4,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object NOTERPPOStepType...AG_STAMMDATEN$0040$VFINRETPOI
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="NOTERPPOStepType",
                KEY="AG_STAMMDATEN@VFINRETPOI",
                POS=1,
                SYSTEM="ERPMD"
            ) >>;
        public java.Object POForOD...VLAUFTRAGSART$0040$P
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="POForOD",
                KEY="VLAUFTRAGSART@P",
                POS=1,
                SYSTEM="SAP"
            ) >>;
        public java.Object POType4ERPSendPOCreate...VLFA_TYP$0040$PR
            <<DD_Profile::GLO_CLASSIFICATION (
                CATEGORYNAME="POType4ERPSendPOCreate",
                KEY="VLFA_TYP@PR",
                POS=1,
                SYSTEM="ERPMD"
            ) >>;
    }

    public class GLO_ENV
    {
        public java.Object GLOENV_TEMPLATE_PROCNAME...PSI_SAP_ANW
            <<DD_Profile::GLO_ENV (
                NAME="GLOENV_TEMPLATE_PROCNAME",
                PROCNAME="PSI_SAP_ANW",
                SYSTEM="SAP",
                VALUE="TEMPLATE_PSI_TLGCONSUMER"
            ) >>;
        public java.Object GLOLOG_LOGLEVEL...PSI_SAP_ANW
            <<DD_Profile::GLO_ENV (
                NAME="GLOLOG_LOGLEVEL",
                PROCNAME="PSI_SAP_ANW",
                SYSTEM="SAP",
                VALUE="9"
            ) >>;
        public java.Object tlgConsumer$002e$logToSource...PSI_SAP_ANW
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.logToSource",
                PROCNAME="PSI_SAP_ANW",
                SYSTEM="SAP",
                VALUE="Y"
            ) >>;
        public java.Object tlgConsumer$002e$queue...PSI_SAP_ANW
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.queue",
                PROCNAME="PSI_SAP_ANW",
                SYSTEM="SAP",
                VALUE="TCQ_SAP_A"
            ) >>;
        public java.Object GLOENV_TEMPLATE_PROCNAME...PSI_SAP_ARB
            <<DD_Profile::GLO_ENV (
                NAME="GLOENV_TEMPLATE_PROCNAME",
                PROCNAME="PSI_SAP_ARB",
                SYSTEM="SAP",
                VALUE="TEMPLATE_PSI_TLGCONSUMER"
            ) >>;
        public java.Object GLOLOG_LOGLEVEL...PSI_SAP_ARB
            <<DD_Profile::GLO_ENV (
                NAME="GLOLOG_LOGLEVEL",
                PROCNAME="PSI_SAP_ARB",
                SYSTEM="SAP",
                VALUE="9"
            ) >>;
        public java.Object tlgConsumer$002e$logToSource...PSI_SAP_ARB
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.logToSource",
                PROCNAME="PSI_SAP_ARB",
                SYSTEM="SAP",
                VALUE="Y"
            ) >>;
        public java.Object tlgConsumer$002e$queue...PSI_SAP_ARB
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.queue",
                PROCNAME="PSI_SAP_ARB",
                SYSTEM="SAP",
                VALUE="TCQ_SAP_R"
            ) >>;
        public java.Object GLOENV_TEMPLATE_PROCNAME...PSI_SAP_GEN
            <<DD_Profile::GLO_ENV (
                NAME="GLOENV_TEMPLATE_PROCNAME",
                PROCNAME="PSI_SAP_GEN",
                SYSTEM="SAP",
                VALUE="TEMPLATE_PSI_IPCCONSUMER"
            ) >>;
        public java.Object GLOENV_TEMPLATE_PROCNAME...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_ENV (
                NAME="GLOENV_TEMPLATE_PROCNAME",
                PROCNAME="PSI_SAP_MD_ARB",
                SYSTEM="SAP",
                VALUE="TEMPLATE_PSI_TLGCONSUMER"
            ) >>;
        public java.Object GLOLOG_LOGLEVEL...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_ENV (
                NAME="GLOLOG_LOGLEVEL",
                PROCNAME="PSI_SAP_MD_ARB",
                SYSTEM="SAP",
                VALUE="9"
            ) >>;
        public java.Object tlgConsumer$002e$logToSource...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.logToSource",
                PROCNAME="PSI_SAP_MD_ARB",
                SYSTEM="SAP",
                VALUE="Y"
            ) >>;
        public java.Object tlgConsumer$002e$queue...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_ENV (
                NAME="tlgConsumer.queue",
                PROCNAME="PSI_SAP_MD_ARB",
                SYSTEM="SAP",
                VALUE="TCQ_SAP_MD_R"
            ) >>;
        public java.Object GLOENV_TEMPLATE_PROCNAME...PSI_SAP_PP_GEN
            <<DD_Profile::GLO_ENV (
                NAME="GLOENV_TEMPLATE_PROCNAME",
                PROCNAME="PSI_SAP_PP_GEN",
                SYSTEM="SAP",
                VALUE="TEMPLATE_PSI_IPCCONSUMER"
            ) >>;
    }

    public class GLO_GENDMLCONF
    {
        public java.Object SAPMD...$0035$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=5,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.SYSTEM",
                TABLENAME="GLO_SYSTEM",
                UTFCOLUMNLIST="DISPLAYTEXT,DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'SAPMD\',\'SAP\')"
            ) >>;
        public java.Object SAPMD...$0031$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=10,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ORAERR,DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.SYSTEM,s#.MSGID",
                TABLENAME="GLO_MSG",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=20,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.SYSTEM,s#.MSGID,s#.LNGCODE",
                TABLENAME="GLO_MSGTEXT",
                UTFCOLUMNLIST="TEXT,EXPL",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=30,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARTHEMATYP",
                TABLENAME="GLO_PARTHEMA",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$1
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=31,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARTHEMATYP,s#.LNGCODE",
                TABLENAME="GLO_PARTHEMATEXT",
                UTFCOLUMNLIST="TEXT,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$5
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=35,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.PARAMETERBEZ,s#.PARTHEMATYP",
                TABLENAME="GLO_PARDEF",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$6
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=36,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.LNGCODE",
                TABLENAME="GLO_PARDEFTEXT",
                UTFCOLUMNLIST="TEXT,DISPLAYTEXT",
                WHERECOND="s#.PARAMETERBEZ IN (SELECT PARAMETERBEZ FROM GLO_PARDEF WHERE SYSTEM=\'SAP\')"
            ) >>;
        public java.Object SAPMD...$0034$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=40,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.POS",
                TABLENAME="GLO_PARWERT",
                WHERECOND="s#.PARAMETERBEZ IN (SELECT PARAMETERBEZ FROM GLO_PARDEF WHERE s#.SYSTEM=\'SAP\')"
            ) >>;
        public java.Object SAPMD...$0034$1
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=41,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.POS,s#.LNGCODE",
                TABLENAME="GLO_PARWERTTEXT",
                UTFCOLUMNLIST="TEXT",
                WHERECOND="s#.PARAMETERBEZ IN (SELECT PARAMETERBEZ FROM GLO_PARDEF WHERE s#.SYSTEM=\'SAP\')"
            ) >>;
        public java.Object SAPMD...$0034$5
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=45,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.BEZUG,s#.PARAMETERBEZ",
                TABLENAME="GLO_PARAMETER",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$05
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=105,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERMANDANT",
                TABLENAME="VLFEHLERMANDANT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$07
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=107,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERMANDANT,s#.LNGCODE",
                TABLENAME="VLFEHLERMANDANTTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=110,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERVERURSACHER",
                TABLENAME="VLFEHLERVERURSACHER",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=120,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERVERURSACHER,s#.LNGCODE",
                TABLENAME="VLFEHLERVERURSACHERTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=130,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERTYP",
                TABLENAME="VLFEHLERTYP",
                UTFCOLUMNLIST="BESCHREIBUNG",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=140,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERTYP,s#.LNGCODE",
                TABLENAME="VLFEHLERTYPTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=150,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ARCHIVDATUM,ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERVERURSACHER,s#.FEHLERTYP",
                TABLENAME="VLFEHLERTYP2VERURSACHER",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=160,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GRUNDPRJ",
                TABLENAME="VLEREIGNISGRUNDPRJ",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=170,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.GRUNDPRJ,s#.LNGCODE",
                TABLENAME="VLEREIGNISGRUNDPRJTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT,BEMERKUNG",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0031$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=180,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.UNITNAME",
                TABLENAME="GLO_UNITCNVSIMPLE",
                UTFCOLUMNLIST="UNITNAME,BASEDONUNITNAME",
                WHERECOND="s#.SYSTEM=\'SAPMD\'"
            ) >>;
        public java.Object SAPMD...$0032$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=250,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GMCODE",
                TABLENAME="VLGMCODE",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=260,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GMCODE,s#.LNGCODE",
                TABLENAME="VLGMCODETEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=270,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.MOVETYPE,s#.DIRECTION",
                TABLENAME="VLMOVETYPE",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=280,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.MOVETYPE,s#.LNGCODE",
                TABLENAME="VLMOVETYPETEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$85
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=285,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED,DTARCHIVED",
                ORDERCOND="s#.ERPMATERIALGROUPID",
                TABLENAME="ERP_MATERIALGROUP",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0032$90
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=290,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CATEGORYNAME,s#.KEY",
                TABLENAME="GLO_CLASSIFICATION",
                UTFCOLUMNLIST="DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$00
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=300,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.ERPWERK,s#.ERPWORKCENTERID",
                TABLENAME="ERP_WORKCENTER",
                UTFCOLUMNLIST="DESCRIPTION,REMARK",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=310,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED,UPDATECOUNTER",
                ORDERCOND="s#.ERPPLANT,s#.ERPSTORLOC",
                TABLENAME="ERP_STORAGE",
                UTFCOLUMNLIST="DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=320,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED,DTARCHIVED,UPDCOUNTER",
                ORDERCOND="s#.ORDERISSUETYPE",
                TABLENAME="VLORDERISSUETYPE",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=330,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED,DTARCHIVED,UPDCOUNTER",
                ORDERCOND="s#.ORDERISSUETYPE,s#.LNGCODE",
                TABLENAME="VLORDERISSUETYPETEXT",
                UTFCOLUMNLIST="DESCRIPTION,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM=\'SAP\'"
            ) >>;
        public java.Object SAPMD...$0033$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=340,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED",
                ORDERCOND="s#.LOCATION,s#.PROCNAME,s#.USERID",
                TABLENAME="GLO_LOGLOCATION",
                WHERECOND="s#.LOCATION LIKE \'kmpSAP%\' OR s#.LOCATION LIKE \'entSAP%\'"
            ) >>;
        public java.Object SAPMD...$0039$99
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMD",
                ORDERNOTAB=999,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.modulename,s#.ordernotab",
                TABLENAME="GLO_GENDMLCONF",
                WHERECOND="s#.modulename=\'SAPMD\'"
            ) >>;
        public java.Object SAPMDPRJ...$0034$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=4,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.SYSTEM",
                TABLENAME="GLO_SYSTEM",
                UTFCOLUMNLIST="DISPLAYTEXT,DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\',\'ERP\',\'SAP\',\'SAPMD\')"
            ) >>;
        public java.Object SAPMDPRJ...$0035$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=5,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.GLO_USERID",
                TABLENAME="GLO_USER",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0036$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=6,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.GROUPID",
                TABLENAME="GLO_GROUP",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0037$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=7,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT",
                ORDERCOND="s#.GLO_USERID",
                TABLENAME="GLO_USERGROUP",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0038$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=8,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.MSGCLID",
                TABLENAME="GLO_MSGCL",
                WHERECOND="s#.GLOSYSTEM = \'ERPMD\'"
            ) >>;
        public java.Object SAPMDPRJ...$0039$
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=9,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.MSGCLID",
                TABLENAME="GLO_MSGCLGROUP",
                WHERECOND="s#.GLOSYSTEM = \'ERPMD\'"
            ) >>;
        public java.Object SAPMDPRJ...$0032$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=20,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ORAERR,DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.SYSTEM,s#.MSGID",
                TABLENAME="GLO_MSG",
                WHERECOND="s#.SYSTEM IN (\'ERP\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=30,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.SYSTEM,s#.MSGID,s#.LNGCODE",
                TABLENAME="GLO_MSGTEXT",
                UTFCOLUMNLIST="TEXT,EXPL",
                WHERECOND="s#.SYSTEM IN (\'ERP\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=40,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARTHEMATYP",
                TABLENAME="GLO_PARTHEMA",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0035$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=50,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARTHEMATYP,s#.LNGCODE",
                TABLENAME="GLO_PARTHEMATEXT",
                UTFCOLUMNLIST="TEXT,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0036$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=60,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.PARAMETERBEZ,s#.PARTHEMATYP",
                TABLENAME="GLO_PARDEF",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0037$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=70,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.LNGCODE",
                TABLENAME="GLO_PARDEFTEXT",
                UTFCOLUMNLIST="TEXT,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0038$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=80,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.POS",
                TABLENAME="GLO_PARWERT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0039$0
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=90,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                ORDERCOND="s#.PARAMETERBEZ,s#.POS,s#.LNGCODE",
                TABLENAME="GLO_PARWERTTEXT",
                UTFCOLUMNLIST="TEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$00
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=100,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.BEZUG,s#.PARAMETERBEZ",
                TABLENAME="GLO_PARAMETER",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=110,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID,GLOENVID",
                ORDERCOND="s#.PROCNAME,s#.NAME",
                TABLENAME="GLO_ENV",
                USEALTERNATIVEKEY="PROCNAME,NAME",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=120,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.PROCNAME,s#.IPCCODE",
                TABLENAME="GLO_IPCDISP",
                UTFCOLUMNLIST="USERCOMMENT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=130,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.PROCNAME,s#.SENDER,s#.TLGID",
                TABLENAME="GLO_TLGDISP",
                UTFCOLUMNLIST="USERCOMMENT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=140,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTANGELEGT,DTGEAENDERT,USERID",
                ORDERCOND="s#.PROCNAME,s#.LOGTYPE,s#.LOGNAME",
                TABLENAME="GLO_LOGCONF",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=150,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.NAME",
                TABLENAME="GLO_TIMER",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=160,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.UNITNAME",
                TABLENAME="GLO_UNITCNVSIMPLE",
                UTFCOLUMNLIST="UNITNAME,BASEDONUNITNAME",
                WHERECOND="s#.SYSTEM=\'SAPMD\'"
            ) >>;
        public java.Object SAPMDPRJ...$0031$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=170,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CONTEXTNAME",
                TABLENAME="GLO_HANDLERCONTEXTDEF",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=180,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CONTEXTNAME, s#.ATTRNAME",
                TABLENAME="GLO_HANDLERCONTEXTATTR",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0031$90
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=190,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.HANDLERTYPE",
                TABLENAME="GLO_HANDLERTYPDEF",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$00
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=200,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.HANDLERTYPE, s#.PARAMNAME",
                TABLENAME="GLO_HANDLERTYPPARAM",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=210,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CONTEXTNAME, s#.HANDLERTYPE, s#.HANDLERNAME",
                TABLENAME="GLO_HANDLERLIST",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=220,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CATEGORYNAME",
                TABLENAME="GLO_CATEGORY",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=230,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CATEGORYNAME,s#.LNGCODE",
                TABLENAME="GLO_CATEGORYTEXT",
                UTFCOLUMNLIST="DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=240,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED,DTARCHIVED,UPDATECOUNTER",
                ORDERCOND="s#.REFCATEGORY",
                TABLENAME="GLO_ATTACHMENTCONF",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=250,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED",
                ORDERCOND="s#.CATEGORYNAME,s#.KEY",
                TABLENAME="GLO_CLASSIFICATION",
                UTFCOLUMNLIST="DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=260,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED,DTARCHIVED",
                ORDERCOND="s#.ERPMATERIALGROUPID",
                TABLENAME="ERP_MATERIALGROUP",
                UTFCOLUMNLIST="DESCRIPTION",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=270,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.ERPWERK,s#.ERPWORKCENTERID",
                TABLENAME="ERP_WORKCENTER",
                UTFCOLUMNLIST="DESCRIPTION,REMARK",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=280,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,USERIDCREATED,DTUPDATED,USERIDUPDATED,UPDATECOUNTER",
                ORDERCOND="s#.ERPPLANT,s#.ERPSTORLOC",
                TABLENAME="ERP_STORAGE",
                UTFCOLUMNLIST="DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0032$90
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=290,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERMANDANT",
                TABLENAME="VLFEHLERMANDANT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$00
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=300,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERMANDANT,s#.LNGCODE",
                TABLENAME="VLFEHLERMANDANTTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=310,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERVERURSACHER",
                TABLENAME="VLFEHLERVERURSACHER",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=320,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERVERURSACHER,s#.LNGCODE",
                TABLENAME="VLFEHLERVERURSACHERTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=330,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERTYP",
                TABLENAME="VLFEHLERTYP",
                UTFCOLUMNLIST="BESCHREIBUNG",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=340,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.FEHLERTYP,s#.LNGCODE",
                TABLENAME="VLFEHLERTYPTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=350,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.FEHLERVERURSACHER,s#.FEHLERTYP",
                TABLENAME="VLFEHLERTYP2VERURSACHER",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=360,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GRUNDPRJ",
                TABLENAME="VLEREIGNISGRUNDPRJ",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=370,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.GRUNDPRJ,s#.LNGCODE",
                TABLENAME="VLEREIGNISGRUNDPRJTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT,BEMERKUNG",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=380,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.LZONETYP",
                TABLENAME="VLLZONETYP",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0033$90
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=390,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM",
                ORDERCOND="s#.LZONETYP,s#.LNGCODE",
                TABLENAME="VLLZONETYPTEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$00
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=400,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GMCODE",
                TABLENAME="VLGMCODE",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$10
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=410,
                DISABLECONSTRAINTS="Y",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.GMCODE,s#.LNGCODE",
                TABLENAME="VLGMCODETEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$20
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=420,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.MOVETYPE",
                TABLENAME="VLMOVETYPE",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$30
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=430,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.MOVETYPE,s#.LNGCODE",
                TABLENAME="VLMOVETYPETEXT",
                UTFCOLUMNLIST="BESCHREIBUNG,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$40
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=440,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED,DTARCHIVED,UPDCOUNTER",
                ORDERCOND="s#.ORDERISSUETYPE",
                TABLENAME="VLORDERISSUETYPE",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$50
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=450,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED,DTARCHIVED,UPDCOUNTER",
                ORDERCOND="s#.ORDERISSUETYPE,s#.LNGCODE",
                TABLENAME="VLORDERISSUETYPETEXT",
                UTFCOLUMNLIST="DESCRIPTION,DISPLAYTEXT",
                WHERECOND="s#.SYSTEM IN (\'ERPMD\', \'SAP\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$60
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=460,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.LagerZoneBez",
                TABLENAME="LAGERZONE",
                UTFCOLUMNLIST="DISPLAYTEXT,BESCHREIBUNG",
                WHERECOND="s#.LZONETYP = \'ERPStorage\'"
            ) >>;
        public java.Object SAPMDPRJ...$0034$70
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=470,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="ID,ERSTELLER,ERSTELLDATUM,AENDERER,AENDDATUM,ARCHIVDATUM,UPDATEZAEHLER",
                ORDERCOND="s#.LagerZoneBez,s#.FeldBez,s#.ReiheBez,s#.PlatzBez,s#.LageNr",
                TABLENAME="LAGERZONE2ORT",
                USEALTERNATIVEKEY="FELDBEZ,REIHEBEZ,PLATZBEZ,LAGENR,LAGERZONEBEZ",
                UTFCOLUMNLIST="DISPLAYTEXT,BESCHREIBUNG",
                WHERECOND="s#.LAGERZONEBEZ IN (SELECT LAGERZONEBEZ FROM LAGERZONE WHERE LZONETYP = \'ERPStorage\')"
            ) >>;
        public java.Object SAPMDPRJ...$0034$80
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=480,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="USERIDCREATED,DTCREATED,USERIDUPDATED,DTUPDATED",
                ORDERCOND="s#.LOCATION,s#.PROCNAME,s#.USERID",
                TABLENAME="GLO_LOGLOCATION",
                WHERECOND="s#.LOCATION LIKE \'kmpSAP%\' OR s#.LOCATION LIKE \'entSAP%\'"
            ) >>;
        public java.Object SAPMDPRJ...$0039$99
            <<DD_Profile::GLO_GENDMLCONF (
                MODULENAME="SAPMDPRJ",
                ORDERNOTAB=999,
                DISABLECONSTRAINTS="N",
                DOCOMMIT="Y",
                OMITCOLUMNLIST="DTCREATED,DTUPDATED,USERID",
                ORDERCOND="s#.MODULENAME,s#.ORDERNOTAB",
                TABLENAME="GLO_GENDMLCONF",
                WHERECOND="s#.MODULENAME=\'SAPMDPRJ\'"
            ) >>;
    }

    public class GLO_IPCDISP
    {
        public java.Object ERP_POCONF_COLLECTED...PSI_CYCLIC
            <<DD_Profile::GLO_IPCDISP (
                IPCCODE="ERP_POCONF_COLLECTED",
                PROCNAME="PSI_CYCLIC",
                ERRORHANDLER="kmpERPInterfacePOLPrj.ErrorPOConfCollected",
                HANDLER="kmpERPInterfacePOLPrj.sendForPOConfCollected",
                ISACTIVE="Y",
                SYSTEM="ERPMD",
                USERCOMMENT="cyclic process for triggering ERP interfaces to send collected production order confirmation data (Time Tickets)"
            ) >>;
        public java.Object ERP_CLEANUP_DB...PSI_CYCLIC_LONG
            <<DD_Profile::GLO_IPCDISP (
                IPCCODE="ERP_CLEANUP_DB",
                PROCNAME="PSI_CYCLIC_LONG",
                ERRORHANDLER="kmpERPCleanUpPrj.ErrorHandler",
                HANDLER="kmpERPCleanUpPrj.dispatch",
                ISACTIVE="Y",
                SYSTEM="ERPMD",
                USERCOMMENT="cyclic clean-up process for ERP interfaces intermediate tables"
            ) >>;
        public java.Object CALLIPCPROCESS...PSI_SAP_GEN
            <<DD_Profile::GLO_IPCDISP (
                IPCCODE="CALLIPCPROCESS",
                PROCNAME="PSI_SAP_GEN",
                ERRORHANDLER="kmpSAPGenPrj.ErrorHandler",
                HANDLER="gloIPCProcess.DISPATCH",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="handler to dispatch GloIpc messages to SAP"
            ) >>;
        public java.Object CALLIPCPROCESS...PSI_SAP_PP_GEN
            <<DD_Profile::GLO_IPCDISP (
                IPCCODE="CALLIPCPROCESS",
                PROCNAME="PSI_SAP_PP_GEN",
                ERRORHANDLER="kmpSAPGenPrj.ErrorHandler",
                HANDLER="gloIPCProcess.DISPATCH",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="handler to dispatch GloIpc for planning messages to SAP"
            ) >>;
    }

    public class GLO_LOGCONF
    {
        public java.Object psi_sap_anw$002e$log...F...PSI_SAP_ANW
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="psi_sap_anw.log",
                LOGTYPE="F",
                PROCNAME="PSI_SAP_ANW",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object GLO_LOG...T...PSI_SAP_ANW
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="GLO_LOG",
                LOGTYPE="T",
                PROCNAME="PSI_SAP_ANW",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object psi_sap_arb$002e$log...F...PSI_SAP_ARB
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="psi_sap_arb.log",
                LOGTYPE="F",
                PROCNAME="PSI_SAP_ARB",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object GLO_LOG...T...PSI_SAP_ARB
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="GLO_LOG",
                LOGTYPE="T",
                PROCNAME="PSI_SAP_ARB",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object psi_sap_gen$002e$log...F...PSI_SAP_GEN
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="psi_sap_gen.log",
                LOGTYPE="F",
                PROCNAME="PSI_SAP_GEN",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object GLO_LOG...T...PSI_SAP_GEN
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="GLO_LOG",
                LOGTYPE="T",
                PROCNAME="PSI_SAP_GEN",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object psi_sap_md_arb$002e$log...F...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="psi_sap_md_arb.log",
                LOGTYPE="F",
                PROCNAME="PSI_SAP_MD_ARB",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object GLO_LOG...T...PSI_SAP_MD_ARB
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="GLO_LOG",
                LOGTYPE="T",
                PROCNAME="PSI_SAP_MD_ARB",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object psi_sap_pp_gen$002e$log...F...PSI_SAP_PP_GEN
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="psi_sap_pp_gen.log",
                LOGTYPE="F",
                PROCNAME="PSI_SAP_PP_GEN",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
        public java.Object GLO_LOG...T...PSI_SAP_PP_GEN
            <<DD_Profile::GLO_LOGCONF (
                LOGNAME="GLO_LOG",
                LOGTYPE="T",
                PROCNAME="PSI_SAP_PP_GEN",
                LOGLEVEL=9,
                SYSTEM="SAP"
            ) >>;
    }

    public class GLO_MSG
    {
        public java.Object $0031$01...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=101,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPError",
                ORAERRFIXED="N",
                PARAMETER="{TEXT}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$02...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=102,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPMsgError",
                ORAERRFIXED="N",
                PARAMETER="{TEXT}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$03...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=103,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPRequestError",
                ORAERRFIXED="N",
                PARAMETER="{TEXT}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$04...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=104,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="InvalidProcessType",
                ORAERRFIXED="N",
                PARAMETER="{HandlerPkgName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$001...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1001,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPTlgNotProcessed",
                ORAERRFIXED="N",
                PARAMETER="{TEXT}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$002...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1002,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPRequestNegativ",
                ORAERRFIXED="N",
                PARAMETER="{REQUEST_NAME}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$003...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1003,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPRequestPositiv",
                ORAERRFIXED="N",
                PARAMETER="{REQUEST_NAME}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$004...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1004,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPRequestTimeout",
                ORAERRFIXED="N",
                PARAMETER="{REQUEST_NAME}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$005...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1005,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="ResendNoMsgID2CntrlID",
                ORAERRFIXED="N",
                PARAMETER="{TCQName}{ControlID}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$006...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1006,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="ResendNotAllowed",
                ORAERRFIXED="N",
                PARAMETER="{MsgID}{MessageType}{TCQName}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$007...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1007,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="InvalidHandleType",
                ORAERRFIXED="N",
                PARAMETER="{Ersteller}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$009...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1009,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="ModeChainNotAllowed",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$010...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1010,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActiveConfiguration",
                ORAERRFIXED="N",
                PARAMETER="{Action}{TlgKind}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$011...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1011,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="TestGenCompileErrors",
                ORAERRFIXED="N",
                PARAMETER="{PkgName}{Type}{Line}{Position}{Text}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$012...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1012,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActiveEntry",
                ORAERRFIXED="N",
                PARAMETER="{Action}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$013...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1013,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoOverwritePkgExists",
                ORAERRFIXED="N",
                PARAMETER="{OverwriteOption}{PkgName}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$014...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1014,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActvConf4Action",
                ORAERRFIXED="N",
                PARAMETER="{Action}{TlgKind}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$015...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1015,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActvConf4Package",
                ORAERRFIXED="N",
                PARAMETER="{PkgName}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$016...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1016,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActvConf4TblAndPkg",
                ORAERRFIXED="N",
                PARAMETER="{TblName}{PkgName}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$017...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1017,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="N",
                MSGCLID="DEFAULT",
                MSGNAME="NoActvConf4ActionAndPkg",
                ORAERRFIXED="N",
                PARAMETER="{Action}{PkgName}",
                PRIORITY=1,
                SEND="N",
                TYPE="I"
            ) >>;
        public java.Object $0031$022...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1022,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPCharErrorExists",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$023...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1023,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="SIBBDefConfigErr",
                ORAERRFIXED="N",
                PARAMETER="{DDSystem}{Operation}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$024...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1024,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ObjNameLengthExceeded",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$025...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1025,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ProcCallCommented",
                ORAERRFIXED="N",
                PARAMETER="{Procedure}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$026...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1026,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="SIBBSystemInvalid",
                ORAERRFIXED="N",
                PARAMETER="{TableName}{SIBBSystem}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$027...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1027,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ProcNotExist",
                ORAERRFIXED="N",
                PARAMETER="{PkgName}{ProcName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$028...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1028,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="SIBBDefNoDelAllowed",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$029...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1029,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ProcessNameInvalid",
                ORAERRFIXED="N",
                PARAMETER="{ProcessName}{TlgName}{SIBBSystem}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$030...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1030,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistGMData",
                ORAERRFIXED="N",
                PARAMETER="{ControlId}{Action}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$031...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1031,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoGradeExist",
                ORAERRFIXED="N",
                PARAMETER="{MatMasterId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$032...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1032,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoProduct4FAU_ST",
                ORAERRFIXED="N",
                PARAMETER="{Product}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$033...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1033,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoGradeDeleteAllowed",
                ORAERRFIXED="N",
                PARAMETER="{CountRef}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$034...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1034,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="LenERPBatchIdExceeded",
                ORAERRFIXED="N",
                PARAMETER="{ME_ID}{ERPBatchId}{LengthAllowed}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$035...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1035,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="LenERPMatMasterExceeded",
                ORAERRFIXED="N",
                PARAMETER="{ME_ID}{ERPMatMasterId}{LengthAllowed}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$036...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1036,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="UnitUnknown",
                ORAERRFIXED="N",
                PARAMETER="{Unit}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$037...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1037,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="MoveTypeUnknown",
                ORAERRFIXED="N",
                PARAMETER="{MoveType}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$038...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1038,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPMsgVerifyError",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{ErrorText}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$039...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1039,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ActionNotHandled",
                ORAERRFIXED="N",
                PARAMETER="{Action}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$040...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1040,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="Mat2ERPChargeNotUnique",
                ORAERRFIXED="N",
                PARAMETER="{ERPBatchNR}{ERPPlant}{ERPMatMasterId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$041...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1041,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoMatAlloc4ERPRework",
                ORAERRFIXED="N",
                PARAMETER="{POID} {OrderKind}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$042...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1042,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPPONoNotFound4Delete",
                ORAERRFIXED="N",
                PARAMETER="{ERPPONo}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$043...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1043,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TooManyRows4Delete",
                ORAERRFIXED="N",
                PARAMETER="{ERPPONo}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$044...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1044,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoLine2ERPLine",
                ORAERRFIXED="N",
                PARAMETER="{ERPLine} {WorkCenterId} {ERPPlant}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$045...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1045,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoPrimaryLine2StepType",
                ORAERRFIXED="N",
                PARAMETER="{AGTyp}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$046...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1046,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="BaseRuleNotActive",
                ORAERRFIXED="N",
                PARAMETER="{Rule}{BaseRule}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$047...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1047,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="RuleInRuleNotActive",
                ORAERRFIXED="N",
                PARAMETER="{RuleInRule}{Rule}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$048...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1048,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="RuleNotActive",
                ORAERRFIXED="N",
                PARAMETER="{Rule}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$049...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1049,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoCopy4ActionContainer",
                ORAERRFIXED="N",
                PARAMETER="{ActionContainer}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$050...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1050,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoDDSAPAttr2Obj",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$051...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1051,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoDelUpdTLGActionGroup",
                ORAERRFIXED="N",
                PARAMETER="{ActionGroup}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$052...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1052,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoUOMRuleDefined",
                ORAERRFIXED="N",
                PARAMETER="{UOM}{ObjName}{ExternalName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$053...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1053,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoNumVal2AttrTypeNumber",
                ORAERRFIXED="N",
                PARAMETER="{StringValue}{DefaultValue}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$054...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1054,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoValue2AttrTypeRange",
                ORAERRFIXED="N",
                PARAMETER="{AttrType}{ParName}{Value}{DefaultValue}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$055...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1055,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ChangeFlagInvalid",
                ORAERRFIXED="N",
                PARAMETER="{CHANGEINDICATOR}{POSSIBLEVALUES}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$056...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1056,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="WrongERPPCTLoss",
                ORAERRFIXED="N",
                PARAMETER="{ORDER}{OPERATION}{QUANTITY}{SCRAP}{PCTLOSS}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$057...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1057,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="PendingPOExists",
                ORAERRFIXED="N",
                PARAMETER="{FA_NR}{ERPFA_NR}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$058...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1058,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ClarifyOnErrorOnly",
                ORAERRFIXED="N",
                PARAMETER="{ERPControlState}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$059...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1059,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="BundleWithoutMat",
                ORAERRFIXED="N",
                PARAMETER="{ME_IDBundle}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$060...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1060,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NOGenPackName",
                ORAERRFIXED="N",
                PARAMETER="{Action}{TlgKind}{SIBBSystem}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$061...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1061,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="noLocalMaterialNr",
                ORAERRFIXED="N",
                PARAMETER="{LocMaterialNr}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$062...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1062,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="MatMasterMissing",
                ORAERRFIXED="N",
                PARAMETER="{MATMASTER}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$063...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1063,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="MandatoryParamMissing",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}{ControlId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$064...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1064,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="MatIsBookedOut",
                ORAERRFIXED="N",
                PARAMETER="{ME_ID}{LOCALID}{ERPBATCH}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$065...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1065,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="MatNOTBookedOut",
                ORAERRFIXED="N",
                PARAMETER="{ME_ID}{LOCALID}{ERPBATCH}{STATUS}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$066...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1066,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DataTypeUnknown",
                ORAERRFIXED="N",
                PARAMETER="{TYPE}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$067...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1067,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ClassTypeUnknown",
                ORAERRFIXED="N",
                PARAMETER="{CLASSTYPE}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$068...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1068,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPStorageConfigErr",
                ORAERRFIXED="N",
                PARAMETER="{Reason}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$069...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1069,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPNoMultipleLoc2Zone",
                ORAERRFIXED="N",
                PARAMETER="{YardLocation}{LZoneTyp}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$070...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1070,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPZoneLocAlreadyAssigned",
                ORAERRFIXED="N",
                PARAMETER="{ERPLocation}{ERPZone}{ERPZoneType}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$071...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1071,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPStorageNoERPZoneSet",
                ORAERRFIXED="N",
                PARAMETER="{ERPZone}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$072...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1072,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPStorageCfgNotSupported",
                ORAERRFIXED="N",
                PARAMETER="{YardLocationSet}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$073...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1073,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="POStepError",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$074...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1074,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoERPPOOperation",
                ORAERRFIXED="N",
                PARAMETER="{ERPPoNo}{ERPOpNo}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$075...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1075,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPCharHandlingError",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$076...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1076,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="CharKeyLengthExceeded",
                ORAERRFIXED="N",
                PARAMETER="{CharKey} {CharKeyLen}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$077...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1077,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="CharListIsEmpty",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$078...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1078,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="CharErrUpload",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}{ClassName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$079...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1079,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="CharNameNotFound",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}{CharName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$080...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1080,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistOrderType",
                ORAERRFIXED="N",
                PARAMETER="{ERPOrderType}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$081...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1081,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPFAG_ConfErr",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$082...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1082,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="EmptyERP_FAGConfirmList",
                ORAERRFIXED="N",
                PARAMETER="{ERPZone}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$083...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1083,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistERP_FAGConfirm",
                ORAERRFIXED="N",
                PARAMETER="{ERPPOId}{ERPOPNo}{SubOPno}{Pos}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$084...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1084,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DDSAPerror",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$085...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1085,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ObjNameIsNull",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$086...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1086,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ObjNameNotExist",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$087...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1087,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TgtTableNotExist",
                ORAERRFIXED="N",
                PARAMETER="{TblName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$088...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1088,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TgtTableIsNull",
                ORAERRFIXED="N",
                PARAMETER="{TblName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$089...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1089,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DDSystemIsNull",
                ORAERRFIXED="N",
                PARAMETER="{DDSystem}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$090...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1090,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoElementsDefined",
                ORAERRFIXED="N",
                PARAMETER=" ",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$091...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1091,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DirectionInvalid",
                ORAERRFIXED="N",
                PARAMETER="{Direction}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$092...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1092,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoTgtTblElement",
                ORAERRFIXED="N",
                PARAMETER="{TgtTable}{Element}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$093...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1093,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DDSystemNotExist",
                ORAERRFIXED="N",
                PARAMETER="{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$094...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1094,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="WrongDDSAPACTIONConfig",
                ORAERRFIXED="N",
                PARAMETER="{ObjName}{DDSystem}{TlgName}{MoveType}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$095...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1095,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPChargeNrUnknown",
                ORAERRFIXED="N",
                PARAMETER="{ChargeNr}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$096...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1096,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="WrongInspecLotType",
                ORAERRFIXED="N",
                PARAMETER="{InspecLotType}{BatchNo}{PONO}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$097...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1097,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoInspDataInMsg",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$098...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1098,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPInspectionErr",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$099...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1099,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistTlgName",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$100...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1100,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotActiveTlgName",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$101...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1101,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoHandlerPkg",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$102...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1102,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoProcessType",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$103...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1103,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotNullHandlerPkg",
                ORAERRFIXED="N",
                PARAMETER="{PkgName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$104...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1104,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistBusinessPkg",
                ORAERRFIXED="N",
                PARAMETER="{PkgName}{DDSystem}{Table}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$105...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1105,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="InspecLotNotFound",
                ORAERRFIXED="N",
                PARAMETER="{ILotId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$106...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1106,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistQMCode",
                ORAERRFIXED="N",
                PARAMETER="{ERPCodeGroup}{ERPSelectedSet}{ERPCode}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$107...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1107,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoPOChange4AVMat",
                ORAERRFIXED="N",
                PARAMETER="{LocalId}{MatAlloc}{ChangeAlloc}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$108...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1108,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="FehlerTypNotFound",
                ORAERRFIXED="N",
                PARAMETER="{ERPCatalog}{ERPCodeGroup}{ERPCode}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$109...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1109,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPLineNotFound",
                ORAERRFIXED="N",
                PARAMETER="{ERPLine}{ERPPlant}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$110...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1110,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TooManyERPLinesFound",
                ORAERRFIXED="N",
                PARAMETER="{ERPLine}{ERPPlant}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$111...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1111,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPSHPerror",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$112...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1112,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPNoLoadChange",
                ORAERRFIXED="N",
                PARAMETER="{LoadId} {VD_STATUS}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$113...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1113,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoTlgNameInTamPkg",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{TAMPkg}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$114...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1114,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoERPOperationInTlg",
                ORAERRFIXED="N",
                PARAMETER="{POID}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$115...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1115,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="Mat4ERPNotFound",
                ORAERRFIXED="N",
                PARAMETER="{ERPBatchId}{ERPMatMaster}{ERPPlant}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$116...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1116,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoSHPTemplate",
                ORAERRFIXED="N",
                PARAMETER="{TEMPLATENAME}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$117...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1117,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoShippingPoStepDefind",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$118...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1118,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoVerifying4Send",
                ORAERRFIXED="N",
                PARAMETER="{Action}{TlgName}{TlgKind}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$119...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1119,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPVerifyError",
                ORAERRFIXED="N",
                PARAMETER="{TlgName}{CountEntries}{ControlID}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$120...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1120,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotShipPOStep",
                ORAERRFIXED="N",
                PARAMETER="{ERPPoNo}{ERPOpNo}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$121...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1121,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoPOStepsFound",
                ORAERRFIXED="N",
                PARAMETER="{POId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$122...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1122,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="PONotFound4ERPPONo",
                ORAERRFIXED="N",
                PARAMETER="{ERPPONo}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$123...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1123,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TooManyPOTemplates",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$124...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1124,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPTextHandlingError",
                ORAERRFIXED="N",
                PARAMETER="{Text}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$125...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1125,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TextKeyLengthExceeded",
                ORAERRFIXED="N",
                PARAMETER="{TextKey} {TextKeyLen}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$126...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1126,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="DelPOTemplNotPossible",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$127...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1127,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="POMasterTemplNotExist",
                ORAERRFIXED="N",
                PARAMETER="{SOId}{POMasterId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$128...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1128,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoPOupd4LogDelPO",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$129...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1129,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ErrorValueChecks",
                ORAERRFIXED="N",
                PARAMETER="{InvalidCount}{ObjName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$130...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1130,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TooManyPurchaseOrderLinks",
                ORAERRFIXED="N",
                PARAMETER="{POId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$131...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1131,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="SUBPOSNrTooLarge4OD",
                ORAERRFIXED="N",
                PARAMETER="{TaupPK} {UPos_Nr}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$132...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1132,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoMismatchOfPOTypes",
                ORAERRFIXED="N",
                PARAMETER="{PlanOrderIndicator}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$133...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1133,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="PO4PlanOrderTransformOnly",
                ORAERRFIXED="N",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$134...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1134,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="PurchOrdhasMatAlloc",
                ORAERRFIXED="N",
                PARAMETER="{FA_Nr}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$135...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1135,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoSend4POConfCancelled",
                ORAERRFIXED="N",
                PARAMETER="{TTID}{TTSTATUS}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$136...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1136,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoConfigInDDSAP_CFGDEF",
                ORAERRFIXED="N",
                PARAMETER="{Action}{TlgKind}{SIBBSystem}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$137...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1137,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ConfirmResendPOConf",
                ORAERRFIXED="N",
                PARAMETER="{TTID}{TTSTATUS}{POID}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$138...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1138,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NotExistFA_TYP",
                ORAERRFIXED="N",
                PARAMETER="{FA_TYP}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$139...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1139,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoMatch2Format",
                ORAERRFIXED="N",
                PARAMETER="{String} {Format}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$140...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1140,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="InvalidDateTime",
                ORAERRFIXED="N",
                PARAMETER="{String} {SQLError}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$141...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1141,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="ERP_SIBB_EMAIL",
                MSGNAME="EmailErrorInMsgResponse",
                ORAERRFIXED="N",
                PARAMETER="{ResponseAction}{ResponseControlId}{ResponseMessageType}{ResponseMsgId}{Action}{ControlId}{MessageType}{MsgId}{ResponseErrorInfo}",
                PRIORITY=3,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$142...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1142,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="ERP_SIBB_EMAIL",
                MSGNAME="EmailErrorMsgReceived",
                ORAERRFIXED="N",
                PARAMETER="{Action}{ControlId}{MessageType}{MsgId}{ErrorInfo}",
                PRIORITY=3,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$143...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1143,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="ERP_SIBB_EMAIL",
                MSGNAME="EmailErrorMsgSent",
                ORAERRFIXED="N",
                PARAMETER="{Action}{ControlId}{MessageType}{ErrorInfo}",
                PRIORITY=3,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$144...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1144,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="BlockingPOIssueDetected",
                ORAERRFIXED="N",
                PARAMETER="{POID}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$145...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1145,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoTlgNameInStorePkg",
                ORAERRFIXED="N",
                PARAMETER="{TlgName} {StorePkg}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$146...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1146,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="GenDDCfgAttrErr",
                ORAERRFIXED="N",
                PARAMETER="{SynId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$147...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1147,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoLineIdDetermined",
                ORAERRFIXED="N",
                PARAMETER="{LineId}{WorkCenterId}{ExternalLineId}{EquipmentName}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$148...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1148,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="UnitNotClassified",
                ORAERRFIXED="N",
                PARAMETER="{Unit}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$149...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1149,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPZoneNotDefined",
                ORAERRFIXED="N",
                PARAMETER="{ERPZone}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$150...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1150,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="WrongSendMode4POConfSnd",
                ORAERRFIXED="N",
                PARAMETER="{SendModeAllowed}{SendModeCurrent}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$151...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1151,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="WrongRefInControlRec",
                ORAERRFIXED="N",
                PARAMETER="{RefName}{RefValue}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$152...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1152,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="RefTimeTicketNotFound",
                ORAERRFIXED="N",
                PARAMETER="{RefName}{RefValue}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$153...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1153,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPcPORefInconsistency",
                ORAERRFIXED="N",
                PARAMETER="{cPOId}{Reason}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$154...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1154,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NewERPPOIDLengthExceeded",
                ORAERRFIXED="N",
                PARAMETER="{LenParERPPOICreateIDPrefix}{ERPPOCreatePrefix}{LenSQERPPOCReateIDSQ}{LenConstERPPOID}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$155...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1155,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoRatio4ERPPOStepRef",
                ORAERRFIXED="N",
                PARAMETER="{POId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$156...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1156,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoERPPOStepRef",
                ORAERRFIXED="N",
                PARAMETER="{POId}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$157...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1157,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="E",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="FormatNotApplicable",
                ORAERRFIXED="N",
                PARAMETER="{Factor}{UsedFormat}{RuleFormat}{DataLenNum}{DataLenPrecision}",
                PRIORITY=1,
                SEND="Y",
                TYPE="E"
            ) >>;
        public java.Object $0031$158...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1158,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoDelAllowed4SOitem",
                ORAERRFIXED="N",
                PARAMETER="{OrderID}{ORDERITEMID}{TAPVERSION}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$159...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1159,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="ERP_SIBB_EMAIL",
                MSGNAME="EmailExcOnInterfacePkg",
                ORAERRFIXED="N",
                PARAMETER="{Remark}{ControlId}{Action}{ErrorInfo}",
                PRIORITY=3,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$160...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1160,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoCampaignInThePast",
                ORAERRFIXED="N",
                PARAMETER="{START_DATE}{CAMPAIGNID}{CAMPAIGNTYPE}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$161...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1161,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPWCConfigMissing",
                ORAERRFIXED="N",
                PARAMETER="{WCUsage}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$162...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1162,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPWCConfigInvalid",
                ORAERRFIXED="N",
                PARAMETER="{WCUsage}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$163...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1163,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="ERPPendingPOInvalid",
                ORAERRFIXED="N",
                PARAMETER="({ERPPOId}{POIdPN}{POIdPR})",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$164...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1164,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="NoPOChainChge4FinProduct",
                ORAERRFIXED="N",
                PARAMETER="({POId}{LastERPPOIDMsg}{LastERPPOIDDB})",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$165...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1165,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="TooManyPendingPOfromOD",
                ORAERRFIXED="N",
                PARAMETER="{POCount}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$166...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1166,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="InvalidERPKeyValfromOD",
                ORAERRFIXED="N",
                PARAMETER="{POIdPR}{POIdPN}{ERPKeysNotFound}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
        public java.Object $0031$167...ERP
            <<DD_Profile::GLO_MSG (
                MSGID=1167,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                KIND="A",
                LOG="Y",
                MSGCLID="DEFAULT",
                MSGNAME="UnknownElement",
                ORAERRFIXED="N",
                PARAMETER="{Element}",
                PRIORITY=1,
                SEND="Y",
                TYPE="I"
            ) >>;
    }

    public class GLO_MSGTEXT
    {
        public java.Object en...$0031$01...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=101,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Error: <{TEXT}>"
            ) >>;
        public java.Object en...$0031$02...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=102,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Msg Error <{TEXT}>"
            ) >>;
        public java.Object en...$0031$03...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=103,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Request Error: <{TEXT}>"
            ) >>;
        public java.Object en...$0031$04...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=104,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="inconsistent process type configuration in DDSAP_CFG2TLG for HandlerPkgName <{HandlerPkgName}> "
            ) >>;
        public java.Object en...$0031$001...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1001,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Received telegram is not processed: <{TEXT}>"
            ) >>;
        public java.Object en...$0031$002...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1002,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Negative answer from ERP system for request <{REQUEST_NAME}>"
            ) >>;
        public java.Object en...$0031$003...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1003,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Positive answer from ERP system for request <{REQUEST_NAME}>"
            ) >>;
        public java.Object en...$0031$004...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1004,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Timeout occurred during ERP request <{REQUEST_NAME}>"
            ) >>;
        public java.Object en...$0031$005...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1005,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Resend to queue {TCQName}: No MsgID found to ControlID {ControlID}"
            ) >>;
        public java.Object en...$0031$006...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1006,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Resend of message {MsgID} (message type {MessageType}) to queue {TCQName} not allowed"
            ) >>;
        public java.Object en...$0031$007...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1007,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Handle type invalid: {Ersteller}"
            ) >>;
        public java.Object en...$0031$009...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1009,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="MODE_CHAIN not allowed in combination with PONet entries"
            ) >>;
        public java.Object en...$0031$010...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1010,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active configuration for action <{Action}>, TlgKind <{TlgKind}> and FlagIsActive=Y found in DDSAP_ACTION/DDSAP_CFG"
            ) >>;
        public java.Object en...$0031$011...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1011,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Test generation aborts due to compile errors. See package {PkgName} ({Type}). First error is in line {Line}, position {Position} text: {Text}"
            ) >>;
        public java.Object en...$0031$012...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1012,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active entry for action <{Action}> in DDSAP_ACTION"
            ) >>;
        public java.Object en...$0031$013...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1013,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="pi_OverWrite = {OverwriteOption}, but package {PkgName} already exists"
            ) >>;
        public java.Object en...$0031$014...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1014,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active configuration for action <{Action}>, TlgKind <{TlgKind}> and FlagIsActive=Y found in DDSAP_ACTION/DDSAP_CFG"
            ) >>;
        public java.Object en...$0031$015...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1015,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active configuration for all actions and FlagIsActive=Y for package {PkgName} found in DDSAP_ACTION"
            ) >>;
        public java.Object en...$0031$016...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1016,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active configuration for table {TblName} and FlagIsActive=Y for package {PkgName} found in DDSAP_CFG"
            ) >>;
        public java.Object en...$0031$017...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1017,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No active configuration for action {Action} and FlagIsActive=Y for package {PkgName} found in DDSAP_CFG"
            ) >>;
        public java.Object en...$0031$022...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1022,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Error processing characteristics. See ERP_ATTRERROR"
            ) >>;
        public java.Object en...$0031$023...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1023,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Entries missing withtable DDSAP_SIBBDEF to DDSYSTEM {DDSystem} on operation: {Operation}"
            ) >>;
        public java.Object en...$0031$024...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1024,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Object name {ObjName} exceed  max. length of 30 digits (i.e. ORACLE restriction)"
            ) >>;
        public java.Object en...$0031$025...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1025,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Procedure call {Procedure} is still commented => check configuration and re-generate"
            ) >>;
        public java.Object en...$0031$026...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1026,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Invalid SIBBSYSTEM to table {TableName} Value found <{SIBBSystem}>"
            ) >>;
        public java.Object en...$0031$027...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1027,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Procedure does not exist: {PkgName}.{ProcName}"
            ) >>;
        public java.Object en...$0031$028...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1028,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Delete rows from table DDSAP_SIBBDEF is not allowed - all entries are necesssary with generating code."
            ) >>;
        public java.Object en...$0031$029...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1029,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="DDSAP_CFG2TLG.ProcessName={ProcessName} to TlgName={TlgName} and System {SIBBSystem} does not exist in table_GLO_PROC!"
            ) >>;
        public java.Object en...$0031$030...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1030,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No entries uin table ERP_GMData to controlId = {ControlId} and Action = {Action}."
            ) >>;
        public java.Object en...$0031$031...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1031,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Grade defined for material master {MatMasterId}"
            ) >>;
        public java.Object en...$0031$032...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1032,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No product found to determine an order template from FAU_ST - product: {Product}"
            ) >>;
        public java.Object en...$0031$033...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1033,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No delete of Grade: {CountRef} active refereneces in MatMaster table"
            ) >>;
        public java.Object en...$0031$034...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1034,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ME_ID = {ME_ID}: length of ERPBatchId <{ERPBatchId}> exceeds the allowed length of {LengthAllowed} characters"
            ) >>;
        public java.Object en...$0031$035...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1035,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ME_ID = {ME_ID}: Length of ERPMatMasterId <{ERPMatMasterId}> exceeds the allowed length of {LengthAllowed} characters"
            ) >>;
        public java.Object en...$0031$036...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1036,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Given Unit <{Unit}> is not known (Unit is NULL or configuration in table GLO_UnitCnvSimple is missing)"
            ) >>;
        public java.Object en...$0031$037...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1037,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Given MoveType <{MoveType}> is not known"
            ) >>;
        public java.Object en...$0031$038...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1038,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="{TlgName} verify not passed: {ErrorText}"
            ) >>;
        public java.Object en...$0031$039...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1039,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="unhandled pi_Action <{Action}>"
            ) >>;
        public java.Object en...$0031$040...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1040,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="More than one material for ERP batch ={ERPBatchNR} plant={ERPPlant} and ERP material master={ERPMatMasterId}"
            ) >>;
        public java.Object en...$0031$041...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1041,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Not all material found to ERP rework order <{POID}> and order kind <{OrderKind}>"
            ) >>;
        public java.Object en...$0031$042...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1042,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP order number <{ERPPONo}> not found for delete"
            ) >>;
        public java.Object en...$0031$043...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1043,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP order number <{ERPPONo}> too many rows found for delete"
            ) >>;
        public java.Object en...$0031$044...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1044,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Line found in table Anlage  ERPLine={ERPLine}/WorkcenterId={WorkCenterId}/Plant={ERPPlant}"
            ) >>;
        public java.Object en...$0031$045...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1045,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Primary Line found: column AG_STAMMDATEN.PrimaerAnlage is NULL to PO step type = {AGTyp}"
            ) >>;
        public java.Object en...$0031$046...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1046,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="base rule = {BaseRule} used by rule = {Rule} is not active - please check rule configuration"
            ) >>;
        public java.Object en...$0031$047...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1047,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="rule = {RuleInRule} used in rule = {Rule} is not active - please check rule configuration"
            ) >>;
        public java.Object en...$0031$048...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1048,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="rule = {Rule} is not active - please check rule configuration"
            ) >>;
        public java.Object en...$0031$049...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1049,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No copy allowed: action = {ActionContainer} is defined as  action container  - please check action configuration"
            ) >>;
        public java.Object en...$0031$050...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1050,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No entries found in DDSAP_ATTR to object name = {ObjName} - please check attribute configuration"
            ) >>;
        public java.Object en...$0031$051...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1051,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No delete or update of ActionGroup = {ActionGroup}- definition is used by ERP SIBB core"
            ) >>;
        public java.Object en...$0031$052...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1052,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Unit <{UOM}> ignored - reason: no base rule for unit of measurement (UOM) defined in DDSAP_Attr.RULESTORAGE for object name <{ObjName}> and external name <{ExternalName}>"
            ) >>;
        public java.Object en...$0031$053...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1053,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="no numeric value given to DDSAP_ATTR.ATTRTYPE number - string content <{StringValue}> Default value <{DefaultValue}>"
            ) >>;
        public java.Object en...$0031$054...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1054,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="no  value given to DDSAP_ATTR.ATTRTYPE {AttrType} - {ParName} content <{Value}> Default value <{DefaultValue}>"
            ) >>;
        public java.Object en...$0031$055...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1055,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The ChangeIndicatorFlag {CHANGEINDICATOR} is invalid. Only the values {POSSIBLEVALUES} are allowed."
            ) >>;
        public java.Object en...$0031$056...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1056,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="POStep({ORDER}/{OPERATION}): Calc. ERPPCTLoss out of range. Given Quantity or Scrap is wrong. (Quantiy <{QUANTITY}> / Scrap <{SCRAP}> / calc. PCTLoss <{PCTLOSS}>)  [valid range: >=-900% and <=100%]"
            ) >>;
        public java.Object en...$0031$057...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1057,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Pending PO exists - Update not allowed (FA_NR <{FA_NR}> / ERPFA_NR <{ERPFA_NR}>)"
            ) >>;
        public java.Object en...$0031$058...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1058,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Clarify is not allowed for state = {ERPControlState} - state required to clarify is \'error\'"
            ) >>;
        public java.Object en...$0031$059...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1059,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="bundle ME_ID = <{ME_IDBundle}> does not contain any materials"
            ) >>;
        public java.Object en...$0031$060...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1060,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No mapping package (DDSAP_ACTION.GENPackName) defined to action <{Action}>, TlgKind <{TlgKind}>, SIBB System <{SIBBSystem}> and FlagIsActive = <Y> - no gerating possible!"
            ) >>;
        public java.Object en...$0031$061...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1061,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No material master entry in table MAT_ST exists for local material number  = <{LocMaterialNr}>"
            ) >>;
        public java.Object en...$0031$062...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1062,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Material Master is missing (see ERP_ATTRERROR ObjName=MAT_ST_CHECK) MaterialNr: <{MATMASTER}>"
            ) >>;
        public java.Object en...$0031$063...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1063,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Mandatory parameter missing - ObjName <{ObjName}> / EC.ControlId <{ControlId}> (details see last entries in table ERP_ATTRERROR)"
            ) >>;
        public java.Object en...$0031$064...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1064,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Material is already booked out: ME_ID <{ME_ID}> LocalId <{LOCALID}> ERP Batch <{ERPBATCH}> "
            ) >>;
        public java.Object en...$0031$065...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1065,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No revert possible - Material is not booked out: ME_ID <{ME_ID}> LocalId <{LOCALID}> ERP Batch <{ERPBATCH}> STATUS <{STATUS}>"
            ) >>;
        public java.Object en...$0031$066...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1066,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Unknown DataType (ATFOR <{TYPE}>)"
            ) >>;
        public java.Object en...$0031$067...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1067,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Unknown ClassType (KLART <{CLASSTYPE}>)"
            ) >>;
        public java.Object en...$0031$068...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1068,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP storage configuration error: {Reason}"
            ) >>;
        public java.Object en...$0031$069...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1069,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The yard location <{YardLocation}> is not unique for zones of  type <{LZoneTyp}> ."
            ) >>;
        public java.Object en...$0031$070...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1070,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The Location <{ERPLocation}> is already assigned to ERP zone <{ERPZone}> - unique assignment of 1 phys. location to 1 ERP zone of type <{ERPZoneType}> is mandatory."
            ) >>;
        public java.Object en...$0031$071...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1071,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No assigment allowed: ERP zone <{ERPZone}> not yet defined in ERP storage configuration table ERP_STORAGE."
            ) >>;
        public java.Object en...$0031$072...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1072,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No assigment allowed: ERP storage configuration does not support <{YardLocationSet}> level."
            ) >>;
        public java.Object en...$0031$073...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1073,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO step handling error: {Text}"
            ) >>;
        public java.Object en...$0031$074...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1074,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP PO operation not found in table FAG to ERPFA_NR = <{ERPPoNo}> and ERPVorgangsNr =<{ERPOpNo}>."
            ) >>;
        public java.Object en...$0031$075...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1075,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Char handling error: {Text}"
            ) >>;
        public java.Object en...$0031$076...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1076,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Length of Charkey value <{CharKey}> exceeds {CharKeyLen} characters."
            ) >>;
        public java.Object en...$0031$077...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1077,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The provided characteristic list to object name <{ObjName}> is empty."
            ) >>;
        public java.Object en...$0031$078...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1078,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="characteristic list processing to object name <{ObjName}> and optional class name <{ClassName}> notifies errors in table ERP_ATTRERROR."
            ) >>;
        public java.Object en...$0031$079...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1079,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No entry found for char name <{CharName}> in the global characteristic list record of table name <{ObjName}>."
            ) >>;
        public java.Object en...$0031$080...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1080,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No order type defined for ERP order type <{ERPOrderType}>. Please check the table <VLAUFTRAGSART>"
            ) >>;
        public java.Object en...$0031$081...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1081,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO step activities handling error (table ERP_FAGConfirm): {Text}"
            ) >>;
        public java.Object en...$0031$082...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1082,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No PO step activities defined in the provided list of ERP_FAGConfirm"
            ) >>;
        public java.Object en...$0031$083...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1083,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No entry exist in table ERP_FAGConfirm to ERPPOId <{ERPPOId}> ERPOperationNr <{ERPOPNo}> SubOperationNo <{SubOPno}> and Position <{Pos}>"
            ) >>;
        public java.Object en...$0031$084...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1084,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Integration Data Dictionary error: {Text}"
            ) >>;
        public java.Object en...$0031$085...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1085,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Object name  <{ObjName}> is NULL"
            ) >>;
        public java.Object en...$0031$086...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1086,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Object name  <{ObjName}> not exists in DD"
            ) >>;
        public java.Object en...$0031$087...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1087,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Target table name  <{TblName}> not exists in DD"
            ) >>;
        public java.Object en...$0031$088...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1088,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Target table name  <{TblName}> is Null"
            ) >>;
        public java.Object en...$0031$089...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1089,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="DDSystem  <{DDSystem}> is Null"
            ) >>;
        public java.Object en...$0031$090...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1090,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Elements defined in table ELEMENT"
            ) >>;
        public java.Object en...$0031$091...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1091,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Direction of procesing is invalid - use values as <{Direction}>"
            ) >>;
        public java.Object en...$0031$092...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1092,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No ELEMENT column for <{Element}> in target table <{TgtTable}> DD_ATTR configuration"
            ) >>;
        public java.Object en...$0031$093...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1093,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="DDSystem <{DDSystem}> not exist in  table <{Table}>"
            ) >>;
        public java.Object en...$0031$094...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1094,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Wrong configuration in {ObjName} for DDsystem <{DDSystem}> and TlgName <{TlgName}>: MoveType <{MoveType}> assigned to more than one Action"
            ) >>;
        public java.Object en...$0031$095...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1095,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Unknown batch <{ChargeNr}>"
            ) >>;
        public java.Object en...$0031$096...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1096,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Action found - Wrong combination InspectionLotType<{InspecLotType}>, BatchNo<{BatchNo}>, PONO<{PONO}>"
            ) >>;
        public java.Object en...$0031$097...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1097,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Message includes no Inspection data"
            ) >>;
        public java.Object en...$0031$098...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1098,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Inspection error: {Text}"
            ) >>;
        public java.Object en...$0031$099...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1099,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Telegram name <{TlgName}> not exists for DDSystem <{DDSystem}> and configuration table <{Table}> - No generating!"
            ) >>;
        public java.Object en...$0031$100...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1100,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Telegram name <{TlgName}> is not active for DDSystem <{DDSystem}> in configuration table <{Table}> - No generating!"
            ) >>;
        public java.Object en...$0031$101...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1101,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No handler package name defined to telegram name <{TlgName}> and DDSystem <{DDSystem}> in configuration table <{Table}> - No generating!"
            ) >>;
        public java.Object en...$0031$102...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1102,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No process type defined to telegram name <{TlgName}> and DDSystem <{DDSystem}> in configuration table <{Table}> - No generating!"
            ) >>;
        public java.Object en...$0031$103...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1103,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Invalid Handler package name <{PkgName}> -  Message is not used for generating"
            ) >>;
        public java.Object en...$0031$104...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1104,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No business package <{PkgName}> to DDSystem <{DDSystem}> in configuration table <{Table}> - No generating!"
            ) >>;
        public java.Object en...$0031$105...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1105,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="InspectionLot not found (ILotId <{ILotId}>)"
            ) >>;
        public java.Object en...$0031$106...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1106,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Quality Code definition does not exist in table QMCODE for ERPCodeGroup <{ERPCodeGroup}> ERPSelectedSet <{ERPSelectedSet}> ERPCode <{ERPCode}> !"
            ) >>;
        public java.Object en...$0031$107...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1107,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Material LocalId <{LocalId}> is allocated to POIs/POstep <{MatAlloc}> no allocation change allowed for POId/POStep new <{ChangeAlloc}> !"
            ) >>;
        public java.Object en...$0031$108...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1108,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="VLFehlerTyp - Defect not found with the current values: ERPCatalog <{ERPCatalog}>, ERPCodeGroup <{ERPCodeGroup}>, ERPCode<{ERPCode}>"
            ) >>;
        public java.Object en...$0031$109...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1109,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Line found in table Anlage for ERPLine <{ERPLine}>, Plant <{ERPPlant}>"
            ) >>;
        public java.Object en...$0031$110...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1110,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Too many Lines found in table Anlage for ERPLine <{ERPLine}>, Plant <{ERPPlant}>"
            ) >>;
        public java.Object en...$0031$111...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1111,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Integration shipping error: {Text}"
            ) >>;
        public java.Object en...$0031$112...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1112,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Load <{LoadId}> is status <{VD_STATUS}> - no change allowed!"
            ) >>;
        public java.Object en...$0031$113...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1113,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Telegram name <{TlgName}> not found in TAM-Package <{TAMPkg}> -> regenerate TAM library!"
            ) >>;
        public java.Object en...$0031$114...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1114,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Operations found in the message for POId = <{POID}>."
            ) >>;
        public java.Object en...$0031$115...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1115,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Material found  to ERPBatchId <{ERPBatchId}>, ERPMatMaster <{ERPMatMaster}> and ERPPlant <{ERPPlant}> !"
            ) >>;
        public java.Object en...$0031$116...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1116,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Template ({TEMPLATENAME}) is not found in FAU_ST. Please check the configuration in AG_STAMMDATEN and run the shipping template generator.\r\n"
            ) >>;
        public java.Object en...$0031$117...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1117,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Shipping PO Step defined. Please check the table <GLO_CLASSIFICATION>"
            ) >>;
        public java.Object en...$0031$118...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1118,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Action <{Action}> is defined to a send message <{TlgName}> TlgKind <{TlgKind}> -> no generating of an ent-Verify package allowed!"
            ) >>;
        public java.Object en...$0031$119...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1119,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Verify failed for message <{TlgName}> - check <{CountEntries}> entries to ControlID < {ControlID}> in table ERP_ATTRERROR"
            ) >>;
        public java.Object en...$0031$120...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1120,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP PO operation is not Type of Shipping - ERPFA_NR = <{ERPPoNo}> and ERPVorgangsNr =<{ERPOpNo}>."
            ) >>;
        public java.Object en...$0031$121...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1121,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="To POID <{POId}> no ERP relevant step entries found in table FAG "
            ) >>;
        public java.Object en...$0031$122...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1122,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO number not found for ERP order number <{ERPPONo}>"
            ) >>;
        public java.Object en...$0031$123...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1123,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO Template creation: Too many POs in the message (Only one PO is allowed to be converted to a template)"
            ) >>;
        public java.Object en...$0031$124...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1124,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP Text handling error: {Text}"
            ) >>;
        public java.Object en...$0031$125...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1125,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Length of TextKey value <{TextKey}> exceeds {TextKeyLen} characters."
            ) >>;
        public java.Object en...$0031$126...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1126,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO Template delete is not possible."
            ) >>;
        public java.Object en...$0031$127...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1127,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="SOI {SOId}: PO Template for POMasterId <{POMasterId}> does not exist."
            ) >>;
        public java.Object en...$0031$128...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1128,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="PO Update on logical deleted PO is not possible. "
            ) >>;
        public java.Object en...$0031$129...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1129,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="<{InvalidCount}> value checks failed to object name  <{ObjName}> ! Error infos see table  ERP_AttrError!"
            ) >>;
        public java.Object en...$0031$130...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1130,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Too many purchase order links for <{POId}>. ERP SIBB support just one Purchase order link. please check the Order net"
            ) >>;
        public java.Object en...$0031$131...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1131,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="For TAUP {TaupPK} UPOS_NR value {UPos_Nr} is too large for OD processing - max. 2 characters are allowed"
            ) >>;
        public java.Object en...$0031$132...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1132,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="A combination of plan orders identified by indicator <{PlanOrderIndicator}> with other production orders in one message is not allowed!"
            ) >>;
        public java.Object en...$0031$133...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1133,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="A combination of plan orders to be transformed with other production orders in one message is not allowed!"
            ) >>;
        public java.Object en...$0031$134...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1134,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Prurchase order <{FA_Nr}> has allocated material"
            ) >>;
        public java.Object en...$0031$135...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1135,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Manually send of a time ticket ID <{TTID}> with status <{TTSTATUS}>  is not allowed!"
            ) >>;
        public java.Object en...$0031$136...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1136,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No configuration defined in DD ERP Telegram Mapping Tables (DDSAP_CFGDEF) to action <{Action}>, TlgKind <{TlgKind}>, SIBB System <{SIBBSystem}> - no gerating possible! Initialsettings: DD ERP Action screen button <createDefaultConfig2Action>"
            ) >>;
        public java.Object en...$0031$137...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1137,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Do you want to resend the time ticket ID <{TTID}> to POID <{POID}> with status <{TTSTATUS}>?"
            ) >>;
        public java.Object en...$0031$138...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1138,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No configuration for production order type <{FA_TYP}> defined in table VLFA_TYP"
            ) >>;
        public java.Object en...$0031$139...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1139,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The string <{String}> does not match with format provided: <{Format}>"
            ) >>;
        public java.Object en...$0031$140...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1140,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The string <{String}> contains invalid values <{SQLError}>"
            ) >>;
        public java.Object en...$0031$141...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1141,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Received an error information in a response message: ResponseAction <{ResponseAction}>, ResponseControlId <{ResponseControlId}> response message type <{ResponseMessageType}> ResponseMsgId <{ResponseMsgId}>! Message sent: Action<{Action}>, ControlId <{ControlId}>, MessageType <{MessageType}>, MsgId <{MsgId}> Error info from response: {ResponseErrorInfo}"
            ) >>;
        public java.Object en...$0031$142...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1142,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Receive error to action <{Action}>, ControlId <{ControlId}> of message type <{MessageType}> MsgId <{MsgId}>! Error info: {ErrorInfo}"
            ) >>;
        public java.Object en...$0031$143...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1143,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Send error to action <{Action}>, ControlId <{ControlId}> of message type <{MessageType}>! Error info: {ErrorInfo}"
            ) >>;
        public java.Object en...$0031$144...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1144,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Blocking order issue detected for PO <{POID}>! For details info about the order issues see table ERP_AttrError!"
            ) >>;
        public java.Object en...$0031$145...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1145,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Telegram name <{TlgName}> unknown in procedure <{StorePkg}.store> -> please regenerate and compile TlgStore package!"
            ) >>;
        public java.Object en...$0031$146...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1146,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Cann\'t process attribut with synonymId <{SynId}> please check its configuration"
            ) >>;
        public java.Object en...$0031$147...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1147,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No LineId could be determined - values provided: LineId <{LineId}>, WorkCenterId <{WorkCenterId}>, ExternalLineID <{ExternalLineId}>, EquipmentName <{EquipmentName}>"
            ) >>;
        public java.Object en...$0031$148...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1148,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The given Unit of measurement <{Unit}> is empty or not classified for ERPUnit4xxx"
            ) >>;
        public java.Object en...$0031$149...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1149,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The given ERP zone name <{ERPZone}> is not defined in table ERP_STORAGE"
            ) >>;
        public java.Object en...$0031$150...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1150,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Current DDSAP_ACTION configuration <POConf_REV> with TlgName <POConfSnd> needs system parameter <ERPMode4POConfirmation> to be set to <{SendModeAllowed}>. Parameter is currently set to <{SendModeCurrent}>."
            ) >>;
        public java.Object en...$0031$151...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1151,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP_Control record does not refer to a time ticket. Instead it refers to RefName<{RefName}>, RefValue<{RefValue}>."
            ) >>;
        public java.Object en...$0031$152...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1152,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Could not find ERP_TimeTicket to which ERP_Control record refers: RefName<{RefName}>, RefValue<{RefValue}>."
            ) >>;
        public java.Object en...$0031$153...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1153,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Inconsistency of ERP reference for cPO <{cPOId}>. Reason: {Reason}"
            ) >>;
        public java.Object en...$0031$154...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1154,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Definitions used to create a new ERPPOID do not fit together: length <{LenParERPPOICreateIDPrefix}> of parameter value for ERPPOCreateIDPrefix <{ERPPOCreatePrefix}> + ERPPOCreateID_SQ length of max. value <{LenSQERPPOCReateIDSQ}> exceeds the  length <{LenConstERPPOID}> defined for ERPPOID in entERPPPPrj.LENGTHERPORDERBNUMBER."
            ) >>;
        public java.Object en...$0031$155...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1155,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No Ratio for iPO <{POId}> found."
            ) >>;
        public java.Object en...$0031$156...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1156,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="No entries in tables ERP_MESPOStepRef2ERPRef and PORatio found for <{POId}>"
            ) >>;
        public java.Object en...$0031$157...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1157,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Error creating formatted string: Used factor<{Factor}> and format<{UsedFormat}> determined by RuleFormat<{RuleFormat}> or DataLenNum<{DataLenNum}> and DataLenPrecision<{DataLenPrecision}>."
            ) >>;
        public java.Object en...$0031$158...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1158,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Sales order item <{OrderID}/{ORDERITEMID}/{TAPVERSION}> cannot be deleted/cancelled because a related production order is still in process"
            ) >>;
        public java.Object en...$0031$159...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1159,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERROR - message not triggered: {Remark}, ControlId <{ControlId}>, Action <{Action}>, ErrorInfo: {ErrorInfo}"
            ) >>;
        public java.Object en...$0031$160...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1160,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Campaign start date <{START_DATE}> in the past is not allowed for CampaignId <{CAMPAIGNID}> and type <{CAMPAIGNTYPE}>"
            ) >>;
        public java.Object en...$0031$161...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1161,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP_WorkCenter configuration to PONAME and WCUsage <{WCUsage}> is missing!"
            ) >>;
        public java.Object en...$0031$162...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1162,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="ERP_WorkCenter configuration not valid: The PONAME to WCUsage <{WCUsage}> must be the same value for all entries in the table!"
            ) >>;
        public java.Object en...$0031$163...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1163,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Pending production order not valid: ERPPOId <{ERPPOId}> is allowd only for production order steps with POId pending <{POIdPN}> or production <{POIdPR}>!"
            ) >>;
        public java.Object en...$0031$164...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1164,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Invalid message change for the finished product order of a POChain from ERP for PSI POId <{POId}>: Last ERPPOID message <{LastERPPOIDMsg} is not equal to last ERPPOID from DB <{LastERPPOIDDB}>"
            ) >>;
        public java.Object en...$0031$165...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1165,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Pending PO creation by OD: Too many POs <{POCount}> in the message - only one PO is allowed!"
            ) >>;
        public java.Object en...$0031$166...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1166,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="Elaborated PO <{POIdPR}> has invalid ERP key values for POsteps - NOT found keys of pending PO <{POIdPN}> from ERP: {ERPKeysNotFound}"
            ) >>;
        public java.Object en...$0031$167...ERP
            <<DD_Profile::GLO_MSGTEXT (
                LNGCODE="en",
                MSGID=1167,
                SYSTEM="ERP",
                GLOSYSTEM="ERPMD",
                TEXT="The received element(s) <{Element}> are not defined in table ELEMENT - see also entries in table ERP_ATTRERROR."
            ) >>;
    }

    public class GLO_PARAMETER
    {
        public java.Object ERPBATCHID...ERPByProduct
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ERPBATCHID",
                PARAMETERBEZ="ERPByProduct",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="ByProduct"
            ) >>;
        public java.Object ERPMATMASTERID...ERPByProduct
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ERPMATMASTERID",
                PARAMETERBEZ="ERPByProduct",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="MatMasterByproduct"
            ) >>;
        public java.Object ERPSTOCKLOCATION...ERPByProduct
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ERPSTOCKLOCATION",
                PARAMETERBEZ="ERPByProduct",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="BYPR"
            ) >>;
        public java.Object GoodsIssueProd...ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="GoodsIssueProd",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object GoodsReceiptByProd...ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="GoodsReceiptByProd",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object GoodsReceiptProd...ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="GoodsReceiptProd",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object LONG...ERPRequestTimeout
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="LONG",
                PARAMETERBEZ="ERPRequestTimeout",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTNUMBER=300
            ) >>;
        public java.Object MATCHARINPUT...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="MATCHARINPUT",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object MATCHAROUTPUT...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="MATCHAROUTPUT",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object MatMasterRcv...ERPUseChemistryFromChars
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="MatMasterRcv",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object OD...ERPCheckDeactivInInterface
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="OD",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ODGRADECHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODGRADECHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ODPOCOMPCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOCOMPCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ODPOCOMPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOCOMPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODPOHDCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOHDCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ODPOHDCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOHDCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODPOLINEOPCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOLINEOPCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ODPOLINEOPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOLINEOPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODPOOPCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOOPCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ODPOOPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODPOOPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODR...RecalcOutputFactor
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODR",
                PARAMETERBEZ="RecalcOutputFactor",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ODSOCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODSOCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODSOIMECHPROPUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODSOIMECHPROPUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODSOITEMCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODSOITEMCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object ODSOITEMPOSCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="ODSOITEMPOSCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object PlannedPOSplitsSnd...ERPMaxEntriesPerMsg
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="PlannedPOSplitsSnd",
                PARAMETERBEZ="ERPMaxEntriesPerMsg",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTNUMBER=5000,
                WERTSTRING="N"
            ) >>;
        public java.Object PurchOrderRcv...ERPUseChemistryFromChars
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="PurchOrderRcv",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object SAP...ERPCheckDeactivInInterface
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAP",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAP...ERPCleanUpDaysKept
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAP",
                PARAMETERBEZ="ERPCleanUpDaysKept",
                SYSTEM="SAP",
                WERTDATE="",
                WERTNUMBER=60
            ) >>;
        public java.Object SAP...ERPOwnName4Sender
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAP",
                PARAMETERBEZ="ERPOwnName4Sender",
                SYSTEM="SAP",
                WERTDATE="",
                WERTSTRING="PSI"
            ) >>;
        public java.Object SAPBATCHANALYSIS...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPBATCHANALYSIS",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPBCDOWN...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPBCDOWN",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPBCHEATUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPBCHEATUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPBCUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPBCUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPCUSTCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPCUSTCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPDELIVERYCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPDELIVERYCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPGMCHARDOWN...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPGMCHARDOWN",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPGRADEANALYSIS...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPGRADEANALYSIS",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPGRADECHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPGRADECHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPMATBATCHCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPMATBATCHCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPMATBATCHCHARSMC...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPMATBATCHCHARSMC",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPMATCHARDOWN...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPMATCHARDOWN",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPMATMASTERCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPMATMASTERCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPMATSTANALYSIS...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPMATSTANALYSIS",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPPOCOCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOCOCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPPOCOMPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOCOMPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPPOHDCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOHDCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPPOHDCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOHDCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPPOLINEOPCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOLINEOPCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPPOLINEOPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOLINEOPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPPOOPCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOOPCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPPOOPCHARUPLOAD...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPOOPCHARUPLOAD",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object SAPPURCHASECHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPPURCHASECHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPR...RecalcOutputFactor
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPR",
                PARAMETERBEZ="RecalcOutputFactor",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSHIPMENTCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSHIPMENTCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSHIPMENTLOADCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSHIPMENTLOADCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSOCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSOCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSOIMECHPROP...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSOIMECHPROP",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSOITEMANALYSIS...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSOITEMANALYSIS",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSOITEMCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSOITEMCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SAPSOITEMPOSCHAR...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SAPSOITEMPOSCHAR",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object SHORT...ERPRequestTimeout
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="SHORT",
                PARAMETERBEZ="ERPRequestTimeout",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTNUMBER=60
            ) >>;
        public java.Object X...ERPCheckDeactivInInterface
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object X...ERPCleanUpDaysKept
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPCleanUpDaysKept",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTNUMBER=60
            ) >>;
        public java.Object X...ERPConfNoSetByMES
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPConfNoSetByMES",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPCreateHeatAncestor
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPCreateHeatAncestor",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPGoodReceiptProduction
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="LastPOStep"
            ) >>;
        public java.Object X...ERPKeepPOOnBlockingOrdIssue
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPMaxEntriesPerMsg
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPMaxEntriesPerMsg",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTNUMBER=1000,
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPMode4POChainProcessing
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPMode4POChainProcessing",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="NOCHAIN"
            ) >>;
        public java.Object X...ERPMode4POConfirmation
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPMode4POConfirmation",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="send immediately"
            ) >>;
        public java.Object X...ERPOwnName4Sender
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPOwnName4Sender",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="PSI"
            ) >>;
        public java.Object X...ERPOwnPlantName
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPOwnPlantName",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="xxxx"
            ) >>;
        public java.Object X...ERPPlanOrderKeepExtNumber
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPPoCreateIDPrefix
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPPoCreateIDPrefix",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="P"
            ) >>;
        public java.Object X...ERPReceiverName4Send
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPReceiverName4Send",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object X...ERPSendInsplotUpdDataOnly
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPSendPO2OD
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPSendPO2OD",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPSendPOConfCollected
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPSendPOConfCollected",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="timer + shift end"
            ) >>;
        public java.Object X...ERPSendSO2OD
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPSendSO2OD",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Send SO 2 create PO"
            ) >>;
        public java.Object X...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                SYSTEM="ERPMD",
                WERTDATE=""
            ) >>;
        public java.Object X...ERPUseChemistryFromChars
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPUsePurchOrderLinkage
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object X...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object X...ERPstorePlannedDownTimes
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="X",
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="PLG_Downtime + LineTime"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processBatchCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processBatchCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processMatMasterCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processMatMasterCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processPOCompCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processPOCompCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processPOHeaderCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processPOHeaderCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processPOLineOpCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processPOLineOpCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processPOOperationCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processPOOperationCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processSOCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processSOCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processSOItemCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processSOItemCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processSOItemMechPropUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processSOItemMechPropUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object kmpERPCharPrj$002e$processSOItemPosCharUpload...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARAMETER (
                BEZUG="kmpERPCharPrj.processSOItemPosCharUpload",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
    }

    public class GLO_PARDEF
    {
        public java.Object ERPByProduct
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPByProduct",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPCheckDeactivInInterface
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPCleanUpDaysKept
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPCleanUpDaysKept",
                DATENTYP="NUMBER",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPConfNoSetByMES
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPConfNoSetByMES",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPCreateHeatAncestor
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPCreateHeatAncestor",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPGoodReceiptProduction
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPGoodReceiptProduction",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPKeepPOOnBlockingOrdIssue
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPMaxEntriesPerMsg
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPMaxEntriesPerMsg",
                DATENTYP="NUMBER",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPMode4POChainProcessing
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPMode4POChainProcessing",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPMode4POConfirmation
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPMode4POConfirmation",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPOwnName4Sender
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPOwnName4Sender",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=2,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPOwnPlantName
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPOwnPlantName",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPPlanOrderKeepExtNumber
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPPoCreateIDPrefix
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPPoCreateIDPrefix",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPReceiverName4Send
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPReceiverName4Send",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPRequestTimeout
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPRequestTimeout",
                DATENTYP="NUMBER",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPSendInsplotUpdDataOnly
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPSendPO2OD
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPSendPO2OD",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPSendPOConfCollected
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPSendPOConfCollected",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPSendSO2OD
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPSendSO2OD",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPUseChemistryFromChars
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPUseChemistryFromChars",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="N"
            ) >>;
        public java.Object ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPUsePurchOrderLinkage
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
        public java.Object ERPstorePlannedDownTimes
            <<DD_Profile::GLO_PARDEF (
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                DATENTYP="STRING",
                PARTHEMATYP="ERP",
                PKGNAME="gloParameterERP",
                POS=1,
                SYSTEM="ERPMD",
                WERTAUSWAHL="Y"
            ) >>;
    }

    public class GLO_PARDEFTEXT
    {
        public java.Object en...ERPByProduct
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPByProduct",
                DISPLAYTEXT="ERP By-product",
                SYSTEM="ERPMD",
                TEXT="ERP fixed values for by-products"
            ) >>;
        public java.Object en...ERPCheckDeactivInInterface
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                DISPLAYTEXT="ERP check deactiv in Interface",
                SYSTEM="ERPMD",
                TEXT="Value = Y: Check in the interface package for deactivated actions or telegrams - the message preparation is inhibited completely in the interface. VALUE = N: No check is done, message data are prepared in the interface also for deactivated actions or telegrams."
            ) >>;
        public java.Object en...ERPCleanUpDaysKept
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCleanUpDaysKept",
                DISPLAYTEXT="ERP Putzen Tage aufbew.",
                SYSTEM="ERPMD",
                TEXT="number of days kept for entries of telegram related tables to an ERP system = reference (BEZUG)"
            ) >>;
        public java.Object en...ERPConfNoSetByMES
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPConfNoSetByMES",
                DISPLAYTEXT="ERP ConfNo set by MES",
                SYSTEM="ERPMD",
                TEXT="Value Y = YES: ERP confirmation number for production order sent to ERP is drawn from an oracle sequence number in MES and stored in FAG.ERPRueckmeldeNr; Value N = NO: ERP confirmation number is kept NULL."
            ) >>;
        public java.Object en...ERPCreateHeatAncestor
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCreateHeatAncestor",
                DISPLAYTEXT="ERPCreateHeatAncestor",
                SYSTEM="ERPMD",
                TEXT="Defines if a heat ancestor material will be created when a regular material is announced, assuming that the required heat data is available."
            ) >>;
        public java.Object en...ERPFeedback2iPO4cPO
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                DISPLAYTEXT="ERP feedback for combin. order",
                SYSTEM="ERPMD",
                TEXT="Value Y = YES: Feedback to ERP is sent for initial production order to a combined production order; Value N = NO: No feedback to ERP for initial production orders to a combined production order. Reference can be defined to an ERP SIBB action."
            ) >>;
        public java.Object en...ERPGoodReceiptProduction
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                DISPLAYTEXT="Send GoodReceiptProduction",
                SYSTEM="ERPMD",
                TEXT="When a message GoodReceiptProduction should be send to ERP "
            ) >>;
        public java.Object en...ERPKeepPOOnBlockingOrdIssue
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                DISPLAYTEXT="Keep PO with blocking Issues",
                SYSTEM="ERPMD",
                TEXT="Keep the production order with blocking issues (Y: Yes / N: No / Default: Y)"
            ) >>;
        public java.Object en...ERPMaxEntriesPerMsg
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMaxEntriesPerMsg",
                DISPLAYTEXT="ERP Max. entries per message",
                SYSTEM="ERPMD",
                TEXT="Maximum number of entries per message"
            ) >>;
        public java.Object en...ERPMode4POChainProcessing
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POChainProcessing",
                DISPLAYTEXT="ERPMode4POChainProcessing",
                SYSTEM="ERPMD",
                TEXT="Mode to decide if messages from an ERP system with multiple production orders are transformed to  a single PSI PO or booked individually"
            ) >>;
        public java.Object en...ERPMode4POConfirmation
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POConfirmation",
                DISPLAYTEXT="ERP mode for POConfirmation",
                SYSTEM="ERPMD",
                TEXT="Mode for the  production order confirmation sent to an ERP system"
            ) >>;
        public java.Object en...ERPOwnName4Sender
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPOwnName4Sender",
                DISPLAYTEXT="MsgHeader Sender Name",
                SYSTEM="ERPMD",
                TEXT="Message header: Name used for sender"
            ) >>;
        public java.Object en...ERPOwnPlantName
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPOwnPlantName",
                DISPLAYTEXT="ERP own plant name",
                SYSTEM="ERPMD",
                TEXT="Own plant name or code"
            ) >>;
        public java.Object en...ERPPlanOrderKeepExtNumber
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                DISPLAYTEXT="ERP Plan.Order keep ExtNum.",
                SYSTEM="ERPMD",
                TEXT="Value = N (default): The received plan order gets a POID set from an internal sequence. Value = Y: Keeps the external number of the ERP system as POID (FAU.FA_NR).Value N is recommended for later transformation of a planned order into a production order."
            ) >>;
        public java.Object en...ERPPoCreateIDPrefix
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPPoCreateIDPrefix",
                DISPLAYTEXT="prefix used internally for ERP",
                SYSTEM="ERPMD",
                TEXT="prefix used internally for ERP PO ID (ERPFA_NR)"
            ) >>;
        public java.Object en...ERPReceiverName4Send
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPReceiverName4Send",
                DISPLAYTEXT="ERP Header receiver name send",
                SYSTEM="ERPMD",
                TEXT="Value definition for the receiver name to be used in the standard header column RECEIVER of a send messages. Reference (Bezug) can be set the ERP SIBB Action, Telegram Name (message type) or SIBB System."
            ) >>;
        public java.Object en...ERPRequestTimeout
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPRequestTimeout",
                DISPLAYTEXT="ERP Timeout for GLO_Request ",
                SYSTEM="ERPMD",
                TEXT="time for GLO_REQUEST  in seconds on waiting for requested data from ERP system"
            ) >>;
        public java.Object en...ERPSendInsplotUpdDataOnly
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                DISPLAYTEXT="Send updated inspection data",
                SYSTEM="ERPMD",
                TEXT="Send only the updated inspection lot data to the ERP System (Y: Yes (send only updated data) / N: No (fully send of the inspection lot data)/ Default: N)"
            ) >>;
        public java.Object en...ERPSendPO2OD
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPO2OD",
                DISPLAYTEXT="ERP PO tranfer to OD",
                SYSTEM="ERPMD",
                TEXT="Production order will be transfered to Order Dressing for elaboration (Y: Yes / N: No / Default: N)"
            ) >>;
        public java.Object en...ERPSendPOConfCollected
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPOConfCollected",
                DISPLAYTEXT="ERP trigger for POConfirmation",
                SYSTEM="ERPMD",
                TEXT="Send trigger for data collected to PO confirmation"
            ) >>;
        public java.Object en...ERPSendSO2OD
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendSO2OD",
                DISPLAYTEXT="ERP sales order transfer to OD",
                SYSTEM="ERPMD",
                TEXT="Sales order is sent to Order Dressing to create a production order or production order template"
            ) >>;
        public java.Object en...ERPUseCValueOnlyCharUpload
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                DISPLAYTEXT="Upload Char values as strings ",
                SYSTEM="ERPMD",
                TEXT="Value = Y: The upload of characteristics is always done as string (CHAR.CVALUE). VALUE = N: The upload of characteristics is done with the type defined in DDSAP_ATTR.SAPAttrType. Value = NULL: behaviour depends on input parameter pi_UseCValueOnly passed to mapping function."
            ) >>;
        public java.Object en...ERPUseChemistryFromChars
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                DISPLAYTEXT="ERP use chemistry from chars",
                SYSTEM="ERPMD",
                TEXT="Value Y = YES: Data for chemical analysis is sent together with other attributes; Value N = NO: No analysis data in the attribute list. Reference can be defined in the project e.g.: ERP SIBB telegram name (message type) or ERP SIBB action."
            ) >>;
        public java.Object en...ERPUsePrjCharUploadHandler
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                DISPLAYTEXT="Use PrjCharUpload handler",
                SYSTEM="ERPMD",
                TEXT="Trigger the handler addToCharUpload to use addtional project char upload handling "
            ) >>;
        public java.Object en...ERPUsePurchOrderLinkage
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                DISPLAYTEXT="ERP PurchasePO linkage to PO",
                SYSTEM="ERPMD",
                TEXT="Purchase order linkage will be created in FAUZ when the message contains this link (Y: Yes / N: No / Default: Y)"
            ) >>;
        public java.Object en...ERPaddNoShowCharAsNULL
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                DISPLAYTEXT="Hinzufg. NULL f. unbek. Chars",
                SYSTEM="ERPMD",
                TEXT="Value = Y: the CharList passed is checked against the DDSAP_ATTR list, SAP names not contained are appended with NULL values for deletion. Value = N: only the transferred CharList is processed."
            ) >>;
        public java.Object en...ERPstorePlannedDownTimes
            <<DD_Profile::GLO_PARDEFTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                SYSTEM="ERPMD",
                TEXT="Defines the bjects used for storing planned downdtime information provided by an ERP system"
            ) >>;
    }

    public class GLO_PARTHEMA
    {
        public java.Object SAP
            <<DD_Profile::GLO_PARTHEMA (
                PARTHEMATYP="SAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class GLO_PARTHEMATEXT
    {
        public java.Object en...SAP
            <<DD_Profile::GLO_PARTHEMATEXT (
                LNGCODE="en",
                PARTHEMATYP="SAP",
                SYSTEM="SAP",
                TEXT="SAP integration parameter"
            ) >>;
    }

    public class GLO_PARWERT
    {
        public java.Object ERPCheckDeactivInInterface...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPCheckDeactivInInterface...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPConfNoSetByMES...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPConfNoSetByMES",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPConfNoSetByMES...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPConfNoSetByMES",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPCreateHeatAncestor...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPCreateHeatAncestor",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPCreateHeatAncestor...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPCreateHeatAncestor",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPFeedback2iPO4cPO...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPFeedback2iPO4cPO...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPGoodReceiptProduction...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="POStepWithMatMasterOut"
            ) >>;
        public java.Object ERPGoodReceiptProduction...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="LastPOStep"
            ) >>;
        public java.Object ERPGoodReceiptProduction...$0033$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=3,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="EachERPPOStepType"
            ) >>;
        public java.Object ERPGoodReceiptProduction...$0034$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=4,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="EachERPPoStepButNotOnInlinePOStep"
            ) >>;
        public java.Object ERPKeepPOOnBlockingOrdIssue...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPKeepPOOnBlockingOrdIssue...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPMode4POChainProcessing...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPMode4POChainProcessing",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="NOCHAIN"
            ) >>;
        public java.Object ERPMode4POChainProcessing...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPMode4POChainProcessing",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="CHAIN"
            ) >>;
        public java.Object ERPMode4POConfirmation...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPMode4POConfirmation",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="send immediately"
            ) >>;
        public java.Object ERPMode4POConfirmation...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPMode4POConfirmation",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="collect data"
            ) >>;
        public java.Object ERPPlanOrderKeepExtNumber...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPPlanOrderKeepExtNumber...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPSendInsplotUpdDataOnly...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPSendInsplotUpdDataOnly...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPSendPO2OD...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendPO2OD",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPSendPO2OD...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendPO2OD",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPSendPOConfCollected...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="timer + shift end"
            ) >>;
        public java.Object ERPSendPOConfCollected...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="shift end"
            ) >>;
        public java.Object ERPSendPOConfCollected...$0033$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=3,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="timer"
            ) >>;
        public java.Object ERPSendSO2OD...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendSO2OD",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Do not send SO"
            ) >>;
        public java.Object ERPSendSO2OD...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendSO2OD",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Send SO 2 create PO"
            ) >>;
        public java.Object ERPSendSO2OD...$0033$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendSO2OD",
                POS=3,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Send SO 2 create PO or POTemplate"
            ) >>;
        public java.Object ERPSendSO2OD...$0034$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPSendSO2OD",
                POS=4,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Do not send SO and No Version Ctrl"
            ) >>;
        public java.Object ERPUseCValueOnlyCharUpload...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPUseCValueOnlyCharUpload...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPUseChemistryFromChars...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUseChemistryFromChars",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPUseChemistryFromChars...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUseChemistryFromChars",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPUsePrjCharUploadHandler...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPUsePrjCharUploadHandler...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPUsePurchOrderLinkage...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPUsePurchOrderLinkage...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPaddNoShowCharAsNULL...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="N"
            ) >>;
        public java.Object ERPaddNoShowCharAsNULL...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="Y"
            ) >>;
        public java.Object ERPstorePlannedDownTimes...$0031$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=1,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="PLG_Downtime + LineTime"
            ) >>;
        public java.Object ERPstorePlannedDownTimes...$0032$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=2,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="PLG_Downtime"
            ) >>;
        public java.Object ERPstorePlannedDownTimes...$0033$
            <<DD_Profile::GLO_PARWERT (
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=3,
                SYSTEM="ERPMD",
                WERTDATE="",
                WERTSTRING="LineTime"
            ) >>;
    }

    public class GLO_PARWERTTEXT
    {
        public java.Object en...ERPCheckDeactivInInterface...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPCheckDeactivInInterface...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCheckDeactivInInterface",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPConfNoSetByMES...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPConfNoSetByMES",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPConfNoSetByMES...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPConfNoSetByMES",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPCreateHeatAncestor...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCreateHeatAncestor",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPCreateHeatAncestor...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPCreateHeatAncestor",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPFeedback2iPO4cPO...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPFeedback2iPO4cPO...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPFeedback2iPO4cPO",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPGoodReceiptProduction...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Send GoodsReceiptProduction message for every PO step with defined output material master"
            ) >>;
        public java.Object en...ERPGoodReceiptProduction...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Send GoodsReceiptProduction message for the last manufacturing PO step"
            ) >>;
        public java.Object en...ERPGoodReceiptProduction...$0033$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=3,
                SYSTEM="ERPMD",
                TEXT="Send GoodsReceiptProduction message for each ERP relevant operation type"
            ) >>;
        public java.Object en...ERPGoodReceiptProduction...$0034$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPGoodReceiptProduction",
                POS=4,
                SYSTEM="ERPMD",
                TEXT="Send GoodsReceiptProduction message for each ERP relevant operation type but not for inline steps"
            ) >>;
        public java.Object en...ERPKeepPOOnBlockingOrdIssue...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPKeepPOOnBlockingOrdIssue...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPKeepPOOnBlockingOrdIssue",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPMode4POChainProcessing...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POChainProcessing",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Mode NOCHAIN - create single PO(s)"
            ) >>;
        public java.Object en...ERPMode4POChainProcessing...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POChainProcessing",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Mode CHAIN - transform all POs from a message into a single PO"
            ) >>;
        public java.Object en...ERPMode4POConfirmation...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POConfirmation",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="PO confirmation is triggered immediately by the trigger used"
            ) >>;
        public java.Object en...ERPMode4POConfirmation...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPMode4POConfirmation",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="PO confirmation data are collected and triggered separately"
            ) >>;
        public java.Object en...ERPPlanOrderKeepExtNumber...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPPlanOrderKeepExtNumber...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPPlanOrderKeepExtNumber",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPSendInsplotUpdDataOnly...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPSendInsplotUpdDataOnly...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendInsplotUpdDataOnly",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPSendPO2OD...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPO2OD",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPSendPO2OD...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPO2OD",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPSendPOConfCollected...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="PO confirmation collected data are sent on shift end for a line and also timer based"
            ) >>;
        public java.Object en...ERPSendPOConfCollected...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="PO confirmation collected data are sent on shift end"
            ) >>;
        public java.Object en...ERPSendPOConfCollected...$0033$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendPOConfCollected",
                POS=3,
                SYSTEM="ERPMD",
                TEXT="Send PO confirmation collected data timer based to ERP"
            ) >>;
        public java.Object en...ERPSendSO2OD...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendSO2OD",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Do not send SO to order dressing "
            ) >>;
        public java.Object en...ERPSendSO2OD...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendSO2OD",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Send sales order (SO) to create PO"
            ) >>;
        public java.Object en...ERPSendSO2OD...$0033$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendSO2OD",
                POS=3,
                SYSTEM="ERPMD",
                TEXT="Send sales order (SO) to create PO or POTemplate"
            ) >>;
        public java.Object en...ERPSendSO2OD...$0034$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPSendSO2OD",
                POS=4,
                SYSTEM="ERPMD",
                TEXT="Do not send SO to OD and disable version control on table TAP"
            ) >>;
        public java.Object en...ERPUseCValueOnlyCharUpload...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPUseCValueOnlyCharUpload...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseCValueOnlyCharUpload",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPUseChemistryFromChars...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPUseChemistryFromChars...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUseChemistryFromChars",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPUsePrjCharUploadHandler...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPUsePrjCharUploadHandler...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePrjCharUploadHandler",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPUsePurchOrderLinkage...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPUsePurchOrderLinkage...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPUsePurchOrderLinkage",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPaddNoShowCharAsNULL...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="No"
            ) >>;
        public java.Object en...ERPaddNoShowCharAsNULL...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPaddNoShowCharAsNULL",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Yes"
            ) >>;
        public java.Object en...ERPstorePlannedDownTimes...$0031$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=1,
                SYSTEM="ERPMD",
                TEXT="Data are stored into tables PLG_DOWNTIME and ANLAGENZEIT(line times) for planned down times from ERP"
            ) >>;
        public java.Object en...ERPstorePlannedDownTimes...$0032$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=2,
                SYSTEM="ERPMD",
                TEXT="Data are stored into table PLG_DOWNTIME for planned down times received from ERP"
            ) >>;
        public java.Object en...ERPstorePlannedDownTimes...$0033$
            <<DD_Profile::GLO_PARWERTTEXT (
                LNGCODE="en",
                PARAMETERBEZ="ERPstorePlannedDownTimes",
                POS=3,
                SYSTEM="ERPMD",
                TEXT="Data are stored into table ANLAGENZEIT (line times) for planned down times received from ERP"
            ) >>;
    }

    public class GLO_SYSTEM
    {
        public java.Object ERP
            <<DD_Profile::GLO_SYSTEM (
                SYSTEM="ERP",
                DESCRIPTION="Data for ERP_SIBB Integration",
                DISPLAYTEXT="ERP"
            ) >>;
        public java.Object ERPMD
            <<DD_Profile::GLO_SYSTEM (
                SYSTEM="ERPMD",
                DESCRIPTION="ERP master data",
                DISPLAYTEXT="ERPMD"
            ) >>;
        public java.Object SAP
            <<DD_Profile::GLO_SYSTEM (
                SYSTEM="SAP",
                DESCRIPTION="Data for SAP Integration",
                DISPLAYTEXT="SAP integration"
            ) >>;
        public java.Object SAPMD
            <<DD_Profile::GLO_SYSTEM (
                SYSTEM="SAPMD",
                DESCRIPTION="ERP SIBB master data SAP integration",
                DISPLAYTEXT="ERP SIBB SAPMD"
            ) >>;
    }

    public class GLO_TLGDISP
    {
        public java.Object PSI_SAP_ANW...SAP...AckRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="AckRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleAckRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Acknowledge received from SAP "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...BatchCharsChangeAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="BatchCharsChangeAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleBatchCharsChangeAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to batch characteristics "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...CreditCheckAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="CreditCheckAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCreditCheckAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to credit check for delivery "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...GoodsMvtCreateAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="GoodsMvtCreateAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleGoodsMvtCreateAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to goods movement create "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...HandlingUnitAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="HandlingUnitAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleHandlingUnitAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to handling unit created in SAP "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...InspecDataChangeAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="InspecDataChangeAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleInspecDataChangeAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to create or change inspection data  to SAP "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...LoadConfAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="LoadConfAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleLoadConfAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response on loading confirmation data to SAP "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...OrderTransformAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="OrderTransformAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleOrderTransformAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to transformation of a planned order into a production order "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...POConfAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="POConfAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePOConfAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to production order confirmation create time tickets "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...POConfCancelAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="POConfCancelAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePOConfCancelAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to production order confirmation cancel time tickets "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...POCreateAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="POCreateAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePOCreateAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to create production orders in SAP "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...PORescheduleAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="PORescheduleAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePORescheduleAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response  to production order re-scheduled "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...POStateChangeAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="POStateChangeAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePOStateChangeAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to production order state change for SAP customizable K_Status "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...POTechCompleteAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="POTechCompleteAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePOTechCompleteAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response to technical close of a production order "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...SOAPAckRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="SOAPAckRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleSOAPAckRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Acknowledge received  from the SOAP adapter  for messages sent "
            ) >>;
        public java.Object PSI_SAP_ANW...SAP...TestResultAnw
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ANW",
                SENDER="SAP",
                TLGID="TestResultAnw",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleTestResultAnw",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Response on test results  send "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...BatchCharsRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="BatchCharsRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleBatchCharsRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Batch characteristics from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...CoilLoadStatusRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="CoilLoadStatusRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCoilLoadStatusRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...CoilReturnRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="CoilReturnRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCoilReturnRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Material announcement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...CoilShipmentRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="CoilShipmentRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCoilShipmentRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...GoodsMvtRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="GoodsMvtRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleGoodsMvtRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...InspectionLotRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="InspectionLotRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleInspectionLotRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Inspection lot from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...LoadInstrRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="LoadInstrRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleLoadInstrRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Picking note and loading instructions from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...LocationChangeRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="LocationChangeRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleLocationChangeRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...MatAnnounceRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="MatAnnounceRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleMatAnnounceRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Material announcement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...PrintRequestRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="PrintRequestRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePrintRequestRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...ProdOrdRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="ProdOrdRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleProdOrdRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Production orders from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...PurchOrderRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="PurchOrderRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePurchOrderRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Purchase order data "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...SOAssignRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="SOAssignRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleSOAssignRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...SalesOrdRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="SalesOrdRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleSalesOrdRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Sales order data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...StockOwnerChgRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="StockOwnerChgRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleStockOwnerChgRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_CoilLoadStatusRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_CoilLoadStatusRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_CoilLoadStatusRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_CoilReturnRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_CoilReturnRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_CoilReturnRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Material announcement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_CoilShipmentRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_CoilShipmentRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_CoilShipmentRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_LocationChangeRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_LocationChangeRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_LocationChangeRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_PrintRequestRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_PrintRequestRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_PrintRequestRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_SOAssignRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_SOAssignRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_SOAssignRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_SalesOrdRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_SalesOrdRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_SalesOrdRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Sales order data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...T_StockOwnerChgRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="T_StockOwnerChgRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleT_StockOwnerChgRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Goods movement data from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...TestRequirementsRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="TestRequirementsRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleTestRequirementsRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Test requirements receive from SAP "
            ) >>;
        public java.Object PSI_SAP_ARB...SAP...UsageDecisionRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_ARB",
                SENDER="SAP",
                TLGID="UsageDecisionRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleUsageDecisionRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Usage decision data from SAP "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...CampaignRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="CampaignRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCampaignRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Campaign master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...ClassRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="ClassRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleClassRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="SAP classification  master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...CustomerRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="CustomerRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleCustomerRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Customer master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...DefectCodeRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="DefectCodeRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleDefectCodeRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Defect code master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...EquipmentRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="EquipmentRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleEquipmentRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Equipment master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...GradeMasterRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="GradeMasterRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleGradeMasterRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Grade master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...InspectionPlanRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="InspectionPlanRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleInspectionPlanRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Quality management plan for inspection of material "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...MasterDataRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="MasterDataRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleMasterDataRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Example message"
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...MatMasterRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="MatMasterRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleMatMasterRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Material master  data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...PlannedDownTimeRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="PlannedDownTimeRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handlePlannedDownTimeRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Down times received from SAP "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...QMCodeRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="QMCodeRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleQMCodeRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Quality management codes master data "
            ) >>;
        public java.Object PSI_SAP_MD_ARB...SAP...VendorRcv
            <<DD_Profile::GLO_TLGDISP (
                PROCNAME="PSI_SAP_MD_ARB",
                SENDER="SAP",
                TLGID="VendorRcv",
                ERRORHANDLER="kmpSAPArbPrj.ErrorHandler",
                HANDLER="kmpSAPArbPrj.handleVendorRcv",
                ISACTIVE="Y",
                SYSTEM="SAP",
                USERCOMMENT="Vendor master data "
            ) >>;
    }

    public class GLO_UNITCNVSIMPLE
    {
        public java.Object FT
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="FT",
                BASEDONUNITNAME="ft",
                COEFFICIENT=1,
                CONSTNAME="SAP_FT",
                FLAGISBASEUNIT="N",
                REMARK="feet unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object KG
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="KG",
                BASEDONUNITNAME="kg",
                COEFFICIENT=1,
                CONSTNAME="SAP_KG",
                FLAGISBASEUNIT="N",
                REMARK="special configuration for SAP (using upper case unit names)",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object KGM
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="KGM",
                BASEDONUNITNAME="kg",
                COEFFICIENT=1,
                CONSTNAME="SAP_KGM",
                FLAGISBASEUNIT="N",
                REMARK="kg unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object LB
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="LB",
                BASEDONUNITNAME="lb",
                COEFFICIENT=1,
                CONSTNAME="SAP_LB",
                FLAGISBASEUNIT="N",
                REMARK="pound unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object M
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="M",
                BASEDONUNITNAME="m",
                COEFFICIENT=1,
                CONSTNAME="SAP_M",
                FLAGISBASEUNIT="N",
                REMARK="meter unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object M2
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="M2",
                BASEDONUNITNAME="m2",
                COEFFICIENT=1,
                CONSTNAME="SAP_M2",
                FLAGISBASEUNIT="N",
                REMARK="square meter unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object M3
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="M3",
                BASEDONUNITNAME="m3",
                COEFFICIENT=1,
                CONSTNAME="SAP_M3",
                FLAGISBASEUNIT="N",
                REMARK="cubic meter unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object MIN
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="MIN",
                BASEDONUNITNAME="min",
                COEFFICIENT=1,
                CONSTNAME="SAP_MIN",
                FLAGISBASEUNIT="N",
                REMARK="minute unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object MM
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="MM",
                BASEDONUNITNAME="mm",
                COEFFICIENT=1,
                CONSTNAME="SAP_MM",
                FLAGISBASEUNIT="N",
                REMARK="millimeter unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object PCE
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="PCE",
                CONSTNAME="SAP_PCE",
                FLAGISBASEUNIT="N",
                REMARK="pieces unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object PCS
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="PCS",
                COEFFICIENT=1,
                CONSTNAME="SAP_PCS",
                FLAGISBASEUNIT="N",
                REMARK="pieces unit upper case name used by OD",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object SEC
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="SEC",
                BASEDONUNITNAME="s",
                COEFFICIENT=1,
                CONSTNAME="SAP_SEC",
                FLAGISBASEUNIT="N",
                REMARK="seconds  unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object TO
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="TO",
                BASEDONUNITNAME="t",
                COEFFICIENT=1,
                CONSTNAME="SAP_TO",
                FLAGISBASEUNIT="N",
                REMARK="ton unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
        public java.Object TON
            <<DD_Profile::GLO_UNITCNVSIMPLE (
                UNITNAME="TON",
                BASEDONUNITNAME="t",
                COEFFICIENT=1,
                CONSTNAME="SAP_TON",
                FLAGISBASEUNIT="N",
                REMARK="ton unit upper case name used by SAP",
                SYSTEM="SAPMD"
            ) >>;
    }

    public class LAGERZONE2ORT
    {
    }

    public class VLEREIGNISGRUNDPRJ
    {
        public java.Object ERPIntegration
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="ERPIntegration",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPStorLocChange
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="ERPStorLocChange",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object PO4ELABORATION
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="PO4ELABORATION",
                SYSTEM="SAP"
            ) >>;
        public java.Object Request4Close
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="Request4Close",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPchanged
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="SAPchanged",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPinterface
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="SAPinterface",
                SYSTEM="SAP"
            ) >>;
        public java.Object UDfromSAP
            <<DD_Profile::VLEREIGNISGRUNDPRJ (
                GRUNDPRJ="UDfromSAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLEREIGNISGRUNDPRJTEXT
    {
        public java.Object ERPIntegration...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="ERPIntegration",
                LNGCODE="en",
                BEMERKUNG="Aenderung von der ERP Integration",
                BESCHREIBUNG="Changed by ERP integration processing",
                DISPLAYTEXT="ERPIntegration",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object ERPStorLocChange...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="ERPStorLocChange",
                LNGCODE="en",
                BESCHREIBUNG="ERP storage location change",
                DISPLAYTEXT="ERP StorLoc change",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object PO4ELABORATION...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="PO4ELABORATION",
                LNGCODE="en",
                BEMERKUNG="send PO to OD for elaboration",
                BESCHREIBUNG="send PO for elaboration toOD",
                DISPLAYTEXT="PO4Elaboration",
                SYSTEM="SAP"
            ) >>;
        public java.Object Request4Close...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="Request4Close",
                LNGCODE="en",
                BESCHREIBUNG="SAP Request for closing  a PO",
                DISPLAYTEXT="Request for closing",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPchanged...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="SAPchanged",
                LNGCODE="en",
                BEMERKUNG="changed by SAP system download",
                BESCHREIBUNG="changed by SAP system download",
                DISPLAYTEXT="SAP has changed",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPinterface...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="SAPinterface",
                LNGCODE="en",
                BEMERKUNG="changed by SAP interface",
                BESCHREIBUNG="changed by SAP interface",
                DISPLAYTEXT="SAPinterface",
                SYSTEM="SAP"
            ) >>;
        public java.Object UDfromSAP...en
            <<DD_Profile::VLEREIGNISGRUNDPRJTEXT (
                GRUNDPRJ="UDfromSAP",
                LNGCODE="en",
                BEMERKUNG="changed by SAP UD download",
                BESCHREIBUNG="usage decision downloaded by SAP",
                DISPLAYTEXT="UD from SAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERMANDANT
    {
        public java.Object SAP
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="SAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERMANDANTTEXT
    {
        public java.Object SAP...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="SAP",
                LNGCODE="en",
                BESCHREIBUNG="SAP",
                DISPLAYTEXT="SAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERTYP
    {
        public java.Object CustRetExt
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="CustRetExt",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="N",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULABWERT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="N",
                KZZULSCHROTT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object CustRetOwn
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="CustRetOwn",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="N",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULABWERT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                KZZULSCHROTT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object P2PwaitSAP
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="P2PwaitSAP",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$Alloc
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAP Alloc",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$block
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAP block",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$er$0020$H
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAP er H",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$error
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAP error",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$F000
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM F000",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$F001
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM F001",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$F002
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM F002",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$F999
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM F999",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$R000
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM R000",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="N",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$R001
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM R001",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAPQM$0020$R002
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SAPQM R002",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object wait4SAPUD
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="wait4SAPUD",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="N",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object waitSAPanw
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="waitSAPanw",
                FEHLERMANDANT="SAP",
                FLAGBLOCKALLOWED="Y",
                FLAGEDITALLOWED="Y",
                FLAGINSERTALLOWED="Y",
                FLAGISRESTRICTED="N",
                FLAGREMOVEALLOWED="Y",
                FLAGSENDTOERP="Y",
                FLAGSETTLEALLOWED="Y",
                FLAGUNBLOCKALLOWED="Y",
                KZAUTOSETTLE="N",
                KZSPERRT="Y",
                KZZULENTSPERR="Y",
                KZZULNACHARBEIT="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
    }

    public class VLFEHLERTYP2VERURSACHER
    {
        public java.Object CustRetExt...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="CustRetExt",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object CustRetOwn...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="CustRetOwn",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object P2PwaitSAP...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="P2PwaitSAP",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$block...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAP block",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$er$0020$H...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAP er H",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$error...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAP error",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F000...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM F000",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F001...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM F001",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F002...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM F002",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F999...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM F999",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R000...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM R000",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R001...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM R001",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R002...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="SAPQM R002",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object wait4SAPUD...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="wait4SAPUD",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object waitSAPanw...SAP
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERTYP="waitSAPanw",
                FEHLERVERURSACHER="SAP",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERTYPTEXT
    {
        public java.Object CustRetExt...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="CustRetExt",
                LNGCODE="en",
                BESCHREIBUNG="Block returned material which stays in the external stock of the customer",
                DISPLAYTEXT="Cust.return ext.cust.stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object CustRetOwn...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="CustRetOwn",
                LNGCODE="en",
                BESCHREIBUNG="Block material returned",
                DISPLAYTEXT="Customer returned material",
                SYSTEM="SAP"
            ) >>;
        public java.Object P2PwaitSAP...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="P2PwaitSAP",
                LNGCODE="en",
                BESCHREIBUNG="plant to plant movement: blocked on waiting for answer from SAP",
                DISPLAYTEXT="P2P waiting for ans. from SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$Alloc...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAP Alloc",
                LNGCODE="en",
                BESCHREIBUNG="SAP - Allocation problem",
                DISPLAYTEXT="SAP Allocation Problem",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$block...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAP block",
                LNGCODE="en",
                BESCHREIBUNG="SAP has blocked material",
                DISPLAYTEXT="SAP has blocked material",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$er$0020$H...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAP er H",
                LNGCODE="en",
                BESCHREIBUNG="SAP er H",
                DISPLAYTEXT="SAP er H",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAP$0020$error...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAP error",
                LNGCODE="en",
                BESCHREIBUNG="blocked on error received from SAP",
                DISPLAYTEXT="SAP error",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F000...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM F000",
                LNGCODE="en",
                BESCHREIBUNG="SAP usage decision: finished material is not OK",
                DISPLAYTEXT="SAP UP: fin. material not OK",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F001...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM F001",
                LNGCODE="en",
                BESCHREIBUNG="waiting for usage decision from SAP for finished material",
                DISPLAYTEXT="wait for UD to fin. material",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F002...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM F002",
                LNGCODE="en",
                BESCHREIBUNG="SAP usage decision: finished material is scrap",
                DISPLAYTEXT="SAP UD: raw material is scrap",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$F999...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM F999",
                LNGCODE="en",
                BESCHREIBUNG="SAP usage decision: finished material is OK",
                DISPLAYTEXT="SAP UP: fin. material OK",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R000...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM R000",
                LNGCODE="en",
                BESCHREIBUNG="SAP usage decision: raw material is not OK",
                DISPLAYTEXT="SAP UP: raw material not OK",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R001...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM R001",
                LNGCODE="en",
                BESCHREIBUNG="waiting for usage decision from SAP for raw material",
                DISPLAYTEXT="wait for UD to raw material",
                SYSTEM="SAP"
            ) >>;
        public java.Object SAPQM$0020$R002...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SAPQM R002",
                LNGCODE="en",
                BESCHREIBUNG="SAP usage decision: raw material is scrap",
                DISPLAYTEXT="SAP UD: raw material is scrap",
                SYSTEM="SAP"
            ) >>;
        public java.Object wait4SAPUD...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="wait4SAPUD",
                LNGCODE="en",
                BESCHREIBUNG="waiting for usage decision from SAP",
                DISPLAYTEXT="wait for SAP UD",
                SYSTEM="SAP"
            ) >>;
        public java.Object waitSAPanw...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="waitSAPanw",
                LNGCODE="en",
                BESCHREIBUNG="waiting for SAP response (answer)",
                DISPLAYTEXT="waiting for SAP response",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERVERURSACHER
    {
        public java.Object SAP
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="SAP",
                FLAGINTERNAL="N",
                FLAGISRESTRICTED="Y",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLFEHLERVERURSACHERTEXT
    {
        public java.Object SAP...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="SAP",
                LNGCODE="en",
                BESCHREIBUNG="defects related to SAP Integration",
                DISPLAYTEXT="SAP Integration",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLGMCODE
    {
        public java.Object $0030$1
            <<DD_Profile::VLGMCODE (
                GMCODE="01",
                ARCHIVDATUM="",
                ERPGMCODE="01",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$2
            <<DD_Profile::VLGMCODE (
                GMCODE="02",
                ARCHIVDATUM="",
                ERPGMCODE="02",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$3
            <<DD_Profile::VLGMCODE (
                GMCODE="03",
                ARCHIVDATUM="",
                ERPGMCODE="03",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$4
            <<DD_Profile::VLGMCODE (
                GMCODE="04",
                ARCHIVDATUM="",
                ERPGMCODE="04",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$5
            <<DD_Profile::VLGMCODE (
                GMCODE="05",
                ARCHIVDATUM="",
                ERPGMCODE="05",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$6
            <<DD_Profile::VLGMCODE (
                GMCODE="06",
                ARCHIVDATUM="",
                ERPGMCODE="06",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$7
            <<DD_Profile::VLGMCODE (
                GMCODE="07",
                ARCHIVDATUM="",
                ERPGMCODE="07",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLGMCODETEXT
    {
        public java.Object $0030$1...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="01",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="goods receipt of material into PSI Stock",
                DISPLAYTEXT="GR Stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$2...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="02",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Goods movements for goods  receipt of material or by product",
                DISPLAYTEXT="goods receipt",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$3...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="03",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Goods movements for goods issue",
                DISPLAYTEXT="goods issue",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$4...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="04",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Transfer postings ",
                DISPLAYTEXT="transfer",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$5...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="05",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Other goods movements",
                DISPLAYTEXT="other",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$6...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="06",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Reversal of goods movements",
                DISPLAYTEXT="reverse GM",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0030$7...en
            <<DD_Profile::VLGMCODETEXT (
                GMCODE="07",
                LNGCODE="en",
                ARCHIVDATUM="",
                BESCHREIBUNG="Subsequent adjustment to a subcontract order",
                DISPLAYTEXT="Adjustm. Subcontract",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLMOVETYPE
    {
        public java.Object $002a$$002a$$002a$
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="***",
                ERPMOVETYPE="***",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object $0031$01
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="101",
                ERPMOVETYPE="101",
                MOVETYPEREVERSE=" ",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0031$02
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="102",
                ERPMOVETYPE="102",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0032$61
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="261",
                ERPMOVETYPE="261",
                MOVETYPEREVERSE=" ",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0032$62
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="262",
                ERPMOVETYPE="262",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$01
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="301",
                ERPMOVETYPE="301",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$02
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="302",
                ERPMOVETYPE="302",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$09
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="309",
                ERPMOVETYPE="309",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$10
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="310",
                ERPMOVETYPE="310",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$11
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="311",
                ERPMOVETYPE="311",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$12
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="312",
                ERPMOVETYPE="312",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$21
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="321",
                ERPMOVETYPE="321",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$22
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="322",
                ERPMOVETYPE="322",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$25
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="325",
                ERPMOVETYPE="325",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$40
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="340",
                ERPMOVETYPE="340",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$43
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="343",
                ERPMOVETYPE="343",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0033$44
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="344",
                ERPMOVETYPE="344",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0034$11
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="411",
                ERPMOVETYPE="411",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0034$12
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="412",
                ERPMOVETYPE="412",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$21
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="521",
                ERPMOVETYPE="521",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$22
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="522",
                ERPMOVETYPE="522",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$31
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="531",
                ERPMOVETYPE="531",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$32
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="532",
                ERPMOVETYPE="532",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$41
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="541",
                ERPMOVETYPE="541",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$42
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="542",
                ERPMOVETYPE="542",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$43
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="543",
                ERPMOVETYPE="543",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$44
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="544",
                ERPMOVETYPE="544",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$45
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="545",
                ERPMOVETYPE="545",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$46
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="546",
                ERPMOVETYPE="546",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$51
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="551",
                ERPMOVETYPE="551",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$52
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="552",
                ERPMOVETYPE="552",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$55
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="555",
                ERPMOVETYPE="555",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0035$56
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="556",
                ERPMOVETYPE="556",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$01
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="601",
                ERPMOVETYPE="601",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$02
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="602",
                ERPMOVETYPE="602",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$31
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="631",
                ERPMOVETYPE="631",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$32
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="632",
                ERPMOVETYPE="632",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$33
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="633",
                ERPMOVETYPE="633",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$34
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="634",
                ERPMOVETYPE="634",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$41
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="641",
                ERPMOVETYPE="641",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$42
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="642",
                ERPMOVETYPE="642",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$43
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="643",
                ERPMOVETYPE="643",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$44
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="644",
                ERPMOVETYPE="644",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$51
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="651",
                ERPMOVETYPE="651",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$52
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="652",
                ERPMOVETYPE="652",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$53
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="653",
                ERPMOVETYPE="653",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$54
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="654",
                ERPMOVETYPE="654",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$55
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="655",
                ERPMOVETYPE="655",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$56
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="656",
                ERPMOVETYPE="656",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$57
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="657",
                ERPMOVETYPE="657",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0036$58
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="658",
                ERPMOVETYPE="658",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0037$01
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="701",
                SYSTEM="SAP"
            ) >>;
        public java.Object $0037$02
            <<DD_Profile::VLMOVETYPE (
                MOVETYPE="702",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLMOVETYPETEXT
    {
        public java.Object en...$002a$$002a$$002a$
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="***",
                BESCHREIBUNG="multiple move types configured in table DDSAP_ACTION2MovetypeRcv",
                DISPLAYTEXT="***",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object en...$0031$01
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="101",
                BESCHREIBUNG="Goods receipt material",
                DISPLAYTEXT="Goods receipt",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0031$02
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="102",
                BESCHREIBUNG="Reverse goods receipt of material",
                DISPLAYTEXT="Rev. goods receipt",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0032$61
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="261",
                BESCHREIBUNG="Goods issue of material consumed",
                DISPLAYTEXT="GI consumption",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0032$62
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="262",
                BESCHREIBUNG="Reverse goods issue of material consumed",
                DISPLAYTEXT="Rev. GI consumption",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$01
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="301",
                BESCHREIBUNG="Transfer posting plant to plant in one step",
                DISPLAYTEXT="Plant to plant",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$02
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="302",
                BESCHREIBUNG="Transfer posting plant to plant in one step",
                DISPLAYTEXT="Rev.plant to plant",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$09
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="309",
                BESCHREIBUNG="Change of ERP material /batch  number ",
                DISPLAYTEXT="MatMaster/Batch change",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$10
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="310",
                BESCHREIBUNG="Revert change of ERP material number ",
                DISPLAYTEXT="Rev. MatMaster/Batch change",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$11
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="311",
                BESCHREIBUNG="Change Storage location in one step",
                DISPLAYTEXT="Stor.Loc. change",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$12
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="312",
                BESCHREIBUNG="Revert  change Storage location in one step",
                DISPLAYTEXT="Rev. Stor.Loc. change",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$21
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="321",
                BESCHREIBUNG="Transfer posting stock in quality inspection - unrestricted use stock",
                DISPLAYTEXT="Transfer quality to free stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$22
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="322",
                BESCHREIBUNG="Reverse transfer posting stock in quality inspection - unre-stricted-use stock",
                DISPLAYTEXT="Rev.transfer quality to free",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$25
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="325",
                BESCHREIBUNG="Transfer posting blocked stock storage location to storage location",
                DISPLAYTEXT="Transfer block stock stor loc",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$40
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="340",
                BESCHREIBUNG="Change of material valuation type ",
                DISPLAYTEXT="Change  valuation type ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$43
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="343",
                BESCHREIBUNG="Transfer posting blocked stock to unrestricted-use stock",
                DISPLAYTEXT="Material unblocked",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0033$44
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="344",
                BESCHREIBUNG="Transfer posting unrestricted use stock to blocked stock",
                DISPLAYTEXT="Material blocked",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0034$11
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="411",
                BESCHREIBUNG="Transfer to special stock",
                DISPLAYTEXT="Special stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0034$12
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="412",
                BESCHREIBUNG="Reverse transfer to special stock ",
                DISPLAYTEXT="Rev. special stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$21
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="521",
                BESCHREIBUNG="Goods receipt without order - unrestricted stock",
                DISPLAYTEXT="Goods receipt w/o order",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$22
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="522",
                BESCHREIBUNG="Reverse goods receipt without order - unrestricted stock",
                DISPLAYTEXT="Rev. goods receipt w/o order",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$31
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="531",
                BESCHREIBUNG="Goods receipt of a by-product to a PO",
                DISPLAYTEXT="GR by-product ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$32
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="532",
                BESCHREIBUNG="Reverse Goods receipt of a by-product to a PO",
                DISPLAYTEXT="Rev. GR by-product ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$41
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="541",
                BESCHREIBUNG="Transfer of unrestricted-use stock to subcontracting stock",
                DISPLAYTEXT="Transfer to subcontract. stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$42
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="542",
                BESCHREIBUNG="Reverse transfer of unrestricted-use stock to subcontracting stock",
                DISPLAYTEXT="Rev. transf. to subcont. stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$43
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="543",
                BESCHREIBUNG="Consumption from subcontracting stock",
                DISPLAYTEXT="Consum. fr. subcontract. stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$44
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="544",
                BESCHREIBUNG="Reverse consumption from subcontracting stock",
                DISPLAYTEXT="Rev. consum. subcontr. stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$45
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="545",
                BESCHREIBUNG="Goods receipt of by-products from subcontracting ",
                DISPLAYTEXT="GR By-Product fr. subcontract.",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$46
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="546",
                BESCHREIBUNG="Reverse goods receipt of by-products from subcontracting ",
                DISPLAYTEXT="Rev.GR by-product fr. subcont.",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$51
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="551",
                BESCHREIBUNG="Scrapping from unrestricted-use stock",
                DISPLAYTEXT="Scrap - unrestricted stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$52
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="552",
                BESCHREIBUNG="Reverse scrapping from unrestricted-use stock",
                DISPLAYTEXT="Rev. scrap - unrestrict. stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$55
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="555",
                BESCHREIBUNG="Scrapping from blocked stock",
                DISPLAYTEXT="Scrap-  blocked stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0035$56
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="556",
                BESCHREIBUNG="Reverse scrapping from blocked stock",
                DISPLAYTEXT="Rev. scrap -  blocked stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$01
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="601",
                BESCHREIBUNG="Goods issue material shipped",
                DISPLAYTEXT="Goods issue shipped",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$02
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="602",
                BESCHREIBUNG="Reverse goods issue on material shipped",
                DISPLAYTEXT="Rev. GI shipped",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$31
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="631",
                BESCHREIBUNG="GoodsIssue from unrestricted-use stock to consignment stock at customer.",
                DISPLAYTEXT="GI to cust.consignment",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$32
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="632",
                BESCHREIBUNG="Reverse GoodsIssue from unrestricted-use stock to consignment stock at customer.",
                DISPLAYTEXT="Rev. GI to cust.consignment",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$33
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="633",
                BESCHREIBUNG="GoodsIssue from unrestricted-use consignment stock at the customer",
                DISPLAYTEXT="GI from cust.consignment",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$34
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="634",
                BESCHREIBUNG="Reverse GoodsIssue from unrestricted-use consignment stock at the customer",
                DISPLAYTEXT="Rev.GI from cust.consignment",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$41
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="641",
                BESCHREIBUNG="Goods issue for a stock transport order (Shipping to another plant)",
                DISPLAYTEXT="GI ship to another Plant",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$42
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="642",
                BESCHREIBUNG="Reverse goods issue for a stock transport order (Shipping to another plant)",
                DISPLAYTEXT="Rev. GI ship to another Plant",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$43
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="643",
                BESCHREIBUNG="Goods issue for a cross-company stock transport order (Shipping)",
                DISPLAYTEXT="GI ship cross company",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$44
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="644",
                BESCHREIBUNG="Reverse goods issue for a cross-company stock transport order (Shipping)",
                DISPLAYTEXT="Rev. GI ship cross company",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$51
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="651",
                BESCHREIBUNG="Returns from customer (Shipping)",
                DISPLAYTEXT="Customer return",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$52
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="652",
                BESCHREIBUNG="Cancel Returns from customer (Shipping)",
                DISPLAYTEXT="Rev. customer return",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$53
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="653",
                BESCHREIBUNG="Returns from customer (Shipping) to unrestricted-use stock",
                DISPLAYTEXT="Customer return unrestricted",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$54
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="654",
                BESCHREIBUNG="Cancel Returns from customer (Shipping) to unrestricted-use stock",
                DISPLAYTEXT="Rev. cust. return unrestr.use",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$55
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="655",
                BESCHREIBUNG="Returns from customer (Shipping) stay in customer stock",
                DISPLAYTEXT="Return in customer stock ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$56
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="656",
                BESCHREIBUNG="Cancel returns from customer (Shipping) stay in customer stock",
                DISPLAYTEXT="Rev. return in customer stock ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$57
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="657",
                BESCHREIBUNG="Returns from customer (Shipping) to blocked stock",
                DISPLAYTEXT="Customer return blocked stock",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0036$58
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="658",
                BESCHREIBUNG="Cancel Returns from customer (Shipping) to blocked stock",
                DISPLAYTEXT="Rev. cust. ret. blocked stock ",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0037$01
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="701",
                BESCHREIBUNG="Inventory differences in unrestricted-use stock",
                DISPLAYTEXT="Inventory differences",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...$0037$02
            <<DD_Profile::VLMOVETYPETEXT (
                LNGCODE="en",
                MOVETYPE="702",
                BESCHREIBUNG="Reverse inventory differences in unrestricted-use stock",
                DISPLAYTEXT="Rev. inventory differences",
                SYSTEM="SAP"
            ) >>;
    }

    public class VLORDERISSUETYPE
    {
        public java.Object ERP$0020$POTmplMissing
            <<DD_Profile::VLORDERISSUETYPE (
                ORDERISSUETYPE="ERP POTmplMissing",
                FLAGISBLOCKING="Y",
                FLAGISVALID4FAU="N",
                FLAGISVALID4TAP="Y",
                FLAGISVALID4TAUP="Y",
                SYSTEM="ERPMD",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$No$0020$Transform
            <<DD_Profile::VLORDERISSUETYPE (
                ORDERISSUETYPE="SAP No Transform",
                FLAGISBLOCKING="Y",
                FLAGISVALID4FAU="Y",
                FLAGISVALID4TAP="N",
                FLAGISVALID4TAUP="N",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$Receive4ClosePO
            <<DD_Profile::VLORDERISSUETYPE (
                ORDERISSUETYPE="SAP Receive4ClosePO",
                FLAGISBLOCKING="Y",
                FLAGISVALID4FAU="Y",
                FLAGISVALID4TAP="N",
                FLAGISVALID4TAUP="N",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$block
            <<DD_Profile::VLORDERISSUETYPE (
                ORDERISSUETYPE="SAP block",
                FLAGISBLOCKING="Y",
                FLAGISVALID4FAU="Y",
                FLAGISVALID4TAP="Y",
                FLAGISVALID4TAUP="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
        public java.Object SAP$0020$error
            <<DD_Profile::VLORDERISSUETYPE (
                ORDERISSUETYPE="SAP error",
                FLAGISBLOCKING="Y",
                FLAGISVALID4FAU="Y",
                FLAGISVALID4TAP="Y",
                FLAGISVALID4TAUP="Y",
                SYSTEM="SAP",
                SYS_KZ="A"
            ) >>;
    }

    public class VLORDERISSUETYPETEXT
    {
        public java.Object de...ERP$0020$POTmplMissing
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="de",
                ORDERISSUETYPE="ERP POTmplMissing",
                DESCRIPTION="PO Template fehlt für die Kundenauftragsunterposition",
                DISPLAYTEXT="PO Template fehlt",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object en...ERP$0020$POTmplMissing
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="en",
                ORDERISSUETYPE="ERP POTmplMissing",
                DESCRIPTION="PO Template is missing for the sales order item position ",
                DISPLAYTEXT="Missing PO template",
                SYSTEM="ERPMD"
            ) >>;
        public java.Object de...SAP$0020$No$0020$Transform
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="de",
                ORDERISSUETYPE="SAP No Transform",
                DESCRIPTION="Umwamdlung des Planauftrags in Produktionsauftrag abgelehnt von SAP",
                DISPLAYTEXT="SAP: Kein Planauftr- FertAuftr",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...SAP$0020$No$0020$Transform
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="en",
                ORDERISSUETYPE="SAP No Transform",
                DESCRIPTION="SAP rejects plan order transform to production order",
                DISPLAYTEXT="SAP No PlanPO transform to PO",
                SYSTEM="SAP"
            ) >>;
        public java.Object de...SAP$0020$Receive4ClosePO
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="de",
                ORDERISSUETYPE="SAP Receive4ClosePO",
                DESCRIPTION="Auftrag schliessen von SAP empfangen - Prüfen ob Auftrag geschlossen werden kann",
                DISPLAYTEXT="SAP meldet Auftrag Schliessen",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...SAP$0020$Receive4ClosePO
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="en",
                ORDERISSUETYPE="SAP Receive4ClosePO",
                DESCRIPTION="Order Close sent by SAP - Check if Order could be closed",
                DISPLAYTEXT="SAP Receive4Close",
                SYSTEM="SAP"
            ) >>;
        public java.Object de...SAP$0020$block
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="de",
                ORDERISSUETYPE="SAP block",
                DESCRIPTION="der Auftrag wurde von SAP gesperrt",
                DISPLAYTEXT="gesperrt von SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...SAP$0020$block
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="en",
                ORDERISSUETYPE="SAP block",
                DESCRIPTION="SAP has blocked order",
                DISPLAYTEXT="SAP has blocked ",
                SYSTEM="SAP"
            ) >>;
        public java.Object de...SAP$0020$error
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="de",
                ORDERISSUETYPE="SAP error",
                DESCRIPTION="Sperre infolge Fehlermeldung von SAP",
                DISPLAYTEXT="SAP meldet Fehler",
                SYSTEM="SAP"
            ) >>;
        public java.Object en...SAP$0020$error
            <<DD_Profile::VLORDERISSUETYPETEXT (
                LNGCODE="en",
                ORDERISSUETYPE="SAP error",
                DESCRIPTION="blocked on error received from SAP",
                DISPLAYTEXT="SAP notify error",
                SYSTEM="SAP"
            ) >>;
    }
}
