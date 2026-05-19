import PJF_Java_Typesystem::java.lang::*;
import PJF_Java_Typesystem::java.math::*;
import PJF_Java_Typesystem::java.sql::*;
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

    public stereotype ForeignKey for Property
    {
        String refTable;
        String refColumn;
    }

    public stereotype GLO_ATTACHMENTCONF
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String REFCATEGORY
            <<PrimaryKey>>;
        public String ATTTYPE;
        public Date DTARCHIVED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGMANAGEPOS;
        public BigDecimal MAXNUM;
        public String REFCOLSMANDATORY;
        public String REFCOLSOPTIONAL;
        public String SYSTEM;
        public BigDecimal UPDATECOUNTER;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_CATEGORY
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String CATEGORYNAME
            <<PrimaryKey>>;
        public String CATEGORYTYPE;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_CATEGORYTEXT
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String CATEGORYNAME
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_CLASSIFICATION
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="CATEGORYNAME,KEY",
            disableConstraints=true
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
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,NAME",
            disableConstraints=true
        ) >>
    {
        public BigDecimal GLOENVID
            <<PrimaryKey>>;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String NAME;
        public String PROCNAME;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
        public String VALUE;
    }

    public stereotype GLO_GENDMLCONF
        <<PlainExport (
            where="modulename NOT IN (\'SAPMD\',\'SAPMDPRJ\')",
            orderBy="modulename,ordernotab",
            disableConstraints=true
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

    public stereotype GLO_HANDLERCONTEXTATTR
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String ATTRNAME
            <<PrimaryKey>>;
        public String CONTEXTNAME
            <<PrimaryKey>>;
        public String ATTRREF;
        public String ATTRSCOPE;
        public String ATTRTYPE;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_HANDLERCONTEXTDEF
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String CONTEXTNAME
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String EXCEPTIONRAISEKIND;
        public String FLAGGENSTATIC;
        public String PACKAGEPREFIX;
        public String PACKAGESUFFIX;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public String STATICCODESTYLE;
    }

    public stereotype GLO_HANDLERTYPDEF
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String CONTEXTNAME
            <<PrimaryKey>>;
        public String HANDLERTYPE
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String ENTRYPOINTTYPE;
        public String FLAGLOGCALLS;
        public String FLAGMANDATORY;
        public String FLAGSINGLETON;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_HANDLERTYPPARAM
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String CONTEXTNAME
            <<PrimaryKey>>;
        public String HANDLERTYPE
            <<PrimaryKey>>;
        public String PARAMNAME
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String PARAMDIR;
        public BigDecimal PARAMPOS;
        public String PARAMREF;
        public String PARAMSCOPE;
        public String PARAMTYPE;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_IPCDISP
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,IPCCODE",
            disableConstraints=true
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

    public stereotype GLO_MSGTEXT
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERP\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="SYSTEM,MSGID,LNGCODE",
            disableConstraints=true
        ) >>
        <<SqlOrder (
            order=35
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

    public stereotype GLO_MSG_OEFIXED
        <<PlainExport (
            disableConstraints=true,
            tableName="GLO_MSG",
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERP\', \'SAP\') AND ORAERRFIXED=\'Y\'",
            orderBy="SYSTEM,MSGID"
        ) >>
        <<SqlOrder (
            order=30
        ) >>
    {
        public String SYSTEM
            <<PrimaryKey>>;
        public BigDecimal MSGID
            <<PrimaryKey>>;
        public String MSGNAME;
        public String PARAMETER;
        public BigDecimal PRIORITY;
        public String MSGCLID;
        public String TYPE;
        public String SEND;
        public String LOG;
        public String KIND;
        public BigDecimal ORAERR;
        public String ORAERRFIXED;
        public String PKGNAME;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String USERID
            <<Ignore>>;
        public String GLOSYSTEM;
    }

    public stereotype GLO_MSG_OENONFIXED
        <<PlainExport (
            disableConstraints=true,
            tableName="GLO_MSG",
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERP\', \'SAP\') AND NVL(ORAERRFIXED,\'N\')=\'N\'",
            orderBy="SYSTEM,MSGID"
        ) >>
        <<SqlOrder (
            order=31
        ) >>
    {
        public String SYSTEM
            <<PrimaryKey>>;
        public BigDecimal MSGID
            <<PrimaryKey>>;
        public String MSGNAME;
        public String PARAMETER;
        public BigDecimal PRIORITY;
        public String MSGCLID;
        public String TYPE;
        public String SEND;
        public String LOG;
        public String KIND;
        public BigDecimal ORAERR
            <<Ignore>>;
        public String ORAERRFIXED;
        public String PKGNAME;
        public Date DTANGELEGT
            <<Ignore>>;
        public Date DTGEAENDERT
            <<Ignore>>;
        public String USERID
            <<Ignore>>;
        public String GLOSYSTEM;
    }

    public stereotype GLO_PARAMETER
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="BEZUG,PARAMETERBEZ",
            disableConstraints=true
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
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PARAMETERBEZ,PARTHEMATYP",
            disableConstraints=true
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
            where="PARAMETERBEZ NOT IN (SELECT PARAMETERBEZ FROM GLO_PARDEF WHERE SYSTEM IN (\'ERPMD\', \'SAP\')) AND LNGCODE IN (\'en\')",
            orderBy="PARAMETERBEZ,LNGCODE",
            disableConstraints=true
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
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PARTHEMATYP",
            disableConstraints=true
        ) >>
    {
        public String PARTHEMATYP
            <<PrimaryKey>>;
        public String SYSTEM;
    }

    public stereotype GLO_PARTHEMATEXT
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="PARTHEMATYP,LNGCODE",
            disableConstraints=true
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
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PARAMETERBEZ,POS",
            disableConstraints=true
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
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="PARAMETERBEZ,POS,LNGCODE",
            disableConstraints=true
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

    public stereotype GLO_PROC
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String PROCNAME
            <<PrimaryKey>>;
        public BigDecimal COUNTERROR
            <<Ignore>>;
        public BigDecimal COUNTPROCESSED
            <<Ignore>>;
        public Date DTALIVE
            <<Ignore>>;
        public Date DTERROR
            <<Ignore>>;
        public Date DTPROCESSED
            <<Ignore>>;
        public Date DTSTART
            <<Ignore>>;
        public String IPCSUPPORT;
        public BigDecimal MSGIDERROR
            <<Ignore>>;
        public BigDecimal MSGIDPROCESSED
            <<Ignore>>;
        public String PIPESUPPORT;
        public String PRESTART;
        public String PSERVERNAME;
        public String PSTART;
        public String PSTOP;
        public String REMARK;
        public String SYSTEM;
        public BigDecimal TIMEOUT;
    }

    public stereotype GLO_SYSTEM
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\',\'ERP\',\'SAP\',\'SAPMD\')",
            orderBy="SYSTEM",
            disableConstraints=true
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

    public stereotype GLO_TIMER
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String NAME
            <<PrimaryKey>>;
        public String RECEIVER
            <<PrimaryKey>>;
        public String ACTIVE;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTSTART;
        public Date DTUPDATED
            <<Ignore>>;
        public BigDecimal INTERVAL;
        public String MANAGER;
        public String ONCE;
        public String SYSTEM;
        public String USERID
            <<Ignore>>;
        public String REMARK;
    }

    public stereotype GLO_TLGDISP
        <<PlainExport (
            where="NVL(SYSTEM,\'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="PROCNAME,SENDER,TLGID",
            disableConstraints=true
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

    public stereotype GLO_TLGDISPSEND
        <<PlainExport (
            disableConstraints=true
        ) >>
    {
        public String QUEUENAME
            <<PrimaryKey>>;
        public String RECEIVER
            <<PrimaryKey>>;
        public String SENDER
            <<PrimaryKey>>;
        public String TLGID
            <<PrimaryKey>>;
        public Date DTCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String FLAGISACTIVE;
        public String REPLACECONTENT;
        public String SENDCONDITION;
        public String SYSTEM;
        public String USERIDCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
    }

    public stereotype GLO_UNITCNVSIMPLE
        <<PlainExport (
            where="NVL(SYSTEM,\'-\')!=\'SAPMD\'",
            orderBy="UNITNAME",
            disableConstraints=true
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
        public String USERID
            <<Ignore>>;
        public String SYSTEM;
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
