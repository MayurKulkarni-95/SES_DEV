import PJF_Java_Typesystem::java.lang::*;
import PJF_Java_Typesystem::java.sql::*;
import PJF_Java_Typesystem::java.math::*;
import PJF_Java_Typesystem::*;

model DD_Profile
{
    public stereotype AGTYP2ANLAGE
        <<PlainExport (
            orderBy="AGTYP,ANLAGE"
        ) >>
        <<SqlOrder (
            order=460
        ) >>
    {
        public String ANLAGE
            <<PrimaryKey>>;
        public String AGTYP
            <<PrimaryKey>>;
        public BigDecimal PRIO;
        public String KZAUTOSETTLE;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype AG_STAMMDATEN
        <<PlainExport (
            orderBy="AGTYP"
        ) >>
        <<SqlOrder (
            order=430
        ) >>
    {
        public String AGTYP
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
        public String BEREICH;
        public String ANLAGENART;
        public String PRIMAERANLAGE;
        public String AUFTRAGSART;
        public String ERPVORLAGESCHLUESSEL;
        public String MATTYPEINGANG;
        public String MATTYPAUSGANG;
        public String KZLOADING;
        public String ALLOWEDFORREWORK;
        public String MGMESTAG;
        public String GRAPHIC;
        public String CONTROLOPTION;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String PROXYUSAGE;
        public String SUPPORTPARAMIMPORT;
    }

    public stereotype AG_STAMMDATENTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="AGTYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=431
        ) >>
    {
        public String AGTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype ANLAGE
        <<PlainExport (
            orderBy="ANLAGE"
        ) >>
        <<SqlOrder (
            order=410
        ) >>
        <<TableReference (
            columns="LINEIDREF",
            refColumns="ANLAGE"
        ) >>
    {
        public String ANLAGE
            <<PrimaryKey>>;
        public String ANLAGENART;
        public String BEREICH;
        public String BESCHREIBUNG;
        public String FELDBEZ;
        public String REIHEBEZIN;
        public String FELDBEZZUGANG;
        public String REIHEBEZVOR;
        public String REIHEBEZNACH;
        public String FELDBEZABGANG;
        public String ERPWERK;
        public String ERPWORKCENTERID;
        public String ERPANLAGE;
        public String KZPROGRAMMIERT;
        public String SCHICHT
            <<Ignore>>;
        public String KZSCHICHTAKTIV
            <<Ignore>>;
        public String SIVCONFIGID;
        public String KURZBEZ;
        public BigDecimal NUTZGRADBASIS;
        public BigDecimal NUTZGRADVERFUEGBAR;
        public BigDecimal NUTZGRADNACHARBEIT;
        public BigDecimal CAPACITY_BALANCE;
        public BigDecimal SHIFT_DURATION;
        public BigDecimal CAPACITY_GRID;
        public BigDecimal PERFORMANCE_RATE;
        public BigDecimal PERFORMANCE;
        public BigDecimal ALGORITHM;
        public BigDecimal RM_BALANCE;
        public BigDecimal DISPLAY_MODE;
        public BigDecimal OBJECTS_DIVIDABLE;
        public BigDecimal CAMPAIGN_INTERVAL_BACKWARD;
        public BigDecimal CAMPAIGN_INTERVAL_FORWARD;
        public BigDecimal SORT_INTERVAL_BACKWARD;
        public BigDecimal SORT_INTERVAL_FORWARD;
        public BigDecimal MAXTRANSITIONTIME;
        public BigDecimal MIDTRANSITIONTIME;
        public BigDecimal MINTRANSITIONTIME;
        public BigDecimal PRODUCTIONFACTOR;
        public BigDecimal SPLITTBUILDMODE;
        public BigDecimal DYNMATCHABLE;
        public BigDecimal DYNMINWEIGHT;
        public String KZ_APS;
        public String ANLAGENSTATUS;
        public BigDecimal ANZTAZUGANG;
        public BigDecimal ANZTAABGANG;
        public BigDecimal ANZTAVORLAGE;
        public BigDecimal VORLAGERZEITABDTEINSATZ;
        public String LZONEINLET;
        public String LZONEOUTLET;
        public String LZONEPRESTAGING;
        public BigDecimal POS;
        public String EQUIPMENTNAME;
        public String EQUIPMENTTYPE;
        public String CONTROLOPT;
        public BigDecimal LOADAMOUNTMIN;
        public BigDecimal LOADAMOUNTMAX;
        public BigDecimal PLANNEDREMAININGAMOUNT;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String LINEID4SHIFT;
        public String LINEIDREF;
        public String PROXYUSAGE;
        public String LZONESUPPLY;
        public String LZONEREMOVAL;
        public String XLINESITE;
        public String SUPPORTPARAMIMPORT;
    }

    public stereotype ANLAGETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="ANLAGE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=411
        ) >>
    {
        public String ANLAGE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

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

    public stereotype Ignore for Property
    {
    }

    public stereotype LINE2LINETIMECLASS
        <<PlainExport (
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LINETIMECLASS5,LINETIMECLASS6,LINETYPE,LINEID,SUBLINEID"
        ) >>
        <<SqlOrder (
            order=412
        ) >>
    {
        public BigDecimal ID
            <<PrimaryKey>>;
        public String LINETIMECLASS1;
        public String LINETIMECLASS2;
        public String LINETIMECLASS3;
        public String LINETIMECLASS4;
        public String LINETIMECLASS5;
        public String LINETIMECLASS6;
        public String LINEID;
        public String SUBLINEID;
        public String LINETYPE;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype MATCOORDSYS4LINE
        <<PlainExport (
            orderBy="ID"
        ) >>
        <<SqlOrder (
            order=470
        ) >>
    {
        public BigDecimal ID
            <<PrimaryKey>>;
        public String ANLAGE;
        public String COORDSYS_KIND;
        public BigDecimal COORDSYS_ID;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype MATCOORDSYS4LINETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="ID,LNGCODE"
        ) >>
        <<SqlOrder (
            order=471
        ) >>
    {
        public BigDecimal ID
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String DISPLAYTEXT;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype PGSTATECHANGE
        <<PlainExport (
            orderBy="ANLAGENART,ANLAGE,P_STATUSOLD,P_STATUSNEW"
        ) >>
        <<SqlOrder (
            order=521
        ) >>
    {
        public String ANLAGENART
            <<PrimaryKey>>;
        public String ANLAGE
            <<PrimaryKey>>;
        public String P_STATUSOLD
            <<PrimaryKey>>;
        public String P_STATUSNEW
            <<PrimaryKey>>;
        public String FLAGALLOWED;
        public String PETYP;
        public String SUBSYSTEMLIST;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype PGSTATECHANGEHANDLER
        <<PlainExport (
            orderBy="ANLAGENART,ANLAGE,P_STATUSOLD,P_STATUSNEW,HANDLERTYPE,ORDERNO"
        ) >>
        <<SqlOrder (
            order=531
        ) >>
    {
        public String ANLAGENART
            <<PrimaryKey>>;
        public String ANLAGE
            <<PrimaryKey>>;
        public String P_STATUSOLD
            <<PrimaryKey>>;
        public String P_STATUSNEW
            <<PrimaryKey>>;
        public String HANDLERTYPE
            <<PrimaryKey>>;
        public BigDecimal ORDERNO
            <<PrimaryKey>>;
        public String HANDLER;
        public String FLAGCATCHEXCEPTION;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype POLSTATECHANGE
        <<PlainExport (
            where="POL_SYSTEM=\'PES\'"
        ) >>
        <<SqlOrder (
            order=180
        ) >>
    {
        public String F_STATUSNEW
            <<PrimaryKey>>;
        public String F_STATUSOLD
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public String POL_SYSTEM
            <<PrimaryKey>>;
        public String ADDCHECK;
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
        public String KINDOFCHANGE;
        public String POST;
        public String PRE;
        public String SENDMSG2L4;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
    }

    public stereotype POLSTATEFIND
        <<PlainExport (
            where="POL_SYSTEM=\'PES\'"
        ) >>
        <<SqlOrder (
            order=190
        ) >>
    {
        public String ACTION
            <<PrimaryKey>>;
        public String OBJNAME
            <<PrimaryKey>>;
        public String POL_SYSTEM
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
        public String GETSTATE;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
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

    public stereotype RE_CONTEXT
        <<PlainExport (
            orderBy="CONTEXT_ID"
        ) >>
        <<SqlOrder (
            order=45
        ) >>
    {
        public String CONTEXT_ID
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public String SYSTEM;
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

    public stereotype SEM_GANTTRESOURCE
        <<PlainExport>>
        <<SqlOrder (
            order=999
        ) >>
    {
        public String GANTTTYPE
            <<PrimaryKey>>;
        public String RESOURCEID
            <<PrimaryKey>>;
        public String FLAGALLOWDOWNTIMES;
        public String FLAGPROGRAMMED;
        public String FLAGSHOWPLACEMENT;
        public BigDecimal NUMLINES;
        public BigDecimal ORDNO;
        public String RESOURCEIDPARENT;
        public BigDecimal SCALE;
        public BigDecimal LIVEGANTTIDDEFAULT;
    }

    public stereotype SUBANLAGE
        <<PlainExport (
            orderBy="ANLAGE,SUBANLAGE"
        ) >>
        <<SqlOrder (
            order=640
        ) >>
    {
        public String ANLAGE
            <<PrimaryKey>>;
        public String SUBANLAGE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
        public BigDecimal EQUIPMENTID;
        public String EQUIPMENTNAME;
        public String EQUIPMENTTYPE;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype SUBANLAGETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="ANLAGE,SUBANLAGE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=641
        ) >>
    {
        public String ANLAGE
            <<PrimaryKey>>;
        public String SUBANLAGE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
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

    public stereotype VLANLAGENART
        <<PlainExport (
            orderBy="ANLAGENART"
        ) >>
        <<SqlOrder (
            order=10
        ) >>
    {
        public String ANLAGENART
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLANLAGENARTTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="ANLAGENART,LNGCODE"
        ) >>
        <<SqlOrder (
            order=11
        ) >>
    {
        public String ANLAGENART
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLANLAGENZEITKLASSE1
        <<PlainExport (
            orderBy="AZKLASSE1"
        ) >>
        <<SqlOrder (
            order=50
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String ZEITART;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLANLAGENZEITKLASSE1TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="AZKLASSE1,LNGCODE"
        ) >>
        <<SqlOrder (
            order=51
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLANLAGENZEITKLASSE2
        <<PlainExport (
            orderBy="AZKLASSE1,FEKLASSE2"
        ) >>
        <<SqlOrder (
            order=52
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String FEKLASSE2
            <<PrimaryKey>>;
        public String ZEITART;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLANLAGENZEITKLASSE2TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="AZKLASSE1,FEKLASSE2,LNGCODE"
        ) >>
        <<SqlOrder (
            order=53
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String FEKLASSE2
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLANLAGENZEITKLASSE3
        <<PlainExport (
            orderBy="AZKLASSE1,FEKLASSE2,FEKLASSE3"
        ) >>
        <<SqlOrder (
            order=55
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String FEKLASSE2
            <<PrimaryKey>>;
        public String FEKLASSE3
            <<PrimaryKey>>;
        public String ZEITART;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLANLAGENZEITKLASSE3TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="AZKLASSE1,FEKLASSE2,FEKLASSE3,LNGCODE"
        ) >>
        <<SqlOrder (
            order=56
        ) >>
    {
        public String AZKLASSE1
            <<PrimaryKey>>;
        public String FEKLASSE2
            <<PrimaryKey>>;
        public String FEKLASSE3
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLAUFTRAGSART
        <<PlainExport (
            orderBy="AUFTRAGSART"
        ) >>
        <<SqlOrder (
            order=110
        ) >>
    {
        public String AUFTRAGSART
            <<PrimaryKey>>;
        public String ERPAUFTRAGSART;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLAUFTRAGSARTTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="AUFTRAGSART,LNGCODE"
        ) >>
        <<SqlOrder (
            order=120
        ) >>
    {
        public String AUFTRAGSART
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLBEREICH
        <<PlainExport (
            orderBy="BEREICH,SCHICHT"
        ) >>
        <<SqlOrder (
            order=130
        ) >>
    {
        public String BEREICH
            <<PrimaryKey>>;
        public String SCHICHT;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLBEREICHTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="BEREICH,LNGCODE"
        ) >>
        <<SqlOrder (
            order=140
        ) >>
    {
        public String BEREICH
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLBEWERTUNGTECHNISCH
        <<PlainExport (
            orderBy="BEWERTUNGTECHNISCH"
        ) >>
        <<SqlOrder (
            order=150
        ) >>
    {
        public String BEWERTUNGTECHNISCH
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLBEWERTUNGTECHNISCHTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="BEWERTUNGTECHNISCH,LngCode"
        ) >>
        <<SqlOrder (
            order=160
        ) >>
    {
        public String BEWERTUNGTECHNISCH
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLCATEGORY
        <<PlainExport (
            orderBy="CATEGORY,CATEGORYTYPE,SUBCATEGORY"
        ) >>
        <<SqlOrder (
            order=912
        ) >>
    {
        public String CATEGORY
            <<PrimaryKey>>;
        public String CATEGORYTYPE
            <<PrimaryKey>>;
        public String SUBCATEGORY
            <<PrimaryKey>>;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLCATEGORYTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="CATEGORY,CATEGORYTYPE,SUBCATEGORY,LNGCODE"
        ) >>
        <<SqlOrder (
            order=913
        ) >>
    {
        public String CATEGORYTYPE
            <<PrimaryKey>>;
        public String CATEGORY
            <<PrimaryKey>>;
        public String SUBCATEGORY
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLEQUIPWFSTATUS
        <<PlainExport (
            orderBy="EQUIPMENTTYPE,WFSTATUS"
        ) >>
        <<SqlOrder (
            order=399
        ) >>
    {
        public String EQUIPMENTTYPE
            <<PrimaryKey>>;
        public String WFSTATUS
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public BigDecimal ORDNO;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
        public String FLAGINHERITED;
        public String FLAGFINAL;
    }

    public stereotype VLEQUIPWFSTATUSTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="EQUIPMENTTYPE,WFSTATUS,LNGCODE"
        ) >>
        <<SqlOrder (
            order=400
        ) >>
    {
        public String EQUIPMENTTYPE
            <<PrimaryKey>>;
        public String WFSTATUS
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLEQUIPWFSUBSTATUS
        <<PlainExport (
            orderBy="EQUIPMENTTYPE,WFSTATUS,WFSUBSTATUS"
        ) >>
        <<SqlOrder (
            order=401
        ) >>
    {
        public String EQUIPMENTTYPE
            <<PrimaryKey>>;
        public String WFSTATUS
            <<PrimaryKey>>;
        public String WFSUBSTATUS
            <<PrimaryKey>>;
        public String DESCRIPTION;
        public BigDecimal ORDNO;
        public String STATUSCODE;
        public BigDecimal TIMETOFREE;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLEQUIPWFSUBSTATUSTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="EQUIPMENTTYPE,WFSTATUS,WFSUBSTATUS,LNGCODE"
        ) >>
        <<SqlOrder (
            order=402
        ) >>
    {
        public String EQUIPMENTTYPE
            <<PrimaryKey>>;
        public String WFSTATUS
            <<PrimaryKey>>;
        public String WFSUBSTATUS
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String DESCRIPTION;
        public Date DTCREATED
            <<Ignore>>;
        public String USERIDCREATED
            <<Ignore>>;
        public Date DTUPDATED
            <<Ignore>>;
        public String USERIDUPDATED
            <<Ignore>>;
        public Date DTARCHIVED
            <<Ignore>>;
        public BigDecimal UPDATECOUNTER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERMANDANT
        <<PlainExport (
            orderBy="FEHLERMANDANT"
        ) >>
        <<SqlOrder (
            order=190
        ) >>
    {
        public String FEHLERMANDANT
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERMANDANTTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="FEHLERMANDANT,LNGCODE"
        ) >>
        <<SqlOrder (
            order=200
        ) >>
    {
        public String FEHLERMANDANT
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLFEHLERTYP
        <<PlainExport (
            where="NVL(SYSTEM, \'-\') NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERTYP"
        ) >>
        <<SqlOrder (
            order=210
        ) >>
    {
        public String FEHLERTYP
            <<PrimaryKey>>;
        public String FEHLERMANDANT;
        public String FEHLERAUSPRAEGUNG;
        public String KZZULNACHARBEIT;
        public String KZZULABWERT;
        public String KZZULSCHROTT;
        public String KZZULENTSPERR;
        public String KZSPERRT;
        public String KZAUTOSETTLE;
        public String FLAGSENDTOERP;
        public String ERPCATALOG;
        public String ERPCODEGROUP;
        public String ERPCODE;
        public String FLAGISRESTRICTED;
        public String SYS_KZ;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String APPEARANCECODEGROUP;
        public String APPEARANCECODE;
        public String FLAGINSERTALLOWED
            <<Ignore>>;
        public String FLAGREMOVEALLOWED
            <<Ignore>>;
        public String FLAGEDITALLOWED
            <<Ignore>>;
        public String FLAGSETTLEALLOWED
            <<Ignore>>;
        public String FLAGBLOCKALLOWED
            <<Ignore>>;
        public String FLAGUNBLOCKALLOWED
            <<Ignore>>;
        public String XFLAGAUTOMATIC;
        public String XFLAGCAS;
        public String XSITE;
        public String XL2CODE;
    }

    public stereotype VLFEHLERTYP2VERURSACHER
        <<PlainExport (
            where="SYSTEM NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERVERURSACHER,FEHLERTYP"
        ) >>
        <<SqlOrder (
            order=240
        ) >>
    {
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public String FEHLERTYP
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLFEHLERTYPTEXT
        <<PlainExport (
            where="NVL(SYSTEM, \'-\') NOT IN (\'ERPMD\', \'SAP\') AND LNGCODE IN (\'en\')",
            orderBy="FEHLERTYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=212
        ) >>
    {
        public String FEHLERTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLFEHLERVERURSACHER
        <<PlainExport (
            where="SYSTEM NOT IN (\'ERPMD\', \'SAP\')",
            orderBy="FEHLERVERURSACHER"
        ) >>
        <<SqlOrder (
            order=230
        ) >>
    {
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public String FLAGISRESTRICTED;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String FLAGINTERNAL;
    }

    public stereotype VLFEHLERVERURSACHERTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="FEHLERVERURSACHER,LNGCODE"
        ) >>
        <<SqlOrder (
            order=250
        ) >>
    {
        public String FEHLERVERURSACHER
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLFELDKLASSE
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\')",
            orderBy="FELDKLASSE"
        ) >>
        <<SqlOrder (
            order=260
        ) >>
    {
        public String FELDKLASSE
            <<PrimaryKey>>;
        public String FLAGTMHALT;
        public String FLAGMATSTORABLE;
        public String FLAGTEMPLATE;
        public String FLAGISPROTECTED;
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

    public stereotype VLFELDKLASSE2TM
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\')",
            orderBy="FELDKLASSE,TMTYP"
        ) >>
        <<SqlOrder (
            order=968
        ) >>
    {
        public String FELDKLASSE
            <<PrimaryKey>>;
        public BigDecimal ID
            <<PrimaryKey>>;
        public String TMBEZ;
        public String TMTYP;
        public String BAUART;
        public String TMGRUPPE;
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

    public stereotype VLFELDKLASSETEXT
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\') AND LNGCODE IN (\'en\')",
            orderBy="FELDKLASSE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=270
        ) >>
    {
        public String FELDKLASSE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLF_STATUS
        <<PlainExport (
            orderBy="F_STATUS"
        ) >>
        <<SqlOrder (
            order=75
        ) >>
    {
        public String F_STATUS
            <<PrimaryKey>>;
        public BigDecimal POS;
        public String SYS_KZZUSETZEN;
        public String STATEKIND;
        public String ERPSTATE;
        public String FLAGRECALCALLOWED;
        public String FLAGSETBYFAU;
        public String FLAGSETBYFAG;
        public String FLAGDISTRIBUTE2FAG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLF_STATUSTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="F_STATUS,LngCode"
        ) >>
        <<SqlOrder (
            order=76
        ) >>
    {
        public String F_STATUS
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLLINETIMECLASS4
        <<PlainExport (
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4"
        ) >>
        <<SqlOrder (
            order=60
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String SYSTEM;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLLINETIMECLASS4TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LNGCODE"
        ) >>
        <<SqlOrder (
            order=61
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public String SYSTEM;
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

    public stereotype VLLINETIMECLASS5
        <<PlainExport (
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LINETIMECLASS5"
        ) >>
        <<SqlOrder (
            order=65
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String LINETIMECLASS5
            <<PrimaryKey>>;
        public String SYSTEM;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLLINETIMECLASS5TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LINETIMECLASS5,LNGCODE"
        ) >>
        <<SqlOrder (
            order=66
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String LINETIMECLASS5
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public String SYSTEM;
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

    public stereotype VLLINETIMECLASS6
        <<PlainExport (
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LINETIMECLASS5,LINETIMECLASS6"
        ) >>
        <<SqlOrder (
            order=70
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String LINETIMECLASS5
            <<PrimaryKey>>;
        public String LINETIMECLASS6
            <<PrimaryKey>>;
        public String SYSTEM;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String LINETIMEKEY
            <<Ignore>>;
    }

    public stereotype VLLINETIMECLASS6TEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="LINETIMECLASS1,LINETIMECLASS2,LINETIMECLASS3,LINETIMECLASS4,LINETIMECLASS5,LINETIMECLASS6,LNGCODE"
        ) >>
        <<SqlOrder (
            order=71
        ) >>
    {
        public String LINETIMECLASS1
            <<PrimaryKey>>;
        public String LINETIMECLASS2
            <<PrimaryKey>>;
        public String LINETIMECLASS3
            <<PrimaryKey>>;
        public String LINETIMECLASS4
            <<PrimaryKey>>;
        public String LINETIMECLASS5
            <<PrimaryKey>>;
        public String LINETIMECLASS6
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
        public String DISPLAYTEXT;
        public String SYSTEM;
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

    public stereotype VLMATART
        <<PlainExport (
            orderBy="MATART"
        ) >>
        <<SqlOrder (
            order=9997
        ) >>
    {
        public String MATART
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLMATARTTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="MATART,BESCHREIBUNG,DISPLAYTEXT"
        ) >>
        <<SqlOrder (
            order=9998
        ) >>
    {
        public String LNGCODE
            <<PrimaryKey>>;
        public String MATART
            <<PrimaryKey>>;
        public String DISPLAYTEXT;
        public String BESCHREIBUNG;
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

    public stereotype VLMATTYP
        <<PlainExport (
            orderBy="MATTYP"
        ) >>
        <<SqlOrder (
            order=80
        ) >>
    {
        public String MATTYP
            <<PrimaryKey>>;
        public String MATBASETYPE;
        public String FLAGISENABLED;
        public String GRAPHIC;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String SHAPEBASETYPE;
    }

    public stereotype VLMATTYPTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="MATTYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=81
        ) >>
    {
        public String MATTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLMGMESTAG
        <<PlainExport (
            orderBy="MGMESTAG"
        ) >>
        <<SqlOrder (
            order=420
        ) >>
    {
        public String MGMESTAG
            <<PrimaryKey>>;
        public String FLAGINTERNAL;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLMGMESTAGTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="MGMESTAG,LNGCODE"
        ) >>
        <<SqlOrder (
            order=421
        ) >>
    {
        public String MGMESTAG
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLPLATZTYP
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\')",
            orderBy="PLATZTYP"
        ) >>
        <<SqlOrder (
            order=224
        ) >>
    {
        public String PLATZTYP
            <<PrimaryKey>>;
        public BigDecimal MATANZMAXDEFAULT;
        public BigDecimal LVUMAXDEFAULT;
        public BigDecimal LAGENRMAX;
        public String FLAGSTACKMANAGED;
        public String FLAGISENABLED;
        public String FLAGISPROTECTED;
        public String VIEWDIRECTIONDEFAULT;
        public String MATTYPDEFAULT;
        public BigDecimal MATWINKELDEFAULT;
        public String PILTYPE;
        public String PILDIRECTIONDEFAULT;
        public String PILALIGNMENT;
        public BigDecimal PILOFFSET;
        public String FLAGDYNATTRIBUTES;
        public BigDecimal MATHORIZONTALOFFSET;
        public String MATBLOCKINGRULE;
        public String MATLAYERCOMPLETION;
        public String MATLAYERFILLDIRECTION;
        public String FLAGSIDEVIEWNORMCOORD;
        public BigDecimal MAXSLOTDISPLAYLENGTH;
        public String FLAGSTRUCTUREDSTORAGE;
        public String FLAGLAYERMANAGED;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String FLAGISMERGEABLE;
        public String BULKTYPE;
    }

    public stereotype VLPLATZTYPTEXT
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\') AND LNGCODE IN (\'en\')",
            orderBy="PLATZTYP,LNGCODE"
        ) >>
        <<SqlOrder (
            order=225
        ) >>
    {
        public String PLATZTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLQMACTIONCODE
        <<PlainExport (
            orderBy="ACTIONCODEGROUP,ACTIONCODE"
        ) >>
        <<SqlOrder (
            order=620
        ) >>
    {
        public String ACTIONCODEGROUP
            <<PrimaryKey>>;
        public String ACTIONCODE
            <<PrimaryKey>>;
        public String ACTIONTYPE;
        public String FLAGISRESTRICTED;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLQMACTIONCODE2SET
        <<PlainExport (
            orderBy="ACTIONCODEGROUP, ACTIONCODESET, ACTIONCODE"
        ) >>
        <<SqlOrder (
            order=622
        ) >>
    {
        public String ACTIONCODEGROUP
            <<PrimaryKey>>;
        public String ACTIONCODESET
            <<PrimaryKey>>;
        public String ACTIONCODE
            <<PrimaryKey>>;
        public String ERSTELLER
            <<Ignore>>;
        public String FLAGISRESTRICTED;
        public Date ERSTELLDATUM
            <<Ignore>>;
        public String AENDERER
            <<Ignore>>;
        public Date AENDDATUM
            <<Ignore>>;
        public Date ARCHIVDATUM
            <<Ignore>>;
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLQMACTIONCODETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="ACTIONCODEGROUP,ACTIONCODE, LNGCODE"
        ) >>
        <<SqlOrder (
            order=621
        ) >>
    {
        public String ACTIONCODEGROUP
            <<PrimaryKey>>;
        public String ACTIONCODE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLSAMP_PLACE
        <<PlainExport (
            orderBy="SAMP_PLACE"
        ) >>
        <<SqlOrder (
            order=601
        ) >>
    {
        public String SAMP_PLACE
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLSAMP_PLACETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="SAMP_PLACE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=602
        ) >>
    {
        public String SAMP_PLACE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLSHIPPINGLOADMODE
        <<PlainExport (
            orderBy="SHIPPINGLOADMODE"
        ) >>
        <<SqlOrder (
            order=1120
        ) >>
    {
        public String SHIPPINGLOADMODE
            <<PrimaryKey>>;
        public String SHIPMODETYPE;
        public String MOTTYPE;
        public String FLAGRELEASEREQ;
        public String FLAGSECURINGREQ;
        public String FLAGFINISHREQ;
        public String FLAGSTARTUNRELEASED;
        public String FLAGFINISHUNRELEASED;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLSHIPPINGLOADMODETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="SHIPPINGLOADMODE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=1121
        ) >>
    {
        public String SHIPPINGLOADMODE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLSHIPPINGMODE
        <<PlainExport (
            orderBy="SHIPPINGMODE"
        ) >>
        <<SqlOrder (
            order=1122
        ) >>
    {
        public String SHIPPINGMODE
            <<PrimaryKey>>;
        public String SHIPMODETYPE;
        public String DEFAULTMOTTYPE;
        public String FLAGREQL4PICKLIST;
        public String FLAGREQL4RELEASE;
        public String FLAGSENDL4CONFIRMATION;
        public String L4CONFIRMATIONLEVEL;
        public String FLAGSHPPGCREATION;
        public String FLAGSHPPGRELEASEREQ;
        public String FLAGSHPPGFINISH;
        public String FLAGSHPPGAUTOFINISH;
        public String FLAGSHPPGAUTODELETE;
        public String AGTYP;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLSHIPPINGMODETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="SHIPPINGMODE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=1123
        ) >>
    {
        public String SHIPPINGMODE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLTMTYP
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\', \'YMMD\')",
            orderBy="TMTYP"
        ) >>
        <<SqlOrder (
            order=660
        ) >>
    {
        public String TMTYP
            <<PrimaryKey>>;
        public String FLAGTMDELETABLE;
        public String FLAGTMREGISTERENABLED;
        public String FLAGTMCREATEONREGISTERENABLED;
        public String FLAGLOADABLE;
        public String FLAGSELFLOADING;
        public String FLAGTRAREQSUPPORTED;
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
        public String FLAGSMCLOADABLE;
    }

    public stereotype VLTMTYPTEXT
        <<PlainExport (
            where="SYSTEM NOT IN (\'WTMMD\',\'YMMD\') AND LNGCODE IN (\'en\')",
            orderBy="TMTyp,LngCode"
        ) >>
        <<SqlOrder (
            order=670
        ) >>
    {
        public String TMTYP
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public String SYSTEM;
    }

    public stereotype VLTREQMATSELKEY
        <<PlainExport (
            orderBy="TREQMATSELKEY"
        ) >>
        <<SqlOrder (
            order=85
        ) >>
    {
        public String TREQMATSELKEY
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLTREQMATSELKEYTEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="TREQMATSELKEY,LNGCODE"
        ) >>
        <<SqlOrder (
            order=86
        ) >>
    {
        public String TREQMATSELKEY
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype VLTREQSCOPE
        <<PlainExport (
            orderBy="TREQSCOPE"
        ) >>
        <<SqlOrder (
            order=90
        ) >>
    {
        public String TREQSCOPE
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
        public String ETYPE;
        public String FLAGISACTIVE;
    }

    public stereotype VLTREQSCOPETEXT
        <<PlainExport (
            where="LNGCODE IN (\'en\')",
            orderBy="TREQSCOPE,LNGCODE"
        ) >>
        <<SqlOrder (
            order=91
        ) >>
    {
        public String TREQSCOPE
            <<PrimaryKey>>;
        public String LNGCODE
            <<PrimaryKey>>;
        public String BESCHREIBUNG;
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
        public BigDecimal UPDATEZAEHLER
            <<Ignore>>;
        public String SYSTEM;
    }

    public stereotype Virtual for Property
    {
        String refColumn;
        Stereotype refStereotype;
    }
}
