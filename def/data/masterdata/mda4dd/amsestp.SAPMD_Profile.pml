import PJF_Java_Typesystem::java.lang::*;
import PJF_Java_Typesystem::java.sql::*;
import PJF_Java_Typesystem::java.math::*;
import PJF_Java_Typesystem::*;

model DD_Profile
{
    public stereotype AlternateKey for Property
    {
    }

    public stereotype Blob for Property
    {
    }

    public stereotype Clob for Property
    {
    }

    public stereotype ERP_MATERIALGROUP
        <<PlainExport (
            where="SYSTEM NOT IN (\'XX\')",
            orderBy="ERPMATERIALGROUPID"
        ) >>
        <<SqlOrder (
            order=285
        ) >>
    {
        public String ERPMATERIALGROUPID
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public Date DTARCHIVED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGAMOUNTTRACKED;
        public String FLAGBATCHTRACKED;
        public String SUBTYPE;
        public String SYSTEM;
        public String TYP;
        public BigDecimal UPDATECOUNTER;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype ERP_STORAGE
        <<PlainExport (
            where="SYSTEM NOT IN (\'XX\')",
            orderBy="ERPPLANT,ERPSTORLOC"
        ) >>
        <<SqlOrder (
            order=310
        ) >>
    {
        public String ERPPLANT
            <<PrimaryKey>>;
        public String ERPSTORLOC
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public Date DTARCHIVED;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String LAGERZONEBEZ;
        public String LZONETYP;
        public String STORLOCUSAGE;
        public String SYSTEM;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype ERP_WORKCENTER
        <<PlainExport (
            where="SYSTEM NOT IN (\'XX\')",
            orderBy="ERPWERK,ERPWORKCENTERID"
        ) >>
        <<SqlOrder (
            order=300
        ) >>
    {
        public String ERPWERK
            <<PrimaryKey>>;
        public String ERPWORKCENTERID
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String AGTYPDEFAULT;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public BigDecimal ORDERTOPO;
        public String PONAME;
        public String REMARK;
        public String SYSTEM;
        public String WCUSAGE;
    }

    public stereotype ForeignKey for Property
    {
        String refTable;
        String refColumn;
    }

    public stereotype GLO_CLASSIFICATION
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="CATEGORYNAME,KEY"
        ) >>
        <<SqlOrder (
            order=290
        ) >>
    {
        public String CATEGORYNAME
            <<PrimaryKey>>;
        public String KEY
            <<PrimaryKey>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public BigDecimal POS;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_ENV
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,NAME"
        ) >>
        <<SqlOrder (
            order=70
        ) >>
    {
        public BigDecimal GLOENVID
            <<Ignore>>;
        public String NAME
            <<AlternateKey>>;
        public String PROCNAME
            <<AlternateKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
        public String VALUE;
    }

    public stereotype GLO_GENDMLCONF
        <<PlainExport (
            where="modulename IN (\'SAPMD\',\'SAPMDPRJ\')",
            orderBy="modulename,ordernotab"
        ) >>
        <<SqlOrder (
            order=999
        ) >>
    {
        public String MODULENAME
            <<PrimaryKey>>;
        public BigDecimal ORDERNOTAB
            <<PrimaryKey>>;
        public String DISABLECONSTRAINTS;
        public String DOCOMMIT;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FILENAMESUFFIX;
        public String OMITCOLUMNLIST;
        public String ORDERCOND;
        public String TABLENAME;
        public String USEALTERNATIVEKEY;
        public String USERID
            <<Ignore>>;
        public String UTFCOLUMNLIST;
        public String WHERECOND;
    }

    public stereotype GLO_IPCDISP
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,IPCCODE"
        ) >>
        <<SqlOrder (
            order=80
        ) >>
    {
        public String IPCCODE
            <<PrimaryKey>>;
        public String PROCNAME
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String ERRORHANDLER;
        public String HANDLER;
        public String ISACTIVE;
        public BigDecimal RETRYCOUNTMAX;
        public String SYSTEM;
        public String USERCOMMENT;
        public String USERID
            <<Ignore>>;
    }

    public stereotype GLO_LOGCONF
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,LOGTYPE,LOGNAME"
        ) >>
        <<SqlOrder (
            order=100
        ) >>
    {
        public String LOGNAME
            <<PrimaryKey>>;
        public String LOGTYPE
            <<PrimaryKey>>;
        public String PROCNAME
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String LOGFILE4USER;
        public BigDecimal LOGLEVEL;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
    }

    public stereotype GLO_MSG
        <<PlainExport (
            where="SYSTEM IN (\'ERP\', \'SAP\')",
            orderBy="SYSTEM,MSGID"
        ) >>
        <<SqlOrder (
            order=10
        ) >>
    {
        public BigDecimal MSGID
            <<PrimaryKey>>;
        public String SYSTEM
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String GLOSYSTEM;
        public String KIND;
        public String LOG;
        public String MSGCLID;
        public String MSGNAME;
        public BigDecimal ORAERR
            <<Ignore>>;
        public String ORAERRFIXED;
        public String PARAMETER;
        public String PKGNAME;
        public BigDecimal PRIORITY;
        public String SEND;
        public String TYPE;
        public String USERID
            <<Ignore>>;
    }

    public stereotype GLO_MSGTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERP\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="SYSTEM,MSGID,LNGCODE"
        ) >>
        <<SqlOrder (
            order=20
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public BigDecimal MSGID
            <<PrimaryKey>>;
        public String SYSTEM
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String EXPL;
        public String GLOSYSTEM;
        public String TEXT;
        public String USERID
            <<Ignore>>;
    }

    public stereotype GLO_PARAMETER
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="BEZUG,PARAMETERBEZ"
        ) >>
        <<SqlOrder (
            order=45
        ) >>
    {
        public String BEZUG
            <<PrimaryKey>>;
        public String PARAMETERBEZ
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
        public Date WERTDATE;
        public BigDecimal WERTNUMBER;
        public String WERTSTRING;
    }

    public stereotype GLO_PARDEF
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PARAMETERBEZ,PARTHEMATYP"
        ) >>
        <<SqlOrder (
            order=35
        ) >>
    {
        public String PARAMETERBEZ
            <<PrimaryKey>>;
        public String DATENTYP;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String EINHEIT;
        public String PARTHEMATYP;
        public String PKGNAME;
        public BigDecimal POS;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
        public String WERTAUSWAHL;
    }

    public stereotype GLO_PARDEFTEXT
        <<PlainExport (
            where="PARAMETERBEZ IN (SELECT PARAMETERBEZ FROM GLO_PARDEF WHERE SYSTEM IN (\'ERPMD\', \'SAP\')) AND LNGCODE IN (\'en\')",
            orderBy="PARAMETERBEZ,LNGCODE"
        ) >>
        <<SqlOrder (
            order=36
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String PARAMETERBEZ
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String SYSTEM;
        public String TEXT;
    }

    public stereotype GLO_PARTHEMA
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PARTHEMATYP"
        ) >>
        <<SqlOrder (
            order=30
        ) >>
    {
        public String PARTHEMATYP
            <<PrimaryKey>>;
        public String SYSTEM;
    }

    public stereotype GLO_PARTHEMATEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="PARTHEMATYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=31
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String PARTHEMATYP
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String SYSTEM;
        public String TEXT;
    }

    public stereotype GLO_PARWERT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PARAMETERBEZ,POS"
        ) >>
        <<SqlOrder (
            order=40
        ) >>
    {
        public String PARAMETERBEZ
            <<PrimaryKey>>;
        public BigDecimal POS
            <<PrimaryKey>>;
        public String SYSTEM;
        public Date WERTDATE;
        public BigDecimal WERTNUMBER;
        public String WERTSTRING;
    }

    public stereotype GLO_PARWERTTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="PARAMETERBEZ,POS,LNGCODE"
        ) >>
        <<SqlOrder (
            order=41
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String PARAMETERBEZ
            <<PrimaryKey>>;
        public BigDecimal POS
            <<PrimaryKey>>;
        public String SYSTEM;
        public String TEXT;
    }

    public stereotype GLO_SYSTEM
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\',\'ERP\',\'SAP\',\'SAPMD\')",
            orderBy="SYSTEM"
        ) >>
        <<SqlOrder (
            order=5
        ) >>
    {
        public String SYSTEM
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String USERID
            <<Ignore>>;
    }

    public stereotype GLO_TLGDISP
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,SENDER,TLGID"
        ) >>
        <<SqlOrder (
            order=90
        ) >>
    {
        public String PROCNAME
            <<PrimaryKey>>;
        public String SENDER
            <<PrimaryKey>>;
        public String TLGID
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String ERRORHANDLER;
        public String HANDLER;
        public String ISACTIVE;
        public String SYSTEM;
        public String USERCOMMENT;
        public String USERID
            <<Ignore>>;
        public BigDecimal RETRYCOUNTMAX;
        public BigDecimal RETRYSLEEP;
    }

    public stereotype GLO_UNITCNVSIMPLE
        <<PlainExport (
            where="SYSTEM=\'SAPMD\'",
            orderBy="UNITNAME",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=180
        ) >>
    {
        public String UNITNAME
            <<PrimaryKey>>;
        public String BASEDONUNITNAME;
        public BigDecimal COEFFICIENT;
        public String CONSTNAME;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGISBASEUNIT;
        public String REMARK;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
    }

    public stereotype Ignore for Property
    {
    }

    public stereotype LAGERZONE2ORT
        <<PlainExport (
            where="System=\'SAPMD\'",
            orderBy="LagerZoneBez,FeldBez,ReiheBez,PlatzBez,LageNr"
        ) >>
        <<SqlOrder (
            order=720
        ) >>
    {
        public BigDecimal ID
            <<Ignore>>;
        public String FELDBEZ
            <<PrimaryKey>>;
        public String REIHEBEZ
            <<PrimaryKey>>;
        public String PLATZBEZ
            <<PrimaryKey>>;
        public BigDecimal LAGENR
            <<PrimaryKey>>;
        public String LAGERZONEBEZ
            <<PrimaryKey>>;
        public String ERSTELLER
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date AENDDATUM
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype PlainExport for Clazz
    {
        String tableName;
        String where;
        String orderBy;
        Boolean disableConstraints;
    }

    public stereotype PrimaryKey for Property
    {
        String sequenceName;
    }

    public stereotype SqlOrder for Clazz
    {
        int order;
    }

    public stereotype TableReference for Class
    {
        String columns;
        String refColumns;
    }

    public stereotype Trim for Property
    {
    }

    public stereotype VLEREIGNISGRUNDPRJ
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="GRUNDPRJ"
        ) >>
        <<SqlOrder (
            order=160
        ) >>
    {
        public String GRUNDPRJ
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLEREIGNISGRUNDPRJTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')  AND LNGCODE IN (\'en\')",
            orderBy="GRUNDPRJ,LNGCODE"
        ) >>
        <<SqlOrder (
            order=170
        ) >>
    {
        public String GRUNDPRJ
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BEMERKUNG;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERMANDANT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERMANDANT"
        ) >>
        <<SqlOrder (
            order=105
        ) >>
    {
        public String FEHLERMANDANT
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLFEHLERMANDANTTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="FEHLERMANDANT,LNGCODE"
        ) >>
        <<SqlOrder (
            order=107
        ) >>
    {
        public String FEHLERMANDANT
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERTYP
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERTYP"
        ) >>
        <<SqlOrder (
            order=130
        ) >>
    {
        public String FEHLERTYP
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String APPEARANCECODEGROUP;
        public String APPEARANCECODE;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String ERPCATALOG;
        public String ERPCODE;
        public String ERPCODEGROUP;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FEHLERAUSPRAEGUNG;
        public String FEHLERMANDANT;
        public String FLAGBLOCKALLOWED;
        public String FLAGEDITALLOWED;
        public String FLAGINSERTALLOWED;
        public String FLAGISRESTRICTED;
        public String FLAGREMOVEALLOWED;
        public String FLAGSENDTOERP;
        public String FLAGSETTLEALLOWED;
        public String FLAGUNBLOCKALLOWED;
        public String KZAUTOSETTLE;
        public String KZSPERRT;
        public String KZZULABWERT;
        public String KZZULENTSPERR;
        public String KZZULNACHARBEIT;
        public String KZZULSCHROTT;
        public String SYSTEM;
        public String SYS_KZ;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String XFLAGAUTOMATIC;
        public String XFLAGCAS;
        public String XSITE;
        public String XL2CODE;
    }

    public stereotype VLFEHLERTYP2VERURSACHER
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERVERURSACHER,FEHLERTYP"
        ) >>
        <<SqlOrder (
            order=150
        ) >>
    {
        public String FEHLERTYP
            <<PrimaryKey>>;
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLFEHLERTYPTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="FEHLERTYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=140
        ) >>
    {
        public String FEHLERTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERVERURSACHER
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERVERURSACHER"
        ) >>
        <<SqlOrder (
            order=110
        ) >>
    {
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGINTERNAL;
        public String FLAGISRESTRICTED;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLFEHLERVERURSACHERTEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="FEHLERVERURSACHER,LNGCODE"
        ) >>
        <<SqlOrder (
            order=120
        ) >>
    {
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLGMCODE
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="GMCODE",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=250
        ) >>
    {
        public String GMCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM;
        public String ERPGMCODE;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLGMCODETEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="GMCODE,LNGCODE",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=260
        ) >>
    {
        public String GMCODE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLMOVETYPE
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="MOVETYPE,DIRECTION",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=270
        ) >>
    {
        public String MOVETYPE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DIRECTION;
        public String ERPMOVETYPE;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String GMCODE;
        public String MOVETYPEREVERSE;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLMOVETYPETEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="MOVETYPE,LNGCODE",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=280
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String MOVETYPE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype VLORDERISSUETYPE
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="ORDERISSUETYPE"
        ) >>
        <<SqlOrder (
            order=320
        ) >>
    {
        public String ORDERISSUETYPE
            <<PrimaryKey>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGISBLOCKING;
        public String FLAGISVALID4FAU;
        public String FLAGISVALID4TAP;
        public String FLAGISVALID4TAUP;
        public String SYSTEM;
        public String SYS_KZ;
        public BigDecimal UPDCOUNTER
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype VLORDERISSUETYPETEXT
        <<PlainExport (
            where="SYSTEM IN (\'ERPMD\', \'SAP\')",
            orderBy="ORDERISSUETYPE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=330
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String ORDERISSUETYPE
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date DTARCHIVED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String SYSTEM;
        public BigDecimal UPDCOUNTER
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype Virtual for Property
    {
        String refColumn;
        Stereotype refStereotype;
    }
}
