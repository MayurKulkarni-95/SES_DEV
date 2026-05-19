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

    public stereotype DDGUI_ATTR
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJNAME IN (SELECT OBJNAME FROM DD_OBJ WHERE DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJTYPE NOT IN (\'TABLE\',\'VIEW\'))",
            orderBy="objname,attrname"
        ) >>
        <<SqlOrder (
            order=100
        ) >>
    {
        public String ATTRNAME
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String APPEARRULE;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String CARELATIONOBJNAME;
        public String DDSYSTEM;
        public String DEFAULTFILTEROPERATOR;
        public BigDecimal DISPLAYROWSNO;
        public BigDecimal EDITORDER;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public BigDecimal FILTERORDER;
        public String FLAGCASESENSITIVEINFILTER;
        public String FLAGEXPORTABLE;
        public String FLAGINEDIT;
        public String FLAGINFILTER;
        public String FLAGINLIST;
        public String FLAGINSELECTION;
        public String FLAGISCAVALUE;
        public String FLAGISCHECKBOX;
        public String FLAGISSECRETEDITABLE;
        public String FLAGISSERVERUNSORTABLE;
        public String FLAGISVISIBLE;
        public String FLAGUNITVISIBLEINGUI;
        public String FLAGUSERANGEFILTER;
        public String FLAGUSEWILDECARDSINFILTER;
        public String FOREIGNKEY;
        public String GOTOIDEN;
        public String ISEDITABLE;
        public BigDecimal LISTORDER;
        public String LOVCLASSNAME;
        public BigDecimal POSX;
        public BigDecimal POSY;
        public String SORTFUNCTION;
        public String TEXTALIGNMENT;
        public String WIDGETPARAMS;
        public String WIDGETTYPE;
    }

    public stereotype DDSAP_ACTION
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTIONGROUP, ACTION",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=210
        ) >>
    {
        public String ACTION
            <<PrimaryKey>>;
        public String ACTION4MAPPING;
        public String ACTIONGROUP;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String CONSTANTNAME;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGBLOCKMAT;
        public String FLAGERPEMAILSEND;
        public String FLAGISACTIVE;
        public String FLAGISARCHIVED;
        public String FLAGISCONTAINER;
        public String GENPACKNAME;
        public String GENPACKNAMEVERIFY;
        public String GMCODE;
        public String IND4CANCELOPEVENT;
        public String MOVETYPE;
        public String REVERSEACTION;
        public String STOCKOWNER;
        public String TCQNAME;
        public String TLGKIND;
        public String TLGNAME;
    }

    public stereotype DDSAP_ACTION2MOVETYPERCV
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTION, MOVETYPE",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=260
        ) >>
    {
        public String ACTION
            <<PrimaryKey>>;
        public String MOVETYPE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public Date DTARCHIVED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGISACTIVE;
        public String REMARK;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype DDSAP_ACTIONCONTAINER
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTIONCONTAINER,ORDERNO",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=220
        ) >>
    {
        public String ACTIONCONTAINER
            <<PrimaryKey>>;
        public BigDecimal ORDERNO
            <<PrimaryKey>>;
        public String ACTION;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String REMARK;
    }

    public stereotype DDSAP_ATTR
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="OBJNAME,ATTRNAME"
        ) >>
        <<SqlOrder (
            order=240
        ) >>
    {
        public String ATTRNAME
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public String ACTION;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String ATTRNAMEREF;
        public BigDecimal DATALENABS;
        public BigDecimal DATALENNUM;
        public BigDecimal DATALENPRECISION;
        public String DATAUNIT;
        public String DDATTRNAME;
        public String DDATTROBJNAME;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DOMAINNAME;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public BigDecimal FACTOR;
        public String FLAGISACTIVE;
        public String FLAGISMANDATORY;
        public String FLAGISPROTECTED;
        public String FLAGISRESTRICTED;
        public String FLAGMULTIPLEATTR;
        public String FLAGPOLCOMPARE;
        public String FLAGPOLMERGE;
        public String FLAGVALUECHECKRECEIVE;
        public String OBJNAMEREF;
        public String OPERATION;
        public String PACKNAME;
        public String REMARK;
        public String RULECONVERSION;
        public String RULEFORMAT;
        public String RULESTORAGE;
        public String RULEVALUECHECK;
        public String SAPATTRTYPE;
        public String SAPNAME;
        public String SAPNAMEBASE;
        public BigDecimal SEQPROCESSING;
        public String VALUE;
        public String FLAGKEEPNULLONNUMERICVALUE;
        public String FLAGAPPLYFORMAT2COLUMNONLY;
    }

    public stereotype DDSAP_CFG
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTION,SRCTBLNAME,SRCCOLNAME,DESTTBLNAME,DESTCOLNAME,GENORDERNO"
        ) >>
        <<SqlOrder (
            order=250
        ) >>
    {
        public BigDecimal SAPCFGID
            <<Ignore>>;
        public String ACTION
            <<AlternateKey>>;
        public String DDSYSTEM
            <<AlternateKey>>;
        public String DESTCOLNAME
            <<AlternateKey>>;
        public String DESTTBLNAME
            <<AlternateKey>>;
        public BigDecimal GENORDERNO
            <<AlternateKey>>;
        public String SRCCOLNAME
            <<AlternateKey>>;
        public String SRCTBLNAME
            <<AlternateKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String CLAUSE;
        public String CONDITIONVERIFY;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISACTIVE4MAPPING;
        public String FLAGISCLAUSEONLY;
        public String FLAGISVERIFY;
        public String FLAGPOLCOMPARE;
        public String FLAGPOLMERGE;
        public String PRECONDITION;
        public String REMARK;
    }

    public stereotype DDSAP_CFG2TLG
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="TLGNAME,TLGKIND",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=190
        ) >>
    {
        public String DDSYSTEM
            <<PrimaryKey>>;
        public String TLGNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BUSINESSPKGNAME;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISACTIVE;
        public String HANDLERPKGNAME;
        public String MODEERPEMAILSSEND;
        public String PROCESSNAME;
        public String PROCESSTYPE;
        public String REMARK;
        public String TCQNAME;
        public String TLGKIND;
    }

    public stereotype DDSAP_CFGDEF
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTION,TBLUSAGE,TBLNAME"
        ) >>
        <<SqlOrder (
            order=230
        ) >>
    {
        public String ACTION
            <<PrimaryKey>>;
        public String TBLNAME
            <<PrimaryKey>>;
        public String TBLUSAGE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISACTIVE;
        public BigDecimal GENORDERNO;
        public String REMARK;
    }

    public stereotype DDSAP_CFGTLG2TBL
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="TLGNAME,TBLNAME,TLGKIND"
        ) >>
        <<SqlOrder (
            order=200
        ) >>
    {
        public String TBLNAME
            <<PrimaryKey>>;
        public String TLGKIND
            <<PrimaryKey>>;
        public String TLGNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String BUSINESSPACKNAME;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String SAPTLGNAME;
        public String TCQNAME;
        public String TCQNAMEANSWER;
    }

    public stereotype DDSAP_SIBBDEF
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="DDSYSTEM,SIBBDEFNAME,DEFTYPE"
        ) >>
        <<SqlOrder (
            order=180
        ) >>
    {
        public String DDSYSTEM
            <<PrimaryKey>>;
        public String SIBBDEFNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DEFTYPE;
        public String DEFVALUE;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGGEN2DB;
        public String GENKIND;
        public String REMARK;
        public String SIBBGENERATOR;
        public String SQLSPOOLFOLDER;
    }

    public stereotype DDSAP_VLACTIONGROUP
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="ACTIONGROUP"
        ) >>
        <<SqlOrder (
            order=160
        ) >>
    {
        public String ACTIONGROUP
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DDSAP_VLATTRCONTROLTYPE
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'XX\')",
            orderBy="SAPATTRTYPE"
        ) >>
        <<SqlOrder (
            order=150
        ) >>
    {
        public String SAPATTRTYPE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DDSAP_VLRULEDEF
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'OD\', \'XX\')",
            orderBy="FLAGISBASEDEF DESC, RULENAME"
        ) >>
        <<SqlOrder (
            order=170
        ) >>
    {
        public String RULENAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISACTIVE;
        public String FLAGISBASEDEF;
        public String RULEDEF;
    }

    public stereotype DD_ATTR
        <<PlainExport (
            where="(DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJNAME NOT IN (SELECT OBJNAME FROM DD_OBJ WHERE DDSYSTEM=\'SAP\' AND OBJTYPE IN (\'TABLE\',\'VIEW\'))) START WITH OBJNAMEREF IS NULL CONNECT BY PRIOR OBJNAME = OBJNAMEREF AND PRIOR ATTRNAME = ATTRNAMEREF",
            orderBy="LEVEL,OBJNAME,ATTRNAME"
        ) >>
        <<SqlOrder (
            order=80
        ) >>
        <<TableReference (
            columns="OBJNAMEREF, ATTRNAMEREF",
            refColumns="OBJNAME, ATTRNAME"
        ) >>
    {
        public String ATTRNAME
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public BigDecimal APSATTRID;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String ATTRNAMEREF;
        public String ATTRSOURCE;
        public String COLNAME;
        public BigDecimal DATALENABS;
        public BigDecimal DATALENNUM;
        public BigDecimal DATALENPRECISION;
        public String DATATYPE;
        public String DATAUNIT;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYFORMAT;
        public String DISPLAYFORMATKIND;
        public BigDecimal DISPLAYLEN;
        public String DISPLAYUNIT;
        public String DOMAINNAME;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FACTORYMODELID;
        public String FILTERTERM4CHOICE;
        public String FLAGISACTIVE;
        public String FLAGISALTERNATEPK;
        public String FLAGISCUSTOMIZED;
        public String FLAGISDISPLAYTEXT;
        public String FLAGISOWNERRELATION;
        public String FLAGISPK;
        public String FLAGISREQUIRED;
        public String FLAGISRESTRICTED;
        public String FLAGISVERSION;
        public String GENERATEDKIND;
        public String HIBXMLFRAGMENT;
        public String JOINTABLE;
        public String OBJNAMEREF;
        public String PARAMSRCID;
        public String PARAMTGTID;
        public String RELATIONKIND;
        public String RELATIONOBJNAME;
        public String SEARCHWORDS;
        public String SEQUENCE4ID;
        public String SORTCLAUSE4CHOICE;
        public String VALUEDEFAULT;
        public BigDecimal VALUEMAX;
        public BigDecimal VALUEMIN;
        public String OLDREF;
    }

    public stereotype DD_ATTRTEXT
        <<PlainExport (
            where="(DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJNAME NOT IN (SELECT OBJNAME FROM DD_OBJ WHERE DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')  AND OBJTYPE IN (\'TABLE\',\'VIEW\'))) AND LNGCODE IN (\'en\')",
            orderBy="OBJNAME,ATTRNAME,LNGCODE"
        ) >>
        <<SqlOrder (
            order=90
        ) >>
    {
        public String ATTRNAME
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DISPLAYHINT;
        public String DISPLAYNAMELONG;
        public String DISPLAYNAMESHORT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DD_DOMAIN
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')"
        ) >>
        <<SqlOrder (
            order=50
        ) >>
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public BigDecimal DATALENABS;
        public BigDecimal DATALENNUM;
        public BigDecimal DATALENPRECISION;
        public String DATATYPE;
        public String DATAUNIT;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYFORMAT;
        public String DISPLAYFORMATKIND;
        public BigDecimal DISPLAYLEN;
        public String DISPLAYUNIT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISCUSTOMIZED;
        public String VALUEDEFAULT;
        public BigDecimal VALUEMAX;
        public BigDecimal VALUEMIN;
        public String VLCOLDISPLAYTEXT;
        public String VLCOLKEY;
        public String VLTABLENAME;
        public String VLWHERECONDITION;
    }

    public stereotype DD_MAPPING
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP-GUI\')",
            orderBy="MAPPINGNAME, DDSYSTEM"
        ) >>
        <<SqlOrder (
            order=120
        ) >>
    {
        public String MAPPINGNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String DDSYSTEM;
        public String DEFOBJNAME;
        public String DESCRIPTION;
        public String DIRECTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGGENONTHEFLY;
        public String FLAGGENSTATIC;
        public String MAPPINGNAMEREF;
        public BigDecimal PKGIDGENSTATIC
            <<Ignore>>;
    }

    public stereotype DD_MAPPINGCTXDEF
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'ERP-GUI\')",
            orderBy="VARIABLENAME"
        ) >>
        <<SqlOrder (
            order=110
        ) >>
    {
        public String VARIABLENAME
            <<PrimaryKey>>;
        public String DDATTRNAMEREF;
        public String DDOBJNAMEREF;
        public String DDRELATIONKIND;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String INITSTATEMENT;
        public String TYPENAME;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype DD_MAPPINGRULE
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP-GUI\')",
            orderBy="MAPPINGNAME, DSTBLOCK, DSTBLOCKSEQNO, DSTOBJNAME, DSTATTRIBUTE, SRCOBJNAME, SRCATTRIBUTE"
        ) >>
        <<SqlOrder (
            order=130
        ) >>
    {
        public BigDecimal RULEID
            <<Ignore>>;
        public String RULEGUID
            <<AlternateKey>>;
        public String ADJUSTDSTLOOPPATH;
        public String ADJUSTSRCLOOPPATH;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String DDSYSTEM;
        public String DSTATTRIBUTE;
        public String DSTBLOCK;
        public BigDecimal DSTBLOCKSEQNO;
        public String DSTOBJNAME;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGACTIVE;
        public String FLAGADJUSTDSTLOOP;
        public String FLAGADJUSTSRCLOOP;
        public String FLAGATTRIBUTE2ROW;
        public String FLAGRULECHILD;
        public String FLAGRULECHILDREN;
        public String MAPPINGNAME;
        public BigDecimal OLDRULEID
            <<Ignore>>;
        public String REFMAPPINGNAME;
        public String RULECOMMENT;
        public String RULECONDITION;
        public String RULECONDITION4LOOP;
        public String SRCATTRIBUTE;
        public String SRCCONSTANT;
        public String SRCCONSTANT2ROW;
        public String SRCOBJNAME;
    }

    public stereotype DD_MAPPINGRULE2RULE
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP-GUI\')",
            orderBy="RULEID, CHILDRULEID"
        ) >>
        <<SqlOrder (
            order=140
        ) >>
    {
        public BigDecimal CHILDRULEID
            <<PrimaryKey>>;
        public BigDecimal RULEID
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public String CHILDRULEGUID;
        public String DDSYSTEM;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String RULEGUID;
    }

    public stereotype DD_OBJ
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') START WITH OBJNAMEREF IS NULL CONNECT BY PRIOR OBJNAME = OBJNAMEREF",
            orderBy="LEVEL,OBJNAME"
        ) >>
        <<SqlOrder (
            order=30
        ) >>
        <<TableReference (
            columns="OBJNAMEREF",
            refColumns="OBJNAME"
        ) >>
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISACTIVE;
        public String FLAGISCUSTOMIZED;
        public String FLAGISRESTRICTED;
        public BigDecimal OBJECTFLAGS;
        public String OBJNAMEREF;
        public String OBJTYPE;
        public String TBLNAME;
    }

    public stereotype DD_OBJTEXT
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJNAME IN (SELECT OBJNAME FROM DD_OBJ WHERE DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND OBJTYPE NOT IN (\'TABLE\',\'VIEW\')) AND LNGCODE IN (\'en\')",
            orderBy="OBJNAME,LNGCODE"
        ) >>
        <<SqlOrder (
            order=40
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DISPLAYHINT;
        public String DISPLAYNAMELONG;
        public String DISPLAYNAMESHORT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DD_VALUEELEM
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')"
        ) >>
        <<SqlOrder (
            order=60
        ) >>
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public String KEY
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public BigDecimal POS;
    }

    public stereotype DD_VALUEELEMTEXT
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')  AND LNGCODE IN (\'en\')",
            orderBy="DOMAINNAME, KEY, LNGCODE"
        ) >>
        <<SqlOrder (
            order=70
        ) >>
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public String KEY
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DD_VLOBJTYPE
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')",
            orderBy="OBJTYPE"
        ) >>
        <<SqlOrder (
            order=20
        ) >>
    {
        public String OBJTYPE
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
    }

    public stereotype DD_VLSYSTEM
        <<PlainExport (
            where="DDSYSTEM IN (\'ERP\',\'ERP-GUI\',\'SIBB\',\'SAPDD\',\'SAPDD-GUI\',\'SAP\')",
            orderBy="DDSYSTEM"
        ) >>
        <<SqlOrder (
            order=10
        ) >>
    {
        public String DDSYSTEM
            <<PrimaryKey>>;
        public Date AENDDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISCUSTOMIZED;
        public BigDecimal VERSION
            <<Ignore>>;
    }

    public stereotype ForeignKey for Property
    {
        String refTable;
        String refColumn;
    }

    public stereotype GLO_GENDMLCONF
        <<PlainExport (
            where="modulename IN (\'SAPCFGDD\',\'SAPDDPRJ\')",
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

    public stereotype Ignore for Property
    {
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

    public stereotype Virtual for Property
    {
        String refColumn;
        Stereotype refStereotype;
    }
}
