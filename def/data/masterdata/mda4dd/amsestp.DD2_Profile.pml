import PJF_Java_Typesystem::java.lang::*;
import PJF_Java_Typesystem::java.sql::*;
import PJF_Java_Typesystem::java.math::*;
import PJF_Metamodel::de.psi.pjf.mda.runtime.metamodel::*;
import PJF_Java_Typesystem::*;

model DD_Profile
{     
    public stereotype DDGUI_ATTR
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')",
            orderBy="objname,attrname"
           ) >>
        <<SqlOrder (
            order=500
        ) >>		
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRNAME
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String ISEDITABLE;
        public BigDecimal POSX;
        public BigDecimal POSY;
        public BigDecimal DISPLAYROWSNO;
        public String FLAGISCHECKBOX;
        public String FLAGISVISIBLE;
        public String LOVCLASSNAME;
        public String TEXTALIGNMENT;
        public String SORTFUNCTION;
        public String WIDGETTYPE;
        public String WIDGETPARAMS;
        public String FOREIGNKEY;
        public String GOTOIDEN;
        public String FLAGISSECRETEDITABLE;
        public String FLAGISSERVERUNSORTABLE;
        public String FLAGEXPORTABLE;
        public BigDecimal EDITORDER;
        public BigDecimal LISTORDER;
        public String FLAGINEDIT;
        public String FLAGINLIST;
        public String FLAGINSELECTION;
        public BigDecimal FILTERORDER;
        public String FLAGINFILTER;
        public String DEFAULTFILTEROPERATOR;
        public String FLAGUSERANGEFILTER;
        public String FLAGCASESENSITIVEINFILTER;
        public String FLAGUSEWILDECARDSINFILTER;
        public String FLAGISCAVALUE;
        public String CARELATIONOBJNAME;
        public String APPEARRULE;
        public String FLAGUNITVISIBLEINGUI;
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

    public stereotype DDPLG_ATTR
        <<PlainExport>>
        <<SqlOrder (
            order=530
        ) >>		
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRNAME
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public BigDecimal ATTRIBUTETYPE;
        public BigDecimal ATTRIBUTESTYLE;
        public BigDecimal DATALENMAX;
        public BigDecimal DATAUNIT;
        public BigDecimal DATAUNITMULTIPLIER;
        public BigDecimal DISPLAYUNITTYPE;
        public String FORMATHEADDEF;
        public String FORMATVALUEDEF;
        public String FORMATDATADEF;
        public BigDecimal APSATTRIDREF;
        public BigDecimal DATATYPEINTERN;
        public String SOURCEKEY;
        public String SCOPE;
        public BigDecimal VERSION;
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

    public stereotype DDREP_ATTR
        <<PlainExport>>
        <<SqlOrder (
            order=570
        ) >>		
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRNAME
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

    public stereotype DD_ATTRTEXT
       <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND LNGCODE IN (\'en\')",
            orderBy="OBJNAME,ATTRNAME,LNGCODE"
        ) >>
        <<SqlOrder (
            order=800
        ) >>		
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRNAME
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYNAMESHORT;
        public String DISPLAYNAMELONG;
        public String DISPLAYHINT;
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
    
    public stereotype DD_MAPPING
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP-GUI\')",
            orderBy="MAPPINGNAME, DDSYSTEM"
        ) >>
        <<SqlOrder (
            order=1110
        ) >>		
    {
        public String MAPPINGNAME
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DIRECTION;
        public String MAPPINGNAMEREF;
        public String DESCRIPTION;
        public String DEFOBJNAME;
        public String FLAGGENSTATIC;
        public BigDecimal PKGIDGENSTATIC <<Ignore>>;
        public String FLAGGENONTHEFLY;
        public String ERSTELLER
			<<Ignore>>;
        public Date ERSTELLDATUM
			<<Ignore>>;
        public String AENDERER
			<<Ignore>>;
        public Date AENDDATUM
			<<Ignore>>;
    }

    public stereotype DD_MAPPINGCTXDEF
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'ERP-GUI\')",
            orderBy="VARIABLENAME"
        ) >>
        <<SqlOrder (
            order=1120
        ) >>		
    {
        public String VARIABLENAME
            <<PrimaryKey>>;
        public String TYPENAME;
        public String INITSTATEMENT;
        public String DDRELATIONKIND;
        public String DDOBJNAMEREF;
        public String DDATTRNAMEREF;
        public String DDSYSTEM;
        public String DESCRIPTION;
        public Date DTCREATED
			<<Ignore>>;
        public String USERIDCREATED
			<<Ignore>>;
        public Date DTUPDATED
			<<Ignore>>;
        public String USERIDUPDATED
			<<Ignore>>;
    }

    public stereotype DD_MAPPINGPATH
        <<PlainExport>>
        <<SqlOrder (
            order=1125
        ) >>
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String ATTRIBUTEPATH
            <<PrimaryKey>>;
        public String ERSTELLER
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date AENDDATUM
            <<Ignore>>;
    }


    public stereotype DD_MAPPINGRULE
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP-GUI\')",
            orderBy="MAPPINGNAME, DSTBLOCK, DSTBLOCKSEQNO, DSTOBJNAME, DSTATTRIBUTE, SRCOBJNAME, SRCATTRIBUTE"
        ) >>
        <<SqlOrder (
            order=1130
        ) >>
    {
        public BigDecimal RULEID
            <<PrimaryKey>>;
        public String RULEGUID;
        public String MAPPINGNAME;
        public String DDSYSTEM;
        public String DSTOBJNAME;
        public String DSTBLOCK;
        public BigDecimal DSTBLOCKSEQNO;
        public String DSTATTRIBUTE;
        public String SRCOBJNAME;
        public String SRCATTRIBUTE;
        public String SRCCONSTANT;
        public String RULECONDITION;
        public String RULECONDITION4LOOP;
        public String FLAGACTIVE;
        public String FLAGATTRIBUTE2ROW;
        public String SRCCONSTANT2ROW;
        public String FLAGRULECHILD;
        public String FLAGRULECHILDREN;
        public String FLAGADJUSTSRCLOOP;
        public String ADJUSTSRCLOOPPATH;
        public String FLAGADJUSTDSTLOOP;
        public String ADJUSTDSTLOOPPATH;
        public String REFMAPPINGNAME;
        public String RULECOMMENT;
        public BigDecimal OLDRULEID;
        public String ERSTELLER
            <<Ignore>>;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date AENDDATUM
            <<Ignore>>;
    }

    public stereotype DD_MAPPINGRULE2RULE
        <<PlainExport (
            orderBy="RULEGUID, CHILDRULEGUID"
        ) >>
        <<SqlOrder (
            order=1140
        ) >>		
    {
        public BigDecimal RULEID
            <<PrimaryKey>>;
        public BigDecimal CHILDRULEID
            <<PrimaryKey>>;
        public String RULEGUID;
        public String CHILDRULEGUID;
        public String DDSYSTEM;
        public String ERSTELLER
			<<Ignore>>;
        public Date ERSTELLDATUM
			<<Ignore>>;
        public String AENDERER
			<<Ignore>>;
        public Date AENDDATUM
			<<Ignore>>;
    }    

    public stereotype DD_OBJTEXT
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\') AND LNGCODE IN (\'en\')",
            orderBy="OBJNAME,LNGCODE"
        ) >>
        <<SqlOrder (
            order=701
        ) >>		
    {
        public String OBJNAME
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DDSYSTEM;
        public String DISPLAYNAMELONG;
        public String DISPLAYNAMESHORT;
        public String DISPLAYHINT;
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

    public stereotype DD_SYSTEMDEPENDENCY
        <<PlainExport>>
        <<SqlOrder (
            order=1200
        ) >>		
    {
        public String DDSYSTEM
            <<PrimaryKey>>;
        public String DEPENDSON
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
    }

    public stereotype DD_VALUEELEM
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')"
        ) >>
        <<SqlOrder (
            order=600
        ) >>		
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public String KEY
            <<PrimaryKey>>;
        public BigDecimal POS;
        public String DDSYSTEM;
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

    public stereotype DD_VALUEELEMTEXT
        <<PlainExport (
            where="DDSYSTEM NOT IN (\'ERP\',\'SIBB\',\'ERP-GUI\',\'SAP\',\'SAPDD\',\'SAPDD-GUI\')",
            orderBy="DOMAINNAME, KEY, LNGCODE"
        ) >>
        <<SqlOrder (
            order=901
        ) >>		
    {
        public String DOMAINNAME
            <<PrimaryKey>>;
        public String KEY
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
	
	public stereotype DD_VLTABLES2VIEW
		<<PlainExport (
            orderBy="viewname"
        ) >>
        <<SqlOrder (
            order=1000
        ) >>
	{
		public String VIEWNAME
			<<PrimaryKey>>;
		public String DDSYSTEM;
		public String TBLNAMES;
		public String ENTITYNAME;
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
    
    stereotype PrimaryKey for Property {
        String sequenceName;
    }
    
    stereotype AlternateKey for Property {
    }
    
    stereotype ForeignKey for Property {
        String refTable;
        String refColumn;
    }
    
    stereotype TableReference for Class {
        String columns;
        String refColumns;
    }
    
    stereotype Virtual for Property {
        String refColumn;
        Stereotype refStereotype;
    }
    
    stereotype Ignore for Property {
    }
    
    stereotype Trim for Property {
    }
    
    stereotype Blob for Property {
    }
    
    stereotype Clob for Property {
    }
    
    stereotype PlainExport for Clazz {
    	String tableName;
        String where;
        String orderBy;
        Boolean disableConstraints;
    }
    
    stereotype SqlOrder for Clazz {
        int order;
    }
}
