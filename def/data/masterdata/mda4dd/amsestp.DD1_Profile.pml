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

    public stereotype DDGUI_VLGENERATEDKIND
        <<PlainExport>>
        <<SqlOrder (
            order=170
        ) >>
    {
        public String GENERATEDKIND
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DDGUI_VLRELATIONKIND
        <<PlainExport>>
        <<SqlOrder (
            order=180
        ) >>
    {
        public String RELATIONKIND
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DDGUI_VLWIDGETPARAM
        <<PlainExport>>
        <<SqlOrder (
            order=190
        ) >>
    {
        public String WIDGETPARAM
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DDGUI_VLWIDGETTYPE
        <<PlainExport>>
        <<SqlOrder (
            order=200
        ) >>
    {
        public String WIDGETTYPE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DDGUI_VLWIDGETTYPE2DATATYPE
        <<PlainExport>>
        <<SqlOrder (
            order=210
        ) >>
    {
        public String WIDGETTYPE
            <<PrimaryKey>>;
        public String DATATYPE
            <<PrimaryKey>>;
        public String DDSYSTEM;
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
    }

    public stereotype DDGUI_VLWIDGETTYPE2PARAM
        <<PlainExport>>
        <<SqlOrder (
            order=220
        ) >>
    {
        public String WIDGETTYPE
            <<PrimaryKey>>;
        public String WIDGETPARAM
            <<PrimaryKey>>;
        public String DDSYSTEM;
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
    }

    public stereotype DD_ATTR
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND 1=1 START WITH OBJNAMEREF IS NULL CONNECT BY PRIOR OBJNAME = OBJNAMEREF AND PRIOR ATTRNAME = ATTRNAMEREF",
            orderBy="LEVEL,OBJNAME,ATTRNAME"
        ) >>
        <<SqlOrder (
            order=400
        ) >>
        <<TableReference (
            columns="OBJNAMEREF, ATTRNAMEREF",
            refColumns="OBJNAME, ATTRNAME"
        ) >>
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRNAME
            <<PrimaryKey>>;
        public String OBJNAMEREF;
        public String ATTRNAMEREF;
        public String DESCRIPTION;
        public String DDSYSTEM;
        public String FLAGISPK;
        public String ATTRSOURCE;
        public String DATATYPE;
        public String DISPLAYUNIT;
        public String DATAUNIT;
        public BigDecimal DATALENABS;
        public BigDecimal DATALENNUM;
        public BigDecimal DATALENPRECISION;
        public BigDecimal VALUEMIN;
        public BigDecimal VALUEMAX;
        public String VALUEDEFAULT;
        public String FLAGISREQUIRED;
        public String FLAGISACTIVE;
        public String COLNAME;
        public String SEARCHWORDS;
        public String DISPLAYFORMATKIND;
        public String DISPLAYFORMAT;
        public BigDecimal DISPLAYLEN;
        public String FLAGISRESTRICTED;
        public String DOMAINNAME;
        public String GENERATEDKIND;
        public String JOINTABLE;
        public String HIBXMLFRAGMENT;
        public String SEQUENCE4ID;
        public String FLAGISALTERNATEPK;
        public String RELATIONKIND;
        public String FLAGISOWNERRELATION;
        public String RELATIONOBJNAME;
        public String FILTERTERM4CHOICE;
        public String SORTCLAUSE4CHOICE;
        public String FLAGISDISPLAYTEXT;
        public String FLAGISVERSION;
        public String FLAGISCUSTOMIZED;
        public BigDecimal APSATTRID;
        public String FACTORYMODELID;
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
        public String PARAMSRCID;
        public String PARAMTGTID;
        public String OLDREF;
    }

    public stereotype DD_DOMAIN
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')",
            orderBy="DOMAINNAME"
        ) >>
        <<SqlOrder (
            order=250
        ) >>
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String DDSYSTEM;
        public String DATATYPE;
        public String DATAUNIT;
        public String DISPLAYUNIT;
        public BigDecimal DATALENABS;
        public BigDecimal DATALENNUM;
        public BigDecimal DATALENPRECISION;
        public BigDecimal VALUEMIN;
        public BigDecimal VALUEMAX;
        public String VALUEDEFAULT;
        public String DISPLAYFORMATKIND;
        public String DISPLAYFORMAT;
        public BigDecimal DISPLAYLEN;
        public String VLTABLENAME;
        public String VLCOLKEY;
        public String VLCOLDISPLAYTEXT;
        public String VLWHERECONDITION;
        public String FLAGISCUSTOMIZED;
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
    }

    public stereotype DD_OBJ
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND 1=1 START WITH OBJNAMEREF IS NULL CONNECT BY PRIOR OBJNAME = OBJNAMEREF",
            orderBy="LEVEL,OBJNAME"
        ) >>
        <<SqlOrder (
            order=300
        ) >>
        <<TableReference (
            columns="OBJNAMEREF",
            refColumns="OBJNAME"
        ) >>
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String OBJNAMEREF;
        public String OBJTYPE;
        public String DESCRIPTION;
        public String TBLNAME;
        public String DDSYSTEM;
        public String FLAGISRESTRICTED;
        public String FLAGISCUSTOMIZED;
        public String FLAGISACTIVE;
        public BigDecimal OBJECTFLAGS;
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
    }

    public stereotype DD_VLATTRSOURCE
        <<PlainExport (
            orderBy="attrsource"
        ) >>
        <<SqlOrder (
            order=110
        ) >>
    {
        public String ATTRSOURCE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DD_VLDATATYPE
        <<PlainExport (
            orderBy="datatype"
        ) >>
        <<SqlOrder (
            order=120
        ) >>
    {
        public String DATATYPE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DD_VLDISPLAYFORMATKIND
        <<PlainExport>>
        <<SqlOrder (
            order=130
        ) >>
    {
        public String DISPLAYFORMATKIND
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DD_VLOBJTYPE
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')",
            orderBy="OBJTYPE"
        ) >>
        <<SqlOrder (
            order=140
        ) >>
    {
        public String OBJTYPE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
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
    }

    public stereotype DD_VLSYSTEM
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'ERP-GUI\',\'SIBB\',\'SAPDD\',\'SAPDD-GUI\',\'SAP\')",
            orderBy="DDSYSTEM"
        ) >>
        <<SqlOrder (
            order=100
        ) >>
    {
        public String DDSYSTEM
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
        public String FLAGISCUSTOMIZED;
        public BigDecimal VERSION
            <<Ignore>>;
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
    }

    public stereotype DD_VLUNIT
        <<PlainExport (
            orderBy="dataunit"
        ) >>
        <<SqlOrder (
            order=150
        ) >>
    {
        public String DATAUNIT
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String DDSYSTEM;
        public String FLAGISACTIVE;
        public String FLAGISCUSTOMIZED;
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
    }

    public stereotype DD_VLUNITTEXT
        <<PlainExport (
            orderBy="dataunit,lngcode"
        ) >>
        <<SqlOrder (
            order=160
        ) >>
    {
        public String DATAUNIT
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYTEXT;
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
    }

    public stereotype ForeignKey for Property
    {
        String refTable;
        String refColumn;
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
