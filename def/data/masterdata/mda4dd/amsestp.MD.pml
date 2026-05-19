/**
 * Generated model by DD export
 * DB Url: jdbc:oracle:thin:@//s-afe-psi-dev03.europe.mittalco.com:1521/psi-o03-dev.europe.mittalco.com
 * User: amsestp
 * last change: $Author: mkoziel $ on $Date:: 2024-03-29 15:48:03 +0530 #$ $Revision: 4056 $
 */
model DD
{
    public class AGTYP2ANLAGE
    {
        public java.Object SE$002d$ST$002d$CCS1...CC
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-ST-CCS1",
                AGTYP="CC",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$ST$002d$CCS2...CC
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-ST-CCS2",
                AGTYP="CC",
                PRIO=2,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object QC...FQC
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="QC",
                AGTYP="FQC",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$HR$002d$HRM1...HR
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-HR-HRM1",
                AGTYP="HR",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object QC...IQC
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="QC",
                AGTYP="IQC",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$RP$002d$PAL...PAC
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-RP-PAL",
                AGTYP="PAC",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object AS$002d$CR$002d$PCL1...PL
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="AS-CR-PCL1",
                AGTYP="PL",
                PRIO=2,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$CR$002d$PCL1...PL
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-CR-PCL1",
                AGTYP="PL",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object AS$002d$CR$002d$PCL1...REP
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="AS-CR-PCL1",
                AGTYP="REP",
                PRIO=3,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object AS$002d$RP$002d$INL1...REP
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="AS-RP-INL1",
                AGTYP="REP",
                PRIO=4,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SC$002d$RP$002d$INL1...REP
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SC-RP-INL1",
                AGTYP="REP",
                PRIO=5,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$CR$002d$PCL1...REP
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-CR-PCL1",
                AGTYP="REP",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$WH$002d$WHS...REP
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-WH-WHS",
                AGTYP="REP",
                PRIO=2,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object RTS...RTS
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="RTS",
                AGTYP="RTS",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$SH$002d$SHP...RTS
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-SH-SHP",
                AGTYP="RTS",
                PRIO=2,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object SE$002d$CR$002d$PCL1...TL
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="SE-CR-PCL1",
                AGTYP="TL",
                PRIO=1,
                KZAUTOSETTLE="N"
            ) >>;
        public java.Object VIRTUAL...VFINRETPOI
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="VIRTUAL",
                AGTYP="VFINRETPOI",
                PRIO=0,
                SYSTEM="POLMD"
            ) >>;
        public java.Object VIRTUAL...WAIT4OD
            <<DD_Profile::AGTYP2ANLAGE (
                ANLAGE="VIRTUAL",
                AGTYP="WAIT4OD",
                PRIO=0,
                SYSTEM="POLMD"
            ) >>;
    }

    public class AG_STAMMDATEN
    {
        public java.Object CC
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="CC",
                BEREICH="SE-ST",
                ANLAGENART="CC",
                ERPVORLAGESCHLUESSEL="CC",
                MATTYPEINGANG="S",
                MATTYPAUSGANG="BR",
                KZLOADING="N",
                ALLOWEDFORREWORK="N",
                MGMESTAG="CC"
            ) >>;
        public java.Object FQC
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="FQC",
                ERPVORLAGESCHLUESSEL="FQC",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N",
                MGMESTAG="FQC"
            ) >>;
        public java.Object HR
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="HR",
                BEREICH="SE-HR",
                ANLAGENART="HRM",
                ERPVORLAGESCHLUESSEL="HR",
                MATTYPEINGANG="BR",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N",
                MGMESTAG="HR"
            ) >>;
        public java.Object IQC
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="IQC",
                ERPVORLAGESCHLUESSEL="IQC",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N"
            ) >>;
        public java.Object PAC
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="PAC",
                BEREICH="SE-RP",
                ERPVORLAGESCHLUESSEL="PAC",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N",
                MGMESTAG="PAC"
            ) >>;
        public java.Object PL
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="PL",
                BEREICH="SE-RP",
                ANLAGENART="PL",
                ERPVORLAGESCHLUESSEL="PL",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="Y",
                MGMESTAG="PL"
            ) >>;
        public java.Object REP
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="REP",
                ANLAGENART="REP",
                ERPVORLAGESCHLUESSEL="REP",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="Y",
                MGMESTAG="REP"
            ) >>;
        public java.Object RTS
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="RTS",
                ANLAGENART="VIRTUAL",
                ERPVORLAGESCHLUESSEL="RTS",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N"
            ) >>;
        public java.Object TL
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="TL",
                ANLAGENART="PL",
                ERPVORLAGESCHLUESSEL="TL",
                MATTYPEINGANG="RG",
                MATTYPAUSGANG="RG",
                KZLOADING="N",
                ALLOWEDFORREWORK="N"
            ) >>;
        public java.Object VFINRETPOI
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="VFINRETPOI",
                BESCHREIBUNG="Virtual final return step, e.g. for balancing in matPO handling",
                SYSTEM="POLMD"
            ) >>;
        public java.Object WAIT4OD
            <<DD_Profile::AG_STAMMDATEN (
                AGTYP="WAIT4OD",
                BESCHREIBUNG="Virtual step for material waiting for an answer to a request sent to OD",
                ANLAGENART="VIRTUAL",
                PRIMAERANLAGE="VIRTUAL",
                SYSTEM="POLMD"
            ) >>;
    }

    public class AG_STAMMDATENTEXT
    {
        public java.Object CC...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="CC",
                LNGCODE="en",
                BESCHREIBUNG="Casting of Slabs",
                DISPLAYTEXT="Casting of Slabs"
            ) >>;
        public java.Object FQC...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="FQC",
                LNGCODE="en",
                BESCHREIBUNG="Final Quality Check",
                DISPLAYTEXT="Final Quality Check"
            ) >>;
        public java.Object HR...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="HR",
                LNGCODE="en",
                BESCHREIBUNG="Hot Rolling",
                DISPLAYTEXT="Hot Rolling"
            ) >>;
        public java.Object IQC...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="IQC",
                LNGCODE="en",
                BESCHREIBUNG="Intermediate Quality Check",
                DISPLAYTEXT="Intermediate Quality Check"
            ) >>;
        public java.Object PAC...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="PAC",
                LNGCODE="en",
                BESCHREIBUNG="Packing",
                DISPLAYTEXT="Packing"
            ) >>;
        public java.Object PL...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="PL",
                LNGCODE="en",
                BESCHREIBUNG="Pickling",
                DISPLAYTEXT="Pickling"
            ) >>;
        public java.Object REP...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="REP",
                LNGCODE="en",
                BESCHREIBUNG="Inspection-Repairing-Sampling",
                DISPLAYTEXT="Inspection-Repairing-Sampling"
            ) >>;
        public java.Object RTS...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="RTS",
                LNGCODE="en",
                BESCHREIBUNG="Delivery",
                DISPLAYTEXT="Delivery"
            ) >>;
        public java.Object TL...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="TL",
                LNGCODE="en",
                BESCHREIBUNG="Tension Levelling/Skinpass",
                DISPLAYTEXT="Tension Levelling/Skinpass"
            ) >>;
        public java.Object VFINRETPOI...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="VFINRETPOI",
                LNGCODE="en",
                BESCHREIBUNG="Virtual final return step, e.g. for balancing in matPO handling",
                DISPLAYTEXT="Virt. final return point",
                SYSTEM="POLMD"
            ) >>;
        public java.Object WAIT4OD...en
            <<DD_Profile::AG_STAMMDATENTEXT (
                AGTYP="WAIT4OD",
                LNGCODE="en",
                BESCHREIBUNG="Virtual step for material waiting for an answer to a request sent to OD",
                DISPLAYTEXT="Virt. step for waiting for OD",
                SYSTEM="POLMD"
            ) >>;
    }

    public class ANLAGE
    {
        public java.Object AS$002d$CR$002d$PCL1
            <<DD_Profile::ANLAGE (
                ANLAGE="AS-CR-PCL1",
                ANLAGENART="PL",
                BEREICH="EXT",
                BESCHREIBUNG="Pickling",
                FELDBEZ="AS-CR-PCL1-LINE",
                FELDBEZZUGANG="AS-CR-PCL1-ENTRY",
                FELDBEZABGANG="AS-CR-PCL1-EXIT",
                ERPANLAGE="AS-CR-PCL1",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object AS$002d$RP$002d$INL1
            <<DD_Profile::ANLAGE (
                ANLAGE="AS-RP-INL1",
                ANLAGENART="REP",
                BEREICH="EXT",
                BESCHREIBUNG="Repairing",
                FELDBEZ="AS-RP-INL1-LINE",
                FELDBEZZUGANG="AS-RP-INL1-ENTRY",
                FELDBEZABGANG="AS-RP-INL1-EXIT",
                ERPANLAGE="AS-RP-INL1",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object QC
            <<DD_Profile::ANLAGE (
                ANLAGE="QC",
                ANLAGENART="VIRTUAL",
                BESCHREIBUNG="Quality check",
                ERPANLAGE="QC",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object RTS
            <<DD_Profile::ANLAGE (
                ANLAGE="RTS",
                ANLAGENART="VIRTUAL",
                BESCHREIBUNG="Ready to Ship",
                ERPANLAGE="RTS",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SC$002d$RP$002d$INL1
            <<DD_Profile::ANLAGE (
                ANLAGE="SC-RP-INL1",
                ANLAGENART="REP",
                BEREICH="EXT",
                BESCHREIBUNG="Repairing Sector",
                FELDBEZ="SC-RP-INL1-LINE",
                FELDBEZZUGANG="SC-RP-INL1-ENTRY",
                FELDBEZABGANG="SC-RP-INL1-EXIT",
                ERPANLAGE="SC-RP-INL1",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$CR$002d$PCL1
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-CR-PCL1",
                ANLAGENART="PL",
                BEREICH="SE-CR",
                BESCHREIBUNG="Pickling",
                FELDBEZ="SE-CR-PCL1-LINE",
                FELDBEZZUGANG="SE-CR-PCL1-ENTRY",
                FELDBEZABGANG="SE-CR-PCL1-EXIT",
                ERPANLAGE="SE-CR-PCL1",
                KZPROGRAMMIERT="Y",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$HR$002d$HRM1
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-HR-HRM1",
                ANLAGENART="HRM",
                BEREICH="SE-HR",
                BESCHREIBUNG="Hot Rolling Mill",
                FELDBEZ="SE-HR-HRM1-LINE",
                FELDBEZZUGANG="SE-HR-HRM1-ENTRY",
                FELDBEZABGANG="SE-HR-HRM1-EXIT",
                ERPANLAGE="SE-HR-HRM1",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$RP$002d$PAL
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-RP-PAL",
                ANLAGENART="PAC",
                BEREICH="SE-RP",
                BESCHREIBUNG="Packing - packing in the yard",
                FELDBEZ="SE-RP-PAL-LINE",
                FELDBEZZUGANG="SE-RP-PAL-ENTRY",
                FELDBEZABGANG="SE-RP-PAL-EXIT",
                ERPANLAGE="SE-RP-PAL",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$SH$002d$SHP
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-SH-SHP",
                ANLAGENART="VIRTUAL",
                BESCHREIBUNG="Shipping to external",
                ERPANLAGE="SE-SH-SHP",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$SH$002d$TRP
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-SH-TRP",
                ANLAGENART="VIRTUAL",
                BESCHREIBUNG="Shipping to other mill",
                ERPANLAGE="SE-SH-TRP",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$ST$002d$CCS1
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-ST-CCS1",
                ANLAGENART="CC",
                BEREICH="SE-ST",
                BESCHREIBUNG="Continuous Caster 1",
                FELDBEZ="SE-ST-CCS1-LINE",
                FELDBEZZUGANG="SE-ST-CCS1-ENTRY",
                FELDBEZABGANG="SE-ST-CCS1-EXIT",
                ERPANLAGE="SE-ST-CCS1",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$ST$002d$CCS2
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-ST-CCS2",
                ANLAGENART="CC",
                BEREICH="SE-ST",
                BESCHREIBUNG="Continuous Caster 2",
                FELDBEZ="SE-ST-CCS2-LINE",
                FELDBEZZUGANG="SE-ST-CCS2-ENTRY",
                FELDBEZABGANG="SE-ST-CCS2-EXIT",
                ERPANLAGE="SE-ST-CCS2",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object SE$002d$WH$002d$WHS
            <<DD_Profile::ANLAGE (
                ANLAGE="SE-WH-WHS",
                ANLAGENART="WAREHOUSE",
                BEREICH="SE-WH",
                BESCHREIBUNG="Warehouse",
                FELDBEZ="SE-WH-WHS-LINE",
                FELDBEZZUGANG="SE-WH-WHS-ENTRY",
                FELDBEZABGANG="SE-WH-WHS-EXIT",
                ERPANLAGE="SE-WH-WHS",
                KZPROGRAMMIERT="N",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0
            ) >>;
        public java.Object VIRTUAL
            <<DD_Profile::ANLAGE (
                ANLAGE="VIRTUAL",
                ANLAGENART="VIRTUAL",
                BESCHREIBUNG="Virtual line for internal use",
                CAPACITY_BALANCE=2,
                SHIFT_DURATION=480,
                CAPACITY_GRID=1440,
                PERFORMANCE_RATE=100,
                ALGORITHM=0,
                RM_BALANCE=0,
                DISPLAY_MODE=0,
                OBJECTS_DIVIDABLE=0,
                CAMPAIGN_INTERVAL_BACKWARD=0,
                CAMPAIGN_INTERVAL_FORWARD=0,
                SORT_INTERVAL_BACKWARD=0,
                SORT_INTERVAL_FORWARD=0,
                MAXTRANSITIONTIME=2880,
                MIDTRANSITIONTIME=1440,
                MINTRANSITIONTIME=480,
                PRODUCTIONFACTOR=1,
                SPLITTBUILDMODE=0,
                DYNMATCHABLE=0,
                DYNMINWEIGHT=0,
                SYSTEM="POLMD"
            ) >>;
    }

    public class ANLAGETEXT
    {
        public java.Object AS$002d$CR$002d$PCL1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="AS-CR-PCL1",
                LNGCODE="en",
                BESCHREIBUNG="External Pickling",
                DISPLAYTEXT="External Pickling"
            ) >>;
        public java.Object AS$002d$RP$002d$INL1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="AS-RP-INL1",
                LNGCODE="en",
                BESCHREIBUNG="Repairing",
                DISPLAYTEXT="Repairing"
            ) >>;
        public java.Object QC...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="QC",
                LNGCODE="en",
                BESCHREIBUNG="Quality check",
                DISPLAYTEXT="Quality check"
            ) >>;
        public java.Object RTS...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="RTS",
                LNGCODE="en",
                BESCHREIBUNG="Ready to Ship",
                DISPLAYTEXT="Ready to Ship"
            ) >>;
        public java.Object SC$002d$RP$002d$INL1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SC-RP-INL1",
                LNGCODE="en",
                BESCHREIBUNG="Repairing Sector",
                DISPLAYTEXT="Repairing Sector"
            ) >>;
        public java.Object SE$002d$CR$002d$PCL1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-CR-PCL1",
                LNGCODE="en",
                BESCHREIBUNG="Pickling",
                DISPLAYTEXT="Pickling"
            ) >>;
        public java.Object SE$002d$HR$002d$HRM1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-HR-HRM1",
                LNGCODE="en",
                BESCHREIBUNG="Hot Rolling Mill",
                DISPLAYTEXT="Hot Rolling Mill"
            ) >>;
        public java.Object SE$002d$RP$002d$PAL...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-RP-PAL",
                LNGCODE="en",
                BESCHREIBUNG="Packing",
                DISPLAYTEXT="Packing"
            ) >>;
        public java.Object SE$002d$SH$002d$SHP...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-SH-SHP",
                LNGCODE="en",
                BESCHREIBUNG="Shipping to external",
                DISPLAYTEXT="Shipping to external"
            ) >>;
        public java.Object SE$002d$SH$002d$TRP...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-SH-TRP",
                LNGCODE="en",
                BESCHREIBUNG="Shipping to other mill",
                DISPLAYTEXT="Shipping to other mill"
            ) >>;
        public java.Object SE$002d$ST$002d$CCS1...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-ST-CCS1",
                LNGCODE="en",
                BESCHREIBUNG="Continuous Caster 1",
                DISPLAYTEXT="Continuous Caster 1"
            ) >>;
        public java.Object SE$002d$ST$002d$CCS2...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-ST-CCS2",
                LNGCODE="en",
                BESCHREIBUNG="Continuous Caster 2",
                DISPLAYTEXT="Continuous Caster 2"
            ) >>;
        public java.Object SE$002d$WH$002d$WHS...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="SE-WH-WHS",
                LNGCODE="en",
                BESCHREIBUNG="Warehouse",
                DISPLAYTEXT="Warehouse"
            ) >>;
        public java.Object VIRTUAL...en
            <<DD_Profile::ANLAGETEXT (
                ANLAGE="VIRTUAL",
                LNGCODE="en",
                BESCHREIBUNG="Virtual line for internal use",
                DISPLAYTEXT="Virtual line (internal)",
                SYSTEM="POLMD"
            ) >>;
    }

    public class LINE2LINETIMECLASS
    {
    }

    public class MATCOORDSYS4LINE
    {
    }

    public class MATCOORDSYS4LINETEXT
    {
    }

    public class PGSTATECHANGE
    {
        public java.Object $002a$...$002a$...$0031$...$0032$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="2",
                FLAGALLOWED="Y",
                PETYP="Sperren",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0033$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                FLAGALLOWED="Y",
                PETYP="Freigabe",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0035$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="5",
                FLAGALLOWED="Y",
                PETYP="Loeschen",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0037$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="7",
                FLAGALLOWED="N",
                PETYP="Abbruch",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0032$...$0031$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="2",
                P_STATUSNEW="1",
                FLAGALLOWED="Y",
                PETYP="ZurPlanung",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0032$...$0035$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="2",
                P_STATUSNEW="5",
                FLAGALLOWED="Y",
                PETYP="Loeschen",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0031$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="1",
                FLAGALLOWED="Y",
                PETYP="StornoFreigabe",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0032$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="2",
                FLAGALLOWED="Y",
                PETYP="Sperren",
                SUBSYSTEMLIST="APS,PDA,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0034$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="4",
                FLAGALLOWED="Y",
                PETYP="InArbeit",
                SUBSYSTEMLIST="L2,PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0036$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="6",
                FLAGALLOWED="Y",
                PETYP="Unterbrechung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0037$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="7",
                FLAGALLOWED="N",
                PETYP="Abbruch",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0038$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="8",
                FLAGALLOWED="Y",
                PETYP="InVorbereitung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0039$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="9",
                FLAGALLOWED="Y",
                PETYP="Aktivierung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0035$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="5",
                FLAGALLOWED="Y",
                PETYP="Erledigt",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET,SAPR",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0036$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="6",
                FLAGALLOWED="Y",
                PETYP="Unterbrechung",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0037$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="7",
                FLAGALLOWED="N",
                PETYP="Abbruch",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0039$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="9",
                FLAGALLOWED="Y",
                PETYP="Aktivierung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0034$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="4",
                FLAGALLOWED="Y",
                PETYP="InArbeit",
                SUBSYSTEMLIST="L2,PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0037$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="7",
                FLAGALLOWED="Y",
                PETYP="Abbruch",
                SUBSYSTEMLIST="PDA,L2,APS,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0038$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="8",
                FLAGALLOWED="Y",
                PETYP="InVorbereitung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0039$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="9",
                FLAGALLOWED="Y",
                PETYP="Aktivierung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0037$...$0035$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="7",
                P_STATUSNEW="5",
                FLAGALLOWED="Y",
                PETYP="Loeschen",
                SUBSYSTEMLIST="PDA,APS,DIALOG,OFFICE,PPL,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0033$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="3",
                FLAGALLOWED="Y",
                PETYP="StornoInVorbereitung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0034$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="4",
                FLAGALLOWED="Y",
                PETYP="InArbeit",
                SUBSYSTEMLIST="L2,PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0036$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="6",
                FLAGALLOWED="Y",
                PETYP="Unterbrechung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0039$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="9",
                FLAGALLOWED="Y",
                PETYP="Aktivierung",
                SUBSYSTEMLIST="PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0033$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="3",
                FLAGALLOWED="Y",
                PETYP="Freigabe",
                SUBSYSTEMLIST="L2,PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0034$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="4",
                FLAGALLOWED="Y",
                PETYP="InArbeit",
                SUBSYSTEMLIST="L2,PDA,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0035$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="5",
                FLAGALLOWED="Y",
                PETYP="Loeschen",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0036$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="6",
                FLAGALLOWED="Y",
                PETYP="Unterbrechung",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0038$
            <<DD_Profile::PGSTATECHANGE (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="8",
                FLAGALLOWED="Y",
                PETYP="InVorbereitung",
                SUBSYSTEMLIST="PDA,L2,DIALOG,OFFICE,WEBTABLET",
                SYSTEM="SEMMD"
            ) >>;
    }

    public class PGSTATECHANGEHANDLER
    {
        public java.Object $002a$...$002a$...$0031$...$0033$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGFreigeben",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0033$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventCreation",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0033$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpQMSemInterfacePrx.TriggerPGRChar4QM",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0033$...POST...$0034$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=4,
                HANDLER="kmpSEMPgPrx.handleChars4ProcessData",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0031$...$0033$...PRE...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="1",
                P_STATUSNEW="3",
                HANDLERTYPE="PRE",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.checkPGFreigeben",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0032$...$0035$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="2",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGDelete",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0032$...$0035$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="2",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0031$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="1",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0031$...PRE...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="1",
                HANDLERTYPE="PRE",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.preCancelPGFreigeben",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0034$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="4",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0037$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0038$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="8",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0038$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="8",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpQMSemInterfacePrx.TriggerSamplePlanning",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0033$...$0039$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="3",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrx.triggerPGProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0035$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0036$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="6",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0036$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="6",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.interruptAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0037$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0037$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.deleteAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0037$...PRE...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="7",
                HANDLERTYPE="PRE",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.prePGCancel",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0039$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGActivate",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0039$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0034$...$0039$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="4",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpSEMPgPrx.triggerPGProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0034$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="4",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0034$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="4",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.updateAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0037$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0037$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.deleteAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0037$...POST...$0031$0
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="7",
                HANDLERTYPE="POST",
                ORDERNO=10,
                HANDLER="kmpSEMPgPrj.postPGCancel",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0037$...PRE...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="7",
                HANDLERTYPE="PRE",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.prePGCancel",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0038$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="8",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0039$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGActivate",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0039$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0039$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpGGenIPCPESL2Prj.updateAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0036$...$0039$...POST...$0034$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="6",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=4,
                HANDLER="kmpSEMPgPrx.triggerPGProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0037$...$0035$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="7",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGDelete",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0037$...$0035$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="7",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0033$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0033$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="3",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpQMSEMInterface.UndoSamplePlanning",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0034$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="4",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0036$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="6",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0039$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGActivate",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0039$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.releaseAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0039$...POST...$0033$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=3,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0038$...$0039$...POST...$0034$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="8",
                P_STATUSNEW="9",
                HANDLERTYPE="POST",
                ORDERNO=4,
                HANDLER="kmpSEMPgPrx.triggerPGProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0034$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="4",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0035$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpSEMPgPrj.postPGDelete",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0035$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="5",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventDeletion",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0036$...POST...$0031$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="6",
                HANDLERTYPE="POST",
                ORDERNO=1,
                HANDLER="kmpWTMApiSndPES.sendLineSeqEventChange",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0036$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="6",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.interruptAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object $002a$...$002a$...$0039$...$0038$...POST...$0032$
            <<DD_Profile::PGSTATECHANGEHANDLER (
                ANLAGENART="*",
                ANLAGE="*",
                P_STATUSOLD="9",
                P_STATUSNEW="8",
                HANDLERTYPE="POST",
                ORDERNO=2,
                HANDLER="kmpGGenIPCPESL2Prj.deleteAsyProcessDataPES2L2",
                FLAGCATCHEXCEPTION="N",
                SYSTEM="PESMD"
            ) >>;
    }

    public class POLSTATECHANGE
    {
        public java.Object BA...BR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BA...BR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="BR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BA...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BA...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BA...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BA...UA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="UA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BA...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BA...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BA",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BC...BP...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BC",
                F_STATUSOLD="BP",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BC...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BC",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BL...BA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BL...BA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="BA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BL...BR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BL...BR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="BR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BL...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BL...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BL",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BP...BA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BP...BA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="BA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BP...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BP...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BP...ET...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="ET",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BP...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BP...UA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="UA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BP...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BP...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BP",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BR...BA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BR...BA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="BA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BR...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BR...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BR...ET...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="ET",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BR...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BR...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BR...UR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="UR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BR...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BR",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BS...BA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...BL...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="BL",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...BL...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="BL",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BS...BR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...ET...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="ET",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object BS...UA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="UA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object BS...UR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="UR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object BS...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="BS",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object EA...BC...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="EA",
                F_STATUSOLD="BC",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object EA...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="EA",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object ET...BA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...BC...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BC",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...BL...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BL",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object ET...BL...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BL",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...BP...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BP",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object ET...BP...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BP",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...BR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object ET...BR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object ET...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...EA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="EA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object ET...UR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="UR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object ET...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="ET",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                ADDCHECK="entPOLStateCheckPrj.addCheckChangeFAUState2ET",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOclose"
            ) >>;
        public java.Object UA...BA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UA...BA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UA...BP...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BP",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UA...BP...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BP",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UA...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UA...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UA...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object UA...UR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="UR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UA...UR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UA",
                F_STATUSOLD="UR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UR...BR...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UR...BR...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="BR",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UR...BS...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UR...BS...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="BS",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
        public java.Object UR...ET...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="ET",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UR...ET...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="ET",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOreopen"
            ) >>;
        public java.Object UR...UA...FAG...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="UA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStepStateChange"
            ) >>;
        public java.Object UR...UA...FAU...PES
            <<DD_Profile::POLSTATECHANGE (
                F_STATUSNEW="UR",
                F_STATUSOLD="UA",
                OBJNAME="FAU",
                POL_SYSTEM="PES",
                KINDOFCHANGE="B",
                SENDMSG2L4="kmpERP4POLCtx.sendForPOStateChange"
            ) >>;
    }

    public class POLSTATEFIND
    {
        public java.Object BA...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="BA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object BL...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="BL",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object BR...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="BR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object BS...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="BS",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object ET...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="ET",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object FAGSequenced...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="FAGSequenced",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object FAGUnSequenced...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="FAGUnSequenced",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object MatAllocate...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="MatAllocate",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object MatDeAllocate...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="MatDeAllocate",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object RecalcProxyPoStep...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="RecalcProxyPoStep",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object ReopenPO...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="ReopenPO",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2Action"
            ) >>;
        public java.Object UA...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="UA",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
        public java.Object UR...FAG...PES
            <<DD_Profile::POLSTATEFIND (
                ACTION="UR",
                OBJNAME="FAG",
                POL_SYSTEM="PES",
                GETSTATE="entPOLStatePrj.getFAG_Status2FAU_Status"
            ) >>;
    }

    public class RE_CONTEXT
    {
        public java.Object CHEMRESULTMAPPING_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="CHEMRESULTMAPPING_CTX",
                DESCRIPTION="Quality element measurement from Factory Model Batch-Analysis tables",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object DEF_AUTOSETTLE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="DEF_AUTOSETTLE_CTX",
                DESCRIPTION="Defect auto-settle rules",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object DF_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="DF_CTX",
                DESCRIPTION="Destination finding context",
                SYSTEM="DFMD"
            ) >>;
        public java.Object DUMMY_QMDM_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="DUMMY_QMDM_CTX",
                DESCRIPTION="Dummy context for QMDM component",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object EMPTY_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="EMPTY_CTX",
                DESCRIPTION="empty context for PRE rules",
                SYSTEM="PRE"
            ) >>;
        public java.Object EXTENTELEMIPLAN_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="EXTENTELEMIPLAN_CTX",
                DESCRIPTION="Quality element targets from Factory Model Analysis tables",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object GRADECHAIN_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="GRADECHAIN_CTX",
                DESCRIPTION="Context QMCHAIN",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object ILOT2PAM
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="ILOT2PAM",
                DESCRIPTION="Context is used for rules providing configuration for interface for data transfer from ILot to PAM",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object IPLANASSIGN4EXT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="IPLANASSIGN4EXT_CTX",
                DESCRIPTION="Inspection Plan Assignment for external samples",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object IPLANASSIGN4REWORK_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="IPLANASSIGN4REWORK_CTX",
                DESCRIPTION="Inspection Plan Assignment for Rework POs",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object IPLANASSIGN4RM_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="IPLANASSIGN4RM_CTX",
                DESCRIPTION="Inspection Plan Assignment for raw material",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object IPLANASSIGN_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="IPLANASSIGN_CTX",
                DESCRIPTION="Inspection Plan Assignment",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object IPLANMODIFY_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="IPLANMODIFY_CTX",
                DESCRIPTION="Inspection Plan Modification",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LINECAPCHK_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="LINECAPCHK_CTX",
                DESCRIPTION="Line capability check",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MR_Stages2Mat_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="MR_Stages2Mat_CTX",
                DESCRIPTION="Material reservation: Context for assignment of production stages to each material",
                SYSTEM="MRMD"
            ) >>;
        public java.Object PRM_CAMPTYPE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_CAMPTYPE_CTX",
                DESCRIPTION="Context for Campaign Type in PRM",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_DYNATTR_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_DYNATTR_CTX",
                DESCRIPTION="Context for Dynamic Attributes in PRM",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_ENERCONS_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_ENERCONS_CTX",
                DESCRIPTION="Context for Energy Consumption in PRM",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_MATCHING_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_MATCHING_CTX",
                DESCRIPTION="context for PRM matching rules - is populated with rule activation",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_PRODRATE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_PRODRATE_CTX",
                DESCRIPTION="Context for Productivity Rate in PRM",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_RESTIME_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_RESTIME_CTX",
                DESCRIPTION="Context for Residence Time in PRM",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRM_TRANSTIME_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRM_TRANSTIME_CTX",
                DESCRIPTION="Context for Transition Time",
                SYSTEM="PRE"
            ) >>;
        public java.Object PRODCALCMAT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="PRODCALCMAT_CTX",
                DESCRIPTION="Material properties calculation context",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QDCOLLECT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QDCOLLECT_CTX",
                DESCRIPTION="Quality Decision: Automatic data collection",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QDCREATE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QDCREATE_CTX",
                DESCRIPTION="Quality Decision Creation",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QDEXEC_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QDEXEC_CTX",
                DESCRIPTION="Quality Decision Execution",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QDTACCREATE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QDTACCREATE_CTX",
                DESCRIPTION="Quality Decision TAC Creation",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAUILOT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAUILOT_CTX",
                DESCRIPTION="Quality Automation context for QD lots",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAUTOMATION_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAUTOMATION_CTX",
                DESCRIPTION="Quality Automation context",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAU_ILOT2PAM_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAU_ILOT2PAM_CTX",
                DESCRIPTION="ILot Auto Archiving (Step 2 rules)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAU_PPAR2ILOT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAU_PPAR2ILOT_CTX",
                DESCRIPTION="Quality: Copy Process Data as Test Results (Step 2 rules)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAU_QDSTA_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAU_QDSTA_CTX",
                DESCRIPTION="Quality Auto Status on QD Lot (Step 2 rules)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAU_REWORK_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAU_REWORK_CTX",
                DESCRIPTION="Quality Auto Rework (Step 2 rules)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMAU_WFDEFECT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMAU_WFDEFECT_CTX",
                DESCRIPTION="Quality Auto Workflow Defects (Step 2 rules)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMPROCESS_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMPROCESS_CTX",
                DESCRIPTION="Quality Process Context",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMPROCESS_TIME_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMPROCESS_TIME_CTX",
                DESCRIPTION="Quality Process Time Context",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMPTL_CLOSINGOPTS_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMPTL_CLOSINGOPTS_CTX",
                DESCRIPTION="Planned Test Lot closing options",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object QMPTL_PARAMS_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="QMPTL_PARAMS_CTX",
                DESCRIPTION="Planned Test Lot parameter calculation",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object RULETYPESTATUS_CALCULATION
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="RULETYPESTATUS_CALCULATION",
                DESCRIPTION="status calculation (plausibility or Caluclation or Calculation after timeout)  by InspectionLotCh.datasource",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object SAMPRES_CH_CALC_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="SAMPRES_CH_CALC_CTX",
                DESCRIPTION="Characteristic calculation context",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SIS2DEFECT_MAPPING
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="SIS2DEFECT_MAPPING",
                DESCRIPTION="SIS defects mapping to Mat defects context",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object SMC_ISLOCATIONEMPTY_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="SMC_ISLOCATIONEMPTY_CTX",
                DESCRIPTION="Context Stock Management Empty Locaton",
                SYSTEM="SMCMD"
            ) >>;
        public java.Object TAC$002d$AMR
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TAC-AMR",
                DESCRIPTION="TAC Context at Material Receipt",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TAC$002d$A_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TAC-A_CTX",
                DESCRIPTION="TAC Context",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object TAC$002d$B_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TAC-B_CTX",
                DESCRIPTION="TAC Context",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object TEST_REQUIREMENT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TEST_REQUIREMENT_CTX",
                DESCRIPTION="Test requirement context",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TEST_REQ_EDIT_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TEST_REQ_EDIT_CTX",
                DESCRIPTION="Context for rules to change Test requirements",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TEST_REQ_RESTRICTION_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TEST_REQ_RESTRICTION_CTX",
                DESCRIPTION="Test requirement restriction rules",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TEST_REQ_TEMPLATE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TEST_REQ_TEMPLATE_CTX",
                DESCRIPTION="Context for rules to create Test requirements from templates",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TIAUTOAPPROVE_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TIAUTOAPPROVE_CTX",
                DESCRIPTION="Rule context for test auto-approval rules",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object TP_DefaultDuration_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TP_DefaultDuration_CTX",
                DESCRIPTION="Context TP default duration",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object TP_DefaultTransportDuration_CTX
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TP_DefaultTransportDuration_CTX",
                DESCRIPTION="Context Transport default duration",
                SYSTEM="SEMMD"
            ) >>;
        public java.Object TV
            <<DD_Profile::RE_CONTEXT (
                CONTEXT_ID="TV",
                DESCRIPTION="TV - context",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class SEM_GANTTRESOURCE
    {
    }

    public class SUBANLAGE
    {
    }

    public class SUBANLAGETEXT
    {
    }

    public class VLANLAGENART
    {
        public java.Object CC
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="CC"
            ) >>;
        public java.Object HRM
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="HRM"
            ) >>;
        public java.Object PAC
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="PAC"
            ) >>;
        public java.Object PL
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="PL"
            ) >>;
        public java.Object REP
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="REP"
            ) >>;
        public java.Object VIRTUAL
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="VIRTUAL",
                SYSTEM="POLMD"
            ) >>;
        public java.Object WAREHOUSE
            <<DD_Profile::VLANLAGENART (
                ANLAGENART="WAREHOUSE"
            ) >>;
    }

    public class VLANLAGENARTTEXT
    {
        public java.Object CC...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="CC",
                LNGCODE="en",
                BESCHREIBUNG="Continuous Caster",
                DISPLAYTEXT="Continuous Caster"
            ) >>;
        public java.Object HRM...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="HRM",
                LNGCODE="en",
                BESCHREIBUNG="Hot Rolling Mill",
                DISPLAYTEXT="Hot Rolling Mill"
            ) >>;
        public java.Object PAC...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="PAC",
                LNGCODE="en",
                BESCHREIBUNG="Packing",
                DISPLAYTEXT="Packing"
            ) >>;
        public java.Object PL...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="PL",
                LNGCODE="en",
                BESCHREIBUNG="Pickling",
                DISPLAYTEXT="Pickling"
            ) >>;
        public java.Object REP...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="REP",
                LNGCODE="en",
                BESCHREIBUNG="Repairing",
                DISPLAYTEXT="Repairing"
            ) >>;
        public java.Object VIRTUAL...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="VIRTUAL",
                LNGCODE="en",
                BESCHREIBUNG="Virtual line type",
                DISPLAYTEXT="Virtual",
                SYSTEM="POLMD"
            ) >>;
        public java.Object WAREHOUSE...en
            <<DD_Profile::VLANLAGENARTTEXT (
                ANLAGENART="WAREHOUSE",
                LNGCODE="en",
                BESCHREIBUNG="Warehouse",
                DISPLAYTEXT="Warehouse"
            ) >>;
    }

    public class VLANLAGENZEITKLASSE1
    {
        public java.Object BR
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="BR",
                ZEITART="PT",
                SYSTEM="OTMD"
            ) >>;
        public java.Object GRZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="GRZ",
                ZEITART="SZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object MZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="MZ",
                ZEITART="BZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object NHZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="NHZ",
                ZEITART="BZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object NNZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="NNZ",
                ZEITART="BZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="PD",
                ZEITART="PT",
                SYSTEM="OTMD"
            ) >>;
        public java.Object RPZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="RPZ",
                ZEITART="SZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object SCZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="SCZ",
                ZEITART="BZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object SRZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="SRZ",
                ZEITART="SZ",
                SYSTEM="OTMD"
            ) >>;
        public java.Object UZ
            <<DD_Profile::VLANLAGENZEITKLASSE1 (
                AZKLASSE1="UZ",
                ZEITART="BZ",
                SYSTEM="OTMD"
            ) >>;
    }

    public class VLANLAGENZEITKLASSE1TEXT
    {
        public java.Object BR...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="BR",
                LNGCODE="en",
                BESCHREIBUNG="Breakdown",
                DISPLAYTEXT="Breakdown",
                SYSTEM="OTMD"
            ) >>;
        public java.Object GRZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="GRZ",
                LNGCODE="en",
                BESCHREIBUNG="legal rest period (IP)",
                DISPLAYTEXT="legal rest period",
                SYSTEM="OTMD"
            ) >>;
        public java.Object MZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="MZ",
                LNGCODE="en",
                BESCHREIBUNG="non-interrupting downtime (QL)",
                DISPLAYTEXT="non-interrupting downtime",
                SYSTEM="OTMD"
            ) >>;
        public java.Object NHZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="NHZ",
                LNGCODE="en",
                BESCHREIBUNG="production time",
                DISPLAYTEXT="production",
                SYSTEM="OTMD"
            ) >>;
        public java.Object NNZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="NNZ",
                LNGCODE="en",
                BESCHREIBUNG="setup time (ST)",
                DISPLAYTEXT="setup time",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="PD",
                LNGCODE="en",
                BESCHREIBUNG="Planned downtime",
                DISPLAYTEXT="Planned downtime",
                SYSTEM="OTMD"
            ) >>;
        public java.Object RPZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="RPZ",
                LNGCODE="en",
                BESCHREIBUNG="planned repair time (MT)",
                DISPLAYTEXT="planned repair time",
                SYSTEM="OTMD"
            ) >>;
        public java.Object SCZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="SCZ",
                LNGCODE="en",
                BESCHREIBUNG="shift",
                DISPLAYTEXT="shift",
                SYSTEM="OTMD"
            ) >>;
        public java.Object SRZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="SRZ",
                LNGCODE="en",
                BESCHREIBUNG="additional rest period (IT)",
                DISPLAYTEXT="additional rest period",
                SYSTEM="OTMD"
            ) >>;
        public java.Object UZ...en
            <<DD_Profile::VLANLAGENZEITKLASSE1TEXT (
                AZKLASSE1="UZ",
                LNGCODE="en",
                BESCHREIBUNG="downtime (DT)",
                DISPLAYTEXT="downtime",
                SYSTEM="OTMD"
            ) >>;
    }

    public class VLANLAGENZEITKLASSE2
    {
        public java.Object BR...FB
            <<DD_Profile::VLANLAGENZEITKLASSE2 (
                AZKLASSE1="BR",
                FEKLASSE2="FB",
                ZEITART="PT",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD...FD
            <<DD_Profile::VLANLAGENZEITKLASSE2 (
                AZKLASSE1="PD",
                FEKLASSE2="FD",
                ZEITART="PT",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD...LP
            <<DD_Profile::VLANLAGENZEITKLASSE2 (
                AZKLASSE1="PD",
                FEKLASSE2="LP",
                ZEITART="PT",
                SYSTEM="OTMD"
            ) >>;
    }

    public class VLANLAGENZEITKLASSE2TEXT
    {
        public java.Object BR...FB...en
            <<DD_Profile::VLANLAGENZEITKLASSE2TEXT (
                AZKLASSE1="BR",
                FEKLASSE2="FB",
                LNGCODE="en",
                BESCHREIBUNG="Breakdown",
                DISPLAYTEXT="Breakdown",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD...FD...en
            <<DD_Profile::VLANLAGENZEITKLASSE2TEXT (
                AZKLASSE1="PD",
                FEKLASSE2="FD",
                LNGCODE="en",
                BESCHREIBUNG="Full downtime",
                DISPLAYTEXT="Full downtime",
                SYSTEM="OTMD"
            ) >>;
        public java.Object PD...LP...en
            <<DD_Profile::VLANLAGENZEITKLASSE2TEXT (
                AZKLASSE1="PD",
                FEKLASSE2="LP",
                LNGCODE="en",
                BESCHREIBUNG="Low performance downtime",
                DISPLAYTEXT="Low performance",
                SYSTEM="OTMD"
            ) >>;
    }

    public class VLANLAGENZEITKLASSE3
    {
    }

    public class VLANLAGENZEITKLASSE3TEXT
    {
    }

    public class VLAUFTRAGSART
    {
        public java.Object CA
            <<DD_Profile::VLAUFTRAGSART (
                AUFTRAGSART="CA",
                ERPAUFTRAGSART="CA"
            ) >>;
        public java.Object CAX
            <<DD_Profile::VLAUFTRAGSART (
                AUFTRAGSART="CAX",
                ERPAUFTRAGSART="CAX"
            ) >>;
        public java.Object MTO
            <<DD_Profile::VLAUFTRAGSART (
                AUFTRAGSART="MTO",
                ERPAUFTRAGSART="MTO"
            ) >>;
        public java.Object REWORK
            <<DD_Profile::VLAUFTRAGSART (
                AUFTRAGSART="REWORK",
                ERPAUFTRAGSART="REWORK"
            ) >>;
        public java.Object VIRTUAL
            <<DD_Profile::VLAUFTRAGSART (
                AUFTRAGSART="VIRTUAL",
                ERPAUFTRAGSART="VIRTUAL"
            ) >>;
    }

    public class VLAUFTRAGSARTTEXT
    {
        public java.Object VIRTUAL...en
            <<DD_Profile::VLAUFTRAGSARTTEXT (
                AUFTRAGSART="VIRTUAL",
                LNGCODE="en",
                BESCHREIBUNG="Virtual PO for allocating Heat"
            ) >>;
    }

    public class VLBEREICH
    {
        public java.Object EXT
            <<DD_Profile::VLBEREICH (
                BEREICH="EXT",
                SYSTEM="PRJMD"
            ) >>;
        public java.Object SE$002d$CR
            <<DD_Profile::VLBEREICH (
                BEREICH="SE-CR",
                SYSTEM="PRJMD"
            ) >>;
        public java.Object SE$002d$HR
            <<DD_Profile::VLBEREICH (
                BEREICH="SE-HR",
                SYSTEM="PRJMD"
            ) >>;
        public java.Object SE$002d$RP
            <<DD_Profile::VLBEREICH (
                BEREICH="SE-RP",
                SYSTEM="PRJMD"
            ) >>;
        public java.Object SE$002d$ST
            <<DD_Profile::VLBEREICH (
                BEREICH="SE-ST",
                SYSTEM="PRJMD"
            ) >>;
        public java.Object SE$002d$WH
            <<DD_Profile::VLBEREICH (
                BEREICH="SE-WH",
                SYSTEM="PRJMD"
            ) >>;
    }

    public class VLBEREICHTEXT
    {
        public java.Object EXT...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="EXT",
                LNGCODE="en",
                BESCHREIBUNG="External area (logical area for all external lines)",
                DISPLAYTEXT="External area"
            ) >>;
        public java.Object SE$002d$CR...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="SE-CR",
                LNGCODE="en",
                BESCHREIBUNG="Pickling Area",
                DISPLAYTEXT="Pickling Area"
            ) >>;
        public java.Object SE$002d$HR...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="SE-HR",
                LNGCODE="en",
                BESCHREIBUNG="Hot Rolling Area",
                DISPLAYTEXT="Hot Rolling Area"
            ) >>;
        public java.Object SE$002d$RP...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="SE-RP",
                LNGCODE="en",
                BESCHREIBUNG="Packing Area",
                DISPLAYTEXT="Packing Area"
            ) >>;
        public java.Object SE$002d$ST...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="SE-ST",
                LNGCODE="en",
                BESCHREIBUNG="steel making area",
                DISPLAYTEXT="steel making area"
            ) >>;
        public java.Object SE$002d$WH...en
            <<DD_Profile::VLBEREICHTEXT (
                BEREICH="SE-WH",
                LNGCODE="en",
                BESCHREIBUNG="Warehouse Area",
                DISPLAYTEXT="Warehouse Area"
            ) >>;
    }

    public class VLBEWERTUNGTECHNISCH
    {
    }

    public class VLBEWERTUNGTECHNISCHTEXT
    {
    }

    public class VLCATEGORY
    {
        public java.Object CC...POSTEPMAT...SE$002d$ST$002d$CCS1
            <<DD_Profile::VLCATEGORY (
                CATEGORY="CC",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="SE-ST-CCS1"
            ) >>;
        public java.Object DEFAULT...PO...DEFAULT
            <<DD_Profile::VLCATEGORY (
                CATEGORY="DEFAULT",
                CATEGORYTYPE="PO",
                SUBCATEGORY="DEFAULT",
                DESCRIPTION="Production order (FAU)",
                SYSTEM="PDSMD"
            ) >>;
        public java.Object DEFAULT...POREWORK...DEFAULT
            <<DD_Profile::VLCATEGORY (
                CATEGORY="DEFAULT",
                CATEGORYTYPE="POREWORK",
                SUBCATEGORY="DEFAULT",
                DESCRIPTION="Production order (FAU) for Rework Header fields",
                SYSTEM="PESMD"
            ) >>;
        public java.Object HR...POSTEPMAT...SE$002d$HR$002d$HRM1
            <<DD_Profile::VLCATEGORY (
                CATEGORY="HR",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="SE-HR-HRM1"
            ) >>;
        public java.Object PAC...POSTEPMAT...SE$002d$RP$002d$PAL
            <<DD_Profile::VLCATEGORY (
                CATEGORY="PAC",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="SE-RP-PAL"
            ) >>;
        public java.Object PL...POSTEPMAT...AS$002d$CR$002d$PCL1
            <<DD_Profile::VLCATEGORY (
                CATEGORY="PL",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="AS-CR-PCL1"
            ) >>;
        public java.Object PL...POSTEPMAT...SE_CR_PCL1
            <<DD_Profile::VLCATEGORY (
                CATEGORY="PL",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="SE_CR_PCL1"
            ) >>;
        public java.Object REP...POSTEPMAT...SE$002d$WH$002d$WHS
            <<DD_Profile::VLCATEGORY (
                CATEGORY="REP",
                CATEGORYTYPE="POSTEPMAT",
                SUBCATEGORY="SE-WH-WHS"
            ) >>;
    }

    public class VLCATEGORYTEXT
    {
        public java.Object PO...DEFAULT...DEFAULT...en
            <<DD_Profile::VLCATEGORYTEXT (
                CATEGORYTYPE="PO",
                CATEGORY="DEFAULT",
                SUBCATEGORY="DEFAULT",
                LNGCODE="en",
                DISPLAYTEXT="Default",
                DESCRIPTION="Default",
                SYSTEM="PDSMD"
            ) >>;
    }

    public class VLEQUIPWFSTATUS
    {
        public java.Object TRAILER_DEF...FREE
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRAILER_DEF...LOCKED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRAILER_DEF...NEW
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRAILER_DEF...OLD
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRAILER_DEF...USED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRUCK_DEF...FREE
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRUCK_DEF...LOCKED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRUCK_DEF...NEW
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRUCK_DEF...OLD
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object TRUCK_DEF...USED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object WAGON_DEF...FREE
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object WAGON_DEF...LOCKED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object WAGON_DEF...NEW
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object WAGON_DEF...OLD
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
        public java.Object WAGON_DEF...USED
            <<DD_Profile::VLEQUIPWFSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                SYSTEM="YMMD",
                FLAGINHERITED="N",
                FLAGFINAL="N"
            ) >>;
    }

    public class VLEQUIPWFSTATUSTEXT
    {
        public java.Object TRAILER_DEF...FREE...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...LOCKED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...NEW...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...OLD...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...USED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...FREE...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...LOCKED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...NEW...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...OLD...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...USED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...FREE...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...LOCKED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...NEW...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...OLD...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...USED...en
            <<DD_Profile::VLEQUIPWFSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
    }

    public class VLEQUIPWFSUBSTATUS
    {
        public java.Object TRAILER_DEF...FREE...FREE
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="FREE",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...LOCKED...LOCKED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="LOCKED",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...NEW...NEW
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="NEW",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...OLD...OLD
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="OLD",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...USED...USED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="USED",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...FREE...FREE
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="FREE",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...LOCKED...LOCKED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="LOCKED",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...NEW...NEW
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="NEW",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...OLD...OLD
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="OLD",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...USED...USED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="USED",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...FREE...FREE
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="FREE",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...LOCKED...LOCKED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="LOCKED",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...NEW...NEW
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="NEW",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...OLD...OLD
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="OLD",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...USED...USED
            <<DD_Profile::VLEQUIPWFSUBSTATUS (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                DESCRIPTION="Standard",
                ORDNO=1,
                STATUSCODE="USED",
                SYSTEM="YMMD"
            ) >>;
    }

    public class VLEQUIPWFSUBSTATUSTEXT
    {
        public java.Object TRAILER_DEF...FREE...FREE...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...LOCKED...LOCKED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...NEW...NEW...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...OLD...OLD...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRAILER_DEF...USED...USED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRAILER_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...FREE...FREE...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...LOCKED...LOCKED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...NEW...NEW...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...OLD...OLD...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object TRUCK_DEF...USED...USED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="TRUCK_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...FREE...FREE...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="FREE",
                WFSUBSTATUS="FREE",
                LNGCODE="en",
                DISPLAYTEXT="free",
                DESCRIPTION="Equipment is free",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...LOCKED...LOCKED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="LOCKED",
                WFSUBSTATUS="LOCKED",
                LNGCODE="en",
                DISPLAYTEXT="locked",
                DESCRIPTION="Equipment is locked",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...NEW...NEW...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="NEW",
                WFSUBSTATUS="NEW",
                LNGCODE="en",
                DISPLAYTEXT="new",
                DESCRIPTION="Equipment is new",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...OLD...OLD...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="OLD",
                WFSUBSTATUS="OLD",
                LNGCODE="en",
                DISPLAYTEXT="old",
                DESCRIPTION="Equipment is out of order",
                SYSTEM="YMMD"
            ) >>;
        public java.Object WAGON_DEF...USED...USED...en
            <<DD_Profile::VLEQUIPWFSUBSTATUSTEXT (
                EQUIPMENTTYPE="WAGON_DEF",
                WFSTATUS="USED",
                WFSUBSTATUS="USED",
                LNGCODE="en",
                DISPLAYTEXT="used",
                DESCRIPTION="Equipment is in use",
                SYSTEM="YMMD"
            ) >>;
    }

    public class VLFEHLERMANDANT
    {
        public java.Object Default
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="Default",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object OD
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="OD",
                SYSTEM="OD"
            ) >>;
        public java.Object PES$002d$S
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="PES-S",
                SYSTEM="PESMD"
            ) >>;
        public java.Object POL
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="POL",
                SYSTEM="POL"
            ) >>;
        public java.Object RD4PSI
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="RD4PSI",
                SYSTEM="RD4PSI"
            ) >>;
        public java.Object SAP
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SYSTEM
            <<DD_Profile::VLFEHLERMANDANT (
                FEHLERMANDANT="SYSTEM",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFEHLERMANDANTTEXT
    {
        public java.Object Default...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="Default",
                LNGCODE="en",
                BESCHREIBUNG="Default",
                DISPLAYTEXT="Default",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object OD...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="OD",
                LNGCODE="en",
                BESCHREIBUNG="OD",
                DISPLAYTEXT="OD",
                SYSTEM="OD"
            ) >>;
        public java.Object PES$002d$S...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="PES-S",
                LNGCODE="en",
                BESCHREIBUNG="PES-S",
                DISPLAYTEXT="PES-S Production Tracking",
                SYSTEM="PESMD"
            ) >>;
        public java.Object POL...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="POL",
                LNGCODE="en",
                BESCHREIBUNG="POL",
                DISPLAYTEXT="POL",
                SYSTEM="POL"
            ) >>;
        public java.Object SAP...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="SAP",
                LNGCODE="en",
                BESCHREIBUNG="SAP",
                DISPLAYTEXT="SAP",
                SYSTEM="SAP"
            ) >>;
        public java.Object SYSTEM...en
            <<DD_Profile::VLFEHLERMANDANTTEXT (
                FEHLERMANDANT="SYSTEM",
                LNGCODE="en",
                BESCHREIBUNG="System (PES internal)",
                DISPLAYTEXT="System (PES)",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFEHLERTYP
    {
        public java.Object $0036$D55
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="6D55",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                ERPCODE="6D55",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object $0038$008
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="8008",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object ALLOC_ERR
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="ALLOC_ERR",
                FEHLERMANDANT="OD",
                KZZULNACHARBEIT="Y",
                KZZULENTSPERR="Y",
                KZSPERRT="Y",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="Y",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="OD"
            ) >>;
        public java.Object BndInBlock
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="BndInBlock",
                FEHLERMANDANT="SYSTEM",
                KZSPERRT="N",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CoilPart
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="CoilPart",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CommercialWeight
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="CommercialWeight",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="Y",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object DEFECTWITHALONGNAME
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="DEFECTWITHALONGNAME",
                FEHLERMANDANT="POL",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object Em$0020$Receipt
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="Em Receipt",
                FEHLERMANDANT="Default",
                FEHLERAUSPRAEGUNG="S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="Y",
                KZSPERRT="Y",
                KZAUTOSETTLE="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MatRet
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="MatRet",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="Y",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="Y",
                KZAUTOSETTLE="Y",
                FLAGSENDTOERP="N",
                SYS_KZ="A",
                SYSTEM="PESMD"
            ) >>;
        public java.Object OD$0020$error
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="OD error",
                FEHLERMANDANT="OD",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="OD"
            ) >>;
        public java.Object POLBlock
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="POLBlock",
                FEHLERMANDANT="POL",
                KZSPERRT="Y",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="POL"
            ) >>;
        public java.Object Painted
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="Painted",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESMD"
            ) >>;
        public java.Object QMAUEXC
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="QMAUEXC",
                FEHLERMANDANT="Default",
                KZZULNACHARBEIT="Y",
                KZZULABWERT="Y",
                KZZULSCHROTT="Y",
                KZZULENTSPERR="Y",
                KZSPERRT="Y",
                KZAUTOSETTLE="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REALLOC
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="REALLOC",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object SE_4002
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4002",
                FEHLERMANDANT="RD4PSI",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                ERPCODE="151",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4003
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4003",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="124",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4004
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4004",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="143",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4005
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4005",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="492",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4006
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4006",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="57",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4007
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4007",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="458",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4008
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4008",
                FEHLERMANDANT="PES-S",
                KZZULNACHARBEIT="Y",
                KZZULABWERT="Y",
                KZZULSCHROTT="Y",
                KZZULENTSPERR="Y",
                KZSPERRT="Y",
                KZAUTOSETTLE="N",
                FLAGSENDTOERP="N",
                ERPCODE="1",
                FLAGISRESTRICTED="N",
                SYS_KZ="A"
            ) >>;
        public java.Object SE_4009
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4009",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="603",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4010
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4010",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="458",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4011
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4011",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="458",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4012
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4012",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="458",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4015
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4015",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="27",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4016
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4016",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="102",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4018
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4018",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="604",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4019
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4019",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="538",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4020
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4020",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="87",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4021
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4021",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="315",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4022
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4022",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="510",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4024
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4024",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="93",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4025
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4025",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="151",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4026
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4026",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10006",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4028
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4028",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="19",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4030
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4030",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="176",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4031
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4031",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="605",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4032
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4032",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="27",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4033
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4033",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="27",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4036
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4036",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="70",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4037
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4037",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30019",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4039
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4039",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10006",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4040
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4040",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="238",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4041
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4041",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="238",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4042
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4042",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="238",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4043
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4043",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="87",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4044
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4044",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="87",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4045
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4045",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="234",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4046
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4046",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="72",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4047
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4047",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="236",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4048
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4048",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="284",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4049
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4049",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="104",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4050
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4050",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="383",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4052
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4052",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="139",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4054
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4054",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="606",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4059
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4059",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="538",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4200
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4200",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30000",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4300
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4300",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20021",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4355
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4355",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20061",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4356
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4356",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20060",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4357
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4357",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="367",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4358
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4358",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="368",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4360
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4360",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="365",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4361
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4361",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="366",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4362
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4362",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30018",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4363
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4363",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30017",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4367
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4367",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="291",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4368
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4368",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="291",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4369
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4369",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="237",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4377
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4377",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10024",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4378
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4378",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10023",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4380
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4380",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20101",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4381
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4381",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20102",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4382
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4382",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20103",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4383
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4383",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20104",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4384
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4384",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20105",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_4385
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_4385",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20106",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_5800
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_5800",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="514",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_58CM
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_58CM",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30006",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DA1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DA1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="563",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DA2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DA2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="359",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DA3
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DA3",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="497",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DA4
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DA4",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="91",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="432",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="198",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB3
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB3",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="41",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB4
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB4",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="155",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB5
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB5",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="20055",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DB6
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DB6",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="92",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DD1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DD1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="390",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DD2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DD2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="405",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DD3
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DD3",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="390",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DE1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DE1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10007",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DE2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DE2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10007",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DE3
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DE3",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="10007",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="541",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="541",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM3
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM3",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="342",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM4
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM4",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="342",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM5
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM5",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="342",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DM6
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DM6",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="342",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DR1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DR1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30031",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DS1
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DS1",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="462",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DS2
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DS2",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="30022",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object SE_6DS4
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="SE_6DS4",
                FEHLERMANDANT="RD4PSI",
                ERPCODE="300",
                FLAGISRESTRICTED="N",
                SYS_KZ="A",
                SYSTEM="RD4PSI",
                XFLAGAUTOMATIC="Y"
            ) >>;
        public java.Object WELDSEAM
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="WELDSEAM",
                FEHLERMANDANT="Default",
                KZZULNACHARBEIT="Y",
                KZZULSCHROTT="Y",
                KZZULENTSPERR="N",
                KZSPERRT="N",
                KZAUTOSETTLE="Y",
                FLAGSENDTOERP="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object Wait4Insp
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="Wait4Insp",
                FEHLERMANDANT="Default",
                KZZULNACHARBEIT="N",
                KZZULABWERT="N",
                KZZULSCHROTT="N",
                KZZULENTSPERR="N",
                KZSPERRT="Y",
                KZAUTOSETTLE="N",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object Wait4Lab
            <<DD_Profile::VLFEHLERTYP (
                FEHLERTYP="Wait4Lab",
                FEHLERMANDANT="Default",
                FLAGISRESTRICTED="Y",
                SYS_KZ="A",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFEHLERTYP2VERURSACHER
    {
        public java.Object COILPART...CoilPart
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="COILPART",
                FEHLERTYP="CoilPart",
                SYSTEM="PESMD"
            ) >>;
        public java.Object OD...ALLOC_ERR
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="OD",
                FEHLERTYP="ALLOC_ERR",
                SYSTEM="OD"
            ) >>;
        public java.Object OD...OD$0020$error
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="OD",
                FEHLERTYP="OD error",
                SYSTEM="OD"
            ) >>;
        public java.Object POL...POLBlock
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="POL",
                FEHLERTYP="POLBlock",
                SYSTEM="POL"
            ) >>;
        public java.Object PROD...WELDSEAM
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="PROD",
                FEHLERTYP="WELDSEAM",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object ROG...MatRet
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="ROG",
                FEHLERTYP="MatRet",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SEGMENT...Painted
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="SEGMENT",
                FEHLERTYP="Painted",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SYS...Em$0020$Receipt
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="SYS",
                FEHLERTYP="Em Receipt",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SYS...QMAUEXC
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="SYS",
                FEHLERTYP="QMAUEXC",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SYS...Wait4Insp
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="SYS",
                FEHLERTYP="Wait4Insp",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SYS...Wait4Lab
            <<DD_Profile::VLFEHLERTYP2VERURSACHER (
                FEHLERVERURSACHER="SYS",
                FEHLERTYP="Wait4Lab",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFEHLERTYPTEXT
    {
        public java.Object $0038$008...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="8008",
                LNGCODE="en",
                BESCHREIBUNG="Settle Alumina Lines",
                DISPLAYTEXT="Settle Alumina Lines"
            ) >>;
        public java.Object ALLOC_ERR...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="ALLOC_ERR",
                LNGCODE="en",
                BESCHREIBUNG="Allocation problem",
                DISPLAYTEXT="Allocation Problem",
                SYSTEM="OD"
            ) >>;
        public java.Object BndInBlock...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="BndInBlock",
                LNGCODE="en",
                BESCHREIBUNG="Material in bundle is blocked",
                DISPLAYTEXT="Has blocked mat",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CoilPart...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="CoilPart",
                LNGCODE="en",
                BESCHREIBUNG="Identifies a CoilPart",
                DISPLAYTEXT="Coil part",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CommercialWeight...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="CommercialWeight",
                LNGCODE="en",
                BESCHREIBUNG="Commercial Weight invalid",
                DISPLAYTEXT="Commercial Weight invalid"
            ) >>;
        public java.Object DEFECTWITHALONGNAME...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="DEFECTWITHALONGNAME",
                LNGCODE="en",
                BESCHREIBUNG="English Defect Name",
                DISPLAYTEXT="English Defect Name"
            ) >>;
        public java.Object Em$0020$Receipt...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="Em Receipt",
                LNGCODE="en",
                BESCHREIBUNG="Emergency Receipt",
                DISPLAYTEXT="Emergency Receipt",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MatRet...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="MatRet",
                LNGCODE="en",
                BESCHREIBUNG="Returned material",
                DISPLAYTEXT="Returned material",
                SYSTEM="PESMD"
            ) >>;
        public java.Object OD$0020$error...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="OD error",
                LNGCODE="en",
                BESCHREIBUNG="blocked on error received from OD",
                DISPLAYTEXT="OD error",
                SYSTEM="OD"
            ) >>;
        public java.Object POLBlock...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="POLBlock",
                LNGCODE="en",
                BESCHREIBUNG="POLBlock",
                DISPLAYTEXT="POLBlock",
                SYSTEM="POL"
            ) >>;
        public java.Object Painted...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="Painted",
                LNGCODE="en",
                BESCHREIBUNG="Painted section",
                DISPLAYTEXT="Painted section",
                SYSTEM="PESMD"
            ) >>;
        public java.Object QMAUEXC...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="QMAUEXC",
                LNGCODE="en",
                BESCHREIBUNG="Exception during execution of the quality automation rules",
                DISPLAYTEXT="QM Auto Exception",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REALLOC...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="REALLOC",
                LNGCODE="en",
                BESCHREIBUNG="Check for Re-allocation",
                DISPLAYTEXT="Check for Re-allocation"
            ) >>;
        public java.Object SE_4002...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4002",
                LNGCODE="en",
                BESCHREIBUNG="Mill Scale",
                DISPLAYTEXT="Mill Scale"
            ) >>;
        public java.Object SE_4003...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4003",
                LNGCODE="en",
                BESCHREIBUNG="Scale",
                DISPLAYTEXT="Scale"
            ) >>;
        public java.Object SE_4004...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4004",
                LNGCODE="en",
                BESCHREIBUNG="Scale",
                DISPLAYTEXT="Scale"
            ) >>;
        public java.Object SE_4005...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4005",
                LNGCODE="en",
                BESCHREIBUNG="Scale",
                DISPLAYTEXT="Scale"
            ) >>;
        public java.Object SE_4006...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4006",
                LNGCODE="en",
                BESCHREIBUNG="Scale",
                DISPLAYTEXT="Scale"
            ) >>;
        public java.Object SE_4007...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4007",
                LNGCODE="en",
                BESCHREIBUNG="Sliver",
                DISPLAYTEXT="Sliver"
            ) >>;
        public java.Object SE_4008...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4008",
                LNGCODE="en",
                BESCHREIBUNG="Alumina Lines",
                DISPLAYTEXT="Alumina Lines"
            ) >>;
        public java.Object SE_4009...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4009",
                LNGCODE="en",
                BESCHREIBUNG="Inclusionnaires lines",
                DISPLAYTEXT="Inclusionnaires lines"
            ) >>;
        public java.Object SE_4010...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4010",
                LNGCODE="en",
                BESCHREIBUNG="Sliver",
                DISPLAYTEXT="Sliver"
            ) >>;
        public java.Object SE_4011...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4011",
                LNGCODE="en",
                BESCHREIBUNG="Sliver",
                DISPLAYTEXT="Sliver"
            ) >>;
        public java.Object SE_4012...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4012",
                LNGCODE="en",
                BESCHREIBUNG="Sliver",
                DISPLAYTEXT="Sliver"
            ) >>;
        public java.Object SE_4015...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4015",
                LNGCODE="en",
                BESCHREIBUNG="Coil break",
                DISPLAYTEXT="Coil break"
            ) >>;
        public java.Object SE_4016...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4016",
                LNGCODE="en",
                BESCHREIBUNG="Cracks",
                DISPLAYTEXT="Cracks"
            ) >>;
        public java.Object SE_4018...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4018",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4019...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4019",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4020...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4020",
                LNGCODE="en",
                BESCHREIBUNG="Mill folds",
                DISPLAYTEXT="Mill folds"
            ) >>;
        public java.Object SE_4021...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4021",
                LNGCODE="en",
                BESCHREIBUNG="Marks",
                DISPLAYTEXT="Marks"
            ) >>;
        public java.Object SE_4022...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4022",
                LNGCODE="en",
                BESCHREIBUNG="Marks",
                DISPLAYTEXT="Marks"
            ) >>;
        public java.Object SE_4024...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4024",
                LNGCODE="en",
                BESCHREIBUNG="Cracks QBG",
                DISPLAYTEXT="Cracks QBG"
            ) >>;
        public java.Object SE_4025...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4025",
                LNGCODE="en",
                BESCHREIBUNG="Mill Scale",
                DISPLAYTEXT="Mill Scale"
            ) >>;
        public java.Object SE_4026...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4026",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4028...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4028",
                LNGCODE="en",
                BESCHREIBUNG="Damaged edges",
                DISPLAYTEXT="Damaged edges"
            ) >>;
        public java.Object SE_4030...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4030",
                LNGCODE="en",
                BESCHREIBUNG="Damaged edges",
                DISPLAYTEXT="Damaged edges"
            ) >>;
        public java.Object SE_4031...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4031",
                LNGCODE="en",
                BESCHREIBUNG="Bell-shaped edge",
                DISPLAYTEXT="Bell-shaped edge"
            ) >>;
        public java.Object SE_4032...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4032",
                LNGCODE="en",
                BESCHREIBUNG="Coil break tail",
                DISPLAYTEXT="Coil break tail"
            ) >>;
        public java.Object SE_4033...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4033",
                LNGCODE="en",
                BESCHREIBUNG="Coil break head",
                DISPLAYTEXT="Coil break head"
            ) >>;
        public java.Object SE_4036...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4036",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4037...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4037",
                LNGCODE="en",
                BESCHREIBUNG="Tear drop pattern",
                DISPLAYTEXT="Tear drop pattern"
            ) >>;
        public java.Object SE_4039...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4039",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4040...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4040",
                LNGCODE="en",
                BESCHREIBUNG="Poor coiling / Wires displacement head",
                DISPLAYTEXT="Wires displacement head"
            ) >>;
        public java.Object SE_4041...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4041",
                LNGCODE="en",
                BESCHREIBUNG="Poor coiling / Wires displacement",
                DISPLAYTEXT="Wires displacement"
            ) >>;
        public java.Object SE_4042...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4042",
                LNGCODE="en",
                BESCHREIBUNG="Poor coiling / Wires displacement tail",
                DISPLAYTEXT="Wires displacement tail"
            ) >>;
        public java.Object SE_4043...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4043",
                LNGCODE="en",
                BESCHREIBUNG="Folded head",
                DISPLAYTEXT="Folded head"
            ) >>;
        public java.Object SE_4044...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4044",
                LNGCODE="en",
                BESCHREIBUNG="Downcoiler folds",
                DISPLAYTEXT="Downcoiler folds"
            ) >>;
        public java.Object SE_4045...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4045",
                LNGCODE="en",
                BESCHREIBUNG="Poor coiling",
                DISPLAYTEXT="Poor coiling"
            ) >>;
        public java.Object SE_4046...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4046",
                LNGCODE="en",
                BESCHREIBUNG="Damaged edges",
                DISPLAYTEXT="Damaged edges"
            ) >>;
        public java.Object SE_4047...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4047",
                LNGCODE="en",
                BESCHREIBUNG="Poor coiling / Telecopicity",
                DISPLAYTEXT="Poor coiling / Telecopicity"
            ) >>;
        public java.Object SE_4048...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4048",
                LNGCODE="en",
                BESCHREIBUNG="Coil collapse",
                DISPLAYTEXT="Coil collapse"
            ) >>;
        public java.Object SE_4049...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4049",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4050...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4050",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4052...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4052",
                LNGCODE="en",
                BESCHREIBUNG="Damaged edges",
                DISPLAYTEXT="Damaged edges"
            ) >>;
        public java.Object SE_4054...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4054",
                LNGCODE="en",
                BESCHREIBUNG="Hot-shortness",
                DISPLAYTEXT="Hot-shortness"
            ) >>;
        public java.Object SE_4059...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4059",
                LNGCODE="en",
                BESCHREIBUNG="Mill marks",
                DISPLAYTEXT="Mill marks"
            ) >>;
        public java.Object SE_4200...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4200",
                LNGCODE="en",
                BESCHREIBUNG="Chemical composition",
                DISPLAYTEXT="Chemical composition"
            ) >>;
        public java.Object SE_4300...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4300",
                LNGCODE="en",
                BESCHREIBUNG="Dimension (other)",
                DISPLAYTEXT="Dimension (other)"
            ) >>;
        public java.Object SE_4355...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4355",
                LNGCODE="en",
                BESCHREIBUNG="Coil weight",
                DISPLAYTEXT="Coil weight"
            ) >>;
        public java.Object SE_4356...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4356",
                LNGCODE="en",
                BESCHREIBUNG="Coil weight",
                DISPLAYTEXT="Coil weight"
            ) >>;
        public java.Object SE_4357...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4357",
                LNGCODE="en",
                BESCHREIBUNG="Width",
                DISPLAYTEXT="Width"
            ) >>;
        public java.Object SE_4358...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4358",
                LNGCODE="en",
                BESCHREIBUNG="Width",
                DISPLAYTEXT="Width"
            ) >>;
        public java.Object SE_4360...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4360",
                LNGCODE="en",
                BESCHREIBUNG="Thickness",
                DISPLAYTEXT="Thickness"
            ) >>;
        public java.Object SE_4361...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4361",
                LNGCODE="en",
                BESCHREIBUNG="Thickness",
                DISPLAYTEXT="Thickness"
            ) >>;
        public java.Object SE_4362...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4362",
                LNGCODE="en",
                BESCHREIBUNG="Thickness",
                DISPLAYTEXT="Thickness"
            ) >>;
        public java.Object SE_4363...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4363",
                LNGCODE="en",
                BESCHREIBUNG="Thickness",
                DISPLAYTEXT="Thickness"
            ) >>;
        public java.Object SE_4367...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4367",
                LNGCODE="en",
                BESCHREIBUNG="Flatness",
                DISPLAYTEXT="Flatness"
            ) >>;
        public java.Object SE_4368...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4368",
                LNGCODE="en",
                BESCHREIBUNG="Flatness",
                DISPLAYTEXT="Flatness"
            ) >>;
        public java.Object SE_4369...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4369",
                LNGCODE="en",
                BESCHREIBUNG="Wrong diameter",
                DISPLAYTEXT="Wrong diameter"
            ) >>;
        public java.Object SE_4377...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4377",
                LNGCODE="en",
                BESCHREIBUNG="Downcoiler temperature",
                DISPLAYTEXT="Downcoiler temperature"
            ) >>;
        public java.Object SE_4378...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4378",
                LNGCODE="en",
                BESCHREIBUNG="Downcoiler temperature",
                DISPLAYTEXT="Downcoiler temperature"
            ) >>;
        public java.Object SE_4380...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4380",
                LNGCODE="en",
                BESCHREIBUNG="Balance failure",
                DISPLAYTEXT="Balance failure"
            ) >>;
        public java.Object SE_4381...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4381",
                LNGCODE="en",
                BESCHREIBUNG="Measurement failure",
                DISPLAYTEXT="Measurement failure"
            ) >>;
        public java.Object SE_4382...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4382",
                LNGCODE="en",
                BESCHREIBUNG="Measurement failure",
                DISPLAYTEXT="Measurement failure"
            ) >>;
        public java.Object SE_4383...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4383",
                LNGCODE="en",
                BESCHREIBUNG="Measurement failure",
                DISPLAYTEXT="Measurement failure"
            ) >>;
        public java.Object SE_4384...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4384",
                LNGCODE="en",
                BESCHREIBUNG="Measurement failure",
                DISPLAYTEXT="Measurement failure"
            ) >>;
        public java.Object SE_4385...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_4385",
                LNGCODE="en",
                BESCHREIBUNG="Pyrometer failure",
                DISPLAYTEXT="Pyrometer failure"
            ) >>;
        public java.Object SE_6DA1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DA1",
                LNGCODE="en",
                BESCHREIBUNG="Lack of Oil",
                DISPLAYTEXT="Lack of Oil"
            ) >>;
        public java.Object SE_6DA2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DA2",
                LNGCODE="en",
                BESCHREIBUNG="Excess of Oil",
                DISPLAYTEXT="Excess of Oil"
            ) >>;
        public java.Object SE_6DA3...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DA3",
                LNGCODE="en",
                BESCHREIBUNG="Wrong Oil",
                DISPLAYTEXT="Wrong Oil"
            ) >>;
        public java.Object SE_6DA4...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DA4",
                LNGCODE="en",
                BESCHREIBUNG="Defective oiling",
                DISPLAYTEXT="Defective oiling"
            ) >>;
        public java.Object SE_6DB1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB1",
                LNGCODE="en",
                BESCHREIBUNG="Wrong edge trimming",
                DISPLAYTEXT="Wrong edge trimming"
            ) >>;
        public java.Object SE_6DB2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB2",
                LNGCODE="en",
                BESCHREIBUNG="Wrong edge trimming",
                DISPLAYTEXT="Wrong edge trimming"
            ) >>;
        public java.Object SE_6DB3...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB3",
                LNGCODE="en",
                BESCHREIBUNG="Wrong edge trimming",
                DISPLAYTEXT="Wrong edge trimming"
            ) >>;
        public java.Object SE_6DB4...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB4",
                LNGCODE="en",
                BESCHREIBUNG="Wrong edge trimming (others)",
                DISPLAYTEXT="Wrong edge trimming (others)"
            ) >>;
        public java.Object SE_6DB5...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB5",
                LNGCODE="en",
                BESCHREIBUNG="Wrong edge trimming",
                DISPLAYTEXT="Wrong edge trimming"
            ) >>;
        public java.Object SE_6DB6...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DB6",
                LNGCODE="en",
                BESCHREIBUNG="Width (trimmed edge)",
                DISPLAYTEXT="Width (trimmed edge)"
            ) >>;
        public java.Object SE_6DD1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DD1",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DD2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DD2",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DD3...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DD3",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DE1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DE1",
                LNGCODE="en",
                BESCHREIBUNG="Packaging problems",
                DISPLAYTEXT="Packaging problems"
            ) >>;
        public java.Object SE_6DE2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DE2",
                LNGCODE="en",
                BESCHREIBUNG="Packaging problems",
                DISPLAYTEXT="Packaging problems"
            ) >>;
        public java.Object SE_6DE3...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DE3",
                LNGCODE="en",
                BESCHREIBUNG="Packaging problems",
                DISPLAYTEXT="Packaging problems"
            ) >>;
        public java.Object SE_6DM1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM1",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DM2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM2",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DM3...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM3",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DM4...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM4",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DM5...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM5",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DM6...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DM6",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DR1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DR1",
                LNGCODE="en",
                BESCHREIBUNG="Surface finish/Roughness",
                DISPLAYTEXT="Surface finish/Roughness"
            ) >>;
        public java.Object SE_6DS1...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DS1",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object SE_6DS2...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DS2",
                LNGCODE="en",
                BESCHREIBUNG="Welding",
                DISPLAYTEXT="Welding"
            ) >>;
        public java.Object SE_6DS4...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="SE_6DS4",
                LNGCODE="en",
                BESCHREIBUNG="Pickling stains",
                DISPLAYTEXT="Pickling stains"
            ) >>;
        public java.Object WELDSEAM...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="WELDSEAM",
                LNGCODE="en",
                BESCHREIBUNG="Welding seam defect",
                DISPLAYTEXT="Welding seam",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object Wait4Insp...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="Wait4Insp",
                LNGCODE="en",
                BESCHREIBUNG="Inspection Lot not complete",
                DISPLAYTEXT="Inspection Lot not complete",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object Wait4Lab...en
            <<DD_Profile::VLFEHLERTYPTEXT (
                FEHLERTYP="Wait4Lab",
                LNGCODE="en",
                BESCHREIBUNG="Waiting for sample results",
                DISPLAYTEXT="Waiting for sample results",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFEHLERVERURSACHER
    {
        public java.Object $003c$UNKNOWN$003e$
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="<UNKNOWN>",
                FLAGISRESTRICTED="N",
                SYSTEM="PESQMMD",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object COILPART
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="COILPART",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESMD",
                FLAGINTERNAL="Y"
            ) >>;
        public java.Object LOT
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="LOT",
                FLAGISRESTRICTED="N",
                SYSTEM="PESMD",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object OD
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="OD",
                FLAGISRESTRICTED="Y",
                SYSTEM="OD",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object POL
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="POL",
                FLAGISRESTRICTED="N",
                SYSTEM="POL",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object PROD
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="PROD",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object ROG
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="ROG",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESMD",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object SEGMENT
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="SEGMENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESMD",
                FLAGINTERNAL="Y"
            ) >>;
        public java.Object SYS
            <<DD_Profile::VLFEHLERVERURSACHER (
                FEHLERVERURSACHER="SYS",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD",
                FLAGINTERNAL="Y"
            ) >>;
    }

    public class VLFEHLERVERURSACHERTEXT
    {
        public java.Object $003c$UNKNOWN$003e$...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="<UNKNOWN>",
                LNGCODE="en",
                BESCHREIBUNG="Unknown origin (see Parameter DefaultDefectOrigin)",
                DISPLAYTEXT="<Unknown>",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object COILPART...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="COILPART",
                LNGCODE="en",
                BESCHREIBUNG="Handling of coil parts in joined coils",
                DISPLAYTEXT="Joined coils data management",
                SYSTEM="PESMD"
            ) >>;
        public java.Object HRC...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="HRC",
                LNGCODE="en",
                BESCHREIBUNG="Rolling",
                DISPLAYTEXT="Rolling"
            ) >>;
        public java.Object LOT...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="LOT",
                LNGCODE="en",
                BESCHREIBUNG="Lot handling",
                DISPLAYTEXT="Lot handling",
                SYSTEM="PESMD"
            ) >>;
        public java.Object OD...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="OD",
                LNGCODE="en",
                BESCHREIBUNG="defects related to OD Integration",
                DISPLAYTEXT="OD Integration",
                SYSTEM="OD"
            ) >>;
        public java.Object PKL...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="PKL",
                LNGCODE="en",
                BESCHREIBUNG="Pickling",
                DISPLAYTEXT="Pickling"
            ) >>;
        public java.Object POL...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="POL",
                LNGCODE="en",
                BESCHREIBUNG="POL",
                DISPLAYTEXT="POL",
                SYSTEM="POL"
            ) >>;
        public java.Object PROD...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="PROD",
                LNGCODE="en",
                BESCHREIBUNG="Defects from production tracking",
                DISPLAYTEXT="Production",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object ROG...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="ROG",
                LNGCODE="en",
                BESCHREIBUNG="Receipt of Goods",
                DISPLAYTEXT="ReceiptOfGoods",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SAP...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="SAP",
                LNGCODE="en",
                BESCHREIBUNG="defects related to SAP Integration",
                DISPLAYTEXT="SAP Integration",
                SYSTEM="SAP"
            ) >>;
        public java.Object SEGMENT...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="SEGMENT",
                LNGCODE="en",
                BESCHREIBUNG="Handling of defect records representing segments",
                DISPLAYTEXT="Segment data management",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SYS...en
            <<DD_Profile::VLFEHLERVERURSACHERTEXT (
                FEHLERVERURSACHER="SYS",
                LNGCODE="en",
                BESCHREIBUNG="System",
                DISPLAYTEXT="SYS",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLFELDKLASSE
    {
    }

    public class VLFELDKLASSE2TM
    {
    }

    public class VLFELDKLASSETEXT
    {
    }

    public class VLF_STATUS
    {
        public java.Object BA
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BA",
                POS=4,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="ALOC",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object BC
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BC",
                POS=8,
                SYS_KZZUSETZEN="A",
                STATEKIND="IGNORE",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="N",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object BI
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BI",
                POS=21,
                SYS_KZZUSETZEN="A",
                STATEKIND="ALL",
                ERPSTATE="SEQ",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object BL
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BL",
                POS=5,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="PLAN",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="N",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object BP
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BP",
                POS=7,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="PROD",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="N",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object BR
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BR",
                POS=3,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="ACPT",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object BS
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BS",
                POS=6,
                SYS_KZZUSETZEN="A",
                STATEKIND="IGNORE",
                ERPSTATE="SEQ",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="N",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object BW
            <<DD_Profile::VLF_STATUS (
                F_STATUS="BW",
                POS=22,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="PROD",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object EA
            <<DD_Profile::VLF_STATUS (
                F_STATUS="EA",
                POS=9,
                SYS_KZZUSETZEN="A",
                STATEKIND="IGNORE",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="N",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object EC
            <<DD_Profile::VLF_STATUS (
                F_STATUS="EC",
                POS=24,
                SYS_KZZUSETZEN="D",
                STATEKIND="ALL",
                ERPSTATE="TECO",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="N",
                SYSTEM="POL"
            ) >>;
        public java.Object ET
            <<DD_Profile::VLF_STATUS (
                F_STATUS="ET",
                POS=10,
                SYS_KZZUSETZEN="D",
                STATEKIND="FIRST",
                ERPSTATE="TECO",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object EU
            <<DD_Profile::VLF_STATUS (
                F_STATUS="EU",
                POS=11,
                SYS_KZZUSETZEN="D",
                STATEKIND="ALL",
                ERPSTATE="DEL",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object UA
            <<DD_Profile::VLF_STATUS (
                F_STATUS="UA",
                POS=2,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="ALOC",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object UI
            <<DD_Profile::VLF_STATUS (
                F_STATUS="UI",
                POS=20,
                SYS_KZZUSETZEN="A",
                STATEKIND="ALL",
                ERPSTATE="CRE",
                FLAGRECALCALLOWED="N",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
        public java.Object UR
            <<DD_Profile::VLF_STATUS (
                F_STATUS="UR",
                POS=1,
                SYS_KZZUSETZEN="A",
                STATEKIND="FIRST",
                ERPSTATE="CRE",
                FLAGRECALCALLOWED="Y",
                FLAGSETBYFAU="Y",
                FLAGSETBYFAG="Y",
                FLAGDISTRIBUTE2FAG="Y",
                SYSTEM="POL"
            ) >>;
    }

    public class VLF_STATUSTEXT
    {
        public java.Object BA...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BA",
                LNGCODE="en",
                DISPLAYTEXT="approved, with alloc. mat",
                SYSTEM="POL"
            ) >>;
        public java.Object BC...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BC",
                LNGCODE="en",
                DISPLAYTEXT="partly closed",
                SYSTEM="POL"
            ) >>;
        public java.Object BI...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BI",
                LNGCODE="en",
                BESCHREIBUNG="SMP: released for sequencing",
                DISPLAYTEXT="released for sequencing(liq)",
                SYSTEM="POL"
            ) >>;
        public java.Object BL...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BL",
                LNGCODE="en",
                DISPLAYTEXT="released for sequencing",
                SYSTEM="POL"
            ) >>;
        public java.Object BP...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BP",
                LNGCODE="en",
                DISPLAYTEXT="production",
                SYSTEM="POL"
            ) >>;
        public java.Object BR...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BR",
                LNGCODE="en",
                DISPLAYTEXT="approved, without alloc. mat",
                SYSTEM="POL"
            ) >>;
        public java.Object BS...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BS",
                LNGCODE="en",
                DISPLAYTEXT="sequenced",
                SYSTEM="POL"
            ) >>;
        public java.Object BW...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="BW",
                LNGCODE="en",
                BESCHREIBUNG="SMP: production",
                DISPLAYTEXT="production(liq)",
                SYSTEM="POL"
            ) >>;
        public java.Object EA...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="EA",
                LNGCODE="en",
                DISPLAYTEXT="closed",
                SYSTEM="POL"
            ) >>;
        public java.Object EC...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="EC",
                LNGCODE="en",
                BESCHREIBUNG="SMP: technical closed",
                DISPLAYTEXT="technical closed(liq)",
                SYSTEM="POL"
            ) >>;
        public java.Object ET...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="ET",
                LNGCODE="en",
                DISPLAYTEXT="technical closed",
                SYSTEM="POL"
            ) >>;
        public java.Object EU...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="EU",
                LNGCODE="en",
                BESCHREIBUNG="SMP: undone",
                DISPLAYTEXT="undone(liq)",
                SYSTEM="POL"
            ) >>;
        public java.Object UA...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="UA",
                LNGCODE="en",
                DISPLAYTEXT="unapproved, with alloc. mat",
                SYSTEM="POL"
            ) >>;
        public java.Object UI...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="UI",
                LNGCODE="en",
                BESCHREIBUNG="SMP: initialised",
                DISPLAYTEXT="initialised(liq)",
                SYSTEM="POL"
            ) >>;
        public java.Object UR...en
            <<DD_Profile::VLF_STATUSTEXT (
                F_STATUS="UR",
                LNGCODE="en",
                DISPLAYTEXT="unapproved, without alloc. mat",
                SYSTEM="POL"
            ) >>;
    }

    public class VLLINETIMECLASS4
    {
    }

    public class VLLINETIMECLASS4TEXT
    {
    }

    public class VLLINETIMECLASS5
    {
    }

    public class VLLINETIMECLASS5TEXT
    {
    }

    public class VLLINETIMECLASS6
    {
    }

    public class VLLINETIMECLASS6TEXT
    {
    }

    public class VLMATART
    {
        public java.Object B
            <<DD_Profile::VLMATART (
                MATART="B",
                SYSTEM="COREMD"
            ) >>;
        public java.Object E
            <<DD_Profile::VLMATART (
                MATART="E",
                SYSTEM="COREMD"
            ) >>;
        public java.Object K
            <<DD_Profile::VLMATART (
                MATART="K",
                SYSTEM="COREMD"
            ) >>;
        public java.Object SL
            <<DD_Profile::VLMATART (
                MATART="SL",
                SYSTEM="COREMD"
            ) >>;
        public java.Object V
            <<DD_Profile::VLMATART (
                MATART="V",
                SYSTEM="COREMD"
            ) >>;
        public java.Object W
            <<DD_Profile::VLMATART (
                MATART="W",
                SYSTEM="COREMD"
            ) >>;
    }

    public class VLMATARTTEXT
    {
        public java.Object en...B
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="B",
                DISPLAYTEXT="coated",
                BESCHREIBUNG="coated",
                SYSTEM="COREMD"
            ) >>;
        public java.Object en...E
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="E",
                DISPLAYTEXT="electrolytic galvanized",
                BESCHREIBUNG="electrolytic galvanized",
                SYSTEM="COREMD"
            ) >>;
        public java.Object en...K
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="K",
                DISPLAYTEXT="cold metal sheet",
                BESCHREIBUNG="cold metal sheet",
                SYSTEM="COREMD"
            ) >>;
        public java.Object en...SL
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="SL",
                DISPLAYTEXT="Slit strip",
                BESCHREIBUNG="Slit strip (used by PES)",
                SYSTEM="COREMD"
            ) >>;
        public java.Object en...V
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="V",
                DISPLAYTEXT="hot galvanized",
                BESCHREIBUNG="hot galvanized",
                SYSTEM="COREMD"
            ) >>;
        public java.Object en...W
            <<DD_Profile::VLMATARTTEXT (
                LNGCODE="en",
                MATART="W",
                DISPLAYTEXT="pickled hot rolled strip",
                BESCHREIBUNG="pickled hot rolled strip",
                SYSTEM="COREMD"
            ) >>;
    }

    public class VLMATTYP
    {
        public java.Object AX
            <<DD_Profile::VLMATTYP (
                MATTYP="AX",
                MATBASETYPE="BULK",
                FLAGISENABLED="Y",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BB
            <<DD_Profile::VLMATTYP (
                MATTYP="BB",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BEAMBLANK",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CUBOID"
            ) >>;
        public java.Object BC
            <<DD_Profile::VLMATTYP (
                MATTYP="BC",
                MATBASETYPE="BULKTUBE",
                FLAGISENABLED="Y",
                GRAPHIC="BULKCOUPLING",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BD
            <<DD_Profile::VLMATTYP (
                MATTYP="BD",
                MATBASETYPE="BULKROUNDBILLET",
                FLAGISENABLED="Y",
                GRAPHIC="BULKROUNDBILLET",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BH
            <<DD_Profile::VLMATTYP (
                MATTYP="BH",
                MATBASETYPE="BULKTUBE",
                FLAGISENABLED="Y",
                GRAPHIC="BULKHOLLOW",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BL
            <<DD_Profile::VLMATTYP (
                MATTYP="BL",
                MATBASETYPE="SHEET",
                FLAGISENABLED="Y",
                GRAPHIC="SHEET",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CUBOID"
            ) >>;
        public java.Object BR
            <<DD_Profile::VLMATTYP (
                MATTYP="BR",
                MATBASETYPE="SLAB",
                FLAGISENABLED="Y",
                GRAPHIC="SLAB",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CUBOID"
            ) >>;
        public java.Object BS
            <<DD_Profile::VLMATTYP (
                MATTYP="BS",
                MATBASETYPE="BULKTUBE",
                FLAGISENABLED="Y",
                GRAPHIC="BULKHOLLOWSHELL",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BT
            <<DD_Profile::VLMATTYP (
                MATTYP="BT",
                MATBASETYPE="BULKTUBE",
                FLAGISENABLED="Y",
                GRAPHIC="BULKTUBE",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BV
            <<DD_Profile::VLMATTYP (
                MATTYP="BV",
                MATBASETYPE="BULKBILLET",
                FLAGISENABLED="Y",
                GRAPHIC="BULKBILLET",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BX
            <<DD_Profile::VLMATTYP (
                MATTYP="BX",
                MATBASETYPE="BULKSECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BULKSECTION",
                SYSTEM="COREMD"
            ) >>;
        public java.Object CP
            <<DD_Profile::VLMATTYP (
                MATTYP="CP",
                MATBASETYPE="TUBE",
                FLAGISENABLED="Y",
                GRAPHIC="COUPLING",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CYLINDER"
            ) >>;
        public java.Object EQ
            <<DD_Profile::VLMATTYP (
                MATTYP="EQ",
                MATBASETYPE="EQUIP",
                FLAGISENABLED="Y",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HB
            <<DD_Profile::VLMATTYP (
                MATTYP="HB",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="HBEAM",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HO
            <<DD_Profile::VLMATTYP (
                MATTYP="HO",
                MATBASETYPE="TUBE",
                FLAGISENABLED="Y",
                GRAPHIC="HOLLOW",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CYLINDER"
            ) >>;
        public java.Object HS
            <<DD_Profile::VLMATTYP (
                MATTYP="HS",
                MATBASETYPE="TUBE",
                FLAGISENABLED="Y",
                GRAPHIC="HOLLOWSHELL",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CYLINDER"
            ) >>;
        public java.Object HX
            <<DD_Profile::VLMATTYP (
                MATTYP="HX",
                MATBASETYPE="BULKSECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BULKHBEAM",
                SYSTEM="COREMD"
            ) >>;
        public java.Object KN
            <<DD_Profile::VLMATTYP (
                MATTYP="KN",
                MATBASETYPE="ROUNDBILLET",
                FLAGISENABLED="Y",
                GRAPHIC="ROUNDBILLET",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CYLINDER"
            ) >>;
        public java.Object RG
            <<DD_Profile::VLMATTYP (
                MATTYP="RG",
                MATBASETYPE="COIL",
                FLAGISENABLED="Y",
                GRAPHIC="COIL",
                SYSTEM="COREMD",
                SHAPEBASETYPE="COIL"
            ) >>;
        public java.Object RO
            <<DD_Profile::VLMATTYP (
                MATTYP="RO",
                MATBASETYPE="TUBE",
                FLAGISENABLED="Y",
                GRAPHIC="TUBE",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CYLINDER"
            ) >>;
        public java.Object RW
            <<DD_Profile::VLMATTYP (
                MATTYP="RW",
                MATBASETYPE="BULK",
                FLAGISENABLED="Y",
                SYSTEM="COREMD"
            ) >>;
        public java.Object S
            <<DD_Profile::VLMATTYP (
                MATTYP="S",
                MATBASETYPE="HEAT",
                FLAGISENABLED="Y",
                GRAPHIC="HEAT",
                SYSTEM="COREMD"
            ) >>;
        public java.Object SC
            <<DD_Profile::VLMATTYP (
                MATTYP="SC",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="SECTION",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TB
            <<DD_Profile::VLMATTYP (
                MATTYP="TB",
                MATBASETYPE="BULKSECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BULKTUBERECT",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TH
            <<DD_Profile::VLMATTYP (
                MATTYP="TH",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="TUBEHEXAGON",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TR
            <<DD_Profile::VLMATTYP (
                MATTYP="TR",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="TUBERECT",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TS
            <<DD_Profile::VLMATTYP (
                MATTYP="TS",
                MATBASETYPE="BULKSHEET",
                FLAGISENABLED="Y",
                GRAPHIC="BULKSHEET",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TX
            <<DD_Profile::VLMATTYP (
                MATTYP="TX",
                MATBASETYPE="BULKSECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BULKTUBEHEXAGON",
                SYSTEM="COREMD"
            ) >>;
        public java.Object VB
            <<DD_Profile::VLMATTYP (
                MATTYP="VB",
                MATBASETYPE="BILLET",
                FLAGISENABLED="Y",
                GRAPHIC="BILLET",
                SYSTEM="COREMD",
                SHAPEBASETYPE="CUBOID"
            ) >>;
        public java.Object WR
            <<DD_Profile::VLMATTYP (
                MATTYP="WR",
                MATBASETYPE="SECTION",
                FLAGISENABLED="Y",
                GRAPHIC="WIRECOIL",
                SYSTEM="COREMD"
            ) >>;
        public java.Object XB
            <<DD_Profile::VLMATTYP (
                MATTYP="XB",
                MATBASETYPE="BULKSECTION",
                FLAGISENABLED="Y",
                GRAPHIC="BULKBEAMBLANK",
                SYSTEM="COREMD"
            ) >>;
    }

    public class VLMATTYPTEXT
    {
        public java.Object AX...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="AX",
                LNGCODE="en",
                BESCHREIBUNG="Auxiliary material",
                DISPLAYTEXT="Auxiliary material",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BB...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BB",
                LNGCODE="en",
                BESCHREIBUNG="Beam blank",
                DISPLAYTEXT="Beam blank",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BC...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BC",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of couplings",
                DISPLAYTEXT="Bulk couplings",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BD...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BD",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of round billets",
                DISPLAYTEXT="Bulk round billets",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BH...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BH",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of hollows",
                DISPLAYTEXT="Bulk hollows",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BL...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BL",
                LNGCODE="en",
                BESCHREIBUNG="Plate",
                DISPLAYTEXT="Plate",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BR...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BR",
                LNGCODE="en",
                BESCHREIBUNG="Slab",
                DISPLAYTEXT="Slab",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BS...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BS",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of hollow shells",
                DISPLAYTEXT="Bulk hollow shells",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BT...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BT",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of tubes",
                DISPLAYTEXT="Bulk tubes",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BV...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BV",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of billets",
                DISPLAYTEXT="Bulk billets",
                SYSTEM="COREMD"
            ) >>;
        public java.Object BX...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="BX",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of sections",
                DISPLAYTEXT="Bulk sections",
                SYSTEM="COREMD"
            ) >>;
        public java.Object CP...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="CP",
                LNGCODE="en",
                BESCHREIBUNG="Coupling",
                DISPLAYTEXT="Coupling",
                SYSTEM="COREMD"
            ) >>;
        public java.Object EQ...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="EQ",
                LNGCODE="en",
                BESCHREIBUNG="Equipment",
                DISPLAYTEXT="Equipment",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HB...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="HB",
                LNGCODE="en",
                BESCHREIBUNG="H beam",
                DISPLAYTEXT="H beam",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HO...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="HO",
                LNGCODE="en",
                BESCHREIBUNG="Hollow",
                DISPLAYTEXT="Hollow",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HS...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="HS",
                LNGCODE="en",
                BESCHREIBUNG="Hollow shell",
                DISPLAYTEXT="Hollow shell",
                SYSTEM="COREMD"
            ) >>;
        public java.Object HX...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="HX",
                LNGCODE="en",
                BESCHREIBUNG="Bulk H beams",
                DISPLAYTEXT="Bulk H beams",
                SYSTEM="COREMD"
            ) >>;
        public java.Object KN...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="KN",
                LNGCODE="en",
                BESCHREIBUNG="Round billet",
                DISPLAYTEXT="Round billet",
                SYSTEM="COREMD"
            ) >>;
        public java.Object RG...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="RG",
                LNGCODE="en",
                BESCHREIBUNG="Coil",
                DISPLAYTEXT="Coil",
                SYSTEM="COREMD"
            ) >>;
        public java.Object RO...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="RO",
                LNGCODE="en",
                BESCHREIBUNG="Tube",
                DISPLAYTEXT="Tube",
                SYSTEM="COREMD"
            ) >>;
        public java.Object RW...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="RW",
                LNGCODE="en",
                BESCHREIBUNG="Raw material",
                DISPLAYTEXT="Raw material",
                SYSTEM="COREMD"
            ) >>;
        public java.Object S...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="S",
                LNGCODE="en",
                BESCHREIBUNG="Heat",
                DISPLAYTEXT="Heat",
                SYSTEM="COREMD"
            ) >>;
        public java.Object SC...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="SC",
                LNGCODE="en",
                BESCHREIBUNG="Section",
                DISPLAYTEXT="Section",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TB...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="TB",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of rectangular tubes",
                DISPLAYTEXT="Bulk rectangular tubes",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TH...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="TH",
                LNGCODE="en",
                BESCHREIBUNG="Hexagonal tube",
                DISPLAYTEXT="Hexagonal tube",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TR...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="TR",
                LNGCODE="en",
                BESCHREIBUNG="Rectangular tube",
                DISPLAYTEXT="Rectangular tube",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TS...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="TS",
                LNGCODE="en",
                BESCHREIBUNG="Stack of sheets",
                DISPLAYTEXT="Stack of sheets",
                SYSTEM="COREMD"
            ) >>;
        public java.Object TX...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="TX",
                LNGCODE="en",
                BESCHREIBUNG="Bulk of hexagonal tubes",
                DISPLAYTEXT="Bulk hexagonal tubes",
                SYSTEM="COREMD"
            ) >>;
        public java.Object VB...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="VB",
                LNGCODE="en",
                BESCHREIBUNG="Square billet",
                DISPLAYTEXT="Bloom",
                SYSTEM="COREMD"
            ) >>;
        public java.Object WR...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="WR",
                LNGCODE="en",
                BESCHREIBUNG="Wire rod",
                DISPLAYTEXT="Wire rod",
                SYSTEM="COREMD"
            ) >>;
        public java.Object XB...en
            <<DD_Profile::VLMATTYPTEXT (
                MATTYP="XB",
                LNGCODE="en",
                BESCHREIBUNG="Bulk beam blanks",
                DISPLAYTEXT="Bulk beam blanks",
                SYSTEM="COREMD"
            ) >>;
    }

    public class VLMGMESTAG
    {
        public java.Object ANNOUNCEMENT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="ANNOUNCEMENT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CC
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="CC",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object CORRECTED
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="CORRECTED",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object EJECT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="EJECT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object EMERGENCYRECEIPT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="EMERGENCYRECEIPT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object FQC
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="FQC",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object HR
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="HR",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object INIT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="INIT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object INLINE
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="INLINE",
                FLAGINTERNAL="Y",
                SYSTEM="PESMD"
            ) >>;
        public java.Object MERGE
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="MERGE",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object PAC
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="PAC",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object PL
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="PL",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object QMSCRAPPED
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="QMSCRAPPED",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object RECEIPT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="RECEIPT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object REP
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="REP",
                FLAGINTERNAL="N"
            ) >>;
        public java.Object RETURNED
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="RETURNED",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SPLIT
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="SPLIT",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
        public java.Object VIRTUALANCESTOR
            <<DD_Profile::VLMGMESTAG (
                MGMESTAG="VIRTUALANCESTOR",
                FLAGINTERNAL="N",
                SYSTEM="PESMD"
            ) >>;
    }

    public class VLMGMESTAGTEXT
    {
        public java.Object ANNOUNCEMENT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="ANNOUNCEMENT",
                LNGCODE="en",
                BESCHREIBUNG="Announcement",
                DISPLAYTEXT="Announcement",
                SYSTEM="PESMD"
            ) >>;
        public java.Object CC...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="CC",
                LNGCODE="en",
                DISPLAYTEXT="CC"
            ) >>;
        public java.Object CORRECTED...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="CORRECTED",
                LNGCODE="en",
                BESCHREIBUNG="Manual correction of material geometry (length, width, thickness etc.)",
                DISPLAYTEXT="Corrected",
                SYSTEM="PESMD"
            ) >>;
        public java.Object EJECT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="EJECT",
                LNGCODE="en",
                BESCHREIBUNG="displaced material",
                DISPLAYTEXT="Displaced",
                SYSTEM="PESMD"
            ) >>;
        public java.Object EMERGENCYRECEIPT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="EMERGENCYRECEIPT",
                LNGCODE="en",
                BESCHREIBUNG="emergency receipt",
                DISPLAYTEXT="Emergency Receipt",
                SYSTEM="PESMD"
            ) >>;
        public java.Object FQC...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="FQC",
                LNGCODE="en",
                DISPLAYTEXT="FQC"
            ) >>;
        public java.Object HR...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="HR",
                LNGCODE="en",
                DISPLAYTEXT="HR"
            ) >>;
        public java.Object INIT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="INIT",
                LNGCODE="en",
                BESCHREIBUNG="Inital state",
                DISPLAYTEXT="Initial state",
                SYSTEM="PESMD"
            ) >>;
        public java.Object INLINE...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="INLINE",
                LNGCODE="en",
                BESCHREIBUNG="material in line",
                DISPLAYTEXT="In Line",
                SYSTEM="PESMD"
            ) >>;
        public java.Object MERGE...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="MERGE",
                LNGCODE="en",
                BESCHREIBUNG="Bulk Merge",
                DISPLAYTEXT="Bulk Merge",
                SYSTEM="PESMD"
            ) >>;
        public java.Object PAC...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="PAC",
                LNGCODE="en",
                DISPLAYTEXT="PAC"
            ) >>;
        public java.Object PL...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="PL",
                LNGCODE="en",
                DISPLAYTEXT="PL"
            ) >>;
        public java.Object QMSCRAPPED...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="QMSCRAPPED",
                LNGCODE="en",
                BESCHREIBUNG="Scrapped",
                DISPLAYTEXT="Scrapped",
                SYSTEM="PESMD"
            ) >>;
        public java.Object RECEIPT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="RECEIPT",
                LNGCODE="en",
                BESCHREIBUNG="receipt after announcement",
                DISPLAYTEXT="Receipt",
                SYSTEM="PESMD"
            ) >>;
        public java.Object REP...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="REP",
                LNGCODE="en",
                DISPLAYTEXT="REP"
            ) >>;
        public java.Object RETURNED...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="RETURNED",
                LNGCODE="en",
                BESCHREIBUNG="retoure",
                DISPLAYTEXT="Returned",
                SYSTEM="PESMD"
            ) >>;
        public java.Object SPLIT...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="SPLIT",
                LNGCODE="en",
                BESCHREIBUNG="Bulk Split",
                DISPLAYTEXT="Bulk Split",
                SYSTEM="PESMD"
            ) >>;
        public java.Object VIRTUALANCESTOR...en
            <<DD_Profile::VLMGMESTAGTEXT (
                MGMESTAG="VIRTUALANCESTOR",
                LNGCODE="en",
                BESCHREIBUNG="Ancestor",
                DISPLAYTEXT="Ancestor",
                SYSTEM="PESMD"
            ) >>;
    }

    public class VLPLATZTYP
    {
    }

    public class VLPLATZTYPTEXT
    {
    }

    public class VLQMACTIONCODE
    {
        public java.Object DEVMGMT_REASONS...MATEST
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="DEVMGMT_REASONS",
                ACTIONCODE="MATEST",
                FLAGISRESTRICTED="N"
            ) >>;
        public java.Object DEVMGMT_REASONS...Unblock
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="DEVMGMT_REASONS",
                ACTIONCODE="Unblock",
                FLAGISRESTRICTED="N"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_CATEGORY
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_CATEGORY",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_CATEGORY_TEST
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_CATEGORY_TEST",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_TEST
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_TEST",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...DETAILED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="DETAILED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...NONE
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="NONE",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...SHORT
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="SHORT",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...MISS_VAL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="MISS_VAL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...OUT_OF_AIM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="OUT_OF_AIM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...OUT_OF_TOL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="OUT_OF_TOL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QD_TRIGGER_EVENT...MATALLOC
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QD_TRIGGER_EVENT",
                ACTIONCODE="MATALLOC",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QD_TRIGGER_EVENT...PRODUCTION
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QD_TRIGGER_EVENT",
                ACTIONCODE="PRODUCTION",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...CONDRELCANCEL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="CONDRELCANCEL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...DEFECTBLOCK
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="DEFECTBLOCK",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...DEFECTUNBLOCK
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="DEFECTUNBLOCK",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...INSPECTIONDELETED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="INSPECTIONDELETED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...INSPECTIONPLANNED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="INSPECTIONPLANNED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATBLOCK
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATBLOCK",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATCONDRELQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATCONDRELQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATDEALLOCATEQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATDEALLOCATEQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATDISPOQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATDISPOQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREGRADEQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREGRADEQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREWORKFQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREWORKFQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREWORKQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREWORKQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATSCRAPQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATSCRAPQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATUNBLOCKQM
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATUNBLOCKQM",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDLOTCREATION
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDLOTCREATION",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDMATADDITION
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDMATADDITION",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDMATREMOVAL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDMATREMOVAL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDRELEASE
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDRELEASE",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDTACFAILED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDTACFAILED",
                FLAGISRESTRICTED="N",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDTACRELEASED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDTACRELEASED",
                FLAGISRESTRICTED="N",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDUNRELEASE
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDUNRELEASE",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...RESULTAPPROVAL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="RESULTAPPROVAL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...RESULTUNAPPROVAL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="RESULTUNAPPROVAL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKCANCEL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKCANCEL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKFCANCEL
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKFCANCEL",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKFREMPOSTEP
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKFREMPOSTEP",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEDELETED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEDELETED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEINVALIDATED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEINVALIDATED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLENOTTAKEN
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLENOTTAKEN",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEPLANNED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEPLANNED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLERECEIVED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLERECEIVED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEREJECTED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEREJECTED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLETAKEN
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLETAKEN",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...TACFAILED
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="TACFAILED",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...TACGOOD
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="TACGOOD",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMTCALC...CREATE_SUBTEST
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODE="CREATE_SUBTEST",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMTCALC...LOOKUP
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODE="LOOKUP",
                FLAGISRESTRICTED="Y",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object REWORK_METHODS...CR
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_METHODS",
                ACTIONCODE="CR",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_METHODS...RW
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_METHODS",
                ACTIONCODE="RW",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...COPY_IPLANS_TESTREQ_FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="COPY_IPLANS_TESTREQ_FROM_PARENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="FROM_PARENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...FROM_TEMPLATE
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="FROM_TEMPLATE",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...SHARE_IPLANS_TESTREQ_FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="SHARE_IPLANS_TESTREQ_FROM_PARENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SAMPLE_HANDLING...AUTODISCARD
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODE="AUTODISCARD",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SAMPLE_HANDLING...AUTOINVALIDATE
            <<DD_Profile::VLQMACTIONCODE (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODE="AUTOINVALIDATE",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLQMACTIONCODE2SET
    {
        public java.Object DEVMGMT_REASONS...REWORK_REASONS...MATEST
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="DEVMGMT_REASONS",
                ACTIONCODESET="REWORK_REASONS",
                ACTIONCODE="MATEST",
                FLAGISRESTRICTED="N"
            ) >>;
        public java.Object DEVMGMT_REASONS...UNBLOCK_REASONS...Unblock
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="DEVMGMT_REASONS",
                ACTIONCODESET="UNBLOCK_REASONS",
                ACTIONCODE="Unblock",
                FLAGISRESTRICTED="N"
            ) >>;
        public java.Object QMTCALC...DEPTYPE...CREATE_SUBTEST
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODESET="DEPTYPE",
                ACTIONCODE="CREATE_SUBTEST",
                FLAGISRESTRICTED="N",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMTCALC...DEPTYPE...LOOKUP
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODESET="DEPTYPE",
                ACTIONCODE="LOOKUP",
                FLAGISRESTRICTED="N",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...REWORK_ENH_OPCODE...COPY_IPLANS_TESTREQ_FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODESET="REWORK_ENH_OPCODE",
                ACTIONCODE="COPY_IPLANS_TESTREQ_FROM_PARENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...REWORK_ENH_OPCODE...SHARE_IPLANS_TESTREQ_FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODESET="REWORK_ENH_OPCODE",
                ACTIONCODE="SHARE_IPLANS_TESTREQ_FROM_PARENT",
                FLAGISRESTRICTED="N",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...REWORK_TV_OPTIONS...FROM_PARENT
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODESET="REWORK_TV_OPTIONS",
                ACTIONCODE="FROM_PARENT",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...REWORK_TV_OPTIONS...FROM_TEMPLATE
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODESET="REWORK_TV_OPTIONS",
                ACTIONCODE="FROM_TEMPLATE",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SAMPLE_HANDLING...INVALIDATE_REASONS...AUTODISCARD
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODESET="INVALIDATE_REASONS",
                ACTIONCODE="AUTODISCARD",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object SAMPLE_HANDLING...UNAPPROVE_REASONS...AUTOINVALIDATE
            <<DD_Profile::VLQMACTIONCODE2SET (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODESET="UNAPPROVE_REASONS",
                ACTIONCODE="AUTOINVALIDATE",
                FLAGISRESTRICTED="Y",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLQMACTIONCODETEXT
    {
        public java.Object DEVMGMT_REASONS...Unblock...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="DEVMGMT_REASONS",
                ACTIONCODE="Unblock",
                LNGCODE="en",
                DISPLAYTEXT="Unblock"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_CATEGORY...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_CATEGORY",
                LNGCODE="en",
                BESCHREIBUNG="Once for problem category",
                DISPLAYTEXT="By problem category",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_CATEGORY_TEST...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_CATEGORY_TEST",
                LNGCODE="en",
                BESCHREIBUNG="Once for every test and problem category combination",
                DISPLAYTEXT="By test and problem category",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...BY_TEST...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="BY_TEST",
                LNGCODE="en",
                BESCHREIBUNG="Once for test",
                DISPLAYTEXT="By test",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...DETAILED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="DETAILED",
                LNGCODE="en",
                BESCHREIBUNG="Each missing value or limit violation",
                DISPLAYTEXT="Detailed",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...NONE...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="NONE",
                LNGCODE="en",
                BESCHREIBUNG="No defect assignment",
                DISPLAYTEXT="None",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_ASSIGNMENT_METHOD...SHORT...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_ASSIGNMENT_METHOD",
                ACTIONCODE="SHORT",
                LNGCODE="en",
                BESCHREIBUNG="Defect is assigned only once",
                DISPLAYTEXT="Short",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...MISS_VAL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="MISS_VAL",
                LNGCODE="en",
                BESCHREIBUNG="Missing value",
                DISPLAYTEXT="Missing value",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...OUT_OF_AIM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="OUT_OF_AIM",
                LNGCODE="en",
                BESCHREIBUNG="Violated aim limit",
                DISPLAYTEXT="Violated aim limit",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QDTAC_EVAL_PROBLEM_CATEGORY...OUT_OF_TOL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QDTAC_EVAL_PROBLEM_CATEGORY",
                ACTIONCODE="OUT_OF_TOL",
                LNGCODE="en",
                BESCHREIBUNG="Violated tolerance limit",
                DISPLAYTEXT="Violated tolerance limit",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QD_TRIGGER_EVENT...MATALLOC...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QD_TRIGGER_EVENT",
                ACTIONCODE="MATALLOC",
                LNGCODE="en",
                BESCHREIBUNG="QD trigger event: Material allocation",
                DISPLAYTEXT="Material allocation",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QD_TRIGGER_EVENT...PRODUCTION...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QD_TRIGGER_EVENT",
                ACTIONCODE="PRODUCTION",
                LNGCODE="en",
                BESCHREIBUNG="QD trigger event: Production",
                DISPLAYTEXT="Production",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...CONDRELCANCEL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="CONDRELCANCEL",
                LNGCODE="en",
                DISPLAYTEXT="Conditional Release cancelled",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...DEFECTBLOCK...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="DEFECTBLOCK",
                LNGCODE="en",
                BESCHREIBUNG="Blocking defect was created",
                DISPLAYTEXT="Blocking defect",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...DEFECTUNBLOCK...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="DEFECTUNBLOCK",
                LNGCODE="en",
                BESCHREIBUNG="Blocking defect has been unblocked",
                DISPLAYTEXT="Defect unblocked",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...INSPECTIONDELETED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="INSPECTIONDELETED",
                LNGCODE="en",
                DISPLAYTEXT="Inspection deleted",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...INSPECTIONPLANNED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="INSPECTIONPLANNED",
                LNGCODE="en",
                DISPLAYTEXT="Inspection planned",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATBLOCK...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATBLOCK",
                LNGCODE="en",
                BESCHREIBUNG="Material gets blocked",
                DISPLAYTEXT="Material blocked",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATCONDRELQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATCONDRELQM",
                LNGCODE="en",
                DISPLAYTEXT="Conditional Release",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATDEALLOCATEQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATDEALLOCATEQM",
                LNGCODE="en",
                DISPLAYTEXT="Deallocation",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATDISPOQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATDISPOQM",
                LNGCODE="en",
                DISPLAYTEXT="Disposition",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREGRADEQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREGRADEQM",
                LNGCODE="en",
                DISPLAYTEXT="Regrading",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREWORKFQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREWORKFQM",
                LNGCODE="en",
                DISPLAYTEXT="Future Rework",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATREWORKQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATREWORKQM",
                LNGCODE="en",
                DISPLAYTEXT="Rework",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATSCRAPQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATSCRAPQM",
                LNGCODE="en",
                DISPLAYTEXT="Scrap",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...MATUNBLOCKQM...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="MATUNBLOCKQM",
                LNGCODE="en",
                BESCHREIBUNG="Material unblock",
                DISPLAYTEXT="Unblock material",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDLOTCREATION...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDLOTCREATION",
                LNGCODE="en",
                DISPLAYTEXT="QD lot created",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDMATADDITION...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDMATADDITION",
                LNGCODE="en",
                DISPLAYTEXT="QD lot: Addition",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDMATREMOVAL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDMATREMOVAL",
                LNGCODE="en",
                DISPLAYTEXT="QD lot: Material removed",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDRELEASE...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDRELEASE",
                LNGCODE="en",
                DISPLAYTEXT="QD lot released",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDTACFAILED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDTACFAILED",
                LNGCODE="en",
                BESCHREIBUNG="QDTAC failed (comparison of test results against inspection plan)",
                DISPLAYTEXT="QDTAC failed"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDTACRELEASED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDTACRELEASED",
                LNGCODE="en",
                BESCHREIBUNG="QDTAC released (comparison of test results against inspection plan)",
                DISPLAYTEXT="QDTAC released"
            ) >>;
        public java.Object QMJ_ACTIONCODES...QDUNRELEASE...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="QDUNRELEASE",
                LNGCODE="en",
                DISPLAYTEXT="QD lot unreleased",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...RESULTAPPROVAL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="RESULTAPPROVAL",
                LNGCODE="en",
                DISPLAYTEXT="Result approved",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...RESULTUNAPPROVAL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="RESULTUNAPPROVAL",
                LNGCODE="en",
                DISPLAYTEXT="Result unapproved",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKCANCEL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKCANCEL",
                LNGCODE="en",
                DISPLAYTEXT="Rework cancelled",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKFCANCEL...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKFCANCEL",
                LNGCODE="en",
                DISPLAYTEXT="Future Rework removed",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...REWORKFREMPOSTEP...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="REWORKFREMPOSTEP",
                LNGCODE="en",
                DISPLAYTEXT="Future Rework step removed",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEDELETED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEDELETED",
                LNGCODE="en",
                DISPLAYTEXT="Sample deleted",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEINVALIDATED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEINVALIDATED",
                LNGCODE="en",
                DISPLAYTEXT="Sample invalidated",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLENOTTAKEN...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLENOTTAKEN",
                LNGCODE="en",
                DISPLAYTEXT="Sample not taken",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEPLANNED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEPLANNED",
                LNGCODE="en",
                DISPLAYTEXT="Sample planned",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLERECEIVED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLERECEIVED",
                LNGCODE="en",
                DISPLAYTEXT="Sample received (in lab)",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLEREJECTED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLEREJECTED",
                LNGCODE="en",
                DISPLAYTEXT="Sample rejected (in lab)",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...SAMPLETAKEN...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="SAMPLETAKEN",
                LNGCODE="en",
                DISPLAYTEXT="Sample taken",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...TACFAILED...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="TACFAILED",
                LNGCODE="en",
                DISPLAYTEXT="TAC failed",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMJ_ACTIONCODES...TACGOOD...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMJ_ACTIONCODES",
                ACTIONCODE="TACGOOD",
                LNGCODE="en",
                DISPLAYTEXT="TAC ok",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object QMTCALC...CREATE_SUBTEST...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODE="CREATE_SUBTEST",
                LNGCODE="en",
                BESCHREIBUNG="Sub-test for input",
                DISPLAYTEXT="Sub-test"
            ) >>;
        public java.Object QMTCALC...LOOKUP...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="QMTCALC",
                ACTIONCODE="LOOKUP",
                LNGCODE="en",
                BESCHREIBUNG="Lookup existing test",
                DISPLAYTEXT="Normal test",
                SYSTEM="QMDMMD"
            ) >>;
        public java.Object REWORK_METHODS...CR...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_METHODS",
                ACTIONCODE="CR",
                LNGCODE="en",
                BESCHREIBUNG="Conditional Release(Standard implementation)",
                DISPLAYTEXT="Cond.Release (Standard impl.)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_METHODS...RW...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_METHODS",
                ACTIONCODE="RW",
                LNGCODE="en",
                BESCHREIBUNG="Rework (Standard implementation)",
                DISPLAYTEXT="Rework (Standard impl.)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...COPY_IPLANS_TESTREQ_FROM_PARENT...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="COPY_IPLANS_TESTREQ_FROM_PARENT",
                LNGCODE="en",
                DISPLAYTEXT="Copy all IPlans from parent PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...FROM_PARENT...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="FROM_PARENT",
                LNGCODE="en",
                DISPLAYTEXT="Copy from parent PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...FROM_TEMPLATE...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="FROM_TEMPLATE",
                LNGCODE="en",
                DISPLAYTEXT="Copy from rework template",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object REWORK_OPTIONS...SHARE_IPLANS_TESTREQ_FROM_PARENT...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="REWORK_OPTIONS",
                ACTIONCODE="SHARE_IPLANS_TESTREQ_FROM_PARENT",
                LNGCODE="en",
                BESCHREIBUNG="Share Insp.Plan of parent PO - rework PO does not have its own Insp.Plan",
                DISPLAYTEXT="Share IPlans of parent PO"
            ) >>;
        public java.Object SAMPLE_HANDLING...AUTODISCARD...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODE="AUTODISCARD",
                LNGCODE="en",
                DISPLAYTEXT="Automatically discarded"
            ) >>;
        public java.Object SAMPLE_HANDLING...AUTOINVALIDATE...en
            <<DD_Profile::VLQMACTIONCODETEXT (
                ACTIONCODEGROUP="SAMPLE_HANDLING",
                ACTIONCODE="AUTOINVALIDATE",
                LNGCODE="en",
                BESCHREIBUNG="Automatic invalidation of other results when a result is validated",
                DISPLAYTEXT="Other result was validated",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLSAMP_PLACE
    {
        public java.Object HEAD
            <<DD_Profile::VLSAMP_PLACE (
                SAMP_PLACE="HEAD",
                SYSTEM="PESMD"
            ) >>;
        public java.Object TAIL
            <<DD_Profile::VLSAMP_PLACE (
                SAMP_PLACE="TAIL",
                SYSTEM="PESMD"
            ) >>;
    }

    public class VLSAMP_PLACETEXT
    {
        public java.Object HEAD...en
            <<DD_Profile::VLSAMP_PLACETEXT (
                SAMP_PLACE="HEAD",
                LNGCODE="en",
                BESCHREIBUNG="Head",
                DISPLAYTEXT="Head",
                SYSTEM="PESMD"
            ) >>;
        public java.Object TAIL...en
            <<DD_Profile::VLSAMP_PLACETEXT (
                SAMP_PLACE="TAIL",
                LNGCODE="en",
                BESCHREIBUNG="Tail",
                DISPLAYTEXT="Tail",
                SYSTEM="PESMD"
            ) >>;
    }

    public class VLSHIPPINGLOADMODE
    {
    }

    public class VLSHIPPINGLOADMODETEXT
    {
    }

    public class VLSHIPPINGMODE
    {
    }

    public class VLSHIPPINGMODETEXT
    {
    }

    public class VLTMTYP
    {
    }

    public class VLTMTYPTEXT
    {
    }

    public class VLTREQMATSELKEY
    {
        public java.Object ANY
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="ANY",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYDAYS
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="BYDAYS",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYHOURS
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="BYHOURS",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYMINUTES
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="BYMINUTES",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYWEIGHT
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="BYWEIGHT",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object EACH
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="EACH",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object FIRST
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="FIRST",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LAST
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="LAST",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LONGEST
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="LONGEST",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MANUAL
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="MANUAL",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PGSEQUENCE
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="PGSEQUENCE",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object THICKEST
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="THICKEST",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object THINNEST
            <<DD_Profile::VLTREQMATSELKEY (
                TREQMATSELKEY="THINNEST",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLTREQMATSELKEYTEXT
    {
        public java.Object ANY...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="ANY",
                LNGCODE="en",
                BESCHREIBUNG="any",
                DISPLAYTEXT="any",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYDAYS...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="BYDAYS",
                LNGCODE="en",
                BESCHREIBUNG="each n days",
                DISPLAYTEXT="each n days",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYHOURS...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="BYHOURS",
                LNGCODE="en",
                BESCHREIBUNG="each n hours",
                DISPLAYTEXT="each n hours",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYMINUTES...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="BYMINUTES",
                LNGCODE="en",
                BESCHREIBUNG="each n minutes",
                DISPLAYTEXT="each n minutes",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object BYWEIGHT...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="BYWEIGHT",
                LNGCODE="en",
                BESCHREIBUNG="by weight (each n tons)",
                DISPLAYTEXT="each n tons",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object EACH...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="EACH",
                LNGCODE="en",
                BESCHREIBUNG="each n\'th",
                DISPLAYTEXT="each n\'th",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object FIRST...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="FIRST",
                LNGCODE="en",
                BESCHREIBUNG="first in schedule or planned test lot",
                DISPLAYTEXT="first",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LAST...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="LAST",
                LNGCODE="en",
                BESCHREIBUNG="last in schedule",
                DISPLAYTEXT="last in schedule",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LONGEST...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="LONGEST",
                LNGCODE="en",
                BESCHREIBUNG="longest in schedule",
                DISPLAYTEXT="longest in schedule",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MANUAL...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="MANUAL",
                LNGCODE="en",
                BESCHREIBUNG="manual decision",
                DISPLAYTEXT="manual decision",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PGSEQUENCE...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="PGSEQUENCE",
                LNGCODE="en",
                BESCHREIBUNG="n\'th piece in schedule",
                DISPLAYTEXT="n\'th in schedule",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object THICKEST...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="THICKEST",
                LNGCODE="en",
                BESCHREIBUNG="thickest in schedule",
                DISPLAYTEXT="thickest in schedule",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object THINNEST...en
            <<DD_Profile::VLTREQMATSELKEYTEXT (
                TREQMATSELKEY="THINNEST",
                LNGCODE="en",
                BESCHREIBUNG="thinnest in schedule",
                DISPLAYTEXT="thinnest in schedule",
                SYSTEM="PESQMMD"
            ) >>;
    }

    public class VLTREQSCOPE
    {
        public java.Object ANNEALING
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="ANNEALING",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object ANNEALING$002b$PO
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="ANNEALING+PO",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object HEAT
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="HEAT",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object HEAT$002b$PO
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="HEAT+PO",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object LINE
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="LINE",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object LINE_REVERSE
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="LINE_REVERSE",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object LOT
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="LOT",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object MAT
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="MAT",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PG
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PG",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PG$002b$HEAT
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PG+HEAT",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PG$002b$HEAT$002b$PO
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PG+HEAT+PO",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PG$002b$PO
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PG+PO",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PO
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PO",
                SYSTEM="PESQMMD",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object PTL
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="PTL",
                ETYPE="PTL",
                FLAGISACTIVE="Y"
            ) >>;
        public java.Object YEAR$002d$MONTH$002d$GRADE
            <<DD_Profile::VLTREQSCOPE (
                TREQSCOPE="YEAR-MONTH-GRADE",
                ETYPE="CNT",
                FLAGISACTIVE="Y"
            ) >>;
    }

    public class VLTREQSCOPETEXT
    {
        public java.Object ANNEALING...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="ANNEALING",
                LNGCODE="en",
                BESCHREIBUNG="Annealing cycle",
                DISPLAYTEXT="Annealing cycle",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object ANNEALING$002b$PO...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="ANNEALING+PO",
                LNGCODE="en",
                BESCHREIBUNG="Annealing cycle, same PO",
                DISPLAYTEXT="Annealing cycle, same PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object HEAT...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="HEAT",
                LNGCODE="en",
                BESCHREIBUNG="Heat",
                DISPLAYTEXT="Heat",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object HEAT$002b$PO...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="HEAT+PO",
                LNGCODE="en",
                BESCHREIBUNG="Heat within PO",
                DISPLAYTEXT="Heat within PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LINE...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="LINE",
                LNGCODE="en",
                BESCHREIBUNG="Line (test lot begins with sample)",
                DISPLAYTEXT="Line (lot begins with sample)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LINE_REVERSE...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="LINE_REVERSE",
                LNGCODE="en",
                BESCHREIBUNG="Line (test lot ends with sample)",
                DISPLAYTEXT="Line (lot ends with sample)",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object LOT...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="LOT",
                LNGCODE="en",
                BESCHREIBUNG="Lot representative",
                DISPLAYTEXT="Lot representative",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object MAT...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="MAT",
                LNGCODE="en",
                BESCHREIBUNG="this mat only",
                DISPLAYTEXT="this mat only",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PG...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="PG",
                LNGCODE="en",
                BESCHREIBUNG="Line sequence (PG)",
                DISPLAYTEXT="Line sequence",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PG$002b$HEAT...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="PG+HEAT",
                LNGCODE="en",
                BESCHREIBUNG="Same line sequence and heat",
                DISPLAYTEXT="PG+HEAT",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PG$002b$HEAT$002b$PO...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="PG+HEAT+PO",
                LNGCODE="en",
                BESCHREIBUNG="Same line sequence, heat and PO",
                DISPLAYTEXT="PG+HEAT+PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PG$002b$PO...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="PG+PO",
                LNGCODE="en",
                BESCHREIBUNG="Same line sequence and PO",
                DISPLAYTEXT="PG+PO",
                SYSTEM="PESQMMD"
            ) >>;
        public java.Object PO...en
            <<DD_Profile::VLTREQSCOPETEXT (
                TREQSCOPE="PO",
                LNGCODE="en",
                BESCHREIBUNG="PO",
                DISPLAYTEXT="PO",
                SYSTEM="PESQMMD"
            ) >>;
    }
}
