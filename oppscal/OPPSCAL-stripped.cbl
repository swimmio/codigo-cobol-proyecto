       CBL SIZE(MAX)
       IDENTIFICATION DIVISION.
       PROGRAM-ID.        OPPSCAL.
       DATE-COMPILED.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER.            IBM-370.
       OBJECT-COMPUTER.            IBM-370.
       INPUT-OUTPUT  SECTION.
       FILE-CONTROL.

       DATA DIVISION.
       FILE SECTION.

       WORKING-STORAGE SECTION.

       01  W-STORAGE-REF                  PIC X(46)  VALUE
           'OPCAL2021.4.0 - W O R K I N G   S T O R A G E'.


       01  CAL-VERSION13                  PIC X(07)  VALUE 'C2014.4'.
       01  CAL-VERSION14                  PIC X(07)  VALUE 'C2015.4'.
       01  CAL-VERSION15                  PIC X(07)  VALUE 'C2016.3'.
       01  CAL-VERSION16                  PIC X(07)  VALUE 'C2017.3'.
       01  CAL-VERSION17                  PIC X(07)  VALUE 'C2018.4'.
       01  CAL-VERSION18                  PIC X(07)  VALUE 'C2019.4'.
       01  CAL-VERSION19                  PIC X(07)  VALUE 'C2020.3'.
       01  CAL-VERSION20                  PIC X(07)  VALUE 'C2021.4'.
       01  R1                             PIC S9(04) COMP SYNC.
       01  R2                             PIC S9(04) COMP SYNC.
       01  R3                             PIC S9(04) COMP SYNC.
       01  R4                             PIC S9(04) COMP SYNC.


       COPY OPPSAPCS.


       COPY OPPSWNXC.


       COPY OPPSPH13.

       COPY OPPSPH14.


       COPY OPPSMH13.

       COPY OPPSMH14.


       COPY DEVRED13.

       COPY OPPSPTRH.


       COPY OPPSPTRO.


       COPY OPPSPTCH.


       COPY OPPSPTCO.


       COPY OPPSPTDO.


       COPY DEVCR14.

       COPY DEVCR15.


       COPY OPPSOUTM.

       COPY OPPSWI19.


       01  W-2013-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P905401P902102P901003P905604P905105P901606'.
           03                          PIC X(42)  VALUE
              'P903807P904008P905809P902210P905711P903912'.
       01  W-2013-BLOOD-APC-TABLE REDEFINES W-2013-BLOOD-APC-FILLS.
           03 W13BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W13BD-INDX.
              05  W-2013-BLOOD-HCPCS       PIC X(05).
              05  W-2013-BLOOD-RANK        PIC 9(02).


       01  W-2014-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P902101P905602P905103P901604P901005P903806'.
           03                          PIC X(42)  VALUE
              'P905407P904008P902209P905810P903911P905712'.
       01  W-2014-BLOOD-APC-TABLE REDEFINES W-2014-BLOOD-APC-FILLS.
           03 W14BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W14BD-INDX.
              05  W-2014-BLOOD-HCPCS       PIC X(05).
              05  W-2014-BLOOD-RANK        PIC 9(02).


       01  W-2015-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P905601P902102P905103P901604P903805P901006'.
           03                          PIC X(42)  VALUE
              'P905407P905808P904009P902210P905711P903912'.
       01  W-2015-BLOOD-APC-TABLE REDEFINES W-2015-BLOOD-APC-FILLS.
           03 W15BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W15BD-INDX.
              05  W-2015-BLOOD-HCPCS       PIC X(05).
              05  W-2015-BLOOD-RANK        PIC 9(02).


       01  W-2016-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P905601P902102P901603P905104P905705P903806'.
           03                          PIC X(42)  VALUE
              'P901007P905808P904009P902210P905411P903912'.
       01  W-2016-BLOOD-APC-TABLE REDEFINES W-2016-BLOOD-APC-FILLS.
           03 W16BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W16BD-INDX.
              05  W-2016-BLOOD-HCPCS       PIC X(05).
              05  W-2016-BLOOD-RANK        PIC 9(02).


       01  W-2017-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P905601P902102P901003P901604P905105P905706'.
           03                          PIC X(42)  VALUE
              'P903807P905808P904009P905410P902211P903912'.
       01  W-2017-BLOOD-APC-TABLE REDEFINES W-2017-BLOOD-APC-FILLS.
           03 W17BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W17BD-INDX.
              05  W-2017-BLOOD-HCPCS       PIC X(05).
              05  W-2017-BLOOD-RANK        PIC 9(02).


       01  W-2018-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P902101P905602P901003P901604P905105P903806'.
           03                          PIC X(42)  VALUE
              'P905807P904008P905709P905410P902211P903912'.
       01  W-2018-BLOOD-APC-TABLE REDEFINES W-2018-BLOOD-APC-FILLS.
           03 W18BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W18BD-INDX.
              05  W-2018-BLOOD-HCPCS       PIC X(05).
              05  W-2018-BLOOD-RANK        PIC 9(02).


       01  W-2019-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P901001P902102P905103P901604P903805P905706'.
           03                          PIC X(42)  VALUE
              'P905607P905808P904009P905410P903911P902212'.
       01  W-2019-BLOOD-APC-TABLE REDEFINES W-2019-BLOOD-APC-FILLS.
           03 W19BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W19BD-INDX.
              05  W-2019-BLOOD-HCPCS       PIC X(05).
              05  W-2019-BLOOD-RANK        PIC 9(02).


       01  W-2020-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P901001P902102P905103P901604P903805P905606'.
           03                          PIC X(42)  VALUE
              'P905707P905808P904009P905410P903911P902212'.
       01  W-2020-BLOOD-APC-TABLE REDEFINES W-2020-BLOOD-APC-FILLS.
           03 W20BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W20BD-INDX.
              05  W-2020-BLOOD-HCPCS       PIC X(05).
              05  W-2020-BLOOD-RANK        PIC 9(02).


       01  W-2021-BLOOD-APC-FILLS.
           03                          PIC X(42)  VALUE
              'P902101P901002P905603P903804P901605P905106'.
           03                          PIC X(42)  VALUE
              'P905807P904008P905709P905410P902211P903912'.
       01  W-2021-BLOOD-APC-TABLE REDEFINES W-2021-BLOOD-APC-FILLS.
           03 W21BD-ENTRY OCCURS 12 TIMES
                  INDEXED BY W21BD-INDX.
              05  W-2021-BLOOD-HCPCS       PIC X(05).
              05  W-2021-BLOOD-RANK        PIC 9(02).


       01  WORK-AREA.
           05  H-SUB                   PIC S9(07) COMP-3  VALUE ZERO.
           05  W-SUB1                  PIC S9(07) COMP-3  VALUE ZERO.
           05  W-SUB2                  PIC S9(07) COMP-3  VALUE ZERO.
           05  W-SUB3                  PIC S9(07) COMP-3  VALUE ZERO.
           05  PS-SUB                  PIC S9(07) COMP-3  VALUE ZERO.
           05  LN-SUB                  PIC S9(07) COMP-3  VALUE ZERO.
           05  DISC-FRACTION           PIC 9V9(03)  VALUE .500.
           05  TERM-PROC-DISC          PIC 9V9(03)  VALUE .500.
           05  CT-REDUCT-2016          PIC 9V9(03)  VALUE 0.950.
           05  CT-REDUCT-2017          PIC 9V9(03)  VALUE 0.850.
           05  XRAY-FILM-REDUCT-2017   PIC 9V9(03)  VALUE 0.800.
           05  XRAY-CRT-REDUCT-2018    PIC 9V9(03)  VALUE 0.930.
           05  PFS-REDUCT-2017         PIC 9V9(03)  VALUE 0.500.
           05  PFS-REDUCT-2018         PIC 9V9(03)  VALUE 0.400.
           05  PMF-A-REDUCT-2019       PIC 9V9(03)  VALUE 0.700.
           05  PMF-A-REDUCT-2020       PIC 9V9(03)  VALUE 0.400.
           05  COIN-RATE-20            PIC 9V9(02)  VALUE 0.20.
           05  PFS-REIM-RATE           PIC 9V9(02)  VALUE 0.80.
           05  CMHC-OUTL-CAP-PCT       PIC 9V9(02)  VALUE 0.08.
           05  WI-QUARTILE-CY2020      PIC 9(02)V9(04) VALUE 0.8457.
           05  WI-QUARTILE-CY2021      PIC 9(02)V9(04) VALUE 0.8469.
           05  WI-PCT-REDUCT-CY2020    PIC S9(01)V9(02) VALUE -0.05.
           05  WI-PCT-ADJ-CY2020       PIC 9(01)V9(02) VALUE 0.95.
           05  APC33-FLAG              PIC X(01).
           05  PHP-APC-FLAG            PIC X(01).
           05  APC34-FLAG              PIC X(01).
           05  W-APC34-CNT             PIC 9(03).
           05  C1820-OFFSET-FLAG       PIC X(01).
           05  GJK-FLAG                PIC X(01).
           05  BLOOD-FLAG              PIC X(01).
           05  ST0-FLAG                PIC X(01).
           05  N-FLAG                  PIC X(01).
           05  C-FLAG                  PIC X(01).
           05  T-LITEM-PYMT            PIC S9(07)V9(02).
           05  W-OFF-APC               PIC X(05).
           05  PHP-HCPCS-FLAG          PIC X(01).
           05  MH-HCPCS-FLAG           PIC X(01).
           05  BRACHY-APC-FLAG         PIC X(01).
           05  RADIOPH-APC-FLAG         PIC X(01).
           05  BLD-DEDUC-HCPCS-FLAG    PIC X(01).
           05  PTD-FLAG                PIC X(01).
           05  PTD-LINE-FLAG           PIC X(01).
           05  PTD-PROC-FLAG           PIC X(01).
           05  W-PTD-LINE-HCPCS        PIC X(05).
           05  W-PTD-CNT               PIC 9(03).
           05  W-PTD-PROC-SUB          PIC 9(03).
           05  W-END-OF-PTD-TBL        PIC X(01).
           05  PTRADIO-CLAIM-FLAG      PIC X(01).
           05  PTRADIO-LINE-FLAG       PIC X(01).
           05  W-PTRADIO-LINE-HCPCS    PIC X(05).
           05  W-PTRADIO-CHRG-RATE     PIC 9(01)V9(8).
           05  W-PTRADIO-LINE-OFFSET   PIC 9(07)V99.
           05  NUCMED-LINE-FLAG        PIC X(01).
           05  W-NUCMED-LINE-APC       PIC X(05).
           05  W-NUCMED-SUB            PIC 9(03).
           05  W-NUCMED-UNIT-CNT       PIC 9(03).
           05  W-END-OF-NUCMED-TBL     PIC X(01).
           05  W-NUCMED-OFFSET         PIC 9(07)V99.
           05  W-NUCMED-WA-OFFSET      PIC 9(07)V99.
           05  W-LINE-SRVC-DATE.
               10  W-LINE-SRVC-YEAR    PIC 9(04).
               10  W-LINE-SRVC-MONTH   PIC 9(02).
               10  W-LINE-SRVC-DAY     PIC 9(02).
           05 W-BLD-HCPCS-FLAG         PIC X(01).
           05  PTCA-CLAIM-FLAG         PIC X(01).
           05  PTCA-LINE-FLAG          PIC X(01).
           05  W-PTCA-LINE-HCPCS       PIC X(05).
           05  W-PTCA-CHRG-RATE        PIC 9(01)V9(8).
           05  W-PTCA-LINE-OFFSET      PIC 9(07)V99.
           05  W-CAPROC-LINE-APC       PIC X(05).
           05  W-CAPROC-SUB            PIC 9(03).
           05  W-CAPROC-UNIT-CNT       PIC 9(03).
           05  W-CAPROC-OFFSET         PIC 9(07)V99.
           05  W-CAPROC-KEY.
               10  W-CAPROC-SRVC-DATE.
                   15  W-CAPROC-SRVC-YEAR  PIC 9(04).
                   15  W-CAPROC-SRVC-MONTH PIC 9(02).
                   15  W-CAPROC-SRVC-DAY   PIC 9(02).
               10  W-CAPROC-WA-OFFSET      PIC 9(07)V99.
           05  PTDO-CLAIM-FLAG         PIC X(01).
           05  PTDO-LINE-FLAG          PIC X(01).
           05  W-PTDO-LINE-HCPCS       PIC X(05).
           05  W-PTDO-CHRG-RATE        PIC 9(01)V9(8).
           05  W-PTDO-LINE-OFFSET      PIC 9(07)V99.
           05  W-PTDO-EOF-SWITCH       PIC X.
           05  W-DOPROC-LINE-APC       PIC X(05).
           05  W-DOPROC-SUB            PIC 9(03).
           05  W-DOPROC-UNITS          PIC 9(09).
           05  W-DOPROC-OFFSET         PIC 9(07)V99.
           05  W-DOPROC-KEY.
               10  W-DOPROC-SRVC-DATE.
                   15  W-DOPROC-SRVC-YEAR  PIC 9(04).
                   15  W-DOPROC-SRVC-MONTH PIC 9(02).
                   15  W-DOPROC-SRVC-DAY   PIC 9(02).
               10  W-DOPROC-WA-OFFSET      PIC 9(07)V99.
           05  DEVCR-CLAIM-FLAG        PIC X(01).
           05  W-WCW-DTCD              PIC S9(07) COMP-3  VALUE ZERO.
           05  C-APC-CLAIM-FLAG        PIC X(01).
           05  PKG-BLD-DED-LINE-FLAG   PIC X(01).
               88 PKG-BLD-DED-LINE       VALUE 'Y'.


       01  EIGHTY-8-SWS.
           05  GEO-CBSA-FLAG           PIC X(5).
               88 RURAL-GEO              VALUE '   01' THRU '   99'.
           05  WI-CBSA-FLAG            PIC X(5).
               88 RURAL-WI               VALUE '   01' THRU '   99'.
           05  PYMT-CBSA-FLAG          PIC X(5).
               88 RURAL-PYMT             VALUE '   01' THRU '   99'.

       01  W-CY-BEGIN-DATE.
               05  W-CY-BEGIN-YYYY            PIC 9(04).
               05  W-CY-BEGIN-MM              PIC 9(02) VALUE 01.
               05  W-CY-BEGIN-DD              PIC 9(02) VALUE 01.

       01  W-CY-END-DATE.
               05  W-CY-END-YYYY              PIC 9(04).
               05  W-CY-END-MM                PIC 9(02) VALUE 12.
               05  W-CY-END-DD                PIC 9(02) VALUE 31.


       01  H-ADDITIONAL-VARIABLES.
           05  H-OUTLIER-PYMT             PIC S9(07)V9(02).
           05  H-PRTL-HOSP-PYMT           PIC 9(07)V9(02).
           05  H-TOTAL-CLM-DEDUCT         PIC 9(03)V9(02).
           05  H-TOTAL-OFFSET             PIC S9(07)V9(02).
           05  H-TOTAL-WAOFF              PIC 9(07)V9(02).
           05  H-TOT-CHRG                 PIC 9(07)V9(02).
           05  H-TOT-PYMT                 PIC 9(07)V9(02).
           05  H-BENE-DEDUCT              PIC 9(03)V9(02).
           05  H-MAX-COIN                 PIC 9(07)V9(02).
           05  H-IP-LIMIT                 PIC 9(05)V9(02).
           05  H-NEW-COIN                 PIC 9(05)V9(02).
           05  H-NEW-WGNAT                PIC 9(05)V9(02).
           05  H-BLOOD-DEDUCT-DUE         PIC 9(05)V9(02).
           05  H-TOT-ST-CHRG              PIC 9(08)V99.
           05  H-TOT-N-CHRG               PIC 9(08)V99.
           05  H-TOT-H-CHRG               PIC 9(08)V99.
           05  H-TOT-MH-CHRG              PIC 9(08)V99.
           05  H-TOT-38X                  PIC 9(08)V99.
           05  H-TOT-38X-39X              PIC 9(08)V99.
           05  H-38X-39X-RATE             PIC 9(01)V9(04).
           05  H-TOT-ST-PYMT              PIC 9(08)V99.
           05  H-TOT-STVX-PYMT            PIC 9(08)V99.
           05  H-TOT-HTD-UNITS            PIC S9(09).
           05  H-TOT-OFF-UNITS            PIC S9(09).
           05  H-BENE-BLOOD-PINTS         PIC 9(01).
           05  H-BENE-PINTS-USED          PIC 9(01).
           05  H-PTRADIO-TOT-CHRGS      PIC 9(08)V99.
           05  H-NUCMED-TOT-OFFSET      PIC 9(08)V99.
           05  H-PTRADIO-HCPCS-CNT      PIC 9(03).
           05  H-TOT-DEVCR-PYMTS        PIC 9(08)V99.
           05  H-CLAIM-DEVCR-AMT        PIC 9(08)V99.
           05 H-PHP-LITEM-PYMT-OUTL   PIC 9(07)V99.
           05 H-QN-TOT-PTD-CHARGES    PIC 9(08)V99.
           05 H-QO-TOT-PTD-CHARGES    PIC 9(08)V99.
           05 H-QN-WA-PTD-OFFSET      PIC 9(08)V99.
           05 H-QO-WA-PTD-OFFSET      PIC 9(08)V99.
           05 H-TOT-TPDO-PYMTS        PIC 9(08)V99.
           05 H-WA-TPDO-OFFSET        PIC 9(08)V99.
           05 H-CMHC-OUTLIER-PCT       PIC 9(03)V9(02).
           05 H-CMHC-PYMT-TOTAL        PIC 9(11)V9(02).
           05 H-CMHC-OUTL-TOTAL        PIC 9(11)V9(02).
           05 OUTM-IND                 PIC 9(01).
           05 OUTM-IDX2                PIC 9(04).
           05 HLD-OUTM-ADJ             PIC 9(01)V9(04).

           05  LINE-HOLD-ITEMS.
              10  H-COIN-PERCENT          PIC 9(01)V9(04).
              10  H-LITEM-PYMT            PIC S9(07)V9(02).
              10  H-LITEM-OUTL-PYMT       PIC S9(07)V9(02).
              10  H-COST                  PIC S9(07)V9(02).
              10  H-LITEM-REIM            PIC 9(07)V9(02).
              10  H-SCH-PYMT              PIC 9(07)V9(02).
              10  H-APC-PYMT              PIC 9(07)V9(02).
              10  H-APC-ADJ-PYMT          PIC 9(07)V9(02).
              10  H-TOTAL-LN-DEDUCT       PIC 9(03)V9(02).
              10  H-LN-BLOOD-DEDUCT       PIC 9(05)V9(02).
              10  H-LN-BLD-PYMT           PIC 9(05)V9(02).
              10  H-NAT-COIN              PIC 9(07)V9(02).
              10  H-MIN-COIN              PIC 9(05)V9(02).
              10  H-PSF-COIN              PIC 9(05)V9(02).
              10  H-RED-COIN              PIC 9(05)V9(02).
              10  H-RATIO                 PIC S9(07)V9(07).
              10  H-SHIFT                 PIC 9(05)V9(02).
              10  H-TOTAL                 PIC 9(05)V9(02).
              10  H-OUTLIER-FACTOR        PIC 9(01)V9(02).
              10  H-OUTLIER-PCT           PIC 9(01)V9(02).
              10  H-LN-PTR                PIC 9(03).
              10  H-SRVC-UNITS            PIC 9(09).
              10  H-RANK                  PIC 9(05).
              10  H-BLD-RNK.
                15  H-BLD-DOS             PIC 9(08).
                15  H-BLOOD-RANK          PIC 9(02).
              10  H-CMP-PAF               PIC 9(02).
              10  H-CMP-CAF               PIC 9(02).
              10  H-PSF-MSA               PIC X(04).
              10  H-PSF-CBSA              PIC X(05).
              10  H-DCP-STAGE.
                15  H-DCP-DOS             PIC 9(08).
                15  H-DCP-CODE            PIC 9(01).
              10  H-PPCT                  PIC S9V9(06) COMP-3.
              10  H-DISC-RATE             PIC S9V9(08) COMP-3.
              10  H-BLOOD-FRACTION        PIC S9V9(08) COMP-3.
              10  H-WINX                  PIC S9V9(04) COMP-3.
              10  H-PREV-WINX             PIC S9V9(04) COMP-3.
              10  H-SUB-CHRG              PIC 9(08)V99.
              10  H-CHRG-RATE             PIC 9(01)V9(8).
              10  H-OFF-RATE              PIC 9(01)V9(8).
              10  H-PTD-UNIT-RATE         PIC 9(01)V9(8).
              10  H-PTD-SUB-CHRG          PIC 9(08)V99.
              10  H-PTD-LITEM-PYMT        PIC 9(07)V99.
              10 H-LITEM-PYMT-OUTL        PIC 9(07)V99.
              10 H-PTCA-LIDOS             PIC 9(08).
              10 H-PTDO-CHRGUNIT.
                 15 H-PTDO-CHRG           PIC 9(08)V99.
                 15 H-PTDO-UNITS          PIC 9(09).
              10 H-PTDO-ASSOC-HCPCS-CTR   PIC 9(03).
              10 H-PTDO-PROC-KEY.
                 15 H-PTDO-PROC-WA-OFFSET PIC 9(08)V99.
                 15 H-PTDO-PROC-UNITS     PIC 9(09).
              10 H-LINE-DEVCR-PYMT-RATE   PIC 9(01)V9(04).
              10 H-LINE-DEVCR-AMT         PIC 9(07)V99.
              10 H-TOT-PTD-CHARGES        PIC 9(08)V99.
              10 H-WA-PTD-OFFSET          PIC 9(08)V99.
              10 H-LINE-TPDO-PYMT-RATE    PIC 9(01)V9(04).
              10 H-LINE-TPDO-AMT          PIC 9(07)V99.


       01  W-LNC-MAX                      PIC S9(07)  COMP-3 VALUE +0.

       01  W-LINE-PTR-TABLE.
          05  W-LP-ENTRY
                OCCURS 0 TO 450 TIMES
                DEPENDING ON W-LNC-MAX
                ASCENDING KEY IS W-RANK
                INDEXED BY W-LP-INDX.
              10  W-LP-SUB                PIC S9(07)   COMP-3.
              10  W-APC-PYMT              PIC 9(07)V99.
              10  W-NAT-COIN              PIC 9(05)V99.
              10  W-MIN-COIN              PIC 9(05)V99.
              10  W-RED-COIN              PIC 9(04)V99.
              10  W-DISC-RATE             PIC 9(01)V9(08).
              10  W-SRVC-UNITS            PIC 9(09).
              10  W-RANK                  PIC 9(05).
              10  W-PPCT                  PIC S9V9(06) COMP-3.
              10  W-WINX                  PIC S9V9(04) COMP-3.
              10  W-SUB-CHRG              PIC 9(08)V99.


       01  W-BLD-MAX                      PIC S9(07)  COMP-3 VALUE +0.
       01  W-BLOOD-PTR-TABLE.
          05  W-BD-ENTRY
                OCCURS 0 TO 450 TIMES
                DEPENDING ON W-BLD-MAX
                INDEXED BY W-BD-INDX.
              10  W-BD-SUB                PIC S9(07)   COMP-3.
              10  W-BD-APC-PYMT           PIC 9(07)V99.
              10  W-BD-NAT-COIN           PIC 9(05)V99.
              10  W-BD-MIN-COIN           PIC 9(05)V99.
              10  W-BD-RED-COIN           PIC 9(04)V99.
              10  W-BD-DISC-RATE          PIC 9(01)V9(08).
              10  W-BD-SRVC-UNITS         PIC 9(09).
              10  W-BD-RNK.
                  15  W-BD-DOS            PIC 9(08).
                  15  W-BD-RANK           PIC 9(02).
              10  W-BD-PPCT               PIC S9V9(06) COMP-3.
              10  W-BD-WINX1              PIC S9V9(04) COMP-3.
              10  W-BD-SUB-CHRG           PIC 9(08)V99.


       01  W-DCP-MAX                      PIC S9(07)  COMP-3 VALUE +0.
       01  W-DOS-COIN-PTR-TABLE.
          05  W-DCP-ENTRY
                OCCURS 0 TO 450 TIMES
                DEPENDING ON W-DCP-MAX
                ASCENDING KEY IS W-DCP-STAGE
                INDEXED BY W-DCP-INDX.
              10  W-DCP-SUB               PIC S9(07).
              10  W-DCP-STAGE.
                 15  W-DCP-DOS            PIC 9(08).
                 15  W-DCP-CODE           PIC 9(01).
              10  W-DCP-SRVC-IND          PIC X(02).
              10  W-DCP-COIN1             PIC 9(05)V99.
              10  W-DCP-COIN2             PIC 9(05)V99.
              10  W-DCP-WGNAT             PIC 9(05)V99.


       01  W-CMP-MAX                      PIC S9(07)  COMP-3 VALUE +0.
       01  W-COMPOSITE-PTR-TABLE.
          05  W-CMP-ENTRY
                OCCURS 0 TO 450 TIMES
                DEPENDING ON W-CMP-MAX
                ASCENDING KEY IS W-CMP-PAF
                INDEXED BY W-CMP-INDX.
              10  W-CMP-PAF               PIC 9(02).
              10  W-CMP-TOT-SUB-CHRG      PIC 9(10)V99.


       01  W-PTD-MAX                      PIC S9(07)  COMP-3 VALUE +0.
       01  W-PASS-THRU-DEV-PTR-TABLE.
          05  W-PTD-ENTRY
                OCCURS 0 TO 450 TIMES
                DEPENDING ON W-PTD-MAX
                ASCENDING KEY IS W-PTD-HCPCS
                INDEXED BY W-PTD-INDX.
              10  W-PTD-HCPCS             PIC X(05).
              10  W-PTD-SUB               PIC S9(07)   COMP-3.
              10  W-PTD-SUB-CHRG          PIC 9(08)V99.
              10  W-PTD-LITEM-PYMT        PIC 9(07)V99.
              10  W-PTD-TOTAL-PROC-UNITS  PIC 9(03).
              10  W-PTD-PROC-CNT          PIC 9(03).


       01  W-PTD-PROC-HCPCS-TBL.
           05  W-PTD-PROC-HCPCS-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-PTD-CNT.
               10 W-PTD-PROC-HCPCS     PIC X(05).


       01  W-NUCMED-MAX                    PIC S9(07)  COMP-3 VALUE +0.
       01  W-NUCMED-APC-TBL.
           05  W-NUCMED-APC-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-NUCMED-MAX
                 INDEXED BY W-NUCMED-INDX.
               10 W-NUCMED-APC             PIC X(05).
               10 W-NUCMED-WAGE-ADJ-OFFSET PIC 9(07)V99.


       01  W-PTCA-DAY-MAX                  PIC S9(07)  COMP-3 VALUE +0.
       01  W-PTCA-DAY-TBL.
           05  W-PTCA-DAY-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-PTCA-DAY-MAX
                 INDEXED BY W-PTCA-DAY-INDX.
               10 W-PTCA-DAY-LIDOS      PIC 9(08).
               10 W-PTCA-DAY-HCPCS-CNT  PIC 9(03).
               10 W-PTCA-DAY-TOT-CHRGS  PIC 9(08)V99.
               10 W-PTCA-DAY-TOT-OFFSET PIC 9(08)V99.


       01  W-CAPROC-MAX                    PIC S9(07)  COMP-3 VALUE +0.
       01  W-CAPROC-APC-TBL.
           05  W-CAPROC-APC-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-CAPROC-MAX
                 INDEXED BY W-CAPROC-INDX.
               10 W-CAPROC-TBL-KEY.
                  15 W-CAPROC-LIDOS           PIC 9(8).
                  15 W-CAPROC-WAGE-ADJ-OFFSET PIC 9(07)V99.
               10 W-CAPROC-APC                PIC X(05).


       01  W-PTDO-HCPCS-MAX               PIC S9(07)  COMP-3 VALUE +0.
       01  W-PTDO-HCPCS-TBL.
           05  W-PTDO-HCPCS-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-PTDO-HCPCS-MAX
                 INDEXED BY W-PTDO-HCPCS-INDX.
               10 W-PTDO-HCPCS-HCPCS      PIC X(05).
               10 W-PTDO-HCPCS-LNSUB      PIC S9(07)   COMP-3.
               10 W-PTDO-HCPCS-CHRGUNIT.
                  15 W-PTDO-HCPCS-SUB-CHRG   PIC 9(08)V99.
                  15 W-PTDO-HCPCS-UNITS      PIC 9(09).
               10 W-PTDO-HCPCS-PROC-CNT   PIC 9(03).
               10 W-PTDO-HCPCS-PROC-APC   PIC X(05).
               10 W-PTDO-HCPCS-PROC-LNSUB PIC S9(07)   COMP-3.


       01  W-PTDO-PROC-MAX               PIC S9(07)  COMP-3 VALUE +0.
       01  W-PTDO-DARRAY-MAX             PIC S9(07)  COMP-3 VALUE +0.
       01  W-PTDO-PROC-TBL.
           05  W-PTDO-PROC-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-PTDO-PROC-MAX
                 INDEXED BY W-PTDO-PROC-INDX.
               10 W-PTDO-PROC-APC        PIC X(05).
               10 W-PTDO-PROC-LNSUB      PIC S9(07)   COMP-3.
               10 W-PTDO-PROC-KEY.
                   15 W-PTDO-PROC-WA-OFFSET  PIC 9(08)V99.
                   15 W-PTDO-PROC-UNITS      PIC 9(09).
               10 W-PTDO-PROC-DEVICE-CNT PIC 9(03).
               10 W-PTDO-PROC-DARRAY OCCURS 0 TO 450 TIMES
                    DEPENDING ON W-PTDO-DARRAY-MAX
                    INDEXED BY W-PTDO-DARRAY-INDX.
                   15  W-PTDO-PROC-DHCPCS PIC X(05).
               10 W-PTDO-DARRAY-SIZE     PIC 9(03).
               10 W-PTDO-PROC-TOT-DCHRGS PIC 9(10)V99.
               10 W-PTDO-PROC-TOT-DUNITS PIC 9(05).
               10 W-PTDO-PROC-USED       PIC X(01).


       01  W-PTDO-ASSOC-HCPCS-MAX        PIC S9(07)  COMP-3 VALUE +0.
       01  W-PTDO-ASSOC-HCPCS-TBL.
           05  W-PTDO-ASSOC-HCPCS-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-PTDO-ASSOC-HCPCS-MAX
                 INDEXED BY W-PTDO-ASSOC-HCPCS-INDX.
               10 W-PTDO-ASSOC-HCPCS-HCPCS   PIC X(05).
               10 W-PTDO-ASSOC-HCPCS-IND     PIC X(01).

       01  W-FLOOR-SWITCH  PIC X(01) VALUE 'Y'.
           88 W-FLOOR-LOOKUP VALUE 'Y'.
           88 W-WINX-LOOKUP  VALUE 'N'.

       01   W-PSF-PROV-ST  PIC X(02) VALUE SPACES.


       LINKAGE SECTION.


       01  L-PROV-SPEC-AREA.
               05  L-PSF-NPI                    PIC X(08).
               05  L-PSF-NPI-FILLER             PIC X(02).
               05  L-PSF-PROV-OSCAR.
                 10  L-PSF-PROV-ST              PIC X(02).
                 10  L-PSF-PROV-3456            PIC X(04).
               05  L-PSF-EFFDT                  PIC 9(08).
               05  L-PSF-FY-BEGIN-DT            PIC 9(08).
               05  L-PSF-REPORT-DT              PIC 9(08).
               05  L-PSF-TERMDT                 PIC 9(08).
               05  L-PSF-WAIVE-IND              PIC X(01).
               05  L-PSF-FI-NUM                 PIC 9(05).
               05  L-PSF-PROV-TYPE              PIC X(02).
               05  L-PSF-SPCL-LOCATION-IND      PIC X(01).
               05  L-PSF-WGIDX-RECLASS          PIC X(01).
               05  L-PSF-GEO-MSA                PIC X(04).
               05  L-PSF-WI-MSA                 PIC X(04).
               05  L-PSF-COLA                   PIC 9V9(03).
               05  L-PSF-STATE-CODE             PIC 9(02).
               05  L-PSF-TOPS-INDICATOR         PIC X(01).
               05  L-PSF-HOSP-QUAL-IND          PIC X(01).
               05  FILLER                       PIC X(01).
               05  L-PSF-OPCOST-RATIO           PIC 9V9(03).
               05  L-PSF-GEO-CBSA               PIC X(05).
               05  L-PSF-WI-CBSA                PIC X(05).
               05  L-PSF-SPEC-WGIDX             PIC 9(02)V9(04).
               05  L-PSF-SPEC-PYMT-IND          PIC X(01).
               05  L-PSF-APC-LINE-CNT           PIC 9(04).
               05  L-PSF-ESRD-CHILD-QUAL-IND    PIC X(01).
               05  L-PSF-DEVICE-CCR             PIC 9V9(03).
               05  L-PSF-CARRIER-LOCAL          PIC X(7).
               05  L-PSF-COUNTY-CODE            PIC 9(5).
               05  L-PSF-PYMT-CBSA              PIC X(5).
               05  L-PSF-PYMT-MODEL-ADJ         PIC 9V9(05).
               05  L-PSF-MPA                    PIC X(05).
               05  L-PSF-SUPPL-WI-IND           PIC X(01).
               05  L-PSF-SUPPL-WI               PIC 9(02)V9(04).
               05  FILLER                       PIC X(22).
               05  L-PSF-APC-TABLE     OCCURS 999 TIMES
                        DEPENDING ON L-PSF-APC-LINE-CNT.
                   10  L-PSF-APC                PIC X(04).
                   10  L-PSF-RED-COIN           PIC 9(04)V99.


       01  OPPS-LINE-CNT                  PIC 9(08) COMP.
       01  OCE-DATA.
           05  OPPS-OCE-LINE OCCURS 450 TIMES
                     DEPENDING ON OPPS-LINE-CNT.
               10  OPPS-HCPCS.
                 15  OPPS-ALPHA           PIC X(01).
                 15  FILLER               PIC X(04).
               10  OPPS-GRP.
                 15  FILLER               PIC X(01).
                 15  OPPS-APC             PIC X(04).
               10  OPPS-HCPCS-APC         PIC X(05).
               10  OPPS-SRVC-IND          PIC X(02).
               10  OPPS-PYMT-IND          PIC X(02).
               10  OPPS-DISC-FACT         PIC 9(01).
               10  OPPS-LITEM-DR-FLAG     PIC X(01).
               10  OPPS-PKG-FLAG          PIC X(01).
               10  OPPS-PYMT-ADJ-FLAG     PIC X(02).
               10  OPPS-SITE-SRVC-FLAG    PIC X(01).
               10  OPPS-SRVC-UNITS        PIC 9(09).
               10  OPPS-SUB-CHRG          PIC 9(08)V99.
               10  OPPS-LITEM-ACT-FLAG    PIC X(01).
               10  OPPS-COMP-ADJ-FLAG     PIC X(02).
               10  OPPS-PYMT-ADJ-FLAG2    PIC X(02).
       01  L-SERVICE-FROM-DATE       PIC 9(08).
       01  BENE-DEDUCT               PIC 9(03)V9(02).
       01  BENE-BLOOD-PINTS          PIC 9(01).


       01  A-ADDITIONAL-VARIABLES.
           05  A-CALC-VERS             PIC X(07).
           05  A-TOTAL-CLM-DEDUCT      PIC 9(03)V9(02).
           05  A-OUTLIER-PYMT          PIC 9(07)V9(02).
           05  A-TOT-CLM-PYMT          PIC 9(07)V9(02).
           05  A-TOT-CLM-CHRG          PIC 9(07)V9(02).
           05  A-CLM-RTN-CODE          PIC 9(02).
           05  A-MSA                   PIC X(04).
           05  A-CBSA                  PIC X(05).
           05  A-WINX                  PIC S9V9(04).
           05  A-BLOOD-PINTS-USED      PIC 9(01).
           05  A-BLOOD-DEDUCT-DUE      PIC 9(05)V9(02).
           05  A-DEVICE-CREDIT-QD      PIC 9(07)V9(02).
           05  A-LINE-ITEMS OCCURS 450 TIMES
                   DEPENDING ON OPPS-LINE-CNT.
             10  A-LITEM-PYMT          PIC 9(07)V9(02).
             10  A-LITEM-REIM          PIC 9(07)V9(02).
             10  A-TOTAL-LN-DEDUCT     PIC 9(03)V9(02).
             10  A-ADJ-COIN            PIC 9(05)V9(02).
             10  A-RED-COIN            PIC 9(05)V9(02).
             10  A-BLOOD-LN-DEDUCT     PIC 9(05)V9(02).
             10  A-RETURN-CODE         PIC 9(02).


       01  OCE-IN-DATE.
           05  OCE-IN-LINES OCCURS 450 TIMES.
              10  FILLER               PIC X(15).
              10  OPPS-LITEM-DOS       PIC 9(08).
              10  OPPS-LITEM-RVCD      PIC X(04).
              10  FILLER               PIC X(19).


       01  L-TYPE-OF-BILL            PIC X(03).
           88 BILL-TYPE-14X          VALUE '14A' THRU '149'.


       01  L-DEVICE-CREDIT      PIC 9(07)V9(02).


       01  L-PAYER-ONLY-VALUE-CODES.
           05  L-PAYER-ONLY-VC-QN   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QO   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QP   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QQ   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QR   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QS   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QT   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QU   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QV   PIC 9(07)V9(02).
           05  L-PAYER-ONLY-VC-QW   PIC 9(07)V9(02).
       01  L-PRIOR-OUTL-TOTAL       PIC 9(10)V9(02).
       01  L-PRIOR-PYMT-TOTAL       PIC 9(10)V9(02).


       PROCEDURE DIVISION  USING OPPS-LINE-CNT
                                 OCE-DATA
                                 A-ADDITIONAL-VARIABLES
                                 L-PROV-SPEC-AREA
                                 L-SERVICE-FROM-DATE
                                 BENE-DEDUCT
                                 BENE-BLOOD-PINTS
                                 OCE-IN-DATE
                                 L-TYPE-OF-BILL
                                 L-DEVICE-CREDIT
                                 L-PAYER-ONLY-VALUE-CODES
                                 L-PRIOR-OUTL-TOTAL
                                 L-PRIOR-PYMT-TOTAL.


       0000-DATE-CONTROL.

              IF L-SERVICE-FROM-DATE > 20201231
                 PERFORM 20000-PROCESS-MAIN-NEW
                    THRU 20000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20191231
                 PERFORM 19000-PROCESS-MAIN-NEW
                    THRU 19000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20181231
                 PERFORM 18000-PROCESS-MAIN-NEW
                    THRU 18000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20171231
                 PERFORM 17000-PROCESS-MAIN-NEW
                    THRU 17000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20161231
                 PERFORM 16000-PROCESS-MAIN-NEW
                    THRU 16000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20151231
                 PERFORM 15000-PROCESS-MAIN-NEW
                    THRU 15000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20141231
                 PERFORM 14000-PROCESS-MAIN-NEW
                    THRU 14000-PROCESS-MAIN-NEW-EXIT
              ELSE
              IF L-SERVICE-FROM-DATE > 20131231
                 PERFORM 13000-PROCESS-MAIN-NEW
                    THRU 13000-PROCESS-MAIN-NEW-EXIT
              ELSE
                 MOVE 53 TO A-CLM-RTN-CODE.
              GOBACK.


       13000-PROCESS-MAIN-NEW.

              PERFORM 13100-INIT
                 THRU 13100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              MOVE 0 TO W-PTCA-DAY-MAX.

              MOVE 0 TO W-PTDO-HCPCS-MAX.

              PERFORM 13125-INIT
                 THRU 13125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX W-BLD-MAX W-CMP-MAX W-PTD-MAX
                        W-NUCMED-MAX W-CAPROC-MAX W-PTDO-PROC-MAX.

              PERFORM 13150-INIT
                 THRU 13150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

              IF W-NUCMED-MAX > 0
                 SET W-NUCMED-INDX TO 1
                 PERFORM UNTIL (W-NUCMED-INDX > W-NUCMED-MAX) OR
                               (W-NUCMED-INDX > H-PTRADIO-HCPCS-CNT)
                    COMPUTE H-NUCMED-TOT-OFFSET ROUNDED =
                            H-NUCMED-TOT-OFFSET +
                            W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX)
                    SET W-NUCMED-INDX UP BY 1
                 END-PERFORM
              END-IF.

              IF W-PTCA-DAY-MAX > 0 AND W-CAPROC-MAX > 0
                 SET W-PTCA-DAY-INDX TO 1
                 PERFORM UNTIL (W-PTCA-DAY-INDX > W-PTCA-DAY-MAX)
                    PERFORM 13396-TOTAL-DAY-PTCA-OFFS
                       THRU 13396-TOTAL-DAY-PTCA-OFFS-EXIT
                    SET W-PTCA-DAY-INDX UP BY 1
                 END-PERFORM
              END-IF.

              PERFORM 13397-PTDO-MAPPINGS-1
                 THRU 13397-PTDO-MAPPINGS-1-EXIT
                 VARYING W-PTDO-HCPCS-INDX FROM 1 BY 1
                 UNTIL W-PTDO-HCPCS-INDX > W-PTDO-HCPCS-MAX.

              PERFORM 13397-PTDO-MAPPINGS-2
                 THRU 13397-PTDO-MAPPINGS-2-EXIT
                 VARYING W-PTDO-HCPCS-INDX FROM 1 BY 1
                 UNTIL W-PTDO-HCPCS-INDX > W-PTDO-HCPCS-MAX.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 13400-CALCULATE
                 THRU 13400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 13600-ADJ-CHRG-OUTL
                 THRU 13600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX


                IF GJK-FLAG = 'Y'
                   PERFORM 13800-ADJ-STV-REIM
                      THRU 13800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                ELSE
                   NEXT SENTENCE.


              PERFORM 13900-END-PRICE-RTN
                 THRU 13900-END-PRICE-RTN-EXIT.

       13000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       13100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N' TO PHP-APC-FLAG GJK-FLAG ST0-FLAG
                         N-FLAG C-FLAG       C1820-OFFSET-FLAG
                         PHP-HCPCS-FLAG      MH-HCPCS-FLAG
                         APC34-FLAG
                         PTD-FLAG            PTD-LINE-FLAG
                         PTD-PROC-FLAG       BLD-DEDUC-HCPCS-FLAG
                         PTRADIO-CLAIM-FLAG  PTRADIO-LINE-FLAG
                         PTCA-CLAIM-FLAG     PTCA-LINE-FLAG
                         DEVCR-CLAIM-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO TO A-OUTLIER-PYMT
                          A-TOTAL-CLM-DEDUCT
                          A-TOT-CLM-CHRG
                          A-TOT-CLM-PYMT
                          A-BLOOD-DEDUCT-DUE
                          A-BLOOD-PINTS-USED
                          A-WINX
                          W-LNC-MAX
                          A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 13100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 13100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 13100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION13 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF L-PSF-SPEC-PYMT-IND = '1' OR '2'
                      MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                      MOVE L-PSF-SPEC-WGIDX TO H-WINX
                      MOVE 1216 TO H-IP-LIMIT
                      GO TO 13100-INIT-EXIT
                   ELSE
                      MOVE  52  TO A-CLM-RTN-CODE
                      GO TO 13100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 13100-INIT-EXIT.

             MOVE 1216 TO H-IP-LIMIT.

             PERFORM 13120-FLOOR-2014
                THRU 13120-FLOOR-2014-EXIT.

             MOVE H-PSF-CBSA TO A-CBSA.
             IF H-WINX = 0
                PERFORM 13200-CALC-WAGEINDX
                   THRU 13200-CALC-WAGEINDX-EXIT.

       13100-INIT-EXIT.
           EXIT.


       13120-FLOOR-2014.

429200        IF H-PSF-CBSA = '   07'
429300           AND L-PSF-SPEC-PYMT-IND      = 'Y'
429400           AND L-PSF-PROV-ST = '07'
429500               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
429600               MOVE '   07' TO H-PSF-CBSA.
429700
429800        IF H-PSF-CBSA = '   36'
429900           AND L-PSF-SPEC-PYMT-IND      = 'Y'
430000           AND L-PSF-PROV-ST = '36'
430100               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
430200               MOVE '   36' TO H-PSF-CBSA.
430300
430400        IF H-PSF-CBSA = '10900'
430500           AND L-PSF-PROV-ST = '31'
430600               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
430700               MOVE '   31' TO H-PSF-CBSA.
430800
430900        IF H-PSF-CBSA = '14484'
431000           AND L-PSF-SPEC-PYMT-IND      = 'Y'
431100           AND L-PSF-PROV-ST = '22'
431200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
431300               MOVE '   22' TO H-PSF-CBSA.
431400
431500        IF H-PSF-CBSA = '17300'
431600           AND L-PSF-PROV-ST = '18'
431700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
431800               MOVE '   18' TO H-PSF-CBSA.
431900
432000        IF H-PSF-CBSA = '22900'
432100           AND L-PSF-PROV-ST = '37'
432200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
432300               MOVE '   37' TO H-PSF-CBSA.
432400
432500        IF H-PSF-CBSA = '25540'
432600          AND L-PSF-SPEC-PYMT-IND      = 'Y'
432700           AND L-PSF-PROV-ST = '07'
432800               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
432900               MOVE '   07' TO H-PSF-CBSA.
433000
433100        IF H-PSF-CBSA = '25540'
433200          AND L-PSF-SPEC-PYMT-IND      = 'Y'
433300           AND L-PSF-PROV-ST = '22'
433400               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
433500               MOVE '   22' TO H-PSF-CBSA.
433600
433700        IF H-PSF-CBSA = '26820'
433800           AND L-PSF-SPEC-PYMT-IND      = 'Y'
433900           AND L-PSF-PROV-ST = '53'
434000               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
434100               MOVE '   53' TO H-PSF-CBSA.
434200
434300        IF H-PSF-CBSA = '27180'
434400           AND L-PSF-SPEC-PYMT-IND      = 'Y'
434500           AND L-PSF-PROV-ST = '25'
434600               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
434700               MOVE '   25' TO H-PSF-CBSA.
434800
434900        IF H-PSF-CBSA = '28700'
435000           AND L-PSF-PROV-ST = '44'
435100               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
435200               MOVE '   44' TO H-PSF-CBSA.
435300
435400        IF H-PSF-CBSA = '28700'
435500           AND L-PSF-PROV-ST = '49'
435600               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
435700               MOVE '   49' TO H-PSF-CBSA.
435800
435900        IF H-PSF-CBSA = '35644'
436000           AND L-PSF-SPEC-PYMT-IND      = 'Y'
436100           AND L-PSF-PROV-ST = '07'
436200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
436300               MOVE '   07' TO H-PSF-CBSA.
436400
436500        IF H-PSF-CBSA = '37620'
436600           AND L-PSF-PROV-ST = '36'
436700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
436800               MOVE '   36' TO H-PSF-CBSA.
436900
437000        IF H-PSF-CBSA = '43580'
437100           AND L-PSF-PROV-ST = '43'
437200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
437300               MOVE '   43' TO H-PSF-CBSA.
437400
437500        IF H-PSF-CBSA = '48540'
437600           AND L-PSF-PROV-ST = '36'
437700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
437800               MOVE '   36' TO H-PSF-CBSA.
437900
438000        IF H-PSF-CBSA = '48540'
438100           AND L-PSF-PROV-ST = '51'
438200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
438300               MOVE '   51' TO H-PSF-CBSA.
438400
438500        IF H-PSF-CBSA = '48864'
438600           AND L-PSF-PROV-ST = '31'
438700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
438800               MOVE '   31' TO H-PSF-CBSA.
438900
439000        IF H-PSF-CBSA = '49660'
439100           AND L-PSF-PROV-ST = '36'
439200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
439300               MOVE '   36' TO H-PSF-CBSA.
439400
439500        IF H-PSF-CBSA = '49660'
439600           AND L-PSF-PROV-ST = '39'
439700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
439800               MOVE '   39' TO H-PSF-CBSA.
439900
440000        IF H-PSF-CBSA = '19060'
440100           AND L-PSF-PROV-ST = '21'
440200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
440300               MOVE '   21' TO H-PSF-CBSA.
440400
440500        IF H-PSF-CBSA = '22020'
440600           AND L-PSF-PROV-ST = '24'
440700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
440800               MOVE '   24' TO H-PSF-CBSA.
440900
441000        IF H-PSF-CBSA = '22020'
441100           AND L-PSF-PROV-ST = '35'
441200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
441300               MOVE '   35' TO H-PSF-CBSA.
441400
441500        IF H-PSF-CBSA = '24220'
441600           AND L-PSF-PROV-ST = '24'
441700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
441800               MOVE '   24' TO H-PSF-CBSA.
441900
442000        IF H-PSF-CBSA = '24220'
442100           AND L-PSF-PROV-ST = '35'
442200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
442300               MOVE '   35' TO H-PSF-CBSA.
442400
442500        IF H-PSF-CBSA = '30300'
442600           AND L-PSF-PROV-ST = '50'
442700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
442800               MOVE '   50' TO H-PSF-CBSA.
442900
443000        IF H-PSF-CBSA = '39300'
443100           AND L-PSF-PROV-ST = '22'
443200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
443300               MOVE '   22' TO H-PSF-CBSA.
443400
443500        IF H-PSF-CBSA = '39300'
443600           AND L-PSF-PROV-ST = '41'
443700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
443800               MOVE '   41' TO H-PSF-CBSA.
443900
444000        IF H-PSF-CBSA = '44600'
444100           AND L-PSF-PROV-ST = '36'
444200               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
444300               MOVE '   36' TO H-PSF-CBSA.
444400
444500        IF H-PSF-CBSA = '45500'
444600           AND L-PSF-PROV-ST = '45'
444700               MOVE ' ' TO L-PSF-SPEC-PYMT-IND
444800               MOVE '   45' TO H-PSF-CBSA.


       13120-FLOOR-2014-EXIT.
           EXIT.

       13125-INIT.

             IF OPPS-APC (LN-SUB) = '0172' OR
                OPPS-APC (LN-SUB) = '0173' OR
                OPPS-APC (LN-SUB) = '0175' OR
                OPPS-APC (LN-SUB) = '0176'
                MOVE 'Y' TO PHP-APC-FLAG.

             IF OPPS-APC (LN-SUB) = '0034'
                MOVE 'Y' TO APC34-FLAG.

      *      IF OPPS-HCPCS (LN-SUB) = 'C1820'
      *         MOVE 'Y' TO C1820-OFFSET-FLAG.

             PERFORM 13665-SET-PTD-LINE-FLAG
                THRU 13665-SET-PTD-LINE-FLAG-EXIT.

             IF PTD-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTD-FLAG
             END-IF.

             PERFORM 13680-SET-PTRADIO-LINE-FLAG
                THRU 13680-SET-PTRADIO-LINE-FL-EXIT.

             IF PTRADIO-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTRADIO-CLAIM-FLAG
                ADD 1 TO H-PTRADIO-HCPCS-CNT
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                COMPUTE H-PTRADIO-TOT-CHRGS ROUNDED =
                        H-PTRADIO-TOT-CHRGS + H-SUB-CHRG
             END-IF.

             PERFORM 13681-SET-PTCA-LINE-FLAG
                THRU 13681-SET-PTCA-LINE-FL-EXIT.

             IF PTCA-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTCA-CLAIM-FLAG
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                PERFORM 13130-LOAD-PTCA-DAY-TABLE
                   THRU 13130-LOAD-PTCA-DAY-TABLE-EXIT
             END-IF.

             PERFORM 13682-SET-PTDO-LINE-FLAG
                THRU 13682-SET-PTDO-LINE-FL-EXIT.

             IF PTDO-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTDO-CLAIM-FLAG
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS
                PERFORM 13132-LOAD-PTDO-HCPCS-TBL
                   THRU 13132-LOAD-PTDO-HCPCS-TBL-EXIT
             END-IF.

             IF L-DEVICE-CREDIT > 0
                SEARCH ALL DEV-CR14
                    AT END
                       CONTINUE
                    WHEN DEV-APC14 (DEV-INDX14) = OPPS-APC (LN-SUB)
                       MOVE 'Y' TO DEVCR-CLAIM-FLAG
             END-IF.


       13125-INIT-EXIT.
           EXIT.


       13130-LOAD-PTCA-DAY-TABLE.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-PTCA-LIDOS.
             MOVE OPPS-SUB-CHRG (LN-SUB)  TO H-SUB-CHRG.

                PERFORM 13130-SEARCH-PTCA-LIDOS
                   THRU 13130-SEARCH-PTCA-LIDOS-EXIT.

       13130-LOAD-PTCA-DAY-TABLE-EXIT.
             EXIT.


       13130-SEARCH-PTCA-LIDOS.

             SET W-PTCA-DAY-INDX TO 1.
             SEARCH W-PTCA-DAY-ENTRY VARYING W-PTCA-DAY-INDX

                AT END
                   PERFORM 13130-ADD-ENTRY
                      THRU 13130-ADD-ENTRY-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) = H-PTCA-LIDOS
                   PERFORM 13130-UPDATE-ENTRY
                      THRU 13130-UPDATE-ENTRY-EXIT.

       13130-SEARCH-PTCA-LIDOS-EXIT.
             EXIT.


       13130-ADD-ENTRY.

             ADD 1 TO W-PTCA-DAY-MAX.

             SET W-PTCA-DAY-INDX TO W-PTCA-DAY-MAX.
             INITIALIZE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).

             PERFORM 13130-STAGE-PTCA-DAY-ENTRY
                THRU 13130-STAGE-PTCA-DAY-ENTRY-EXT
                  UNTIL W-PTCA-DAY-INDX = 1 OR
                     H-PTCA-LIDOS NOT <
                       W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX - 1).

             MOVE H-PTCA-LIDOS TO W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX).
             MOVE 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             MOVE H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       13130-ADD-ENTRY-EXIT.
           EXIT.


       13130-UPDATE-ENTRY.

             ADD 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             ADD H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       13130-UPDATE-ENTRY-EXIT.
           EXIT.


       13130-STAGE-PTCA-DAY-ENTRY.

             MOVE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX - 1) TO
                  W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).
             SET W-PTCA-DAY-INDX DOWN BY 1.

       13130-STAGE-PTCA-DAY-ENTRY-EXT.
             EXIT.


       13132-LOAD-PTDO-HCPCS-TBL.

             MOVE H-SUB-CHRG   TO H-PTDO-CHRG.
             MOVE H-SRVC-UNITS TO H-PTDO-UNITS.


             PERFORM 13132-ADD-ENTRY
                THRU 13132-ADD-ENTRY-EXIT.

       13132-LOAD-PTDO-HCPCS-TBL-EXIT.
             EXIT.


       13132-ADD-ENTRY.

             ADD 1 TO W-PTDO-HCPCS-MAX.

             SET W-PTDO-HCPCS-INDX TO W-PTDO-HCPCS-MAX.
             INITIALIZE W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX).

             PERFORM 13132-STAGE-PTDO-HCPCS-ENTRY
                THRU 13132-STAGE-PTDO-HCPCS-ENTRY-X
                  UNTIL W-PTDO-HCPCS-INDX = 1 OR
                     H-PTDO-CHRGUNIT NOT >
                       W-PTDO-HCPCS-CHRGUNIT (W-PTDO-HCPCS-INDX - 1).

             MOVE OPPS-HCPCS (LN-SUB) TO
                  W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX).
             MOVE LN-SUB TO
                  W-PTDO-HCPCS-LNSUB (W-PTDO-HCPCS-INDX).
             MOVE H-PTDO-CHRG TO
                  W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX).
             MOVE H-PTDO-UNITS TO
                  W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX).
             MOVE 0 TO W-PTDO-HCPCS-PROC-CNT (W-PTDO-HCPCS-INDX).
             MOVE SPACES TO W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX).
             MOVE 0 TO W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX).


       13132-ADD-ENTRY-EXIT.
           EXIT.


       13132-STAGE-PTDO-HCPCS-ENTRY.

             MOVE W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX - 1) TO
                  W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX).
             SET W-PTDO-HCPCS-INDX DOWN BY 1.

       13132-STAGE-PTDO-HCPCS-ENTRY-X.
             EXIT.


       13150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-APC (LN-SUB) = '0339'
                  MOVE 1 TO OPPS-SRVC-UNITS (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 13250-CALC-DISCOUNT
                THRU 13250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 13150-INIT-EXIT.

             IF PTRADIO-CLAIM-FLAG = 'Y'
                PERFORM 13165-PROCESS-NUCLEAR-MED
                   THRU 13165-PROCESS-NUCLEAR-MED-EXIT.


             IF PTCA-CLAIM-FLAG = 'Y'
                PERFORM 13168-PROCESS-PTCA-PROC
                   THRU 13168-PROCESS-PTCA-PROC-EXIT.


             IF PTDO-CLAIM-FLAG = 'Y'
                PERFORM 13169-PROCESS-PTDO-PROC
                   THRU 13169-PROCESS-PTDO-PROC-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PHP-HCPCS-FLAG  MH-HCPCS-FLAG.


             SEARCH ALL PHP-ENTRY14
                AT END
                   MOVE 'N' TO PHP-HCPCS-FLAG
                WHEN PHP-HCPCS14 (PHP-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO PHP-HCPCS-FLAG.


             SEARCH ALL MH-ENTRY14
                AT END
                   MOVE 'N' TO MH-HCPCS-FLAG
                WHEN MH-HCPCS14 (MH-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO MH-HCPCS-FLAG.


             IF A-RETURN-CODE (LN-SUB) = 01 AND
                PTD-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' H'

                  PERFORM 13665-SET-PTD-LINE-FLAG
                     THRU 13665-SET-PTD-LINE-FLAG-EXIT

                  IF PTD-LINE-FLAG = 'Y'
                     MOVE OPPS-HCPCS (LN-SUB) TO W-PTD-LINE-HCPCS
                     PERFORM 13390-PASS-THRU-DEVICES
                        THRU 13390-PASS-THRU-DEVICES-EXIT
                  END-IF

             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M') THEN
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 13150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' L' OR ' W' OR ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 13150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF ( OPPS-LITEM-DR-FLAG (LN-SUB) = '0' OR

                        OPPS-LITEM-DR-FLAG (LN-SUB) = '1' AND

                            ( PHP-HCPCS-FLAG = 'Y' OR
                              MH-HCPCS-FLAG  = 'Y' ) ) OR

                      ( OPPS-LITEM-ACT-FLAG (LN-SUB) = '1' )


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR

                            ( (PHP-APC-FLAG = 'Y') AND

                                ( (OPPS-SRVC-IND (LN-SUB) = ' P') OR

                                  (PHP-HCPCS-FLAG = 'Y') ) )


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                   (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00')
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

      *         IF (APC34-FLAG = 'Y') AND
      *            (OPPS-SRVC-IND (LN-SUB) = ' N') AND
      *            (OPPS-PKG-FLAG (LN-SUB) = '1')
      *               COMPUTE H-TOT-MH-CHRG = H-SUB-CHRG +
      *                                       H-TOT-MH-CHRG
      *         END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 13170-COMPOSITES
                         THRU 13170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 13150-INIT-EXIT
                END-IF


                IF OPPS-LITEM-DOS (LN-SUB) >= 20130401 AND
                   OPPS-HCPCS (LN-SUB) = '77371'
                      PERFORM 13176-APPLY-SRS-CAP
                         THRU 13176-APPLY-SRS-CAP-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 13150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 13175-APC-LOOKUP

                      PERFORM 13180-REDUCE-APC-PYMT
                         THRU 13180-REDUCE-APC-PYMT-EXIT


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 13150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 13150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 13150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 13150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 13150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 13150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF DEVCR-CLAIM-FLAG = 'Y'
                SEARCH ALL DEV-CR14
                    AT END
                       CONTINUE
                    WHEN DEV-APC14 (DEV-INDX14) = OPPS-APC (LN-SUB)
                       COMPUTE H-TOT-DEVCR-PYMTS =
                               H-TOT-DEVCR-PYMTS +
                               H-APC-PYMT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 13300-COIN-DEDUCT
                   THRU 13300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W14BD-INDX TO 1
                SEARCH W14BD-ENTRY VARYING W14BD-INDX
                   AT END
                      GO TO 13150-INIT-EXIT
                   WHEN W-2014-BLOOD-HCPCS (W14BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2014-BLOOD-RANK (W14BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 13375-BLOOD-DEDUCT
                        THRU 13375-BLOOD-DEDUCT-EXIT
                    END-IF.

       13150-INIT-EXIT.
           EXIT.

       13165-PROCESS-NUCLEAR-MED.

             MOVE OPPS-GRP (LN-SUB)        TO W-NUCMED-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-NUCMED-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-LINE-SRVC-DATE.

             SET PTRO-INDX TO 1.
             SEARCH PTRO-ENTRY
              AT END
                 GO TO 13165-PROCESS-NUCLEAR-MED-EXIT

              WHEN PTRO-NUCMED-APC (PTRO-INDX) = W-NUCMED-LINE-APC AND
                   PTRO-EFF-YEAR (PTRO-INDX) = W-LINE-SRVC-YEAR
                     MOVE PTRO-OFFSET-AMT (PTRO-INDX) TO W-NUCMED-OFFSET
                     COMPUTE W-NUCMED-WA-OFFSET ROUNDED =
                             W-NUCMED-OFFSET * (.6 * A-WINX + .4)
                     PERFORM 13166-LOAD-NUCMED-TABLE
                        THRU 13166-LOAD-NUCMED-TABLE-EXIT
                        VARYING W-NUCMED-SUB FROM 1 BY 1
                        UNTIL W-NUCMED-SUB > W-NUCMED-UNIT-CNT.

       13165-PROCESS-NUCLEAR-MED-EXIT.
           EXIT.


       13166-LOAD-NUCMED-TABLE.

             ADD 1 TO W-NUCMED-MAX.

             SET W-NUCMED-INDX TO W-NUCMED-MAX.
             INITIALIZE W-NUCMED-APC-ENTRY (W-NUCMED-INDX).

             PERFORM 13167-STAGE-NUCMED-ENTRY
                THRU 13167-STAGE-NUCMED-ENTRY-EXIT
                  UNTIL W-NUCMED-INDX = 1 OR
                     W-NUCMED-WA-OFFSET NOT >
                        W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX - 1)

             MOVE W-NUCMED-LINE-APC TO W-NUCMED-APC (W-NUCMED-INDX).
             MOVE W-NUCMED-WA-OFFSET TO
                  W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX).

       13166-LOAD-NUCMED-TABLE-EXIT.
             EXIT.


       13167-STAGE-NUCMED-ENTRY.

             MOVE W-NUCMED-APC-ENTRY (W-NUCMED-INDX - 1) TO
                  W-NUCMED-APC-ENTRY (W-NUCMED-INDX).
             SET W-NUCMED-INDX DOWN BY 1.

       13167-STAGE-NUCMED-ENTRY-EXIT.
             EXIT.


       13168-PROCESS-PTCA-PROC.

             MOVE OPPS-GRP (LN-SUB)        TO W-CAPROC-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-CAPROC-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-CAPROC-SRVC-DATE.

             SET PTCO-INDX TO 1.
             SEARCH PTCO-ENTRY
              AT END
                 GO TO 13168-PROCESS-PTCA-PROC-EXIT

              WHEN PTCO-CONTR-APC (PTCO-INDX) = W-CAPROC-LINE-APC AND
                   PTCO-EFF-YEAR (PTCO-INDX) = W-CAPROC-SRVC-YEAR
                     MOVE PTCO-OFFSET-AMT (PTCO-INDX) TO W-CAPROC-OFFSET
                     COMPUTE W-CAPROC-WA-OFFSET ROUNDED =
                             W-CAPROC-OFFSET * (.6 * H-WINX + .4)
                     PERFORM 13168-LOAD-PTCA-PROC-TABLE
                        THRU 13168-LOAD-PTCA-PROC-TABLE-EXT
                        VARYING W-CAPROC-SUB FROM 1 BY 1
                        UNTIL W-CAPROC-SUB > W-CAPROC-UNIT-CNT.

       13168-PROCESS-PTCA-PROC-EXIT.
           EXIT.


       13168-LOAD-PTCA-PROC-TABLE.

             ADD 1 TO W-CAPROC-MAX.

             SET W-CAPROC-INDX TO W-CAPROC-MAX.
             INITIALIZE W-CAPROC-APC-ENTRY (W-CAPROC-INDX).

             PERFORM 13168-STAGE-PTCA-PROC-ENTRY
                THRU 13168-STAGE-PTCA-PROC-ENTRY-EX
                  UNTIL W-CAPROC-INDX = 1 OR
                     W-CAPROC-KEY NOT >
                        W-CAPROC-TBL-KEY (W-CAPROC-INDX - 1)

             MOVE W-CAPROC-LINE-APC TO W-CAPROC-APC (W-CAPROC-INDX).
             MOVE W-CAPROC-KEY TO W-CAPROC-TBL-KEY (W-CAPROC-INDX).

       13168-LOAD-PTCA-PROC-TABLE-EXT.
             EXIT.


       13168-STAGE-PTCA-PROC-ENTRY.

             MOVE W-CAPROC-APC-ENTRY (W-CAPROC-INDX - 1) TO
                  W-CAPROC-APC-ENTRY (W-CAPROC-INDX).
             SET W-CAPROC-INDX DOWN BY 1.

       13168-STAGE-PTCA-PROC-ENTRY-EX.
             EXIT.


       13169-PROCESS-PTDO-PROC.

             MOVE 1 TO W-DOPROC-SUB.
             PERFORM UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
                INITIALIZE W-PTDO-ASSOC-HCPCS-HCPCS (W-DOPROC-SUB)
                INITIALIZE W-PTDO-ASSOC-HCPCS-IND (W-DOPROC-SUB)
                ADD 1 TO W-DOPROC-SUB
             END-PERFORM.
             SET W-PTDO-ASSOC-HCPCS-INDX TO 1.
             MOVE 0 TO W-PTDO-ASSOC-HCPCS-MAX.
             MOVE 'N' TO W-PTDO-EOF-SWITCH.
             INITIALIZE H-PTDO-ASSOC-HCPCS-CTR.
             INITIALIZE H-PTDO-PROC-KEY.
             INITIALIZE W-PTDO-DARRAY-MAX.
             SET PTDO-INDX TO 1.

             MOVE OPPS-GRP (LN-SUB)        TO W-DOPROC-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-PTDO-PROC-UNITS.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-DOPROC-SRVC-DATE.


             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH PTDO-ENTRY
              AT END
                 MOVE 'Y' TO W-PTDO-EOF-SWITCH

              WHEN (PTDO-PROC-APC (PTDO-INDX) = W-DOPROC-LINE-APC) AND
                   (PTDO-EFF-DATE (PTDO-INDX) <= W-DOPROC-SRVC-DATE) AND
                   (PTDO-TERM-DATE (PTDO-INDX) = 0 OR
                    PTDO-TERM-DATE (PTDO-INDX) >= W-DOPROC-SRVC-DATE)

                     MOVE 'N' TO W-PTDO-EOF-SWITCH

                     COMPUTE H-PTDO-PROC-WA-OFFSET =
                       ((PTDO-OFFSET-AMT (PTDO-INDX) * .60) * H-WINX) +
                        (PTDO-OFFSET-AMT (PTDO-INDX) * .40)

                     PERFORM 13169-LOAD-ASSOC-PTD-HCPCS
                        THRU 13169-LOAD-ASSOC-PTD-HCPCS-EXT

                     SET PTDO-INDX UP BY 1

             END-SEARCH
             END-PERFORM.

             IF W-PTDO-ASSOC-HCPCS-MAX > 0
                PERFORM 13169-COUNT-PTDO-MAPPINGS
                   THRU 13169-COUNT-PTDO-MAPPINGS-EXIT
                   VARYING W-DOPROC-SUB FROM 1 BY 1
                   UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
             END-IF.

             IF H-PTDO-ASSOC-HCPCS-CTR > 0
                PERFORM 13169-LOAD-PTDO-PROC-TABLE
                   THRU 13169-LOAD-PTDO-PROC-TABLE-EXT
             END-IF.


       13169-PROCESS-PTDO-PROC-EXIT.
             EXIT.


       13169-LOAD-ASSOC-PTD-HCPCS.

             SET W-PTDO-ASSOC-HCPCS-INDX TO 1.
             SEARCH W-PTDO-ASSOC-HCPCS-ENTRY
              AT END
                 MOVE PTDO-DEV-HCPCS (PTDO-INDX) TO
                      W-PTDO-ASSOC-HCPCS-HCPCS (W-PTDO-ASSOC-HCPCS-INDX)
                 ADD 1 TO W-PTDO-ASSOC-HCPCS-MAX
                 ADD 1 TO W-PTDO-DARRAY-MAX

              WHEN W-PTDO-ASSOC-HCPCS-HCPCS(W-PTDO-ASSOC-HCPCS-INDX)
                   = PTDO-DEV-HCPCS (PTDO-INDX)
                   GO TO 13169-LOAD-ASSOC-PTD-HCPCS-EXT
              END-SEARCH.

       13169-LOAD-ASSOC-PTD-HCPCS-EXT.
             EXIT.


       13169-COUNT-PTDO-MAPPINGS.

             SET W-PTDO-HCPCS-INDX TO 1.
             SEARCH W-PTDO-HCPCS-ENTRY
              AT END
                 MOVE 'N' TO W-PTDO-ASSOC-HCPCS-IND(W-DOPROC-SUB)

              WHEN W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX) =
                   W-PTDO-ASSOC-HCPCS-HCPCS(W-DOPROC-SUB)
                   MOVE 'Y' TO W-PTDO-ASSOC-HCPCS-IND(W-DOPROC-SUB)
                   ADD 1 TO H-PTDO-ASSOC-HCPCS-CTR
                   ADD 1 TO W-PTDO-HCPCS-PROC-CNT(W-PTDO-HCPCS-INDX).

       13169-COUNT-PTDO-MAPPINGS-EXIT.
             EXIT.


       13169-LOAD-PTDO-PROC-TABLE.

             ADD 1 TO W-PTDO-PROC-MAX.

             SET W-PTDO-PROC-INDX TO W-PTDO-PROC-MAX.
      *      INITIALIZE W-PTDO-PROC-ENTRY (W-PTDO-PROC-INDX).

             PERFORM 13169-STAGE-PTDO-PROC-ENTRY
                THRU 13169-STAGE-PTDO-PROC-ENTRY-EX
                  UNTIL W-PTDO-PROC-INDX = 1 OR
                     H-PTDO-PROC-KEY NOT >
                        W-PTDO-PROC-KEY (W-PTDO-PROC-INDX - 1)

             MOVE W-DOPROC-LINE-APC TO
                  W-PTDO-PROC-APC (W-PTDO-PROC-INDX).
             MOVE LN-SUB TO W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX).
             MOVE H-PTDO-PROC-UNITS TO
                  W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX).
             MOVE H-PTDO-PROC-WA-OFFSET TO
                  W-PTDO-PROC-WA-OFFSET (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX).
             MOVE SPACES TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX).

             MOVE 1 TO W-DOPROC-SUB.
             MOVE 0 TO W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX).
             PERFORM UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
               IF W-PTDO-ASSOC-HCPCS-IND (W-DOPROC-SUB) = 'Y'
                MOVE W-PTDO-ASSOC-HCPCS-HCPCS (W-DOPROC-SUB) TO
                  W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX, W-DOPROC-SUB)
                ADD 1 TO W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX)
               END-IF
               ADD 1 TO W-DOPROC-SUB
             END-PERFORM.


       13169-LOAD-PTDO-PROC-TABLE-EXT.
             EXIT.


       13169-STAGE-PTDO-PROC-ENTRY.

             MOVE W-PTDO-PROC-ENTRY (W-PTDO-PROC-INDX - 1) TO
                  W-PTDO-PROC-ENTRY (W-PTDO-PROC-INDX).
             SET  W-PTDO-PROC-INDX DOWN BY 1.

       13169-STAGE-PTDO-PROC-ENTRY-EX.
             EXIT.


       13170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 13171-SEARCH-CAF
                   THRU 13171-SEARCH-CAF-EXIT.

       13170-COMPOSITES-EXIT.
             EXIT.


       13171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 13172-ADD-ENTRY
                      THRU 13172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 13173-UPDATE-ENTRY
                      THRU 13173-UPDATE-ENTRY-EXIT.

       13171-SEARCH-CAF-EXIT.
             EXIT.


       13172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 13174-STAGE-CMP-ENTRY
                THRU 13174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       13172-ADD-ENTRY-EXIT.
           EXIT.


       13173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       13173-UPDATE-ENTRY-EXIT.
           EXIT.


       13174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       13174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       13175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 13175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       13175-APC-LOOKUP-EXIT.
           EXIT.


       13176-APPLY-SRS-CAP.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.

             IF ((RURAL-GEO OR RURAL-WI) OR
                 (L-PSF-PROV-TYPE = '07') OR
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22'))
                GO TO 13176-APPLY-SRS-CAP-EXIT

             ELSE
                MOVE '00067' TO OPPS-GRP (LN-SUB)
             END-IF.


       13176-APPLY-SRS-CAP-EXIT.
           EXIT.


       13180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       13180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       13200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   MOVE  50  TO A-CLM-RTN-CODE
                   GO TO 13200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 13210-WAGE-LOOKUP.
             IF H-WINX = 0 OR H-WINX NOT NUMERIC THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       13200-CALC-WAGEINDX-EXIT.
           EXIT.


       13210-WAGE-LOOKUP.

             IF WCW-DTCD (W-SUB3) NOT > WCD-DTCD (WCD-SUB)

                IF L-PSF-SPEC-PYMT-IND = 'Y'
                   MOVE WCW-WINX2 (W-SUB3) TO H-WINX

                ELSE
                   MOVE WCW-WINX1 (W-SUB3) TO H-WINX


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 13210-WAGE-LOOKUP

                ELSE
                   MOVE 0 TO H-WINX.

       13210-WAGE-LOOKUP-EXIT.
           EXIT.
       13250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 13250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       13250-CALC-DISCOUNT-EXIT.
           EXIT.


       13300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 13350-STAGE-ENTRY
                THRU 13350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       13300-COIN-DEDUCT-EXIT.
           EXIT.


       13350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       13350-STAGE-ENTRY-EXIT.
           EXIT.


       13375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 13385-STAGE-ENTRY
                THRU 13385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       13375-BLOOD-DEDUCT-EXIT.
           EXIT.


       13385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       13385-STAGE-ENTRY-EXIT.
           EXIT.


       13390-PASS-THRU-DEVICES.

             ADD 1 TO W-PTD-MAX.

             SET W-PTD-INDX TO W-PTD-MAX.
             INITIALIZE W-PTD-ENTRY (W-PTD-INDX).

             PERFORM 13391-STAGE-ENTRY
                THRU 13391-STAGE-ENTRY-EXIT
                   UNTIL W-PTD-INDX = 1 OR
                     W-PTD-LINE-HCPCS NOT <
                       W-PTD-HCPCS (W-PTD-INDX - 1).

             MOVE OPPS-HCPCS (LN-SUB)    TO W-PTD-HCPCS (W-PTD-INDX).
             MOVE LN-SUB                 TO W-PTD-SUB (W-PTD-INDX).
             MOVE OPPS-SUB-CHRG (LN-SUB) TO W-PTD-SUB-CHRG (W-PTD-INDX).

       13390-PASS-THRU-DEVICES-EXIT.
           EXIT.


       13391-STAGE-ENTRY.

             MOVE W-PTD-ENTRY (W-PTD-INDX - 1) TO
                  W-PTD-ENTRY (W-PTD-INDX).
             SET W-PTD-INDX DOWN BY 1.

       13391-STAGE-ENTRY-EXIT.
           EXIT.


       13392-PASS-THRU-DEV-PROCS.

             PERFORM 13393-PERFORM-SEARCH
                THRU 13393-PERFORM-SEARCH-EXIT
                VARYING W-PTD-PROC-SUB FROM 1 BY 1
                UNTIL W-PTD-PROC-SUB > W-PTD-CNT.

       13392-PASS-THRU-DEV-PROCS-EXIT.
             EXIT.


       13393-PERFORM-SEARCH.

                 MOVE 'N' TO W-END-OF-PTD-TBL.

                 IF W-PTD-PROC-HCPCS (W-PTD-PROC-SUB) NOT = '     '
                    SET W-PTD-INDX TO 1
                    PERFORM 13394-SEARCH-PTD-HCPCS
                       THRU 13394-SEARCH-PTD-HCPCS-EXIT
                      UNTIL W-END-OF-PTD-TBL = 'Y'
                 END-IF.

       13393-PERFORM-SEARCH-EXIT.
           EXIT.


       13394-SEARCH-PTD-HCPCS.

             MOVE 'N' TO W-END-OF-PTD-TBL.

             SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   MOVE 'Y' TO W-END-OF-PTD-TBL
                   GO TO 13394-SEARCH-PTD-HCPCS-EXIT

                WHEN  W-PTD-HCPCS (W-PTD-INDX) =
                      W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)

                         MOVE 'N' TO W-END-OF-PTD-TBL

                         PERFORM 13395-UPDATE-ENTRY
                            THRU 13395-UPDATE-ENTRY-EXIT

                         SET W-PTD-INDX UP BY 1

             END-SEARCH.

       13394-SEARCH-PTD-HCPCS-EXIT.
             EXIT.


       13395-UPDATE-ENTRY.

             ADD 1 TO W-PTD-PROC-CNT (W-PTD-INDX).

             ADD OPPS-SRVC-UNITS (LN-SUB) TO
                 W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX).

       13395-UPDATE-ENTRY-EXIT.
           EXIT.


       13396-TOTAL-DAY-PTCA-OFFS.

             MOVE W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX)
               TO W-CAPROC-SRVC-DATE.

             SET W-CAPROC-INDX TO 1.

             MOVE 1 TO W-CAPROC-UNIT-CNT.

             SEARCH W-CAPROC-APC-ENTRY

                AT END
                   GO TO 13396-TOTAL-DAY-PTCA-OFFS-EXIT

                WHEN W-CAPROC-LIDOS (W-CAPROC-INDX) = W-CAPROC-SRVC-DATE
                     PERFORM UNTIL
                        (W-CAPROC-INDX > W-CAPROC-MAX) OR
                        (W-CAPROC-UNIT-CNT >
                           W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX)) OR
                        (W-CAPROC-LIDOS (W-CAPROC-INDX) NOT =
                           W-CAPROC-SRVC-DATE)

                        COMPUTE W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX)
                          ROUNDED =
                             W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) +
                             W-CAPROC-WAGE-ADJ-OFFSET (W-CAPROC-INDX)

                        SET W-CAPROC-INDX UP BY 1
                        ADD 1 TO W-CAPROC-UNIT-CNT
                     END-PERFORM
             END-SEARCH.

       13396-TOTAL-DAY-PTCA-OFFS-EXIT.
           EXIT.


       13397-PTDO-MAPPINGS-1.

             MOVE 'N' TO W-PTDO-EOF-SWITCH.
             SET W-PTDO-PROC-INDX TO 1.

             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   MOVE 'Y' TO W-PTDO-EOF-SWITCH
                   GO TO 13397-PTDO-MAPPINGS-1-EXIT

                WHEN W-PTDO-PROC-USED (W-PTDO-PROC-INDX) NOT = 'Y'

                   SET W-PTDO-DARRAY-INDX TO 1
                   MOVE W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX) TO
                        W-PTDO-DARRAY-MAX

                   SEARCH W-PTDO-PROC-DARRAY
                      AT END
                         CONTINUE

                      WHEN W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX,
                                               W-PTDO-DARRAY-INDX) =
                           W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-APC (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                         MOVE 'Y' TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX)

                         MOVE 1 TO
                             W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX)

                         MOVE W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX)
                           TO W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX)

                         MOVE W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX) TO
                             W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX)

                         GO TO 13397-PTDO-MAPPINGS-1-EXIT
                   END-SEARCH
                   SET W-PTDO-PROC-INDX UP BY 1
             END-SEARCH
             END-PERFORM.

       13397-PTDO-MAPPINGS-1-EXIT.
           EXIT.


       13397-PTDO-MAPPINGS-2.

             IF W-PTDO-HCPCS-PROC-CNT (W-PTDO-HCPCS-INDX) > 0 AND
                W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX) = SPACES
                CONTINUE
             ELSE
                GO TO 13397-PTDO-MAPPINGS-2-EXIT
             END-IF.
             SET W-PTDO-PROC-INDX TO 1.

             MOVE 'N' TO W-PTDO-EOF-SWITCH.

             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   MOVE 'Y' TO W-PTDO-EOF-SWITCH
                   GO TO 13397-PTDO-MAPPINGS-2-EXIT

                WHEN W-PTDO-PROC-USED (W-PTDO-PROC-INDX) = 'Y' OR
                     W-PTDO-PROC-USED (W-PTDO-PROC-INDX) = 'S'

                   SET W-PTDO-DARRAY-INDX TO 1
                   MOVE W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX) TO
                        W-PTDO-DARRAY-MAX
                   SEARCH W-PTDO-PROC-DARRAY
                      AT END
                         CONTINUE

                      WHEN W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX,
                                               W-PTDO-DARRAY-INDX) =
                           W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-APC (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                         MOVE 'S' TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX)

                         ADD 1 TO
                             W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX)

                         COMPUTE W-PTDO-PROC-TOT-DCHRGS
                                 (W-PTDO-PROC-INDX) =
                           W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX) +
                           W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX)

                         COMPUTE W-PTDO-PROC-TOT-DUNITS
                                 (W-PTDO-PROC-INDX) =
                           W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX) +
                           W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX)

                         GO TO 13397-PTDO-MAPPINGS-2-EXIT
                   END-SEARCH
                   SET W-PTDO-PROC-INDX UP BY 1
             END-SEARCH
             END-PERFORM.

       13397-PTDO-MAPPINGS-2-EXIT.
           EXIT.


       13400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 13400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 13550-CALC-STANDARD
                   THRU 13550-CALC-STANDARD-EXIT
             ELSE
                GO TO 13400-CALCULATE-EXIT.

             IF (A-RETURN-CODE (LN-SUB) <  30)
                PERFORM 13450-ADJ-PROC-COIN
                   THRU 13450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 13500-ADJ-CHRGS
                THRU 13500-ADJ-CHRGS-EXIT.


             IF A-RETURN-CODE (LN-SUB) < 30 AND
                PTD-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR ' X'

                  PERFORM 13670-SET-PTD-PROC-FLAG
                     THRU 13670-SET-PTD-PROC-FLAG-EXIT

                  IF PTD-PROC-FLAG = 'Y'
                     PERFORM 13392-PASS-THRU-DEV-PROCS
                        THRU 13392-PASS-THRU-DEV-PROCS-EXIT
                  END-IF

             END-IF.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       13400-CALCULATE-EXIT.
           EXIT.


       13450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 13455-SEARCH-KEY
                   THRU 13455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO GJK-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 13455-SEARCH-KEY
                      THRU 13455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 13475-STAGE-DCP-ENTRY
                      THRU 13475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       13450-ADJ-PROC-COIN-EXIT.
           EXIT.


       13455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 13460-ADD-ENTRY
                      THRU 13460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 13465-UPDATE-ENTRY
                      THRU 13465-UPDATE-ENTRY-EXIT.

       13455-SEARCH-KEY-EXIT.
           EXIT.


       13460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 13475-STAGE-DCP-ENTRY
                THRU 13475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       13460-ADD-ENTRY-EXIT.
           EXIT.


       13465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 13485-REPLACE-TYPE1
                     THRU 13485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 13480-RANK-COIN
                     THRU 13480-RANK-COIN-EXIT.

       13465-UPDATE-ENTRY-EXIT.
           EXIT.


       13475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       13475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       13480-RANK-COIN.

             IF H-NEW-WGNAT > W-DCP-WGNAT (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       13480-RANK-COIN-EXIT.
           EXIT.


       13485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       13485-REPLACE-TYPE1-EXIT.
           EXIT.


       13500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       13500-ADJ-CHRGS-EXIT.
           EXIT.


       13550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 13655-SET-BD-HCPCS-FLAG
                THRU 13655-SET-BD-HCPCS-FLAG-EXIT.

             PERFORM 13680-SET-PTRADIO-LINE-FLAG
                THRU 13680-SET-PTRADIO-LINE-FL-EXIT.

             PERFORM 13681-SET-PTCA-LINE-FLAG
                THRU 13681-SET-PTCA-LINE-FL-EXIT.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).

             IF DEVCR-CLAIM-FLAG = 'Y'
                PERFORM 13550-DEVICE-CREDIT
                   THRU 13550-DEVICE-CREDIT-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X') THEN
                  PERFORM 13550-SCH-ADJ
                     THRU 13550-SCH-ADJ-EXIT
                  PERFORM 13560-CALC-BENE-DEDUCT
                     THRU 13560-CALC-BENE-DEDUCT-EXIT

                  IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                     PERFORM 13550-PHP-PMT-FOR-OUTL
                        THRU 13550-PHP-PMT-FOR-OUTL-EXIT
                  END-IF


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 13555-CALC-H-STANDARD
                      THRU 13555-CALC-H-STANDARD-EXIT
                   PERFORM 13560-CALC-BENE-DEDUCT
                      THRU 13560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 13550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) =
                    ' G' OR ' K' OR ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 13550-CALC-GJK
                         THRU 13550-CALC-GJK-EXIT

                      IF PTRADIO-LINE-FLAG = 'Y' AND
                         H-NUCMED-TOT-OFFSET > 0 THEN
                         PERFORM 13550-PTRADIO-OFFSET
                            THRU 13550-PTRADIO-OFFSET-EXIT
                      END-IF

                      IF PTCA-LINE-FLAG = 'Y' AND
                         W-PTCA-DAY-MAX > 0 AND
                         W-CAPROC-MAX > 0 THEN
                         PERFORM 13550-PTCA-OFFSET
                            THRU 13550-PTCA-OFFSET-EXIT
                      END-IF

                      PERFORM 13560-CALC-BENE-DEDUCT
                         THRU 13560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 13550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 13550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).


             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' G' OR ' H' OR ' K' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       13550-CALC-STANDARD-EXIT.
           EXIT.

       13550-DEVICE-CREDIT.

           SEARCH ALL DEV-CR14
              AT END
                 GO TO 13550-DEVICE-CREDIT-EXIT
              WHEN DEV-APC14 (DEV-INDX14) = OPPS-APC (LN-SUB)
                 PERFORM 13550-DEVICE-COMPUTE
                    THRU 13550-DEVICE-COMPUTE-EXIT.

       13550-DEVICE-CREDIT-EXIT.
           EXIT.


       13550-DEVICE-COMPUTE.

           IF H-TOT-DEVCR-PYMTS > 0
              COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                      W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS
              COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                      L-DEVICE-CREDIT * H-LINE-DEVCR-PYMT-RATE
           ELSE
              MOVE 0 TO H-LINE-DEVCR-PYMT-RATE
              MOVE 0 TO H-LINE-DEVCR-AMT
           END-IF.

           IF DEV-CAP14 (DEV-INDX14) < H-LINE-DEVCR-AMT
              MOVE DEV-CAP14 (DEV-INDX14) TO H-LINE-DEVCR-AMT
           END-IF.

       13550-DEVICE-COMPUTE-EXIT.
           EXIT.


       13550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.


             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                 (NOT BILL-TYPE-14X))
      *          (BILL14X-FLAG = 'N'))

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T') AND
                 H-LINE-DEVCR-AMT > 0)
                 IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                    COMPUTE H-LITEM-PYMT ROUNDED =
                            H-LITEM-PYMT - H-LINE-DEVCR-AMT
                 ELSE
                    MOVE 0 TO H-LITEM-PYMT
                 END-IF
             END-IF.

       13550-SCH-ADJ-EXIT.
           EXIT.


       13550-PHP-PMT-FOR-OUTL.

             IF (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999')
              SEARCH ALL WAA-ENTRY
                AT END
                   GO TO 13550-PHP-PMT-FOR-OUTL-EXIT

                WHEN WAA-APC (WAA-INDX) = '00173'
                   MOVE WAA-PTR (WAA-INDX) TO W-SUB2
                   PERFORM 13550-PHP-APC-LOOKUP.

             PERFORM 13180-REDUCE-APC-PYMT
                THRU 13180-REDUCE-APC-PYMT-EXIT.

             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22'))
                     COMPUTE H-APC-PYMT ROUNDED =
                         (H-APC-PYMT * 1.071)
             END-IF.

             COMPUTE H-PHP-LITEM-PYMT-OUTL ROUNDED =
                       (((H-APC-PYMT * .60) *
                            W-WINX (W-LP-INDX)) +
                         (H-APC-PYMT * .40)) *
                       W-SRVC-UNITS (W-LP-INDX) *
                       W-DISC-RATE (W-LP-INDX).

       13550-PHP-PMT-FOR-OUTL-EXIT.
           EXIT.


       13550-PHP-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE ZEROS TO H-APC-PYMT

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 13550-PHP-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT.

       13550-PHP-APC-LOOKUP-EXIT.
           EXIT.


       13550-CALC-GJK.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 13550-SET-BLOOD-FRACTION
                     THRU 13550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 13550-ADJ-BLOOD-COST
                     THRU 13550-ADJ-BLOOD-COST-EXIT

                  PERFORM 13550-SCH-ADJ
                     THRU 13550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 13550-ADJ-PLATE-COST
                      THRU 13550-ADJ-PLATE-COST-EXIT

                   PERFORM 13550-SCH-ADJ
                      THRU 13550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 13550-SCH-ADJ
                      THRU 13550-SCH-ADJ-EXIT


                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K'
                      COMPUTE H-LITEM-PYMT ROUNDED =
                       W-APC-PYMT (W-LP-INDX) * W-SRVC-UNITS (W-LP-INDX)
                        * W-DISC-RATE (W-LP-INDX)
                   ELSE
                      IF OPPS-SRVC-IND (LN-SUB) = ' U'
                         PERFORM 13550-SCH-ADJ
                            THRU 13550-SCH-ADJ-EXIT
                      END-IF
                   END-IF
                END-IF
             END-IF
             END-IF.

       13550-CALC-GJK-EXIT.
           EXIT.


       13550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       13550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       13550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       13550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       13550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       13550-ADJ-PLATE-COST-EXIT.
           EXIT.


       13550-PTRADIO-OFFSET.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.
             IF H-PTRADIO-TOT-CHRGS > 0 THEN
                COMPUTE W-PTRADIO-CHRG-RATE ROUNDED =
                        H-SUB-CHRG / H-PTRADIO-TOT-CHRGS
             ELSE
                MOVE 0 TO W-PTRADIO-CHRG-RATE
             END-IF.

             COMPUTE W-PTRADIO-LINE-OFFSET ROUNDED =
                     H-NUCMED-TOT-OFFSET * W-PTRADIO-CHRG-RATE.

             COMPUTE H-LITEM-PYMT ROUNDED =
                     H-LITEM-PYMT - W-PTRADIO-LINE-OFFSET.

       13550-PTRADIO-OFFSET-EXIT.
           EXIT.


       13550-PTCA-OFFSET.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO W-CAPROC-SRVC-DATE.

             SET W-PTCA-DAY-INDX TO 1.

             SEARCH W-PTCA-DAY-ENTRY

                AT END
                   GO TO 13550-PTCA-OFFSET-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) =
                     W-CAPROC-SRVC-DATE

                     MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                     IF W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX) > 0
                        COMPUTE W-PTCA-CHRG-RATE ROUNDED =
                                H-SUB-CHRG /
                                W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX)
                     ELSE
                        MOVE 0 TO W-PTCA-CHRG-RATE
                     END-IF

                     COMPUTE W-PTCA-LINE-OFFSET ROUNDED =
                         W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) *
                         W-PTCA-CHRG-RATE

                     IF H-LITEM-PYMT >= W-PTCA-LINE-OFFSET
                        COMPUTE H-LITEM-PYMT ROUNDED =
                                H-LITEM-PYMT - W-PTCA-LINE-OFFSET
                     ELSE
                        MOVE 0 TO H-LITEM-PYMT
                     END-IF
             END-SEARCH.

       13550-PTCA-OFFSET-EXIT.
           EXIT.

       13555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

             COMPUTE T-LITEM-PYMT ROUNDED =
               (H-SUB-CHRG * L-PSF-OPCOST-RATIO).

              SET W-PTDO-HCPCS-INDX TO 1.
              SEARCH W-PTDO-HCPCS-ENTRY

                 AT END
                    CONTINUE

                 WHEN W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX) =
                        OPPS-HCPCS (LN-SUB) AND
                      W-PTDO-HCPCS-LNSUB (W-PTDO-HCPCS-INDX) =
                        LN-SUB
                      PERFORM 13556-CALC-PTDO-OFFSET
                         THRU 13556-CALC-PTDO-OFFSET-EXIT.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

             IF PTD-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' H'
                  PERFORM 13557-LOAD-PTD-LINE-PYMT
                     THRU 13557-LOAD-PTD-LINE-PYMT-EXIT
             END-IF.

       13555-CALC-H-STANDARD-EXIT.
             EXIT.


       13556-CALC-PTDO-OFFSET.

             SET W-PTDO-PROC-INDX TO 1.
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   GO TO 13556-CALC-PTDO-OFFSET-EXIT

                WHEN W-PTDO-PROC-APC (W-PTDO-PROC-INDX) =
                       W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX) AND
                     W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) =
                       W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                   IF W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX) <=
                      W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX)
                      MOVE W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX) TO
                           W-DOPROC-UNITS
                   ELSE
                      MOVE W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX) TO
                           W-DOPROC-UNITS
                   END-IF

                   IF W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX) > 0
                      COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                           W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX) /
                           W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX)
                   ELSE
                      GO TO 13556-CALC-PTDO-OFFSET-EXIT
                   END-IF

                   COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                           W-PTDO-CHRG-RATE *
                           W-DOPROC-UNITS *
                           W-PTDO-PROC-WA-OFFSET (W-PTDO-PROC-INDX)

                   IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
                      COMPUTE T-LITEM-PYMT ROUNDED =
                              T-LITEM-PYMT - W-PTDO-LINE-OFFSET
                   ELSE
                      MOVE 0 TO T-LITEM-PYMT
                   END-IF.


       13556-CALC-PTDO-OFFSET-EXIT.
           EXIT.


       13557-LOAD-PTD-LINE-PYMT.

             SET W-PTD-INDX TO 1.
             SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   GO TO 13557-LOAD-PTD-LINE-PYMT-EXIT

                WHEN  W-PTD-SUB (W-PTD-INDX) = LN-SUB
                      MOVE H-LITEM-PYMT TO W-PTD-LITEM-PYMT (W-PTD-INDX)

             END-SEARCH.

       13557-LOAD-PTD-LINE-PYMT-EXIT.
            EXIT.


       13560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9')
                GO TO 13560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       13560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       13600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' G' OR ' H' OR ' N' OR
                                          ' K') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4')
                   GO TO 13600-ADJ-CHRG-OUTL-EXIT.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                             ' X' OR ' P' OR ' R' OR
                                             ' U') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                            ' X' OR ' P' OR ' R' OR
                                            ' U') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.

           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           IF OPPS-SRVC-IND (LN-SUB) = ' P' AND
              ( (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999') )
              MOVE H-PHP-LITEM-PYMT-OUTL TO H-LITEM-PYMT-OUTL
           ELSE
              MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL
           END-IF.


           IF (PTD-FLAG = 'Y') AND
              (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR ' X')

              PERFORM 13670-SET-PTD-PROC-FLAG
                 THRU 13670-SET-PTD-PROC-FLAG-EXIT

              IF PTD-PROC-FLAG = 'Y'

                 PERFORM 13610-PERFORM-SEARCH
                    THRU 13610-PERFORM-SEARCH-EXIT
                    VARYING W-PTD-PROC-SUB FROM 1 BY 1
                    UNTIL W-PTD-PROC-SUB > W-PTD-CNT
              END-IF
           END-IF.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT


               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 2900)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF

               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                       H-LITEM-OUTL-PYMT
               MOVE 0 TO H-LITEM-OUTL-PYMT.

       13600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       13610-PERFORM-SEARCH.

           MOVE 'N' TO W-END-OF-PTD-TBL.

           IF W-PTD-PROC-HCPCS (W-PTD-PROC-SUB) NOT = '     '
              SET W-PTD-INDX TO 1
              PERFORM 13611-SEARCH-PTD-HCPCS
                 THRU 13611-SEARCH-PTD-HCPCS-EXIT
                UNTIL W-END-OF-PTD-TBL = 'Y'
           END-IF.

       13610-PERFORM-SEARCH-EXIT.
           EXIT.


       13611-SEARCH-PTD-HCPCS.

           MOVE 'N' TO W-END-OF-PTD-TBL.

           SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   MOVE 'Y' TO W-END-OF-PTD-TBL
                   GO TO 13611-SEARCH-PTD-HCPCS-EXIT

                WHEN  W-PTD-HCPCS (W-PTD-INDX) =
                      W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)

                      MOVE 'N' TO W-END-OF-PTD-TBL

                      PERFORM 13612-UPDATE-PTD-PROC
                         THRU 13612-UPDATE-PTD-PROC-EXIT

                      SET W-PTD-INDX UP BY 1

             END-SEARCH.

             MOVE ZEROS TO H-PTD-UNIT-RATE
                           H-PTD-SUB-CHRG
                           H-PTD-LITEM-PYMT.

       13611-SEARCH-PTD-HCPCS-EXIT.
           EXIT.


       13612-UPDATE-PTD-PROC.

           IF W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX) NOT = 0
              COMPUTE H-PTD-UNIT-RATE ROUNDED =
                      OPPS-SRVC-UNITS (LN-SUB) /
                      W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX)
           ELSE
              MOVE 0 TO H-PTD-UNIT-RATE
           END-IF.

           COMPUTE H-PTD-SUB-CHRG ROUNDED =
                   W-PTD-SUB-CHRG (W-PTD-INDX) *
                   H-PTD-UNIT-RATE.

           COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                   W-SUB-CHRG (W-LP-INDX) +
                   H-PTD-SUB-CHRG.

           COMPUTE H-PTD-LITEM-PYMT ROUNDED =
                   W-PTD-LITEM-PYMT (W-PTD-INDX) *
                   H-PTD-UNIT-RATE.

           COMPUTE H-LITEM-PYMT-OUTL ROUNDED =
                   H-LITEM-PYMT-OUTL +
                   H-PTD-LITEM-PYMT.


       13612-UPDATE-PTD-PROC-EXIT.
           EXIT.
       13655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9021' OR
                                    'P9056' OR
                                    'P9051' OR
                                    'P9016' OR
                                    'P9010' OR
                                    'P9038' OR
                                    'P9054' OR
                                    'P9040' OR
                                    'P9022' OR
                                    'P9058' OR
                                    'P9039' OR
                                    'P9057'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       13655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.

       13665-SET-PTD-LINE-FLAG.

           MOVE 'N' TO PTD-LINE-FLAG.


           IF OPPS-LITEM-DOS (LN-SUB) >= 20101001

      *       IF (OPPS-LITEM-DOS (LN-SUB) >= 20101001 AND
      *           OPPS-LITEM-DOS (LN-SUB) <= 20121231 AND
      *           OPPS-HCPCS (LN-SUB) = 'C1749')  OR

              IF (OPPS-LITEM-DOS (LN-SUB) >= 20111001 AND
                  OPPS-HCPCS (LN-SUB) = ('C1830' OR
                                         'C1840') ) OR

                 (OPPS-LITEM-DOS (LN-SUB) >= 20120101 AND
                  OPPS-HCPCS (LN-SUB) = ('C1840' OR
                                         'C1886') ) OR

                  (OPPS-LITEM-DOS (LN-SUB) >= 20131001 AND
                  OPPS-HCPCS (LN-SUB) = 'C1841')

                 MOVE 'Y' TO PTD-LINE-FLAG
              END-IF
           END-IF.

       13665-SET-PTD-LINE-FLAG-EXIT.
           EXIT.


       13670-SET-PTD-PROC-FLAG.

           MOVE 'N' TO PTD-PROC-FLAG.


           IF OPPS-LITEM-DOS (LN-SUB) >= 20101001

              MOVE 4 TO W-PTD-CNT

              PERFORM VARYING W-PTD-PROC-SUB FROM 1 BY 1
                UNTIL W-PTD-PROC-SUB > W-PTD-CNT
                   MOVE SPACES TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-PERFORM


              IF OPPS-LITEM-DOS (LN-SUB) >= 20111001 AND
                 OPPS-HCPCS (LN-SUB) = ('38220' OR
                                        '38221')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 1       TO W-PTD-PROC-SUB
                 MOVE 'C1830' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20120701 AND
                 OPPS-HCPCS (LN-SUB) = ('0308T')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 2       TO W-PTD-PROC-SUB
                 MOVE 'C1840' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20130101 AND
                 OPPS-HCPCS (LN-SUB) = ('31660' OR
                                        '31661')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 3       TO W-PTD-PROC-SUB
                 MOVE 'C1886' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20131001 AND
                 OPPS-HCPCS (LN-SUB) = '0100T'

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 4       TO W-PTD-PROC-SUB
                 MOVE 'C1841' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF

           END-IF.
       13670-SET-PTD-PROC-FLAG-EXIT.
           EXIT.


       13680-SET-PTRADIO-LINE-FLAG.

           MOVE 'N' TO PTRADIO-LINE-FLAG.

           SEARCH ALL PTRH-ENTRY
            AT END
             MOVE 'N' TO PTRADIO-LINE-FLAG

            WHEN PTRH-PTRADIO-HCPCS (PTRH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTRH-EFF-DATE (PTRH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTRH-TERM-DATE (PTRH-INDX) OR
                PTRH-TERM-DATE (PTRH-INDX) = 0) THEN
                MOVE 'Y' TO PTRADIO-LINE-FLAG
             END-IF.

       13680-SET-PTRADIO-LINE-FL-EXIT.
           EXIT.


       13681-SET-PTCA-LINE-FLAG.

           MOVE 'N' TO PTCA-LINE-FLAG.

           SEARCH ALL PTCH-ENTRY
            AT END
             MOVE 'N' TO PTCA-LINE-FLAG

            WHEN PTCH-PTCONTR-HCPCS (PTCH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTCH-EFF-DATE (PTCH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTCH-TERM-DATE (PTCH-INDX) OR
                PTCH-TERM-DATE (PTCH-INDX) = 0) THEN
                MOVE 'Y' TO PTCA-LINE-FLAG
             END-IF.

       13681-SET-PTCA-LINE-FL-EXIT.
           EXIT.


       13682-SET-PTDO-LINE-FLAG.

           MOVE 'N' TO PTDO-LINE-FLAG.
           SET PTDO-INDX TO 1.

           SEARCH PTDO-ENTRY
            AT END
             MOVE 'N' TO PTDO-LINE-FLAG

            WHEN PTDO-DEV-HCPCS (PTDO-INDX) = OPPS-HCPCS (LN-SUB) AND
                PTDO-EFF-DATE (PTDO-INDX) <= OPPS-LITEM-DOS (LN-SUB) AND
               (PTDO-TERM-DATE (PTDO-INDX) >= OPPS-LITEM-DOS (LN-SUB) OR
                PTDO-TERM-DATE (PTDO-INDX) = 0)
                MOVE 'Y' TO PTDO-LINE-FLAG.

       13682-SET-PTDO-LINE-FL-EXIT.
           EXIT.

       13800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 13810-PROCESS-TYPE1
                   THRU 13810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 13840-PROCESS-TYPE2
                   THRU 13840-PROCESS-TYPE2-EXIT.

       13800-ADJ-STV-REIM-EXIT.
           EXIT.


       13810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-WGNAT (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-WGNAT (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       13810-PROCESS-TYPE1-EXIT.
           EXIT.


       13840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       13840-PROCESS-TYPE2-EXIT.
           EXIT.


       13900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       13900-END-PRICE-RTN-EXIT.
           EXIT.


       14000-PROCESS-MAIN-NEW.

              PERFORM 14100-INIT
                 THRU 14100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              MOVE 0 TO W-PTCA-DAY-MAX.

              MOVE 0 TO W-PTDO-HCPCS-MAX.

              PERFORM 14125-INIT
                 THRU 14125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX W-BLD-MAX W-CMP-MAX W-PTD-MAX
                        W-NUCMED-MAX W-CAPROC-MAX W-PTDO-PROC-MAX.

              PERFORM 14150-INIT
                 THRU 14150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

              IF W-NUCMED-MAX > 0
                 SET W-NUCMED-INDX TO 1
                 PERFORM UNTIL (W-NUCMED-INDX > W-NUCMED-MAX) OR
                               (W-NUCMED-INDX > H-PTRADIO-HCPCS-CNT)
                    COMPUTE H-NUCMED-TOT-OFFSET ROUNDED =
                            H-NUCMED-TOT-OFFSET +
                            W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX)
                    SET W-NUCMED-INDX UP BY 1
                 END-PERFORM
              END-IF.

              IF W-PTCA-DAY-MAX > 0 AND W-CAPROC-MAX > 0
                 SET W-PTCA-DAY-INDX TO 1
                 PERFORM UNTIL (W-PTCA-DAY-INDX > W-PTCA-DAY-MAX)
                    PERFORM 14396-TOTAL-DAY-PTCA-OFFS
                       THRU 14396-TOTAL-DAY-PTCA-OFFS-EXIT
                    SET W-PTCA-DAY-INDX UP BY 1
                 END-PERFORM
              END-IF.

              PERFORM 14397-PTDO-MAPPINGS-1
                 THRU 14397-PTDO-MAPPINGS-1-EXIT
                 VARYING W-PTDO-HCPCS-INDX FROM 1 BY 1
                 UNTIL W-PTDO-HCPCS-INDX > W-PTDO-HCPCS-MAX.

              PERFORM 14397-PTDO-MAPPINGS-2
                 THRU 14397-PTDO-MAPPINGS-2-EXIT
                 VARYING W-PTDO-HCPCS-INDX FROM 1 BY 1
                 UNTIL W-PTDO-HCPCS-INDX > W-PTDO-HCPCS-MAX.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 14400-CALCULATE
                 THRU 14400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 14600-ADJ-CHRG-OUTL
                 THRU 14600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX


                IF GJK-FLAG = 'Y'
                   PERFORM 14800-ADJ-STV-REIM
                      THRU 14800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                ELSE
                   NEXT SENTENCE.


              PERFORM 14900-END-PRICE-RTN
                 THRU 14900-END-PRICE-RTN-EXIT.

       14000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       14100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N' TO PHP-APC-FLAG GJK-FLAG ST0-FLAG
                         N-FLAG C-FLAG       C1820-OFFSET-FLAG
                         PHP-HCPCS-FLAG      MH-HCPCS-FLAG
                         APC34-FLAG
                         PTD-FLAG            PTD-LINE-FLAG
                         PTD-PROC-FLAG       BLD-DEDUC-HCPCS-FLAG
                         PTRADIO-CLAIM-FLAG  PTRADIO-LINE-FLAG
                         PTCA-CLAIM-FLAG     PTCA-LINE-FLAG
                         DEVCR-CLAIM-FLAG
                         C-APC-CLAIM-FLAG
                         PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO TO A-OUTLIER-PYMT
                          A-TOTAL-CLM-DEDUCT
                          A-TOT-CLM-CHRG
                          A-TOT-CLM-PYMT
                          A-BLOOD-DEDUCT-DUE
                          A-BLOOD-PINTS-USED
                          A-WINX
                          W-LNC-MAX
                          A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.

             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 14100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 14100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 14100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION14 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                      (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                       L-PSF-EFFDT <= W-CY-END-DATE)
                      MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                      MOVE L-PSF-SPEC-WGIDX TO H-WINX
                      MOVE 1260 TO H-IP-LIMIT
                      GO TO 14100-INIT-EXIT
                   ELSE
                      MOVE  52  TO A-CLM-RTN-CODE
                      GO TO 14100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 14100-INIT-EXIT.

             MOVE 1260 TO H-IP-LIMIT.

             SET W-FLOOR-LOOKUP TO TRUE.

             MOVE L-PSF-PROV-ST TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '67' OR '74'
                MOVE '45' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '68' OR '69'
                MOVE '10' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '70'
                MOVE '17' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '71'
                MOVE '19' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '72'
                MOVE '36' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '73'
                MOVE '39' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '55' OR '75'
                MOVE '05' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '76'
                MOVE '16' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '77'
                MOVE '24' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '78'
                MOVE '14' TO W-PSF-PROV-ST.
             IF W-PSF-PROV-ST = '80'
                MOVE '21' TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 14200-CALC-WAGEINDX
                THRU 14200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.

      *      MOVE H-PSF-CBSA TO A-CBSA. <COMMENTED OUT FOR CY2015
                PERFORM 14200-CALC-WAGEINDX
                   THRU 14200-CALC-WAGEINDX-EXIT.

       14100-INIT-EXIT.
           EXIT.


429200*       IF H-PSF-CBSA = '   07'
429300*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
429400*          AND L-PSF-PROV-ST = '07'
429500*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
429600*              MOVE '   07' TO H-PSF-CBSA.
429800*       IF H-PSF-CBSA = '   36'
429900*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
430000*          AND L-PSF-PROV-ST = '36'
430100*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
430200*              MOVE '   36' TO H-PSF-CBSA.
430400*       IF H-PSF-CBSA = '10900'
430500*          AND L-PSF-PROV-ST = '31'
430600*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
430700*              MOVE '   31' TO H-PSF-CBSA.
430900*       IF H-PSF-CBSA = '14484'
431000*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
431100*          AND L-PSF-PROV-ST = '22'
431200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
431300*              MOVE '   22' TO H-PSF-CBSA.
431500*       IF H-PSF-CBSA = '17300'
431600*          AND L-PSF-PROV-ST = '18'
431700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
431800*              MOVE '   18' TO H-PSF-CBSA.
432000*       IF H-PSF-CBSA = '22900'
432100*          AND L-PSF-PROV-ST = '37'
432200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
432300*              MOVE '   37' TO H-PSF-CBSA.
432500*       IF H-PSF-CBSA = '25540'
432700*          AND L-PSF-PROV-ST = '07'
432800*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
432900*              MOVE '   07' TO H-PSF-CBSA.
433100*       IF H-PSF-CBSA = '25540'
433300*          AND L-PSF-PROV-ST = '22'
433400*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
433500*              MOVE '   22' TO H-PSF-CBSA.
433700*       IF H-PSF-CBSA = '26820'
433800*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
433900*          AND L-PSF-PROV-ST = '53'
434000*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
434100*              MOVE '   53' TO H-PSF-CBSA.
434300*       IF H-PSF-CBSA = '27180'
434400*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
434500*          AND L-PSF-PROV-ST = '25'
434600*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
434700*              MOVE '   25' TO H-PSF-CBSA.
434900*       IF H-PSF-CBSA = '28700'
435000*          AND L-PSF-PROV-ST = '44'
435100*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
435200*              MOVE '   44' TO H-PSF-CBSA.
435400*       IF H-PSF-CBSA = '28700'
435500*          AND L-PSF-PROV-ST = '49'
435600*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
435700*              MOVE '   49' TO H-PSF-CBSA.
435900*       IF H-PSF-CBSA = '35644'
436000*          AND L-PSF-SPEC-PYMT-IND      = 'Y'
436100*          AND L-PSF-PROV-ST = '07'
436200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
436300*              MOVE '   07' TO H-PSF-CBSA.
436500*       IF H-PSF-CBSA = '37620'
436600*          AND L-PSF-PROV-ST = '36'
436700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
436800*              MOVE '   36' TO H-PSF-CBSA.
437000*       IF H-PSF-CBSA = '43580'
437100*          AND L-PSF-PROV-ST = '43'
437200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
437300*              MOVE '   43' TO H-PSF-CBSA.
437500*       IF H-PSF-CBSA = '48540'
437600*          AND L-PSF-PROV-ST = '36'
437700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
437800*              MOVE '   36' TO H-PSF-CBSA.
438000*       IF H-PSF-CBSA = '48540'
438100*          AND L-PSF-PROV-ST = '51'
438200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
438300*              MOVE '   51' TO H-PSF-CBSA.
438500*       IF H-PSF-CBSA = '48864'
438600*          AND L-PSF-PROV-ST = '31'
438700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
438800*              MOVE '   31' TO H-PSF-CBSA.
439000*       IF H-PSF-CBSA = '49660'
439100*          AND L-PSF-PROV-ST = '36'
439200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
439300*              MOVE '   36' TO H-PSF-CBSA.
439500*       IF H-PSF-CBSA = '49660'
439600*          AND L-PSF-PROV-ST = '39'
439700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
439800*              MOVE '   39' TO H-PSF-CBSA.
440000*       IF H-PSF-CBSA = '19060'
440100*          AND L-PSF-PROV-ST = '21'
440200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
440300*              MOVE '   21' TO H-PSF-CBSA.
440500*       IF H-PSF-CBSA = '22020'
440600*          AND L-PSF-PROV-ST = '24'
440700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
440800*              MOVE '   24' TO H-PSF-CBSA.
441000*       IF H-PSF-CBSA = '22020'
441100*          AND L-PSF-PROV-ST = '35'
441200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
441300*              MOVE '   35' TO H-PSF-CBSA.
441500*       IF H-PSF-CBSA = '24220'
441600*          AND L-PSF-PROV-ST = '24'
441700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
441800*              MOVE '   24' TO H-PSF-CBSA.
442000*       IF H-PSF-CBSA = '24220'
442100*          AND L-PSF-PROV-ST = '35'
442200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
442300*              MOVE '   35' TO H-PSF-CBSA.
442500*       IF H-PSF-CBSA = '30300'
442600*          AND L-PSF-PROV-ST = '50'
442700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
442800*              MOVE '   50' TO H-PSF-CBSA.
443000*       IF H-PSF-CBSA = '39300'
443100*          AND L-PSF-PROV-ST = '22'
443200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
443300*              MOVE '   22' TO H-PSF-CBSA.
443500*       IF H-PSF-CBSA = '39300'
443600*          AND L-PSF-PROV-ST = '41'
443700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
443800*              MOVE '   41' TO H-PSF-CBSA.
444000*       IF H-PSF-CBSA = '44600'
444100*          AND L-PSF-PROV-ST = '36'
444200*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
444300*              MOVE '   36' TO H-PSF-CBSA.
444500*       IF H-PSF-CBSA = '45500'
444600*          AND L-PSF-PROV-ST = '45'
444700*              MOVE ' ' TO L-PSF-SPEC-PYMT-IND
444800*              MOVE '   45' TO H-PSF-CBSA.


      *    EXIT.


       14125-INIT.

             IF OPPS-APC (LN-SUB) = '0339'
                  MOVE 1 TO OPPS-SRVC-UNITS (LN-SUB).

             IF OPPS-APC (LN-SUB) = '0172' OR
                OPPS-APC (LN-SUB) = '0173' OR
                OPPS-APC (LN-SUB) = '0175' OR
                OPPS-APC (LN-SUB) = '0176'
                MOVE 'Y' TO PHP-APC-FLAG.

             IF OPPS-APC (LN-SUB) = '0034'
                MOVE 'Y' TO APC34-FLAG.

             PERFORM 14665-SET-PTD-LINE-FLAG
                THRU 14665-SET-PTD-LINE-FLAG-EXIT.

             IF PTD-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTD-FLAG
             END-IF.

             PERFORM 14680-SET-PTRADIO-LINE-FLAG
                THRU 14680-SET-PTRADIO-LINE-FL-EXIT.

             IF PTRADIO-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTRADIO-CLAIM-FLAG
                ADD 1 TO H-PTRADIO-HCPCS-CNT
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                COMPUTE H-PTRADIO-TOT-CHRGS ROUNDED =
                        H-PTRADIO-TOT-CHRGS + H-SUB-CHRG
             END-IF.

             PERFORM 14681-SET-PTCA-LINE-FLAG
                THRU 14681-SET-PTCA-LINE-FL-EXIT.

             IF PTCA-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTCA-CLAIM-FLAG
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                PERFORM 14130-LOAD-PTCA-DAY-TABLE
                   THRU 14130-LOAD-PTCA-DAY-TABLE-EXIT
             END-IF.

             PERFORM 14682-SET-PTDO-LINE-FLAG
                THRU 14682-SET-PTDO-LINE-FL-EXIT.

             IF PTDO-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTDO-CLAIM-FLAG
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS
                PERFORM 14132-LOAD-PTDO-HCPCS-TBL
                   THRU 14132-LOAD-PTDO-HCPCS-TBL-EXIT
             END-IF.
             IF L-DEVICE-CREDIT > 0
                SEARCH ALL DEV-CR15
                    AT END
                       CONTINUE
                    WHEN DEV-APC15 (DEV-INDX15) = OPPS-APC (LN-SUB)
                       MOVE 'Y' TO DEVCR-CLAIM-FLAG
             END-IF.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       14125-INIT-EXIT.
           EXIT.


       14130-LOAD-PTCA-DAY-TABLE.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-PTCA-LIDOS.
             MOVE OPPS-SUB-CHRG (LN-SUB)  TO H-SUB-CHRG.

                PERFORM 14130-SEARCH-PTCA-LIDOS
                   THRU 14130-SEARCH-PTCA-LIDOS-EXIT.

       14130-LOAD-PTCA-DAY-TABLE-EXIT.
             EXIT.


       14130-SEARCH-PTCA-LIDOS.

             SET W-PTCA-DAY-INDX TO 1.
             SEARCH W-PTCA-DAY-ENTRY VARYING W-PTCA-DAY-INDX

                AT END
                   PERFORM 14130-ADD-ENTRY
                      THRU 14130-ADD-ENTRY-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) = H-PTCA-LIDOS
                   PERFORM 14130-UPDATE-ENTRY
                      THRU 14130-UPDATE-ENTRY-EXIT.

       14130-SEARCH-PTCA-LIDOS-EXIT.
             EXIT.


       14130-ADD-ENTRY.

             ADD 1 TO W-PTCA-DAY-MAX.

             SET W-PTCA-DAY-INDX TO W-PTCA-DAY-MAX.
             INITIALIZE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).

             PERFORM 14130-STAGE-PTCA-DAY-ENTRY
                THRU 14130-STAGE-PTCA-DAY-ENTRY-EXT
                  UNTIL W-PTCA-DAY-INDX = 1 OR
                     H-PTCA-LIDOS NOT <
                       W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX - 1).

             MOVE H-PTCA-LIDOS TO W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX).
             MOVE 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             MOVE H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       14130-ADD-ENTRY-EXIT.
           EXIT.


       14130-UPDATE-ENTRY.

             ADD 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             ADD H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       14130-UPDATE-ENTRY-EXIT.
           EXIT.


       14130-STAGE-PTCA-DAY-ENTRY.

             MOVE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX - 1) TO
                  W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).
             SET W-PTCA-DAY-INDX DOWN BY 1.

       14130-STAGE-PTCA-DAY-ENTRY-EXT.
             EXIT.


       14132-LOAD-PTDO-HCPCS-TBL.

             MOVE H-SUB-CHRG   TO H-PTDO-CHRG.
             MOVE H-SRVC-UNITS TO H-PTDO-UNITS.


             PERFORM 14132-ADD-ENTRY
                THRU 14132-ADD-ENTRY-EXIT.

       14132-LOAD-PTDO-HCPCS-TBL-EXIT.
             EXIT.


       14132-ADD-ENTRY.

             ADD 1 TO W-PTDO-HCPCS-MAX.

             SET W-PTDO-HCPCS-INDX TO W-PTDO-HCPCS-MAX.
             INITIALIZE W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX).

             PERFORM 14132-STAGE-PTDO-HCPCS-ENTRY
                THRU 14132-STAGE-PTDO-HCPCS-ENTRY-X
                  UNTIL W-PTDO-HCPCS-INDX = 1 OR
                     H-PTDO-CHRGUNIT NOT >
                       W-PTDO-HCPCS-CHRGUNIT (W-PTDO-HCPCS-INDX - 1).

             MOVE OPPS-HCPCS (LN-SUB) TO
                  W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX).
             MOVE LN-SUB TO
                  W-PTDO-HCPCS-LNSUB (W-PTDO-HCPCS-INDX).
             MOVE H-PTDO-CHRG TO
                  W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX).
             MOVE H-PTDO-UNITS TO
                  W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX).
             MOVE 0 TO W-PTDO-HCPCS-PROC-CNT (W-PTDO-HCPCS-INDX).
             MOVE SPACES TO W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX).
             MOVE 0 TO W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX).


       14132-ADD-ENTRY-EXIT.
           EXIT.


       14132-STAGE-PTDO-HCPCS-ENTRY.

             MOVE W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX - 1) TO
                  W-PTDO-HCPCS-ENTRY (W-PTDO-HCPCS-INDX).
             SET W-PTDO-HCPCS-INDX DOWN BY 1.

       14132-STAGE-PTDO-HCPCS-ENTRY-X.
             EXIT.


       14150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).

             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 14250-CALC-DISCOUNT
                THRU 14250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 14150-INIT-EXIT.

             IF PTRADIO-CLAIM-FLAG = 'Y'
                PERFORM 14165-PROCESS-NUCLEAR-MED
                   THRU 14165-PROCESS-NUCLEAR-MED-EXIT.


             IF PTCA-CLAIM-FLAG = 'Y'
                PERFORM 14168-PROCESS-PTCA-PROC
                   THRU 14168-PROCESS-PTCA-PROC-EXIT.


             IF PTDO-CLAIM-FLAG = 'Y'
                PERFORM 14169-PROCESS-PTDO-PROC
                   THRU 14169-PROCESS-PTDO-PROC-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PHP-HCPCS-FLAG  MH-HCPCS-FLAG
                         PKG-BLD-DED-LINE-FLAG.

             SEARCH ALL PHP-ENTRY14
                AT END
                   MOVE 'N' TO PHP-HCPCS-FLAG
                WHEN PHP-HCPCS14 (PHP-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO PHP-HCPCS-FLAG.


             SEARCH ALL MH-ENTRY14
                AT END
                   MOVE 'N' TO MH-HCPCS-FLAG
                WHEN MH-HCPCS14 (MH-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO MH-HCPCS-FLAG.


             IF A-RETURN-CODE (LN-SUB) = 01 AND
                PTD-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' H'

                  PERFORM 14665-SET-PTD-LINE-FLAG
                     THRU 14665-SET-PTD-LINE-FLAG-EXIT

                  IF PTD-LINE-FLAG = 'Y'
                     MOVE OPPS-HCPCS (LN-SUB) TO W-PTD-LINE-HCPCS
                     PERFORM 14390-PASS-THRU-DEVICES
                        THRU 14390-PASS-THRU-DEVICES-EXIT
                  END-IF

             END-IF.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR 'J1')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 14150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' L' OR ' W' OR ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 14150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF ( OPPS-LITEM-DR-FLAG (LN-SUB) = '0' OR

                        OPPS-LITEM-DR-FLAG (LN-SUB) = '1' AND

                            ( PHP-HCPCS-FLAG = 'Y' OR
                              MH-HCPCS-FLAG  = 'Y' ) ) OR

                      ( OPPS-LITEM-ACT-FLAG (LN-SUB) = '1' )


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR

                            ( (PHP-APC-FLAG = 'Y') AND

                                ( (OPPS-SRVC-IND (LN-SUB) = ' P') OR

                                  (PHP-HCPCS-FLAG = 'Y') ) )


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                   PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 14170-COMPOSITES
                         THRU 14170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 14150-INIT-EXIT
                END-IF


                IF OPPS-LITEM-DOS (LN-SUB) >= 20130401 AND
                   OPPS-HCPCS (LN-SUB) = '77371'
                      PERFORM 14176-APPLY-SRS-CAP
                         THRU 14176-APPLY-SRS-CAP-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 14150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 14175-APC-LOOKUP

                      PERFORM 14180-REDUCE-APC-PYMT
                         THRU 14180-REDUCE-APC-PYMT-EXIT


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 14150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 14150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 14150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 14150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 14150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 14150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF DEVCR-CLAIM-FLAG = 'Y'
                SEARCH ALL DEV-CR15
                    AT END
                       CONTINUE
                    WHEN DEV-APC15 (DEV-INDX15) = OPPS-APC (LN-SUB)
                       COMPUTE H-TOT-DEVCR-PYMTS =
                               H-TOT-DEVCR-PYMTS +
                               H-APC-PYMT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 14300-COIN-DEDUCT
                   THRU 14300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W15BD-INDX TO 1
                SEARCH W15BD-ENTRY VARYING W15BD-INDX
                   AT END
                      GO TO 14150-INIT-EXIT
                   WHEN W-2015-BLOOD-HCPCS (W15BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2015-BLOOD-RANK (W15BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 14375-BLOOD-DEDUCT
                        THRU 14375-BLOOD-DEDUCT-EXIT
                    END-IF.

       14150-INIT-EXIT.
           EXIT.

       14165-PROCESS-NUCLEAR-MED.

             MOVE OPPS-GRP (LN-SUB)        TO W-NUCMED-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-NUCMED-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-LINE-SRVC-DATE.

             SET PTRO-INDX TO 1.
             SEARCH PTRO-ENTRY
              AT END
                 GO TO 14165-PROCESS-NUCLEAR-MED-EXIT

              WHEN PTRO-NUCMED-APC (PTRO-INDX) = W-NUCMED-LINE-APC AND
                   PTRO-EFF-YEAR (PTRO-INDX) = W-LINE-SRVC-YEAR
                     MOVE PTRO-OFFSET-AMT (PTRO-INDX) TO W-NUCMED-OFFSET
                     COMPUTE W-NUCMED-WA-OFFSET ROUNDED =
                             W-NUCMED-OFFSET * (.6 * A-WINX + .4)
                     PERFORM 14166-LOAD-NUCMED-TABLE
                        THRU 14166-LOAD-NUCMED-TABLE-EXIT
                        VARYING W-NUCMED-SUB FROM 1 BY 1
                        UNTIL W-NUCMED-SUB > W-NUCMED-UNIT-CNT.

       14165-PROCESS-NUCLEAR-MED-EXIT.
           EXIT.


       14166-LOAD-NUCMED-TABLE.

             ADD 1 TO W-NUCMED-MAX.

             SET W-NUCMED-INDX TO W-NUCMED-MAX.
             INITIALIZE W-NUCMED-APC-ENTRY (W-NUCMED-INDX).

             PERFORM 14167-STAGE-NUCMED-ENTRY
                THRU 14167-STAGE-NUCMED-ENTRY-EXIT
                  UNTIL W-NUCMED-INDX = 1 OR
                     W-NUCMED-WA-OFFSET NOT >
                        W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX - 1)

             MOVE W-NUCMED-LINE-APC TO W-NUCMED-APC (W-NUCMED-INDX).
             MOVE W-NUCMED-WA-OFFSET TO
                  W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX).

       14166-LOAD-NUCMED-TABLE-EXIT.
             EXIT.


       14167-STAGE-NUCMED-ENTRY.

             MOVE W-NUCMED-APC-ENTRY (W-NUCMED-INDX - 1) TO
                  W-NUCMED-APC-ENTRY (W-NUCMED-INDX).
             SET W-NUCMED-INDX DOWN BY 1.

       14167-STAGE-NUCMED-ENTRY-EXIT.
             EXIT.


       14168-PROCESS-PTCA-PROC.

             MOVE OPPS-GRP (LN-SUB)        TO W-CAPROC-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-CAPROC-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-CAPROC-SRVC-DATE.

             SET PTCO-INDX TO 1.
             SEARCH PTCO-ENTRY
              AT END
                 GO TO 14168-PROCESS-PTCA-PROC-EXIT

              WHEN PTCO-CONTR-APC (PTCO-INDX) = W-CAPROC-LINE-APC AND
                   PTCO-EFF-YEAR (PTCO-INDX) = W-CAPROC-SRVC-YEAR
                     MOVE PTCO-OFFSET-AMT (PTCO-INDX) TO W-CAPROC-OFFSET
                     COMPUTE W-CAPROC-WA-OFFSET ROUNDED =
                             W-CAPROC-OFFSET * (.6 * H-WINX + .4)
                     PERFORM 14168-LOAD-PTCA-PROC-TABLE
                        THRU 14168-LOAD-PTCA-PROC-TABLE-EXT
                        VARYING W-CAPROC-SUB FROM 1 BY 1
                        UNTIL W-CAPROC-SUB > W-CAPROC-UNIT-CNT.

       14168-PROCESS-PTCA-PROC-EXIT.
           EXIT.


       14168-LOAD-PTCA-PROC-TABLE.

             ADD 1 TO W-CAPROC-MAX.

             SET W-CAPROC-INDX TO W-CAPROC-MAX.
             INITIALIZE W-CAPROC-APC-ENTRY (W-CAPROC-INDX).

             PERFORM 14168-STAGE-PTCA-PROC-ENTRY
                THRU 14168-STAGE-PTCA-PROC-ENTRY-EX
                  UNTIL W-CAPROC-INDX = 1 OR
                     W-CAPROC-KEY NOT >
                        W-CAPROC-TBL-KEY (W-CAPROC-INDX - 1)

             MOVE W-CAPROC-LINE-APC TO W-CAPROC-APC (W-CAPROC-INDX).
             MOVE W-CAPROC-KEY TO W-CAPROC-TBL-KEY (W-CAPROC-INDX).

       14168-LOAD-PTCA-PROC-TABLE-EXT.
             EXIT.


       14168-STAGE-PTCA-PROC-ENTRY.

             MOVE W-CAPROC-APC-ENTRY (W-CAPROC-INDX - 1) TO
                  W-CAPROC-APC-ENTRY (W-CAPROC-INDX).
             SET W-CAPROC-INDX DOWN BY 1.

       14168-STAGE-PTCA-PROC-ENTRY-EX.
             EXIT.


       14169-PROCESS-PTDO-PROC.

             MOVE 1 TO W-DOPROC-SUB.
             PERFORM UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
                INITIALIZE W-PTDO-ASSOC-HCPCS-HCPCS (W-DOPROC-SUB)
                INITIALIZE W-PTDO-ASSOC-HCPCS-IND (W-DOPROC-SUB)
                ADD 1 TO W-DOPROC-SUB
             END-PERFORM.
             SET W-PTDO-ASSOC-HCPCS-INDX TO 1.
             MOVE 0 TO W-PTDO-ASSOC-HCPCS-MAX.
             MOVE 'N' TO W-PTDO-EOF-SWITCH.
             INITIALIZE H-PTDO-ASSOC-HCPCS-CTR.
             INITIALIZE H-PTDO-PROC-KEY.
             INITIALIZE W-PTDO-DARRAY-MAX.
             SET PTDO-INDX TO 1.

             MOVE OPPS-GRP (LN-SUB)        TO W-DOPROC-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-PTDO-PROC-UNITS.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-DOPROC-SRVC-DATE.


             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH PTDO-ENTRY
              AT END
                 MOVE 'Y' TO W-PTDO-EOF-SWITCH

              WHEN (PTDO-PROC-APC (PTDO-INDX) = W-DOPROC-LINE-APC) AND
                   (PTDO-EFF-DATE (PTDO-INDX) <= W-DOPROC-SRVC-DATE) AND
                   (PTDO-TERM-DATE (PTDO-INDX) = 0 OR
                    PTDO-TERM-DATE (PTDO-INDX) >= W-DOPROC-SRVC-DATE)

                     MOVE 'N' TO W-PTDO-EOF-SWITCH

                     COMPUTE H-PTDO-PROC-WA-OFFSET =
                       ((PTDO-OFFSET-AMT (PTDO-INDX) * .60) * H-WINX) +
                        (PTDO-OFFSET-AMT (PTDO-INDX) * .40)

                     PERFORM 14169-LOAD-ASSOC-PTD-HCPCS
                        THRU 14169-LOAD-ASSOC-PTD-HCPCS-EXT

                     SET PTDO-INDX UP BY 1

             END-SEARCH
             END-PERFORM.

             IF W-PTDO-ASSOC-HCPCS-MAX > 0
                PERFORM 14169-COUNT-PTDO-MAPPINGS
                   THRU 14169-COUNT-PTDO-MAPPINGS-EXIT
                   VARYING W-DOPROC-SUB FROM 1 BY 1
                   UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
             END-IF.

             IF H-PTDO-ASSOC-HCPCS-CTR > 0
                PERFORM 14169-LOAD-PTDO-PROC-TABLE
                   THRU 14169-LOAD-PTDO-PROC-TABLE-EXT
             END-IF.


       14169-PROCESS-PTDO-PROC-EXIT.
             EXIT.


       14169-LOAD-ASSOC-PTD-HCPCS.

             SET W-PTDO-ASSOC-HCPCS-INDX TO 1.
             SEARCH W-PTDO-ASSOC-HCPCS-ENTRY
              AT END
                 MOVE PTDO-DEV-HCPCS (PTDO-INDX) TO
                      W-PTDO-ASSOC-HCPCS-HCPCS (W-PTDO-ASSOC-HCPCS-INDX)
                 ADD 1 TO W-PTDO-ASSOC-HCPCS-MAX
                 ADD 1 TO W-PTDO-DARRAY-MAX

              WHEN W-PTDO-ASSOC-HCPCS-HCPCS(W-PTDO-ASSOC-HCPCS-INDX)
                   = PTDO-DEV-HCPCS (PTDO-INDX)
                   GO TO 14169-LOAD-ASSOC-PTD-HCPCS-EXT
              END-SEARCH.

       14169-LOAD-ASSOC-PTD-HCPCS-EXT.
             EXIT.


       14169-COUNT-PTDO-MAPPINGS.

             SET W-PTDO-HCPCS-INDX TO 1.
             SEARCH W-PTDO-HCPCS-ENTRY
              AT END
                 MOVE 'N' TO W-PTDO-ASSOC-HCPCS-IND(W-DOPROC-SUB)

              WHEN W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX) =
                   W-PTDO-ASSOC-HCPCS-HCPCS(W-DOPROC-SUB)
                   MOVE 'Y' TO W-PTDO-ASSOC-HCPCS-IND(W-DOPROC-SUB)
                   ADD 1 TO H-PTDO-ASSOC-HCPCS-CTR
                   ADD 1 TO W-PTDO-HCPCS-PROC-CNT(W-PTDO-HCPCS-INDX).

       14169-COUNT-PTDO-MAPPINGS-EXIT.
             EXIT.


       14169-LOAD-PTDO-PROC-TABLE.

             ADD 1 TO W-PTDO-PROC-MAX.

             SET W-PTDO-PROC-INDX TO W-PTDO-PROC-MAX.

             PERFORM 14169-STAGE-PTDO-PROC-ENTRY
                THRU 14169-STAGE-PTDO-PROC-ENTRY-EX
                  UNTIL W-PTDO-PROC-INDX = 1 OR
                     H-PTDO-PROC-KEY NOT >
                        W-PTDO-PROC-KEY (W-PTDO-PROC-INDX - 1)

             MOVE W-DOPROC-LINE-APC TO
                  W-PTDO-PROC-APC (W-PTDO-PROC-INDX).
             MOVE LN-SUB TO W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX).
             MOVE H-PTDO-PROC-UNITS TO
                  W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX).
             MOVE H-PTDO-PROC-WA-OFFSET TO
                  W-PTDO-PROC-WA-OFFSET (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX).
             MOVE 0 TO W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX).
             MOVE SPACES TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX).

             MOVE 1 TO W-DOPROC-SUB.
             MOVE 0 TO W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX).
             PERFORM UNTIL W-DOPROC-SUB > W-PTDO-ASSOC-HCPCS-MAX
               IF W-PTDO-ASSOC-HCPCS-IND (W-DOPROC-SUB) = 'Y'
                MOVE W-PTDO-ASSOC-HCPCS-HCPCS (W-DOPROC-SUB) TO
                  W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX, W-DOPROC-SUB)
                ADD 1 TO W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX)
               END-IF
               ADD 1 TO W-DOPROC-SUB
             END-PERFORM.


       14169-LOAD-PTDO-PROC-TABLE-EXT.
             EXIT.


       14169-STAGE-PTDO-PROC-ENTRY.

             MOVE W-PTDO-PROC-ENTRY (W-PTDO-PROC-INDX - 1) TO
                  W-PTDO-PROC-ENTRY (W-PTDO-PROC-INDX).
             SET  W-PTDO-PROC-INDX DOWN BY 1.

       14169-STAGE-PTDO-PROC-ENTRY-EX.
             EXIT.


       14170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 14171-SEARCH-CAF
                   THRU 14171-SEARCH-CAF-EXIT.

       14170-COMPOSITES-EXIT.
             EXIT.


       14171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 14172-ADD-ENTRY
                      THRU 14172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 14173-UPDATE-ENTRY
                      THRU 14173-UPDATE-ENTRY-EXIT.

       14171-SEARCH-CAF-EXIT.
             EXIT.


       14172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 14174-STAGE-CMP-ENTRY
                THRU 14174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       14172-ADD-ENTRY-EXIT.
           EXIT.


       14173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       14173-UPDATE-ENTRY-EXIT.
           EXIT.


       14174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       14174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       14175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 14175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       14175-APC-LOOKUP-EXIT.
           EXIT.


       14176-APPLY-SRS-CAP.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.

             IF ((RURAL-GEO OR RURAL-WI) OR
                 (L-PSF-PROV-TYPE = '07') OR
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22'))
                GO TO 14176-APPLY-SRS-CAP-EXIT

             ELSE
                MOVE '00067' TO OPPS-GRP (LN-SUB)
             END-IF.


       14176-APPLY-SRS-CAP-EXIT.
           EXIT.


       14180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       14180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       14200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 14200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 14210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       14200-CALC-WAGEINDX-EXIT.
           EXIT.


       14210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )

                IF L-PSF-SPEC-PYMT-IND = 'Y' AND W-WINX-LOOKUP THEN
                   IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                      MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                   END-IF
                ELSE
                   IF (WCW-WINX1 (W-SUB3) > H-WINX OR W-FLOOR-LOOKUP)
                      MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                   END-IF
                END-IF


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 14210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       14210-WAGE-LOOKUP-EXIT.
           EXIT.

       14250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 14250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       14250-CALC-DISCOUNT-EXIT.
           EXIT.


       14300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 14350-STAGE-ENTRY
                THRU 14350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       14300-COIN-DEDUCT-EXIT.
           EXIT.


       14350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       14350-STAGE-ENTRY-EXIT.
           EXIT.


       14375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 14385-STAGE-ENTRY
                THRU 14385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       14375-BLOOD-DEDUCT-EXIT.
           EXIT.


       14385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       14385-STAGE-ENTRY-EXIT.
           EXIT.


       14390-PASS-THRU-DEVICES.

             ADD 1 TO W-PTD-MAX.

             SET W-PTD-INDX TO W-PTD-MAX.
             INITIALIZE W-PTD-ENTRY (W-PTD-INDX).

             PERFORM 14391-STAGE-ENTRY
                THRU 14391-STAGE-ENTRY-EXIT
                   UNTIL W-PTD-INDX = 1 OR
                     W-PTD-LINE-HCPCS NOT <
                       W-PTD-HCPCS (W-PTD-INDX - 1).

             MOVE OPPS-HCPCS (LN-SUB)    TO W-PTD-HCPCS (W-PTD-INDX).
             MOVE LN-SUB                 TO W-PTD-SUB (W-PTD-INDX).
             MOVE OPPS-SUB-CHRG (LN-SUB) TO W-PTD-SUB-CHRG (W-PTD-INDX).

       14390-PASS-THRU-DEVICES-EXIT.
           EXIT.


       14391-STAGE-ENTRY.

             MOVE W-PTD-ENTRY (W-PTD-INDX - 1) TO
                  W-PTD-ENTRY (W-PTD-INDX).
             SET W-PTD-INDX DOWN BY 1.

       14391-STAGE-ENTRY-EXIT.
           EXIT.


       14392-PASS-THRU-DEV-PROCS.

             PERFORM 14393-PERFORM-SEARCH
                THRU 14393-PERFORM-SEARCH-EXIT
                VARYING W-PTD-PROC-SUB FROM 1 BY 1
                UNTIL W-PTD-PROC-SUB > W-PTD-CNT.

       14392-PASS-THRU-DEV-PROCS-EXIT.
             EXIT.


       14393-PERFORM-SEARCH.

                 MOVE 'N' TO W-END-OF-PTD-TBL.

                 IF W-PTD-PROC-HCPCS (W-PTD-PROC-SUB) NOT = '     '
                    SET W-PTD-INDX TO 1
                    PERFORM 14394-SEARCH-PTD-HCPCS
                       THRU 14394-SEARCH-PTD-HCPCS-EXIT
                      UNTIL W-END-OF-PTD-TBL = 'Y'
                 END-IF.

       14393-PERFORM-SEARCH-EXIT.
           EXIT.


       14394-SEARCH-PTD-HCPCS.

             MOVE 'N' TO W-END-OF-PTD-TBL.

             SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   MOVE 'Y' TO W-END-OF-PTD-TBL
                   GO TO 14394-SEARCH-PTD-HCPCS-EXIT

                WHEN  W-PTD-HCPCS (W-PTD-INDX) =
                      W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)

                         MOVE 'N' TO W-END-OF-PTD-TBL

                         PERFORM 14395-UPDATE-ENTRY
                            THRU 14395-UPDATE-ENTRY-EXIT

                         SET W-PTD-INDX UP BY 1

             END-SEARCH.

       14394-SEARCH-PTD-HCPCS-EXIT.
             EXIT.


       14395-UPDATE-ENTRY.

             ADD 1 TO W-PTD-PROC-CNT (W-PTD-INDX).

             ADD OPPS-SRVC-UNITS (LN-SUB) TO
                 W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX).

       14395-UPDATE-ENTRY-EXIT.
           EXIT.


       14396-TOTAL-DAY-PTCA-OFFS.

             MOVE W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX)
               TO W-CAPROC-SRVC-DATE.

             SET W-CAPROC-INDX TO 1.

             MOVE 1 TO W-CAPROC-UNIT-CNT.

             SEARCH W-CAPROC-APC-ENTRY

                AT END
                   GO TO 14396-TOTAL-DAY-PTCA-OFFS-EXIT

                WHEN W-CAPROC-LIDOS (W-CAPROC-INDX) = W-CAPROC-SRVC-DATE
                     PERFORM UNTIL
                        (W-CAPROC-INDX > W-CAPROC-MAX) OR
                        (W-CAPROC-UNIT-CNT >
                           W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX)) OR
                        (W-CAPROC-LIDOS (W-CAPROC-INDX) NOT =
                           W-CAPROC-SRVC-DATE)

                        COMPUTE W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX)
                          ROUNDED =
                             W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) +
                             W-CAPROC-WAGE-ADJ-OFFSET (W-CAPROC-INDX)

                        SET W-CAPROC-INDX UP BY 1
                        ADD 1 TO W-CAPROC-UNIT-CNT
                     END-PERFORM
             END-SEARCH.

       14396-TOTAL-DAY-PTCA-OFFS-EXIT.
           EXIT.


       14397-PTDO-MAPPINGS-1.

             MOVE 'N' TO W-PTDO-EOF-SWITCH.
             SET W-PTDO-PROC-INDX TO 1.

             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   MOVE 'Y' TO W-PTDO-EOF-SWITCH
                   GO TO 14397-PTDO-MAPPINGS-1-EXIT

                WHEN W-PTDO-PROC-USED (W-PTDO-PROC-INDX) NOT = 'Y'

                   SET W-PTDO-DARRAY-INDX TO 1
                   MOVE W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX) TO
                        W-PTDO-DARRAY-MAX

                   SEARCH W-PTDO-PROC-DARRAY
                      AT END
                         CONTINUE

                      WHEN W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX,
                                               W-PTDO-DARRAY-INDX) =
                           W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-APC (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                         MOVE 'Y' TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX)

                         MOVE 1 TO
                             W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX)

                         MOVE W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX)
                           TO W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX)

                         MOVE W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX) TO
                             W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX)

                         GO TO 14397-PTDO-MAPPINGS-1-EXIT
                   END-SEARCH
                   SET W-PTDO-PROC-INDX UP BY 1
             END-SEARCH
             END-PERFORM.

       14397-PTDO-MAPPINGS-1-EXIT.
           EXIT.


       14397-PTDO-MAPPINGS-2.

             IF W-PTDO-HCPCS-PROC-CNT (W-PTDO-HCPCS-INDX) > 0 AND
                W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX) = SPACES
                CONTINUE
             ELSE
                GO TO 14397-PTDO-MAPPINGS-2-EXIT
             END-IF.
             SET W-PTDO-PROC-INDX TO 1.

             MOVE 'N' TO W-PTDO-EOF-SWITCH.

             PERFORM UNTIL W-PTDO-EOF-SWITCH = 'Y'
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   MOVE 'Y' TO W-PTDO-EOF-SWITCH
                   GO TO 14397-PTDO-MAPPINGS-2-EXIT

                WHEN W-PTDO-PROC-USED (W-PTDO-PROC-INDX) = 'Y' OR
                     W-PTDO-PROC-USED (W-PTDO-PROC-INDX) = 'S'

                   SET W-PTDO-DARRAY-INDX TO 1
                   MOVE W-PTDO-DARRAY-SIZE (W-PTDO-PROC-INDX) TO
                        W-PTDO-DARRAY-MAX
                   SEARCH W-PTDO-PROC-DARRAY
                      AT END
                         CONTINUE

                      WHEN W-PTDO-PROC-DHCPCS (W-PTDO-PROC-INDX,
                                               W-PTDO-DARRAY-INDX) =
                           W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-APC (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX)

                         MOVE W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) TO
                             W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                         MOVE 'S' TO W-PTDO-PROC-USED (W-PTDO-PROC-INDX)

                         ADD 1 TO
                             W-PTDO-PROC-DEVICE-CNT (W-PTDO-PROC-INDX)

                         COMPUTE W-PTDO-PROC-TOT-DCHRGS
                                 (W-PTDO-PROC-INDX) =
                           W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX) +
                           W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX)

                         COMPUTE W-PTDO-PROC-TOT-DUNITS
                                 (W-PTDO-PROC-INDX) =
                           W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX) +
                           W-PTDO-HCPCS-UNITS (W-PTDO-HCPCS-INDX)

                         GO TO 14397-PTDO-MAPPINGS-2-EXIT
                   END-SEARCH
                   SET W-PTDO-PROC-INDX UP BY 1
             END-SEARCH
             END-PERFORM.

       14397-PTDO-MAPPINGS-2-EXIT.
           EXIT.


       14400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 14400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 14550-CALC-STANDARD
                   THRU 14550-CALC-STANDARD-EXIT
             ELSE
                GO TO 14400-CALCULATE-EXIT.

             IF (A-RETURN-CODE (LN-SUB) <  30) AND
                NOT PKG-BLD-DED-LINE
                PERFORM 14450-ADJ-PROC-COIN
                   THRU 14450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 14500-ADJ-CHRGS
                THRU 14500-ADJ-CHRGS-EXIT.


             IF A-RETURN-CODE (LN-SUB) < 30 AND
                PTD-FLAG = 'Y' AND
                (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                 ' X' OR 'J1') THEN
                  PERFORM 14670-SET-PTD-PROC-FLAG
                     THRU 14670-SET-PTD-PROC-FLAG-EXIT

                  IF PTD-PROC-FLAG = 'Y'
                     PERFORM 14392-PASS-THRU-DEV-PROCS
                        THRU 14392-PASS-THRU-DEV-PROCS-EXIT
                  END-IF

             END-IF.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       14400-CALCULATE-EXIT.
           EXIT.


       14450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 14455-SEARCH-KEY
                   THRU 14455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO GJK-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 14455-SEARCH-KEY
                      THRU 14455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 14475-STAGE-DCP-ENTRY
                      THRU 14475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       14450-ADJ-PROC-COIN-EXIT.
           EXIT.


       14455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 14460-ADD-ENTRY
                      THRU 14460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 14465-UPDATE-ENTRY
                      THRU 14465-UPDATE-ENTRY-EXIT.

       14455-SEARCH-KEY-EXIT.
           EXIT.


       14460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 14475-STAGE-DCP-ENTRY
                THRU 14475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       14460-ADD-ENTRY-EXIT.
           EXIT.


       14465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 14485-REPLACE-TYPE1
                     THRU 14485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 14480-RANK-COIN
                     THRU 14480-RANK-COIN-EXIT.

       14465-UPDATE-ENTRY-EXIT.
           EXIT.


       14475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       14475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       14480-RANK-COIN.

             IF H-NEW-WGNAT > W-DCP-WGNAT (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       14480-RANK-COIN-EXIT.
           EXIT.


       14485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       14485-REPLACE-TYPE1-EXIT.
           EXIT.


       14500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       14500-ADJ-CHRGS-EXIT.
           EXIT.


       14550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 14655-SET-BD-HCPCS-FLAG
                THRU 14655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.

             PERFORM 14680-SET-PTRADIO-LINE-FLAG
                THRU 14680-SET-PTRADIO-LINE-FL-EXIT.

             PERFORM 14681-SET-PTCA-LINE-FLAG
                THRU 14681-SET-PTCA-LINE-FL-EXIT.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).

             IF DEVCR-CLAIM-FLAG = 'Y'
                PERFORM 14550-DEVICE-CREDIT
                   THRU 14550-DEVICE-CREDIT-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR 'J1') THEN
                  PERFORM 14550-SCH-ADJ
                     THRU 14550-SCH-ADJ-EXIT
                  PERFORM 14560-CALC-BENE-DEDUCT
                     THRU 14560-CALC-BENE-DEDUCT-EXIT

                  IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                     PERFORM 14550-PHP-PMT-FOR-OUTL
                        THRU 14550-PHP-PMT-FOR-OUTL-EXIT
                  END-IF


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 14555-CALC-H-STANDARD
                      THRU 14555-CALC-H-STANDARD-EXIT
                   PERFORM 14560-CALC-BENE-DEDUCT
                      THRU 14560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 14550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) =
                    ' G' OR ' K' OR ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 14550-CALC-GJK
                         THRU 14550-CALC-GJK-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      IF PTRADIO-LINE-FLAG = 'Y' AND
                         H-NUCMED-TOT-OFFSET > 0 THEN
                         PERFORM 14550-PTRADIO-OFFSET
                            THRU 14550-PTRADIO-OFFSET-EXIT
                      END-IF

                      IF PTCA-LINE-FLAG = 'Y' AND
                         W-PTCA-DAY-MAX > 0 AND
                         W-CAPROC-MAX > 0 THEN
                         PERFORM 14550-PTCA-OFFSET
                            THRU 14550-PTCA-OFFSET-EXIT
                      END-IF

                      PERFORM 14560-CALC-BENE-DEDUCT
                         THRU 14560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 14550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 14550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 14550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).


             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' G' OR ' H' OR ' K' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       14550-CALC-STANDARD-EXIT.
           EXIT.

       14550-DEVICE-CREDIT.

           SEARCH ALL DEV-CR15
              AT END
                 GO TO 14550-DEVICE-CREDIT-EXIT
              WHEN DEV-APC15 (DEV-INDX15) = OPPS-APC (LN-SUB)
                 PERFORM 14550-DEVICE-COMPUTE
                    THRU 14550-DEVICE-COMPUTE-EXIT.

       14550-DEVICE-CREDIT-EXIT.
           EXIT.


       14550-DEVICE-COMPUTE.

           IF H-TOT-DEVCR-PYMTS > 0
              COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                      W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS
              COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                      L-DEVICE-CREDIT * H-LINE-DEVCR-PYMT-RATE
           ELSE
              MOVE 0 TO H-LINE-DEVCR-PYMT-RATE
              MOVE 0 TO H-LINE-DEVCR-AMT
           END-IF.

           IF DEV-CAP15 (DEV-INDX15) < H-LINE-DEVCR-AMT
              MOVE DEV-CAP15 (DEV-INDX15) TO H-LINE-DEVCR-AMT
           END-IF.
       14550-DEVICE-COMPUTE-EXIT.
           EXIT.


       14550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.


             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                 (NOT BILL-TYPE-14X))
      *          (BILL14X-FLAG = 'N'))

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR 'J1') AND
                 H-LINE-DEVCR-AMT > 0)
                 IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                    COMPUTE H-LITEM-PYMT ROUNDED =
                            H-LITEM-PYMT - H-LINE-DEVCR-AMT
                 ELSE
                    MOVE 0 TO H-LITEM-PYMT
                 END-IF
             END-IF.

       14550-SCH-ADJ-EXIT.
           EXIT.


       14550-PHP-PMT-FOR-OUTL.

             IF (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999')
              SEARCH ALL WAA-ENTRY
                AT END
                   GO TO 14550-PHP-PMT-FOR-OUTL-EXIT

                WHEN WAA-APC (WAA-INDX) = '00173'
                   MOVE WAA-PTR (WAA-INDX) TO W-SUB2
                   PERFORM 14550-PHP-APC-LOOKUP.
             PERFORM 14180-REDUCE-APC-PYMT
                THRU 14180-REDUCE-APC-PYMT-EXIT.

             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22'))
                     COMPUTE H-APC-PYMT ROUNDED =
                         (H-APC-PYMT * 1.071)
             END-IF.

             COMPUTE H-PHP-LITEM-PYMT-OUTL ROUNDED =
                       (((H-APC-PYMT * .60) *
                            W-WINX (W-LP-INDX)) +
                         (H-APC-PYMT * .40)) *
                       W-SRVC-UNITS (W-LP-INDX) *
                       W-DISC-RATE (W-LP-INDX).

       14550-PHP-PMT-FOR-OUTL-EXIT.
           EXIT.


       14550-PHP-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE ZEROS TO H-APC-PYMT

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 14550-PHP-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT.

       14550-PHP-APC-LOOKUP-EXIT.
           EXIT.


       14550-CALC-GJK.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 14550-SET-BLOOD-FRACTION
                     THRU 14550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 14550-ADJ-BLOOD-COST
                     THRU 14550-ADJ-BLOOD-COST-EXIT

                  PERFORM 14550-SCH-ADJ
                     THRU 14550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 14550-ADJ-PLATE-COST
                      THRU 14550-ADJ-PLATE-COST-EXIT

                   PERFORM 14550-SCH-ADJ
                      THRU 14550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 14550-SCH-ADJ
                      THRU 14550-SCH-ADJ-EXIT


                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K'
                      COMPUTE H-LITEM-PYMT ROUNDED =
                       W-APC-PYMT (W-LP-INDX) * W-SRVC-UNITS (W-LP-INDX)
                        * W-DISC-RATE (W-LP-INDX)
                   ELSE
                      IF OPPS-SRVC-IND (LN-SUB) = ' U'
                         PERFORM 14550-SCH-ADJ
                            THRU 14550-SCH-ADJ-EXIT
                      END-IF
                   END-IF
                END-IF
             END-IF
             END-IF.

       14550-CALC-GJK-EXIT.
           EXIT.


       14550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       14550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       14550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       14550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       14550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       14550-ADJ-PLATE-COST-EXIT.
           EXIT.


       14550-PTRADIO-OFFSET.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.
             IF H-PTRADIO-TOT-CHRGS > 0 THEN
                COMPUTE W-PTRADIO-CHRG-RATE ROUNDED =
                        H-SUB-CHRG / H-PTRADIO-TOT-CHRGS
             ELSE
                MOVE 0 TO W-PTRADIO-CHRG-RATE
             END-IF.

             COMPUTE W-PTRADIO-LINE-OFFSET ROUNDED =
                     H-NUCMED-TOT-OFFSET * W-PTRADIO-CHRG-RATE.

             COMPUTE H-LITEM-PYMT ROUNDED =
                     H-LITEM-PYMT - W-PTRADIO-LINE-OFFSET.

       14550-PTRADIO-OFFSET-EXIT.
           EXIT.


       14550-PTCA-OFFSET.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO W-CAPROC-SRVC-DATE.

             SET W-PTCA-DAY-INDX TO 1.

             SEARCH W-PTCA-DAY-ENTRY

                AT END
                   GO TO 14550-PTCA-OFFSET-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) =
                     W-CAPROC-SRVC-DATE

                     MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                     IF W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX) > 0
                        COMPUTE W-PTCA-CHRG-RATE ROUNDED =
                                H-SUB-CHRG /
                                W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX)
                     ELSE
                        MOVE 0 TO W-PTCA-CHRG-RATE
                     END-IF

                     COMPUTE W-PTCA-LINE-OFFSET ROUNDED =
                         W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) *
                         W-PTCA-CHRG-RATE

                     IF H-LITEM-PYMT >= W-PTCA-LINE-OFFSET
                        COMPUTE H-LITEM-PYMT ROUNDED =
                                H-LITEM-PYMT - W-PTCA-LINE-OFFSET
                     ELSE
                        MOVE 0 TO H-LITEM-PYMT
                     END-IF
             END-SEARCH.

       14550-PTCA-OFFSET-EXIT.
           EXIT.

       14555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

             COMPUTE T-LITEM-PYMT ROUNDED =
               (H-SUB-CHRG * L-PSF-OPCOST-RATIO).

              SET W-PTDO-HCPCS-INDX TO 1.
              SEARCH W-PTDO-HCPCS-ENTRY

                 AT END
                    CONTINUE

                 WHEN W-PTDO-HCPCS-HCPCS (W-PTDO-HCPCS-INDX) =
                        OPPS-HCPCS (LN-SUB) AND
                      W-PTDO-HCPCS-LNSUB (W-PTDO-HCPCS-INDX) =
                        LN-SUB
                      PERFORM 14556-CALC-PTDO-OFFSET
                         THRU 14556-CALC-PTDO-OFFSET-EXIT.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

             IF PTD-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' H'
                  PERFORM 14557-LOAD-PTD-LINE-PYMT
                     THRU 14557-LOAD-PTD-LINE-PYMT-EXIT
             END-IF.

       14555-CALC-H-STANDARD-EXIT.
             EXIT.


       14556-CALC-PTDO-OFFSET.

             SET W-PTDO-PROC-INDX TO 1.
             SEARCH W-PTDO-PROC-ENTRY

                AT END
                   GO TO 14556-CALC-PTDO-OFFSET-EXIT

                WHEN W-PTDO-PROC-APC (W-PTDO-PROC-INDX) =
                       W-PTDO-HCPCS-PROC-APC (W-PTDO-HCPCS-INDX) AND
                     W-PTDO-PROC-LNSUB (W-PTDO-PROC-INDX) =
                       W-PTDO-HCPCS-PROC-LNSUB (W-PTDO-HCPCS-INDX)

                   IF W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX) <=
                      W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX)
                      MOVE W-PTDO-PROC-UNITS (W-PTDO-PROC-INDX) TO
                           W-DOPROC-UNITS
                   ELSE
                      MOVE W-PTDO-PROC-TOT-DUNITS (W-PTDO-PROC-INDX) TO
                           W-DOPROC-UNITS
                   END-IF

                   IF W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX) > 0
                      COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                           W-PTDO-HCPCS-SUB-CHRG (W-PTDO-HCPCS-INDX) /
                           W-PTDO-PROC-TOT-DCHRGS (W-PTDO-PROC-INDX)
                   ELSE
                      GO TO 14556-CALC-PTDO-OFFSET-EXIT
                   END-IF

                   COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                           W-PTDO-CHRG-RATE *
                           W-DOPROC-UNITS *
                           W-PTDO-PROC-WA-OFFSET (W-PTDO-PROC-INDX)

                   IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
                      COMPUTE T-LITEM-PYMT ROUNDED =
                              T-LITEM-PYMT - W-PTDO-LINE-OFFSET
                   ELSE
                      MOVE 0 TO T-LITEM-PYMT
                   END-IF.


       14556-CALC-PTDO-OFFSET-EXIT.
           EXIT.


       14557-LOAD-PTD-LINE-PYMT.

             SET W-PTD-INDX TO 1.
             SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   GO TO 14557-LOAD-PTD-LINE-PYMT-EXIT

                WHEN  W-PTD-SUB (W-PTD-INDX) = LN-SUB
                      MOVE H-LITEM-PYMT TO W-PTD-LITEM-PYMT (W-PTD-INDX)

             END-SEARCH.

       14557-LOAD-PTD-LINE-PYMT-EXIT.
            EXIT.


       14560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9')
                GO TO 14560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       14560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       14600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' G' OR ' H' OR ' N' OR
                                          ' K') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4')
                   GO TO 14600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 14600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                             ' X' OR ' P' OR ' R' OR
                                             ' U' OR 'J1') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                            ' X' OR ' P' OR ' R' OR
                                            ' U' OR 'J1') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


      *    IF APC34-FLAG = 'Y' AND OPPS-APC (LN-SUB) = '0034'
      *       COMPUTE W-SUB-CHRG (W-LP-INDX) =
      *               W-SUB-CHRG (W-LP-INDX) +
      *               H-TOT-MH-CHRG
      *    END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           IF OPPS-SRVC-IND (LN-SUB) = ' P' AND
              ( (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999') )
              MOVE H-PHP-LITEM-PYMT-OUTL TO H-LITEM-PYMT-OUTL
           ELSE
              MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL
           END-IF.


           IF (PTD-FLAG = 'Y') AND
              (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR ' X'
               OR 'J1')

              PERFORM 14670-SET-PTD-PROC-FLAG
                 THRU 14670-SET-PTD-PROC-FLAG-EXIT

              IF PTD-PROC-FLAG = 'Y'

                 PERFORM 14610-PERFORM-SEARCH
                    THRU 14610-PERFORM-SEARCH-EXIT
                    VARYING W-PTD-PROC-SUB FROM 1 BY 1
                    UNTIL W-PTD-PROC-SUB > W-PTD-CNT
              END-IF
           END-IF.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT


               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 2775)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF

               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                       H-LITEM-OUTL-PYMT
               MOVE 0 TO H-LITEM-OUTL-PYMT.

       14600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       14610-PERFORM-SEARCH.

           MOVE 'N' TO W-END-OF-PTD-TBL.

           IF W-PTD-PROC-HCPCS (W-PTD-PROC-SUB) NOT = '     '
              SET W-PTD-INDX TO 1
              PERFORM 14611-SEARCH-PTD-HCPCS
                 THRU 14611-SEARCH-PTD-HCPCS-EXIT
                UNTIL W-END-OF-PTD-TBL = 'Y'
           END-IF.

       14610-PERFORM-SEARCH-EXIT.
           EXIT.


       14611-SEARCH-PTD-HCPCS.

           MOVE 'N' TO W-END-OF-PTD-TBL.

           SEARCH W-PTD-ENTRY VARYING W-PTD-INDX

                AT END
                   MOVE 'Y' TO W-END-OF-PTD-TBL
                   GO TO 14611-SEARCH-PTD-HCPCS-EXIT

                WHEN  W-PTD-HCPCS (W-PTD-INDX) =
                      W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)

                      MOVE 'N' TO W-END-OF-PTD-TBL

                      PERFORM 14612-UPDATE-PTD-PROC
                         THRU 14612-UPDATE-PTD-PROC-EXIT

                      SET W-PTD-INDX UP BY 1

             END-SEARCH.

             MOVE ZEROS TO H-PTD-UNIT-RATE
                           H-PTD-SUB-CHRG
                           H-PTD-LITEM-PYMT.

       14611-SEARCH-PTD-HCPCS-EXIT.
           EXIT.


       14612-UPDATE-PTD-PROC.

           IF W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX) NOT = 0
              COMPUTE H-PTD-UNIT-RATE ROUNDED =
                      OPPS-SRVC-UNITS (LN-SUB) /
                      W-PTD-TOTAL-PROC-UNITS (W-PTD-INDX)
           ELSE
              MOVE 0 TO H-PTD-UNIT-RATE
           END-IF.

           COMPUTE H-PTD-SUB-CHRG ROUNDED =
                   W-PTD-SUB-CHRG (W-PTD-INDX) *
                   H-PTD-UNIT-RATE.

           COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                   W-SUB-CHRG (W-LP-INDX) +
                   H-PTD-SUB-CHRG.

           COMPUTE H-PTD-LITEM-PYMT ROUNDED =
                   W-PTD-LITEM-PYMT (W-PTD-INDX) *
                   H-PTD-UNIT-RATE.

           COMPUTE H-LITEM-PYMT-OUTL ROUNDED =
                   H-LITEM-PYMT-OUTL +
                   H-PTD-LITEM-PYMT.


       14612-UPDATE-PTD-PROC-EXIT.
           EXIT.

       14655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9056' OR
                                    'P9021' OR
                                    'P9051' OR
                                    'P9016' OR
                                    'P9038' OR
                                    'P9010' OR
                                    'P9054' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9022' OR
                                    'P9057' OR
                                    'P9039'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       14655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.

       14665-SET-PTD-LINE-FLAG.

           MOVE 'N' TO PTD-LINE-FLAG.


           IF OPPS-LITEM-DOS (LN-SUB) >= 20101001

              IF (OPPS-LITEM-DOS (LN-SUB) >= 20111001 AND
                  OPPS-HCPCS (LN-SUB) = ('C1830' OR
                                         'C1840') ) OR

                 (OPPS-LITEM-DOS (LN-SUB) >= 20120101 AND
                  OPPS-HCPCS (LN-SUB) = ('C1840' OR
                                         'C1886') ) OR

                  (OPPS-LITEM-DOS (LN-SUB) >= 20131001 AND
                  OPPS-HCPCS (LN-SUB) = 'C1841') OR

                 (OPPS-LITEM-DOS (LN-SUB) >= 20150101 AND
                  OPPS-HCPCS (LN-SUB) = ('C1841' OR
                                         'C2624')) OR

                 (OPPS-LITEM-DOS (LN-SUB) >= 20150401 AND
                  OPPS-HCPCS (LN-SUB) = 'C2623') OR

                 (OPPS-LITEM-DOS (LN-SUB) >= 20150701 AND
                  OPPS-HCPCS (LN-SUB) = 'C2613')

                 MOVE 'Y' TO PTD-LINE-FLAG
              END-IF
           END-IF.

       14665-SET-PTD-LINE-FLAG-EXIT.
           EXIT.


       14670-SET-PTD-PROC-FLAG.

           MOVE 'N' TO PTD-PROC-FLAG.


           IF OPPS-LITEM-DOS (LN-SUB) >= 20101001

              MOVE 7 TO W-PTD-CNT

              PERFORM VARYING W-PTD-PROC-SUB FROM 1 BY 1
                UNTIL W-PTD-PROC-SUB > W-PTD-CNT
                   MOVE SPACES TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-PERFORM


              IF OPPS-LITEM-DOS (LN-SUB) >= 20111001 AND
                 OPPS-HCPCS (LN-SUB) = ('38220' OR
                                        '38221')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 1       TO W-PTD-PROC-SUB
                 MOVE 'C1830' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20120701 AND
                 OPPS-HCPCS (LN-SUB) = ('0308T')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 2       TO W-PTD-PROC-SUB
                 MOVE 'C1840' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20130101 AND
                 OPPS-HCPCS (LN-SUB) = ('31660' OR
                                        '31661')

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 3       TO W-PTD-PROC-SUB
                 MOVE 'C1886' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20131001 AND
                 OPPS-HCPCS (LN-SUB) = '0100T'

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 4       TO W-PTD-PROC-SUB
                 MOVE 'C1841' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20150101 AND
                 OPPS-HCPCS (LN-SUB) = 'C9741'

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 5       TO W-PTD-PROC-SUB
                 MOVE 'C2624' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20150401 AND
                 OPPS-HCPCS (LN-SUB) = ('37224' OR '37226' OR
                                        '37227')
                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 6       TO W-PTD-PROC-SUB
                 MOVE 'C2623' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF


              IF OPPS-LITEM-DOS (LN-SUB) >= 20150701 AND
                 OPPS-HCPCS (LN-SUB) = '32405'

                 MOVE 'Y'     TO PTD-PROC-FLAG
                 MOVE 7       TO W-PTD-PROC-SUB
                 MOVE 'C2613' TO W-PTD-PROC-HCPCS (W-PTD-PROC-SUB)
              END-IF

           END-IF.

       14670-SET-PTD-PROC-FLAG-EXIT.
           EXIT.


       14680-SET-PTRADIO-LINE-FLAG.

           MOVE 'N' TO PTRADIO-LINE-FLAG.

           SEARCH ALL PTRH-ENTRY
            AT END
             MOVE 'N' TO PTRADIO-LINE-FLAG

            WHEN PTRH-PTRADIO-HCPCS (PTRH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTRH-EFF-DATE (PTRH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTRH-TERM-DATE (PTRH-INDX) OR
                PTRH-TERM-DATE (PTRH-INDX) = 0) THEN
                MOVE 'Y' TO PTRADIO-LINE-FLAG
             END-IF.

       14680-SET-PTRADIO-LINE-FL-EXIT.
           EXIT.


       14681-SET-PTCA-LINE-FLAG.

           MOVE 'N' TO PTCA-LINE-FLAG.

           SEARCH ALL PTCH-ENTRY
            AT END
             MOVE 'N' TO PTCA-LINE-FLAG

            WHEN PTCH-PTCONTR-HCPCS (PTCH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTCH-EFF-DATE (PTCH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTCH-TERM-DATE (PTCH-INDX) OR
                PTCH-TERM-DATE (PTCH-INDX) = 0) THEN
                MOVE 'Y' TO PTCA-LINE-FLAG
             END-IF.

       14681-SET-PTCA-LINE-FL-EXIT.
           EXIT.


       14682-SET-PTDO-LINE-FLAG.

           MOVE 'N' TO PTDO-LINE-FLAG.
           SET PTDO-INDX TO 1.

           SEARCH PTDO-ENTRY
            AT END
             MOVE 'N' TO PTDO-LINE-FLAG

            WHEN PTDO-DEV-HCPCS (PTDO-INDX) = OPPS-HCPCS (LN-SUB) AND
                PTDO-EFF-DATE (PTDO-INDX) <= OPPS-LITEM-DOS (LN-SUB) AND
               (PTDO-TERM-DATE (PTDO-INDX) >= OPPS-LITEM-DOS (LN-SUB) OR
                PTDO-TERM-DATE (PTDO-INDX) = 0)
                MOVE 'Y' TO PTDO-LINE-FLAG.

       14682-SET-PTDO-LINE-FL-EXIT.
           EXIT.

       14800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 14810-PROCESS-TYPE1
                   THRU 14810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 14840-PROCESS-TYPE2
                   THRU 14840-PROCESS-TYPE2-EXIT.

       14800-ADJ-STV-REIM-EXIT.
           EXIT.


       14810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-WGNAT (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-WGNAT (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       14810-PROCESS-TYPE1-EXIT.
           EXIT.


       14840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       14840-PROCESS-TYPE2-EXIT.
           EXIT.


       14900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       14900-END-PRICE-RTN-EXIT.
           EXIT.


       15000-PROCESS-MAIN-NEW.

              PERFORM 15100-INIT
                 THRU 15100-INIT-EXIT.
              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              MOVE 0 TO W-PTCA-DAY-MAX.

              PERFORM 15125-INIT
                 THRU 15125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX
                        W-NUCMED-MAX W-CAPROC-MAX.

              PERFORM 15150-INIT
                 THRU 15150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

              IF W-NUCMED-MAX > 0
                 SET W-NUCMED-INDX TO 1
                 PERFORM UNTIL (W-NUCMED-INDX > W-NUCMED-MAX) OR
                               (W-NUCMED-INDX > H-PTRADIO-HCPCS-CNT)
                    COMPUTE H-NUCMED-TOT-OFFSET ROUNDED =
                            H-NUCMED-TOT-OFFSET +
                            W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX)
                    SET W-NUCMED-INDX UP BY 1
                 END-PERFORM
              END-IF.

              IF W-PTCA-DAY-MAX > 0 AND W-CAPROC-MAX > 0
                 SET W-PTCA-DAY-INDX TO 1
                 PERFORM UNTIL (W-PTCA-DAY-INDX > W-PTCA-DAY-MAX)
                    PERFORM 15396-TOTAL-DAY-PTCA-OFFS
                       THRU 15396-TOTAL-DAY-PTCA-OFFS-EXIT
                    SET W-PTCA-DAY-INDX UP BY 1
                 END-PERFORM
              END-IF.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 15400-CALCULATE
                 THRU 15400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 15600-ADJ-CHRG-OUTL
                 THRU 15600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX


                IF GJK-FLAG = 'Y'
                   PERFORM 15800-ADJ-STV-REIM
                      THRU 15800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 15900-END-PRICE-RTN
                 THRU 15900-END-PRICE-RTN-EXIT.

       15000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       15100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO PHP-APC-FLAG
                           GJK-FLAG
                           ST0-FLAG
                           N-FLAG
                           PHP-HCPCS-FLAG
                           MH-HCPCS-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           PTRADIO-CLAIM-FLAG
                           PTRADIO-LINE-FLAG
                           PTCA-CLAIM-FLAG
                           PTCA-LINE-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.

             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.
             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 15100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 15100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 15100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION15 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                      (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                       L-PSF-EFFDT <= W-CY-END-DATE)
                      MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                      MOVE L-PSF-SPEC-WGIDX TO H-WINX
                      MOVE 1288 TO H-IP-LIMIT
                      GO TO 15100-INIT-EXIT
                   ELSE
                      MOVE  52  TO A-CLM-RTN-CODE
                      GO TO 15100-INIT-EXIT.
             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 15100-INIT-EXIT.
             MOVE 1288 TO H-IP-LIMIT.


             SET W-FLOOR-LOOKUP TO TRUE.

             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

      *      MOVE L-PSF-PROV-ST TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '67' OR '74' OR '97'
      *         MOVE '45' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '68' OR '69'
      *         MOVE '10' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '70'
      *         MOVE '17' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '71' OR '95'
      *         MOVE '19' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '72'
      *         MOVE '36' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '73'
      *         MOVE '39' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '55' OR '75' OR '92'
      *         MOVE '05' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '76'
      *         MOVE '16' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '77'
      *         MOVE '24' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '78'
      *         MOVE '14' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '80'
      *         MOVE '21' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '81'
      *         MOVE '07' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '82'
      *         MOVE '22' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '83'
      *         MOVE '31' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '84'
      *         MOVE '40' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '85'
      *         MOVE '11' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '86'
      *         MOVE '34' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '87'
      *         MOVE '42' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '88'
      *         MOVE '44' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '89'
      *         MOVE '04' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '90'
      *         MOVE '37' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '91'
      *         MOVE '06' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '93'
      *         MOVE '38' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '94'
      *         MOVE '50' TO W-PSF-PROV-ST.
      *      IF W-PSF-PROV-ST = '96'
      *         MOVE '32' TO W-PSF-PROV-ST.
             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 15200-CALC-WAGEINDX
                THRU 15200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.
                PERFORM 15200-CALC-WAGEINDX
                   THRU 15200-CALC-WAGEINDX-EXIT.
       15100-INIT-EXIT.
           EXIT.


       15125-INIT.

             IF OPPS-APC (LN-SUB) = '5851' OR
                OPPS-APC (LN-SUB) = '5852' OR
                OPPS-APC (LN-SUB) = '5861' OR
                OPPS-APC (LN-SUB) = '5862'
                MOVE 'Y' TO PHP-APC-FLAG.

             PERFORM 15680-SET-PTRADIO-LINE-FLAG
                THRU 15680-SET-PTRADIO-LINE-FL-EXIT.

             IF PTRADIO-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTRADIO-CLAIM-FLAG
                ADD 1 TO H-PTRADIO-HCPCS-CNT
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                COMPUTE H-PTRADIO-TOT-CHRGS ROUNDED =
                        H-PTRADIO-TOT-CHRGS + H-SUB-CHRG
             END-IF.

             PERFORM 15681-SET-PTCA-LINE-FLAG
                THRU 15681-SET-PTCA-LINE-FL-EXIT.

             IF PTCA-LINE-FLAG = 'Y'
                MOVE 'Y' TO PTCA-CLAIM-FLAG
                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                PERFORM 15130-LOAD-PTCA-DAY-TABLE
                   THRU 15130-LOAD-PTCA-DAY-TABLE-EXIT
             END-IF.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       15125-INIT-EXIT.
           EXIT.


       15130-LOAD-PTCA-DAY-TABLE.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-PTCA-LIDOS.
             MOVE OPPS-SUB-CHRG (LN-SUB)  TO H-SUB-CHRG.

                PERFORM 15130-SEARCH-PTCA-LIDOS
                   THRU 15130-SEARCH-PTCA-LIDOS-EXIT.

       15130-LOAD-PTCA-DAY-TABLE-EXIT.
             EXIT.


       15130-SEARCH-PTCA-LIDOS.

             SET W-PTCA-DAY-INDX TO 1.
             SEARCH W-PTCA-DAY-ENTRY VARYING W-PTCA-DAY-INDX

                AT END
                   PERFORM 15130-ADD-ENTRY
                      THRU 15130-ADD-ENTRY-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) = H-PTCA-LIDOS
                   PERFORM 15130-UPDATE-ENTRY
                      THRU 15130-UPDATE-ENTRY-EXIT.

       15130-SEARCH-PTCA-LIDOS-EXIT.
             EXIT.


       15130-ADD-ENTRY.

             ADD 1 TO W-PTCA-DAY-MAX.

             SET W-PTCA-DAY-INDX TO W-PTCA-DAY-MAX.
             INITIALIZE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).

             PERFORM 15130-STAGE-PTCA-DAY-ENTRY
                THRU 15130-STAGE-PTCA-DAY-ENTRY-EXT
                  UNTIL W-PTCA-DAY-INDX = 1 OR
                     H-PTCA-LIDOS NOT <
                       W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX - 1).

             MOVE H-PTCA-LIDOS TO W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX).
             MOVE 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             MOVE H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       15130-ADD-ENTRY-EXIT.
           EXIT.


       15130-UPDATE-ENTRY.

             ADD 1 TO W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX).
             ADD H-SUB-CHRG TO W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX).

       15130-UPDATE-ENTRY-EXIT.
           EXIT.


       15130-STAGE-PTCA-DAY-ENTRY.

             MOVE W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX - 1) TO
                  W-PTCA-DAY-ENTRY (W-PTCA-DAY-INDX).
             SET W-PTCA-DAY-INDX DOWN BY 1.

       15130-STAGE-PTCA-DAY-ENTRY-EXT.
             EXIT.


       15150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).

             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 15250-CALC-DISCOUNT
                THRU 15250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 15150-INIT-EXIT.

             IF PTRADIO-CLAIM-FLAG = 'Y'
                PERFORM 15165-PROCESS-NUCLEAR-MED
                   THRU 15165-PROCESS-NUCLEAR-MED-EXIT.


             IF PTCA-CLAIM-FLAG = 'Y'
                PERFORM 15168-PROCESS-PTCA-PROC
                   THRU 15168-PROCESS-PTCA-PROC-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PHP-HCPCS-FLAG  MH-HCPCS-FLAG
                         PKG-BLD-DED-LINE-FLAG.


             SEARCH ALL PHP-ENTRY14
                AT END
                   MOVE 'N' TO PHP-HCPCS-FLAG
                WHEN PHP-HCPCS14 (PHP-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO PHP-HCPCS-FLAG.


             SEARCH ALL MH-ENTRY14
                AT END
                   MOVE 'N' TO MH-HCPCS-FLAG
                WHEN MH-HCPCS14 (MH-INDX14) = OPPS-HCPCS (LN-SUB)
                   MOVE 'Y' TO MH-HCPCS-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 15150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' L' OR ' W' OR ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 15150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF ( OPPS-LITEM-DR-FLAG (LN-SUB) = '0' OR

                        OPPS-LITEM-DR-FLAG (LN-SUB) = '1' AND

                            ( PHP-HCPCS-FLAG = 'Y' OR
                              MH-HCPCS-FLAG  = 'Y' ) ) OR

                      ( OPPS-LITEM-ACT-FLAG (LN-SUB) = '1' )


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR

                            ( (PHP-APC-FLAG = 'Y') AND

                                ( (OPPS-SRVC-IND (LN-SUB) = ' P') OR

                                  (PHP-HCPCS-FLAG = 'Y') ) )


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 15170-COMPOSITES
                         THRU 15170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 15150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 15150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 15175-APC-LOOKUP

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2016
                      END-IF

                      PERFORM 15180-REDUCE-APC-PYMT
                         THRU 15180-REDUCE-APC-PYMT-EXIT


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 15150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 15150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 15150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 15150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 15150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 15150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 15300-COIN-DEDUCT
                   THRU 15300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W16BD-INDX TO 1
                SEARCH W16BD-ENTRY VARYING W16BD-INDX
                   AT END
                      GO TO 15150-INIT-EXIT
                   WHEN W-2016-BLOOD-HCPCS (W16BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2016-BLOOD-RANK (W16BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 15375-BLOOD-DEDUCT
                        THRU 15375-BLOOD-DEDUCT-EXIT
                    END-IF.

       15150-INIT-EXIT.
           EXIT.


       15165-PROCESS-NUCLEAR-MED.

             MOVE OPPS-GRP (LN-SUB)        TO W-NUCMED-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-NUCMED-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-LINE-SRVC-DATE.

             SET PTRO-INDX TO 1.
             SEARCH PTRO-ENTRY
              AT END
                 GO TO 15165-PROCESS-NUCLEAR-MED-EXIT

              WHEN PTRO-NUCMED-APC (PTRO-INDX) = W-NUCMED-LINE-APC AND
                   PTRO-EFF-YEAR (PTRO-INDX) = W-LINE-SRVC-YEAR
                     MOVE PTRO-OFFSET-AMT (PTRO-INDX) TO W-NUCMED-OFFSET
                     COMPUTE W-NUCMED-WA-OFFSET ROUNDED =
                             W-NUCMED-OFFSET * (.6 * A-WINX + .4)
                     PERFORM 15166-LOAD-NUCMED-TABLE
                        THRU 15166-LOAD-NUCMED-TABLE-EXIT
                        VARYING W-NUCMED-SUB FROM 1 BY 1
                        UNTIL W-NUCMED-SUB > W-NUCMED-UNIT-CNT.

       15165-PROCESS-NUCLEAR-MED-EXIT.
           EXIT.


       15166-LOAD-NUCMED-TABLE.

             ADD 1 TO W-NUCMED-MAX.

             SET W-NUCMED-INDX TO W-NUCMED-MAX.
             INITIALIZE W-NUCMED-APC-ENTRY (W-NUCMED-INDX).

             PERFORM 15167-STAGE-NUCMED-ENTRY
                THRU 15167-STAGE-NUCMED-ENTRY-EXIT
                  UNTIL W-NUCMED-INDX = 1 OR
                     W-NUCMED-WA-OFFSET NOT >
                        W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX - 1)

             MOVE W-NUCMED-LINE-APC TO W-NUCMED-APC (W-NUCMED-INDX).
             MOVE W-NUCMED-WA-OFFSET TO
                  W-NUCMED-WAGE-ADJ-OFFSET (W-NUCMED-INDX).

       15166-LOAD-NUCMED-TABLE-EXIT.
             EXIT.


       15167-STAGE-NUCMED-ENTRY.

             MOVE W-NUCMED-APC-ENTRY (W-NUCMED-INDX - 1) TO
                  W-NUCMED-APC-ENTRY (W-NUCMED-INDX).
             SET W-NUCMED-INDX DOWN BY 1.

       15167-STAGE-NUCMED-ENTRY-EXIT.
             EXIT.


       15168-PROCESS-PTCA-PROC.

             MOVE OPPS-GRP (LN-SUB)        TO W-CAPROC-LINE-APC.
             MOVE OPPS-SRVC-UNITS (LN-SUB) TO W-CAPROC-UNIT-CNT.
             MOVE OPPS-LITEM-DOS (LN-SUB)  TO W-CAPROC-SRVC-DATE.

             SET PTCO-INDX TO 1.
             SEARCH PTCO-ENTRY
              AT END
                 GO TO 15168-PROCESS-PTCA-PROC-EXIT

              WHEN PTCO-CONTR-APC (PTCO-INDX) = W-CAPROC-LINE-APC AND
                   PTCO-EFF-YEAR (PTCO-INDX) = W-CAPROC-SRVC-YEAR
                     MOVE PTCO-OFFSET-AMT (PTCO-INDX) TO W-CAPROC-OFFSET
                     COMPUTE W-CAPROC-WA-OFFSET ROUNDED =
                             W-CAPROC-OFFSET * (.6 * H-WINX + .4)
                     PERFORM 15168-LOAD-PTCA-PROC-TABLE
                        THRU 15168-LOAD-PTCA-PROC-TABLE-EXT
                        VARYING W-CAPROC-SUB FROM 1 BY 1
                        UNTIL W-CAPROC-SUB > W-CAPROC-UNIT-CNT.

       15168-PROCESS-PTCA-PROC-EXIT.
           EXIT.


       15168-LOAD-PTCA-PROC-TABLE.

             ADD 1 TO W-CAPROC-MAX.

             SET W-CAPROC-INDX TO W-CAPROC-MAX.
             INITIALIZE W-CAPROC-APC-ENTRY (W-CAPROC-INDX).

             PERFORM 15168-STAGE-PTCA-PROC-ENTRY
                THRU 15168-STAGE-PTCA-PROC-ENTRY-EX
                  UNTIL W-CAPROC-INDX = 1 OR
                     W-CAPROC-KEY NOT >
                        W-CAPROC-TBL-KEY (W-CAPROC-INDX - 1)

             MOVE W-CAPROC-LINE-APC TO W-CAPROC-APC (W-CAPROC-INDX).
             MOVE W-CAPROC-KEY TO W-CAPROC-TBL-KEY (W-CAPROC-INDX).

       15168-LOAD-PTCA-PROC-TABLE-EXT.
             EXIT.


       15168-STAGE-PTCA-PROC-ENTRY.

             MOVE W-CAPROC-APC-ENTRY (W-CAPROC-INDX - 1) TO
                  W-CAPROC-APC-ENTRY (W-CAPROC-INDX).
             SET W-CAPROC-INDX DOWN BY 1.

       15168-STAGE-PTCA-PROC-ENTRY-EX.
             EXIT.


       15170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 15171-SEARCH-CAF
                   THRU 15171-SEARCH-CAF-EXIT.

       15170-COMPOSITES-EXIT.
             EXIT.


       15171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 15172-ADD-ENTRY
                      THRU 15172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 15173-UPDATE-ENTRY
                      THRU 15173-UPDATE-ENTRY-EXIT.

       15171-SEARCH-CAF-EXIT.
             EXIT.


       15172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 15174-STAGE-CMP-ENTRY
                THRU 15174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       15172-ADD-ENTRY-EXIT.
           EXIT.


       15173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       15173-UPDATE-ENTRY-EXIT.
           EXIT.


       15174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       15174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       15175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 15175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       15175-APC-LOOKUP-EXIT.
           EXIT.


       15180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       15180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       15200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 15200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 15210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       15200-CALC-WAGEINDX-EXIT.
           EXIT.


       15210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )

                IF L-PSF-SPEC-PYMT-IND = 'Y' AND W-WINX-LOOKUP THEN
                   IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                      MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                   END-IF
                ELSE
                   IF (WCW-WINX1 (W-SUB3) > H-WINX OR W-FLOOR-LOOKUP)
                      MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                   END-IF
                END-IF


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 15210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       15210-WAGE-LOOKUP-EXIT.
           EXIT.


       15250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 15250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       15250-CALC-DISCOUNT-EXIT.
           EXIT.


       15300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 15350-STAGE-ENTRY
                THRU 15350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       15300-COIN-DEDUCT-EXIT.
           EXIT.


       15350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       15350-STAGE-ENTRY-EXIT.
           EXIT.


       15375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 15385-STAGE-ENTRY
                THRU 15385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       15375-BLOOD-DEDUCT-EXIT.
           EXIT.


       15385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       15385-STAGE-ENTRY-EXIT.
           EXIT.


       15396-TOTAL-DAY-PTCA-OFFS.

             MOVE W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX)
               TO W-CAPROC-SRVC-DATE.

             SET W-CAPROC-INDX TO 1.

             MOVE 1 TO W-CAPROC-UNIT-CNT.

             SEARCH W-CAPROC-APC-ENTRY

                AT END
                   GO TO 15396-TOTAL-DAY-PTCA-OFFS-EXIT

                WHEN W-CAPROC-LIDOS (W-CAPROC-INDX) = W-CAPROC-SRVC-DATE
                     PERFORM UNTIL
                        (W-CAPROC-INDX > W-CAPROC-MAX) OR
                        (W-CAPROC-UNIT-CNT >
                           W-PTCA-DAY-HCPCS-CNT (W-PTCA-DAY-INDX)) OR
                        (W-CAPROC-LIDOS (W-CAPROC-INDX) NOT =
                           W-CAPROC-SRVC-DATE)

                        COMPUTE W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX)
                          ROUNDED =
                             W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) +
                             W-CAPROC-WAGE-ADJ-OFFSET (W-CAPROC-INDX)

                        SET W-CAPROC-INDX UP BY 1
                        ADD 1 TO W-CAPROC-UNIT-CNT
                     END-PERFORM
             END-SEARCH.

       15396-TOTAL-DAY-PTCA-OFFS-EXIT.
           EXIT.


       15400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 15400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 15550-CALC-STANDARD
                   THRU 15550-CALC-STANDARD-EXIT
             ELSE
                GO TO 15400-CALCULATE-EXIT.

             IF (A-RETURN-CODE (LN-SUB) <  30) AND
                NOT PKG-BLD-DED-LINE
                PERFORM 15450-ADJ-PROC-COIN
                   THRU 15450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 15500-ADJ-CHRGS
                THRU 15500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       15400-CALCULATE-EXIT.
           EXIT.


       15450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 15455-SEARCH-KEY
                   THRU 15455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO GJK-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 15455-SEARCH-KEY
                      THRU 15455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 15475-STAGE-DCP-ENTRY
                      THRU 15475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       15450-ADJ-PROC-COIN-EXIT.
           EXIT.


       15455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 15460-ADD-ENTRY
                      THRU 15460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 15465-UPDATE-ENTRY
                      THRU 15465-UPDATE-ENTRY-EXIT.

       15455-SEARCH-KEY-EXIT.
           EXIT.


       15460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 15475-STAGE-DCP-ENTRY
                THRU 15475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       15460-ADD-ENTRY-EXIT.
           EXIT.


       15465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K' OR ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 15485-REPLACE-TYPE1
                     THRU 15485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 15480-RANK-COIN
                     THRU 15480-RANK-COIN-EXIT.

       15465-UPDATE-ENTRY-EXIT.
           EXIT.


       15475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       15475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       15480-RANK-COIN.

             IF H-NEW-WGNAT > W-DCP-WGNAT (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       15480-RANK-COIN-EXIT.
           EXIT.


       15485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       15485-REPLACE-TYPE1-EXIT.
           EXIT.


       15500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       15500-ADJ-CHRGS-EXIT.
           EXIT.


       15550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 15655-SET-BD-HCPCS-FLAG
                THRU 15655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.

             PERFORM 15680-SET-PTRADIO-LINE-FLAG
                THRU 15680-SET-PTRADIO-LINE-FL-EXIT.

             PERFORM 15681-SET-PTCA-LINE-FLAG
                THRU 15681-SET-PTCA-LINE-FL-EXIT.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 15550-DEVICE-CREDIT
                   THRU 15550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 15550-TERM-PROC-DEV-OFF
                   THRU 15550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 15550-SCH-ADJ
                     THRU 15550-SCH-ADJ-EXIT
                  PERFORM 15560-CALC-BENE-DEDUCT
                     THRU 15560-CALC-BENE-DEDUCT-EXIT

                  IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                     PERFORM 15550-PHP-PMT-FOR-OUTL
                        THRU 15550-PHP-PMT-FOR-OUTL-EXIT
                  END-IF


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 15555-CALC-H-STANDARD
                      THRU 15555-CALC-H-STANDARD-EXIT
                   PERFORM 15560-CALC-BENE-DEDUCT
                      THRU 15560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 15550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) =
                    ' G' OR ' K' OR ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 15550-CALC-GJK
                         THRU 15550-CALC-GJK-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      IF PTRADIO-LINE-FLAG = 'Y' AND
                         H-NUCMED-TOT-OFFSET > 0 THEN
                         PERFORM 15550-PTRADIO-OFFSET
                            THRU 15550-PTRADIO-OFFSET-EXIT
                      END-IF

                      IF PTCA-LINE-FLAG = 'Y' AND
                         W-PTCA-DAY-MAX > 0 AND
                         W-CAPROC-MAX > 0 THEN
                         PERFORM 15550-PTCA-OFFSET
                            THRU 15550-PTCA-OFFSET-EXIT
                      END-IF

                      PERFORM 15560-CALC-BENE-DEDUCT
                         THRU 15560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 15550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 15550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 15550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).


             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' G' OR ' H' OR ' K' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       15550-CALC-STANDARD-EXIT.
           EXIT.


       15550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       15550-DEVICE-CREDIT-EXIT.
           EXIT.


       15550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       15550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       15550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.


             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                 (NOT BILL-TYPE-14X))

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       15550-SCH-ADJ-EXIT.
           EXIT.


       15550-PHP-PMT-FOR-OUTL.

             IF (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999')
              SEARCH ALL WAA-ENTRY
                AT END
                   GO TO 15550-PHP-PMT-FOR-OUTL-EXIT

                WHEN WAA-APC (WAA-INDX) = '05852'
                   MOVE WAA-PTR (WAA-INDX) TO W-SUB2
                   PERFORM 15550-PHP-APC-LOOKUP.
             PERFORM 15180-REDUCE-APC-PYMT
                THRU 15180-REDUCE-APC-PYMT-EXIT.

             IF ((RURAL-GEO OR RURAL-WI) AND
                 (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22'))
                     COMPUTE H-APC-PYMT ROUNDED =
                         (H-APC-PYMT * 1.071)
             END-IF.

             COMPUTE H-PHP-LITEM-PYMT-OUTL ROUNDED =
                       (((H-APC-PYMT * .60) *
                            W-WINX (W-LP-INDX)) +
                         (H-APC-PYMT * .40)) *
                       W-SRVC-UNITS (W-LP-INDX) *
                       W-DISC-RATE (W-LP-INDX).

       15550-PHP-PMT-FOR-OUTL-EXIT.
           EXIT.


       15550-PHP-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE ZEROS TO H-APC-PYMT

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 15550-PHP-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT.

       15550-PHP-APC-LOOKUP-EXIT.
           EXIT.


       15550-CALC-GJK.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 15550-SET-BLOOD-FRACTION
                     THRU 15550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 15550-ADJ-BLOOD-COST
                     THRU 15550-ADJ-BLOOD-COST-EXIT

                  PERFORM 15550-SCH-ADJ
                     THRU 15550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 15550-ADJ-PLATE-COST
                      THRU 15550-ADJ-PLATE-COST-EXIT

                   PERFORM 15550-SCH-ADJ
                      THRU 15550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 15550-SCH-ADJ
                      THRU 15550-SCH-ADJ-EXIT


                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' G' OR ' K'
                      COMPUTE H-LITEM-PYMT ROUNDED =
                       W-APC-PYMT (W-LP-INDX) * W-SRVC-UNITS (W-LP-INDX)
                        * W-DISC-RATE (W-LP-INDX)
                   ELSE
                      IF OPPS-SRVC-IND (LN-SUB) = ' U'
                         PERFORM 15550-SCH-ADJ
                            THRU 15550-SCH-ADJ-EXIT
                      END-IF
                   END-IF
                END-IF
             END-IF
             END-IF.

       15550-CALC-GJK-EXIT.
           EXIT.


       15550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       15550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       15550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       15550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       15550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       15550-ADJ-PLATE-COST-EXIT.
           EXIT.


       15550-PTRADIO-OFFSET.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.
             IF H-PTRADIO-TOT-CHRGS > 0 THEN
                COMPUTE W-PTRADIO-CHRG-RATE ROUNDED =
                        H-SUB-CHRG / H-PTRADIO-TOT-CHRGS
             ELSE
                MOVE 0 TO W-PTRADIO-CHRG-RATE
             END-IF.

             COMPUTE W-PTRADIO-LINE-OFFSET ROUNDED =
                     H-NUCMED-TOT-OFFSET * W-PTRADIO-CHRG-RATE.

             COMPUTE H-LITEM-PYMT ROUNDED =
                     H-LITEM-PYMT - W-PTRADIO-LINE-OFFSET.

       15550-PTRADIO-OFFSET-EXIT.
           EXIT.


       15550-PTCA-OFFSET.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO W-CAPROC-SRVC-DATE.

             SET W-PTCA-DAY-INDX TO 1.

             SEARCH W-PTCA-DAY-ENTRY

                AT END
                   GO TO 15550-PTCA-OFFSET-EXIT

                WHEN W-PTCA-DAY-LIDOS (W-PTCA-DAY-INDX) =
                     W-CAPROC-SRVC-DATE

                     MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG
                     IF W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX) > 0
                        COMPUTE W-PTCA-CHRG-RATE ROUNDED =
                                H-SUB-CHRG /
                                W-PTCA-DAY-TOT-CHRGS (W-PTCA-DAY-INDX)
                     ELSE
                        MOVE 0 TO W-PTCA-CHRG-RATE
                     END-IF

                     COMPUTE W-PTCA-LINE-OFFSET ROUNDED =
                         W-PTCA-DAY-TOT-OFFSET (W-PTCA-DAY-INDX) *
                         W-PTCA-CHRG-RATE

                     IF H-LITEM-PYMT >= W-PTCA-LINE-OFFSET
                        COMPUTE H-LITEM-PYMT ROUNDED =
                                H-LITEM-PYMT - W-PTCA-LINE-OFFSET
                     ELSE
                        MOVE 0 TO H-LITEM-PYMT
                     END-IF
             END-SEARCH.

       15550-PTCA-OFFSET-EXIT.
           EXIT.


       15555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

             COMPUTE T-LITEM-PYMT ROUNDED =
               (H-SUB-CHRG * L-PSF-OPCOST-RATIO).

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 15556-CALC-PTD-OFFSET
                    THRU 15556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       15555-CALC-H-STANDARD-EXIT.
             EXIT.


       15556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 15556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       15556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       15560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9')
                GO TO 15560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       15560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       15600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' G' OR ' H' OR ' N' OR
                                          ' K') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4')
                   GO TO 15600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 15600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           IF OPPS-SRVC-IND (LN-SUB) = ' P' AND
              ( (L-PSF-PROV-3456 >= '1400' AND
                 L-PSF-PROV-3456 <= '1499') OR
                (L-PSF-PROV-3456 >= '4600' AND
                 L-PSF-PROV-3456 <= '4799') OR
                (L-PSF-PROV-3456 >= '4900' AND
                 L-PSF-PROV-3456 <= '4999') )
              MOVE H-PHP-LITEM-PYMT-OUTL TO H-LITEM-PYMT-OUTL
           ELSE
              MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL
           END-IF.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT


               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 3250)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF

               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                       H-LITEM-OUTL-PYMT
               MOVE 0 TO H-LITEM-OUTL-PYMT.

       15600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       15655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9056' OR
                                    'P9021' OR
                                    'P9016' OR
                                    'P9051' OR
                                    'P9057' OR
                                    'P9038' OR
                                    'P9010' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9022' OR
                                    'P9054' OR
                                    'P9039'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       15655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       15680-SET-PTRADIO-LINE-FLAG.

           MOVE 'N' TO PTRADIO-LINE-FLAG.

           SEARCH ALL PTRH-ENTRY
            AT END
             MOVE 'N' TO PTRADIO-LINE-FLAG

            WHEN PTRH-PTRADIO-HCPCS (PTRH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTRH-EFF-DATE (PTRH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTRH-TERM-DATE (PTRH-INDX) OR
                PTRH-TERM-DATE (PTRH-INDX) = 0) THEN
                MOVE 'Y' TO PTRADIO-LINE-FLAG
             END-IF.

       15680-SET-PTRADIO-LINE-FL-EXIT.
           EXIT.


       15681-SET-PTCA-LINE-FLAG.

           MOVE 'N' TO PTCA-LINE-FLAG.

           SEARCH ALL PTCH-ENTRY
            AT END
             MOVE 'N' TO PTCA-LINE-FLAG

            WHEN PTCH-PTCONTR-HCPCS (PTCH-INDX) = OPPS-HCPCS (LN-SUB)
             IF OPPS-LITEM-DOS (LN-SUB) >= PTCH-EFF-DATE (PTCH-INDX) AND
               (OPPS-LITEM-DOS (LN-SUB) <= PTCH-TERM-DATE (PTCH-INDX) OR
                PTCH-TERM-DATE (PTCH-INDX) = 0) THEN
                MOVE 'Y' TO PTCA-LINE-FLAG
             END-IF.

       15681-SET-PTCA-LINE-FL-EXIT.
           EXIT.


       15800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 15810-PROCESS-TYPE1
                   THRU 15810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 15840-PROCESS-TYPE2
                   THRU 15840-PROCESS-TYPE2-EXIT.

       15800-ADJ-STV-REIM-EXIT.
           EXIT.


       15810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-WGNAT (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-WGNAT (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       15810-PROCESS-TYPE1-EXIT.
           EXIT.


       15840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       15840-PROCESS-TYPE2-EXIT.
           EXIT.


       15900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       15900-END-PRICE-RTN-EXIT.
           EXIT.


       16000-PROCESS-MAIN-NEW.

              PERFORM 16100-INIT
                 THRU 16100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              PERFORM 16125-INIT
                 THRU 16125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX.

              PERFORM 16150-INIT
                 THRU 16150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 16400-CALCULATE
                 THRU 16400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 16600-ADJ-CHRG-OUTL
                 THRU 16600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.
              PERFORM 16610-CMHC-OUTL-CAP
                 THRU 16610-CMHC-OUTL-CAP-EXIT.

                IF BLOOD-FLAG = 'Y'
                   PERFORM 16800-ADJ-STV-REIM
                      THRU 16800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 16900-END-PRICE-RTN
                 THRU 16900-END-PRICE-RTN-EXIT.

       16000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       16100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO BLOOD-FLAG
                           ST0-FLAG
                           N-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.

             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 16100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 16100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 16100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION16 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                      (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                       L-PSF-EFFDT <= W-CY-END-DATE)
                      MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                      MOVE L-PSF-SPEC-WGIDX TO H-WINX
                      MOVE 1316 TO H-IP-LIMIT
                      GO TO 16100-INIT-EXIT
                   ELSE
                      MOVE  52  TO A-CLM-RTN-CODE
                      GO TO 16100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 16100-INIT-EXIT.

             MOVE 1316 TO H-IP-LIMIT.


             SET W-FLOOR-LOOKUP TO TRUE.

             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 16200-CALC-WAGEINDX
                THRU 16200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.

                PERFORM 16200-CALC-WAGEINDX
                   THRU 16200-CALC-WAGEINDX-EXIT.


       16100-INIT-EXIT.
           EXIT.


       16125-INIT.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       16125-INIT-EXIT.
           EXIT.


       16150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 16250-CALC-DISCOUNT
                THRU 16250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 16150-INIT-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PKG-BLD-DED-LINE-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 16150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' K' OR ' L' OR ' W' OR
                ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 16150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF  OPPS-LITEM-DR-FLAG (LN-SUB) = ('0' OR '3') OR

                       OPPS-LITEM-ACT-FLAG (LN-SUB) = '1'


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20' OR '21'
                             OR '23'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '9')


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 16170-COMPOSITES
                         THRU 16170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 16150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 16150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 16175-APC-LOOKUP

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PFS-REDUCT-2017
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-MIN-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         COMPUTE H-NAT-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         MOVE    PFS-REIM-RATE TO H-PPCT
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2017
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('21' OR '23')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-FILM-REDUCT-2017
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8'
                         PERFORM 16180-REDUCE-APC-PYMT
                            THRU 16180-REDUCE-APC-PYMT-EXIT
                      END-IF


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 16150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 16150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 16150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 16150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 16150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 16150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 16300-COIN-DEDUCT
                   THRU 16300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W17BD-INDX TO 1
                SEARCH W17BD-ENTRY VARYING W17BD-INDX
                   AT END
                      GO TO 16150-INIT-EXIT
                   WHEN W-2017-BLOOD-HCPCS (W17BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2017-BLOOD-RANK (W17BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 16375-BLOOD-DEDUCT
                        THRU 16375-BLOOD-DEDUCT-EXIT
                    END-IF.

       16150-INIT-EXIT.
           EXIT.


       16170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 16171-SEARCH-CAF
                   THRU 16171-SEARCH-CAF-EXIT.

       16170-COMPOSITES-EXIT.
             EXIT.


       16171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 16172-ADD-ENTRY
                      THRU 16172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 16173-UPDATE-ENTRY
                      THRU 16173-UPDATE-ENTRY-EXIT.

       16171-SEARCH-CAF-EXIT.
             EXIT.


       16172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 16174-STAGE-CMP-ENTRY
                THRU 16174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       16172-ADD-ENTRY-EXIT.
           EXIT.


       16173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       16173-UPDATE-ENTRY-EXIT.
           EXIT.


       16174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       16174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       16175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 16175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       16175-APC-LOOKUP-EXIT.
           EXIT.


       16180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01906'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01906'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       16180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       16200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 16200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 16210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       16200-CALC-WAGEINDX-EXIT.
           EXIT.


       16210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )

                IF L-PSF-SPEC-PYMT-IND = 'Y' AND W-WINX-LOOKUP THEN
                   IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                      MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                   END-IF
                ELSE
                   IF (WCW-WINX1 (W-SUB3) > H-WINX OR W-FLOOR-LOOKUP)
                      MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                   END-IF
                END-IF


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 16210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       16210-WAGE-LOOKUP-EXIT.
           EXIT.


       16250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 16250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       16250-CALC-DISCOUNT-EXIT.
           EXIT.


       16300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 16350-STAGE-ENTRY
                THRU 16350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       16300-COIN-DEDUCT-EXIT.
           EXIT.


       16350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       16350-STAGE-ENTRY-EXIT.
           EXIT.


       16375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 16385-STAGE-ENTRY
                THRU 16385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       16375-BLOOD-DEDUCT-EXIT.
           EXIT.


       16385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       16385-STAGE-ENTRY-EXIT.
           EXIT.


       16400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 16400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 16550-CALC-STANDARD
                   THRU 16550-CALC-STANDARD-EXIT
             ELSE
                GO TO 16400-CALCULATE-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30 AND
                NOT PKG-BLD-DED-LINE AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                PERFORM 16450-ADJ-PROC-COIN
                   THRU 16450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 16500-ADJ-CHRGS
                THRU 16500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       16400-CALCULATE-EXIT.
           EXIT.


       16450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 16455-SEARCH-KEY
                   THRU 16455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO BLOOD-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 16455-SEARCH-KEY
                      THRU 16455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 16475-STAGE-DCP-ENTRY
                      THRU 16475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       16450-ADJ-PROC-COIN-EXIT.
           EXIT.


       16455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 16460-ADD-ENTRY
                      THRU 16460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 16465-UPDATE-ENTRY
                      THRU 16465-UPDATE-ENTRY-EXIT.

       16455-SEARCH-KEY-EXIT.
           EXIT.


       16460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 16475-STAGE-DCP-ENTRY
                THRU 16475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       16460-ADD-ENTRY-EXIT.
           EXIT.


       16465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 16485-REPLACE-TYPE1
                     THRU 16485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 16480-RANK-COIN
                     THRU 16480-RANK-COIN-EXIT.

       16465-UPDATE-ENTRY-EXIT.
           EXIT.


       16475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       16475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       16480-RANK-COIN.

             IF H-NEW-WGNAT > W-DCP-WGNAT (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       16480-RANK-COIN-EXIT.
           EXIT.


       16485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       16485-REPLACE-TYPE1-EXIT.
           EXIT.


       16500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       16500-ADJ-CHRGS-EXIT.
           EXIT.


       16550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 16655-SET-BD-HCPCS-FLAG
                THRU 16655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 16550-DEVICE-CREDIT
                   THRU 16550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 16550-TERM-PROC-DEV-OFF
                   THRU 16550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 16550-SCH-ADJ
                     THRU 16550-SCH-ADJ-EXIT
                  PERFORM 16560-CALC-BENE-DEDUCT
                     THRU 16560-CALC-BENE-DEDUCT-EXIT


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 16555-CALC-H-STANDARD
                      THRU 16555-CALC-H-STANDARD-EXIT
                   PERFORM 16560-CALC-BENE-DEDUCT
                      THRU 16560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 16550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 16550-CALC-RU
                         THRU 16550-CALC-RU-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      PERFORM 16560-CALC-BENE-DEDUCT
                         THRU 16560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 16550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 16550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10' OR '23')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 16550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).


             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.

             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                COMPUTE H-MIN-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                COMPUTE H-MAX-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                MOVE 0  TO H-RED-COIN

                GO TO 16550-CALC-STANDARD-EXIT
             END-IF.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' H' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       16550-CALC-STANDARD-EXIT.
           EXIT.


       16550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       16550-DEVICE-CREDIT-EXIT.
           EXIT.


       16550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       16550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       16550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.


             IF (RURAL-GEO OR RURAL-WI) AND
                (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                (NOT BILL-TYPE-14X) AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8')

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       16550-SCH-ADJ-EXIT.
           EXIT.


       16550-CALC-RU.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 16550-SET-BLOOD-FRACTION
                     THRU 16550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 16550-ADJ-BLOOD-COST
                     THRU 16550-ADJ-BLOOD-COST-EXIT

                  PERFORM 16550-SCH-ADJ
                     THRU 16550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 16550-ADJ-PLATE-COST
                      THRU 16550-ADJ-PLATE-COST-EXIT

                   PERFORM 16550-SCH-ADJ
                      THRU 16550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 16550-SCH-ADJ
                      THRU 16550-SCH-ADJ-EXIT
                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' U'
                      PERFORM 16550-SCH-ADJ
                         THRU 16550-SCH-ADJ-EXIT
                   END-IF
                END-IF
             END-IF
             END-IF.

       16550-CALC-RU-EXIT.
           EXIT.


       16550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       16550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       16550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       16550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       16550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       16550-ADJ-PLATE-COST-EXIT.
           EXIT.


       16555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

              IF L-PSF-DEVICE-CCR = 0
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG *  L-PSF-OPCOST-RATIO)
              ELSE
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG * L-PSF-DEVICE-CCR)
              END-IF.

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 16556-CALC-PTD-OFFSET
                    THRU 16556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       16555-CALC-H-STANDARD-EXIT.
             EXIT.


       16556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 16556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       16556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       16560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9' OR '23')
                GO TO 16560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       16560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       16600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' H' OR ' N') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8')
                   GO TO 16600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 16600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT

                   IF H-LITEM-OUTL-PYMT < 0
                      MOVE 0 TO H-LITEM-OUTL-PYMT
                   END-IF


                   IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '0'
                        COMPUTE H-CMHC-PYMT-TOTAL =
                          H-CMHC-PYMT-TOTAL + H-LITEM-PYMT-OUTL

                        COMPUTE H-CMHC-OUTL-TOTAL =
                          H-CMHC-OUTL-TOTAL + H-LITEM-OUTL-PYMT
                   END-IF

               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 3825)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF
               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT.


             IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6')
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT
                MOVE 02 TO A-CLM-RTN-CODE.


       16600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       16610-CMHC-OUTL-CAP.
             IF ( (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999') ) AND
                H-CMHC-OUTL-TOTAL > 0

                COMPUTE H-CMHC-PYMT-TOTAL =  H-CMHC-PYMT-TOTAL +
                        L-PRIOR-PYMT-TOTAL

                COMPUTE H-CMHC-OUTL-TOTAL =  H-CMHC-OUTL-TOTAL +
                        L-PRIOR-OUTL-TOTAL

                COMPUTE H-CMHC-OUTLIER-PCT ROUNDED =
                   H-CMHC-OUTL-TOTAL / H-CMHC-PYMT-TOTAL

                IF H-CMHC-OUTLIER-PCT > CMHC-OUTL-CAP-PCT
                   MOVE 0 TO H-OUTLIER-PYMT
                   MOVE 02 TO A-CLM-RTN-CODE
                END-IF
             END-IF.

       16610-CMHC-OUTL-CAP-EXIT.
           EXIT.


       16655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9056' OR
                                    'P9021' OR
                                    'P9010' OR
                                    'P9016' OR
                                    'P9051' OR
                                    'P9057' OR
                                    'P9038' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9054' OR
                                    'P9022' OR
                                    'P9039'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       16655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       16800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 16810-PROCESS-TYPE1
                   THRU 16810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 16840-PROCESS-TYPE2
                   THRU 16840-PROCESS-TYPE2-EXIT.

       16800-ADJ-STV-REIM-EXIT.
           EXIT.


       16810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-WGNAT (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-WGNAT (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       16810-PROCESS-TYPE1-EXIT.
           EXIT.


       16840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       16840-PROCESS-TYPE2-EXIT.
           EXIT.


       16900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       16900-END-PRICE-RTN-EXIT.
           EXIT.


       17000-PROCESS-MAIN-NEW.

              PERFORM 17100-INIT
                 THRU 17100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              PERFORM 17125-INIT
                 THRU 17125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX.

              PERFORM 17150-INIT
                 THRU 17150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 17400-CALCULATE
                 THRU 17400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 17600-ADJ-CHRG-OUTL
                 THRU 17600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.
              PERFORM 17610-CMHC-OUTL-CAP
                 THRU 17610-CMHC-OUTL-CAP-EXIT.

                IF BLOOD-FLAG = 'Y'
                   PERFORM 17800-ADJ-STV-REIM
                      THRU 17800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 17900-END-PRICE-RTN
                 THRU 17900-END-PRICE-RTN-EXIT.

       17000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       17100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO BLOOD-FLAG
                           ST0-FLAG
                           N-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 17100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 17100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 17100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION17 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF L-PSF-SPEC-PYMT-IND = 'D'
                      MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
                   ELSE
                      IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                         (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                          L-PSF-EFFDT <= W-CY-END-DATE)
                          MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                          MOVE L-PSF-SPEC-WGIDX TO H-WINX
                          MOVE 1340 TO H-IP-LIMIT
                          GO TO 17100-INIT-EXIT
                      ELSE
                         MOVE  52  TO A-CLM-RTN-CODE
                         GO TO 17100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 17100-INIT-EXIT.

             MOVE 1340 TO H-IP-LIMIT.


             SET W-FLOOR-LOOKUP TO TRUE.

             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 17200-CALC-WAGEINDX
                THRU 17200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.

                PERFORM 17200-CALC-WAGEINDX
                   THRU 17200-CALC-WAGEINDX-EXIT.

             IF ( L-PSF-WI-CBSA = '     ' OR
                  L-PSF-WI-CBSA = '00000') AND
                ( L-PSF-PYMT-CBSA = '     ' OR
                  L-PSF-PYMT-CBSA = '00000') AND
                  L-PSF-SPEC-PYMT-IND = ' '


                INITIALIZE OUTM-IND
                SET OUTM-IDX TO 1
                SEARCH OUTM-TAB VARYING OUTM-IDX
                   AT END
                      MOVE 0 TO OUTM-IND

                   WHEN OUTM-CNTY(OUTM-IDX) =
                    L-PSF-COUNTY-CODE
                    SET OUTM-IDX2 TO OUTM-IDX
                    MOVE 1 TO OUTM-IND
             END-IF.

               IF OUTM-IND = 1
                 PERFORM 17120-GET-OUTM-ADJ THRU
                           17120-GET-OUTM-ADJ-EXIT
                  VARYING OUTM-IDX2 FROM OUTM-IDX BY 1 UNTIL
                OUTM-CNTY(OUTM-IDX2) NOT = L-PSF-COUNTY-CODE
                COMPUTE H-WINX = H-WINX + HLD-OUTM-ADJ
               END-IF.


       17100-INIT-EXIT.
           EXIT.

       17120-GET-OUTM-ADJ.
             IF OUTM-EFF-DATE(OUTM-IDX2) <= L-SERVICE-FROM-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) >= W-CY-BEGIN-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) <= W-CY-END-DATE
                 MOVE OUTM-ADJ-FACT(OUTM-IDX2) TO HLD-OUTM-ADJ
             END-IF.
       17120-GET-OUTM-ADJ-EXIT.
           EXIT.


       17125-INIT.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       17125-INIT-EXIT.
           EXIT.


       17150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 17250-CALC-DISCOUNT
                THRU 17250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 17150-INIT-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PKG-BLD-DED-LINE-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 17150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' K' OR ' L' OR ' W' OR
                ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 17150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF  OPPS-LITEM-DR-FLAG (LN-SUB) = ('0' OR '3') OR

                       OPPS-LITEM-ACT-FLAG (LN-SUB) = '1'


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20' OR '21'
                             OR '22' OR '23' OR '24'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '9')


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 17170-COMPOSITES
                         THRU 17170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 17150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 17150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 17175-APC-LOOKUP

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PFS-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-MIN-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         COMPUTE H-NAT-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         MOVE    PFS-REIM-RATE TO H-PPCT
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2017
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('21' OR '23')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-FILM-REDUCT-2017
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('22' OR '24')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-CRT-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8'
                         PERFORM 17180-REDUCE-APC-PYMT
                            THRU 17180-REDUCE-APC-PYMT-EXIT
                      END-IF


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 17150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 17150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 17150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 17150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 17150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 17150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 17300-COIN-DEDUCT
                   THRU 17300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W18BD-INDX TO 1
                SEARCH W18BD-ENTRY VARYING W18BD-INDX
                   AT END
                      GO TO 17150-INIT-EXIT
                   WHEN W-2018-BLOOD-HCPCS (W18BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2018-BLOOD-RANK (W18BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 17375-BLOOD-DEDUCT
                        THRU 17375-BLOOD-DEDUCT-EXIT
                    END-IF.

       17150-INIT-EXIT.
           EXIT.


       17170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 17171-SEARCH-CAF
                   THRU 17171-SEARCH-CAF-EXIT.

       17170-COMPOSITES-EXIT.
             EXIT.


       17171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 17172-ADD-ENTRY
                      THRU 17172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 17173-UPDATE-ENTRY
                      THRU 17173-UPDATE-ENTRY-EXIT.

       17171-SEARCH-CAF-EXIT.
             EXIT.


       17172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 17174-STAGE-CMP-ENTRY
                THRU 17174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       17172-ADD-ENTRY-EXIT.
           EXIT.


       17173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       17173-UPDATE-ENTRY-EXIT.
           EXIT.


       17174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       17174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       17175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 17175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       17175-APC-LOOKUP-EXIT.
           EXIT.


       17180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       17180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       17200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 17200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 17210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       17200-CALC-WAGEINDX-EXIT.
           EXIT.


       17210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )

                IF L-PSF-SPEC-PYMT-IND = 'Y' AND W-WINX-LOOKUP THEN
                   IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                      MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                   END-IF
                ELSE
                   IF (WCW-WINX1 (W-SUB3) > H-WINX OR W-FLOOR-LOOKUP)
                      MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                   END-IF
                END-IF


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 17210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       17210-WAGE-LOOKUP-EXIT.
           EXIT.


       17250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 17250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       17250-CALC-DISCOUNT-EXIT.
           EXIT.


       17300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 17350-STAGE-ENTRY
                THRU 17350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       17300-COIN-DEDUCT-EXIT.
           EXIT.


       17350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       17350-STAGE-ENTRY-EXIT.
           EXIT.


       17375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 17385-STAGE-ENTRY
                THRU 17385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       17375-BLOOD-DEDUCT-EXIT.
           EXIT.


       17385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       17385-STAGE-ENTRY-EXIT.
           EXIT.


       17400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 17400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 17550-CALC-STANDARD
                   THRU 17550-CALC-STANDARD-EXIT
             ELSE
                GO TO 17400-CALCULATE-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30 AND
                NOT PKG-BLD-DED-LINE AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                PERFORM 17450-ADJ-PROC-COIN
                   THRU 17450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 17500-ADJ-CHRGS
                THRU 17500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       17400-CALCULATE-EXIT.
           EXIT.


       17450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 17455-SEARCH-KEY
                   THRU 17455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO BLOOD-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 17455-SEARCH-KEY
                      THRU 17455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 17475-STAGE-DCP-ENTRY
                      THRU 17475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       17450-ADJ-PROC-COIN-EXIT.
           EXIT.


       17455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 17460-ADD-ENTRY
                      THRU 17460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 17465-UPDATE-ENTRY
                      THRU 17465-UPDATE-ENTRY-EXIT.

       17455-SEARCH-KEY-EXIT.
           EXIT.


       17460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 17475-STAGE-DCP-ENTRY
                THRU 17475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       17460-ADD-ENTRY-EXIT.
           EXIT.


       17465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 17485-REPLACE-TYPE1
                     THRU 17485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 17480-RANK-COIN
                     THRU 17480-RANK-COIN-EXIT.

       17465-UPDATE-ENTRY-EXIT.
           EXIT.


       17475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       17475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       17480-RANK-COIN.

             IF H-NEW-COIN > W-DCP-COIN1 (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       17480-RANK-COIN-EXIT.
           EXIT.


       17485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       17485-REPLACE-TYPE1-EXIT.
           EXIT.


       17500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       17500-ADJ-CHRGS-EXIT.
           EXIT.


       17550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 17655-SET-BD-HCPCS-FLAG
                THRU 17655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 17550-DEVICE-CREDIT
                   THRU 17550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 17550-TERM-PROC-DEV-OFF
                   THRU 17550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 17550-SCH-ADJ
                     THRU 17550-SCH-ADJ-EXIT
                  PERFORM 17560-CALC-BENE-DEDUCT
                     THRU 17560-CALC-BENE-DEDUCT-EXIT


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 17555-CALC-H-STANDARD
                      THRU 17555-CALC-H-STANDARD-EXIT
                   PERFORM 17560-CALC-BENE-DEDUCT
                      THRU 17560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 17550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 17550-CALC-RU
                         THRU 17550-CALC-RU-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      PERFORM 17560-CALC-BENE-DEDUCT
                         THRU 17560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 17550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 17550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10' OR '23'
                                                OR '24')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 17550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).
             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.

             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                COMPUTE H-MIN-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                COMPUTE H-MAX-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                MOVE 0  TO H-RED-COIN

                GO TO 17550-CALC-STANDARD-EXIT
             END-IF.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' H' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       17550-CALC-STANDARD-EXIT.
           EXIT.


       17550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       17550-DEVICE-CREDIT-EXIT.
           EXIT.


       17550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       17550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       17550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.
             MOVE L-PSF-PYMT-CBSA TO PYMT-CBSA-FLAG.


             IF (RURAL-GEO OR RURAL-WI OR RURAL-PYMT) AND
                (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                (NOT BILL-TYPE-14X) AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8')

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.
             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       17550-SCH-ADJ-EXIT.
           EXIT.


       17550-CALC-RU.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 17550-SET-BLOOD-FRACTION
                     THRU 17550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 17550-ADJ-BLOOD-COST
                     THRU 17550-ADJ-BLOOD-COST-EXIT

                  PERFORM 17550-SCH-ADJ
                     THRU 17550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 17550-ADJ-PLATE-COST
                      THRU 17550-ADJ-PLATE-COST-EXIT

                   PERFORM 17550-SCH-ADJ
                      THRU 17550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 17550-SCH-ADJ
                      THRU 17550-SCH-ADJ-EXIT
                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' U'
                      PERFORM 17550-SCH-ADJ
                         THRU 17550-SCH-ADJ-EXIT
                   END-IF
                END-IF
             END-IF
             END-IF.

       17550-CALC-RU-EXIT.
           EXIT.


       17550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       17550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       17550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       17550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       17550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       17550-ADJ-PLATE-COST-EXIT.
           EXIT.


       17555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

              IF L-PSF-DEVICE-CCR = 0
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG *  L-PSF-OPCOST-RATIO)
              ELSE
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG * L-PSF-DEVICE-CCR)
              END-IF.

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 17556-CALC-PTD-OFFSET
                    THRU 17556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       17555-CALC-H-STANDARD-EXIT.
             EXIT.


       17556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 17556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       17556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       17560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9' OR '23'
                                                OR '24')
                GO TO 17560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       17560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       17600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' H' OR ' N') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8')
                   GO TO 17600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 17600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT

                   IF H-LITEM-OUTL-PYMT < 0
                      MOVE 0 TO H-LITEM-OUTL-PYMT
                   END-IF


                   IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '0'
                        COMPUTE H-CMHC-PYMT-TOTAL =
                          H-CMHC-PYMT-TOTAL + H-LITEM-PYMT-OUTL

                        COMPUTE H-CMHC-OUTL-TOTAL =
                          H-CMHC-OUTL-TOTAL + H-LITEM-OUTL-PYMT
                   END-IF

               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 4150)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF
               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT.


             IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6')
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT
                MOVE 02 TO A-CLM-RTN-CODE.


       17600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       17610-CMHC-OUTL-CAP.
             IF ( (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999') ) AND
                H-CMHC-OUTL-TOTAL > 0

                COMPUTE H-CMHC-PYMT-TOTAL =  H-CMHC-PYMT-TOTAL +
                        L-PRIOR-PYMT-TOTAL

                COMPUTE H-CMHC-OUTL-TOTAL =  H-CMHC-OUTL-TOTAL +
                        L-PRIOR-OUTL-TOTAL

                COMPUTE H-CMHC-OUTLIER-PCT ROUNDED =
                   H-CMHC-OUTL-TOTAL / H-CMHC-PYMT-TOTAL

                IF H-CMHC-OUTLIER-PCT > CMHC-OUTL-CAP-PCT
                   MOVE 0 TO H-OUTLIER-PYMT
                   MOVE 02 TO A-CLM-RTN-CODE
                END-IF
             END-IF.

       17610-CMHC-OUTL-CAP-EXIT.
           EXIT.


       17655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9021' OR
                                    'P9056' OR
                                    'P9010' OR
                                    'P9016' OR
                                    'P9051' OR
                                    'P9038' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9057' OR
                                    'P9054' OR
                                    'P9022' OR
                                    'P9039'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       17655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       17800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 17810-PROCESS-TYPE1
                   THRU 17810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 17840-PROCESS-TYPE2
                   THRU 17840-PROCESS-TYPE2-EXIT.

       17800-ADJ-STV-REIM-EXIT.
           EXIT.


       17810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-COIN1 (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-COIN1 (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       17810-PROCESS-TYPE1-EXIT.
           EXIT.


       17840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       17840-PROCESS-TYPE2-EXIT.
           EXIT.


       17900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       17900-END-PRICE-RTN-EXIT.
           EXIT.


       18000-PROCESS-MAIN-NEW.

              PERFORM 18100-INIT
                 THRU 18100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              PERFORM 18125-INIT
                 THRU 18125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX.

              PERFORM 18150-INIT
                 THRU 18150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 18400-CALCULATE
                 THRU 18400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 18600-ADJ-CHRG-OUTL
                 THRU 18600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.
              PERFORM 18610-CMHC-OUTL-CAP
                 THRU 18610-CMHC-OUTL-CAP-EXIT.

                IF BLOOD-FLAG = 'Y'
                   PERFORM 18800-ADJ-STV-REIM
                      THRU 18800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 18900-END-PRICE-RTN
                 THRU 18900-END-PRICE-RTN-EXIT.

       18000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       18100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO BLOOD-FLAG
                           ST0-FLAG
                           N-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 18100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 18100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 18100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION18 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF L-PSF-SPEC-PYMT-IND = 'D'
                      MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
                   ELSE
                      IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                         (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                          L-PSF-EFFDT <= W-CY-END-DATE)
                          MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                          MOVE L-PSF-SPEC-WGIDX TO H-WINX
                          MOVE 1364 TO H-IP-LIMIT
                          GO TO 18100-INIT-EXIT
                      ELSE
                         MOVE  52  TO A-CLM-RTN-CODE
                         GO TO 18100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 18100-INIT-EXIT.

             MOVE 1364 TO H-IP-LIMIT.


             SET W-FLOOR-LOOKUP TO TRUE.

             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 18200-CALC-WAGEINDX
                THRU 18200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.

                PERFORM 18200-CALC-WAGEINDX
                   THRU 18200-CALC-WAGEINDX-EXIT.

             IF ( L-PSF-WI-CBSA = '     ' OR
                  L-PSF-WI-CBSA = '00000') AND
                ( L-PSF-PYMT-CBSA = '     ' OR
                  L-PSF-PYMT-CBSA = '00000') AND
                  L-PSF-SPEC-PYMT-IND = ' '


                INITIALIZE OUTM-IND
                SET OUTM-IDX TO 1
                SEARCH OUTM-TAB VARYING OUTM-IDX
                   AT END
                      MOVE 0 TO OUTM-IND

                   WHEN OUTM-CNTY(OUTM-IDX) =
                    L-PSF-COUNTY-CODE
                    SET OUTM-IDX2 TO OUTM-IDX
                    MOVE 1 TO OUTM-IND
             END-IF.

               IF OUTM-IND = 1
                 PERFORM 18120-GET-OUTM-ADJ THRU
                           18120-GET-OUTM-ADJ-EXIT
                  VARYING OUTM-IDX2 FROM OUTM-IDX BY 1 UNTIL
                OUTM-CNTY(OUTM-IDX2) NOT = L-PSF-COUNTY-CODE
                COMPUTE H-WINX = H-WINX + HLD-OUTM-ADJ
               END-IF.


       18100-INIT-EXIT.
           EXIT.

       18120-GET-OUTM-ADJ.
             IF OUTM-EFF-DATE(OUTM-IDX2) <= L-SERVICE-FROM-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) >= W-CY-BEGIN-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) <= W-CY-END-DATE
                 MOVE OUTM-ADJ-FACT(OUTM-IDX2) TO HLD-OUTM-ADJ
             END-IF.
       18120-GET-OUTM-ADJ-EXIT.
           EXIT.


       18125-INIT.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       18125-INIT-EXIT.
           EXIT.


       18150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 18250-CALC-DISCOUNT
                THRU 18250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 18150-INIT-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PKG-BLD-DED-LINE-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 18150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' K' OR ' L' OR ' W' OR
                ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 18150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF  OPPS-LITEM-DR-FLAG (LN-SUB) = ('0' OR '3') OR

                       OPPS-LITEM-ACT-FLAG (LN-SUB) = '1'


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20' OR '21'
                             OR '22' OR '23' OR '24'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '9') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A')


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 18170-COMPOSITES
                         THRU 18170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 18150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 18150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 18175-APC-LOOKUP

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PFS-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                         COMPUTE H-MIN-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         COMPUTE H-NAT-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         MOVE    PFS-REIM-RATE TO H-PPCT
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PMF-A-REDUCT-2019
                     END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2017
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('21' OR '23')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-FILM-REDUCT-2017
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('22' OR '24')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-CRT-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8'
                         PERFORM 18180-REDUCE-APC-PYMT
                            THRU 18180-REDUCE-APC-PYMT-EXIT
                      END-IF


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 18150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 18150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 18150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 18150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 18150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 18150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 18300-COIN-DEDUCT
                   THRU 18300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W19BD-INDX TO 1
                SEARCH W19BD-ENTRY VARYING W19BD-INDX
                   AT END
                      GO TO 18150-INIT-EXIT
                   WHEN W-2019-BLOOD-HCPCS (W19BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2019-BLOOD-RANK (W19BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 18375-BLOOD-DEDUCT
                        THRU 18375-BLOOD-DEDUCT-EXIT
                    END-IF.

       18150-INIT-EXIT.
           EXIT.


       18170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 18171-SEARCH-CAF
                   THRU 18171-SEARCH-CAF-EXIT.

       18170-COMPOSITES-EXIT.
             EXIT.


       18171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 18172-ADD-ENTRY
                      THRU 18172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 18173-UPDATE-ENTRY
                      THRU 18173-UPDATE-ENTRY-EXIT.

       18171-SEARCH-CAF-EXIT.
             EXIT.


       18172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 18174-STAGE-CMP-ENTRY
                THRU 18174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       18172-ADD-ENTRY-EXIT.
           EXIT.


       18173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       18173-UPDATE-ENTRY-EXIT.
           EXIT.


       18174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       18174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       18175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 18175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       18175-APC-LOOKUP-EXIT.
           EXIT.


       18180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.980
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       18180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       18200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 18200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA

                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 18210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       18200-CALC-WAGEINDX-EXIT.
           EXIT.


       18210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )

                IF L-PSF-SPEC-PYMT-IND = 'Y' AND W-WINX-LOOKUP THEN
                   IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                      MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                   END-IF
                ELSE
                   IF (WCW-WINX1 (W-SUB3) > H-WINX OR W-FLOOR-LOOKUP)
                      MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                   END-IF
                END-IF


             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 18210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       18210-WAGE-LOOKUP-EXIT.
           EXIT.


       18250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 18250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       18250-CALC-DISCOUNT-EXIT.
           EXIT.


       18300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 18350-STAGE-ENTRY
                THRU 18350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       18300-COIN-DEDUCT-EXIT.
           EXIT.


       18350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       18350-STAGE-ENTRY-EXIT.
           EXIT.


       18375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 18385-STAGE-ENTRY
                THRU 18385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       18375-BLOOD-DEDUCT-EXIT.
           EXIT.


       18385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       18385-STAGE-ENTRY-EXIT.
           EXIT.


       18400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 18400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 18550-CALC-STANDARD
                   THRU 18550-CALC-STANDARD-EXIT
             ELSE
                GO TO 18400-CALCULATE-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30 AND
                NOT PKG-BLD-DED-LINE AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                PERFORM 18450-ADJ-PROC-COIN
                   THRU 18450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 18500-ADJ-CHRGS
                THRU 18500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       18400-CALCULATE-EXIT.
           EXIT.


       18450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 18455-SEARCH-KEY
                   THRU 18455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO BLOOD-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 18455-SEARCH-KEY
                      THRU 18455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 18475-STAGE-DCP-ENTRY
                      THRU 18475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       18450-ADJ-PROC-COIN-EXIT.
           EXIT.


       18455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 18460-ADD-ENTRY
                      THRU 18460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 18465-UPDATE-ENTRY
                      THRU 18465-UPDATE-ENTRY-EXIT.

       18455-SEARCH-KEY-EXIT.
           EXIT.


       18460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 18475-STAGE-DCP-ENTRY
                THRU 18475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       18460-ADD-ENTRY-EXIT.
           EXIT.


       18465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 18485-REPLACE-TYPE1
                     THRU 18485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 18480-RANK-COIN
                     THRU 18480-RANK-COIN-EXIT.

       18465-UPDATE-ENTRY-EXIT.
           EXIT.


       18475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       18475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       18480-RANK-COIN.

             IF H-NEW-COIN > W-DCP-COIN1 (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       18480-RANK-COIN-EXIT.
           EXIT.


       18485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       18485-REPLACE-TYPE1-EXIT.
           EXIT.


       18500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       18500-ADJ-CHRGS-EXIT.
           EXIT.


       18550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 18655-SET-BD-HCPCS-FLAG
                THRU 18655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 18550-DEVICE-CREDIT
                   THRU 18550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 18550-TERM-PROC-DEV-OFF
                   THRU 18550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 18550-SCH-ADJ
                     THRU 18550-SCH-ADJ-EXIT
                  PERFORM 18560-CALC-BENE-DEDUCT
                     THRU 18560-CALC-BENE-DEDUCT-EXIT


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 18555-CALC-H-STANDARD
                      THRU 18555-CALC-H-STANDARD-EXIT
                   PERFORM 18560-CALC-BENE-DEDUCT
                      THRU 18560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 18550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 18550-CALC-RU
                         THRU 18550-CALC-RU-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      PERFORM 18560-CALC-BENE-DEDUCT
                         THRU 18560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 18550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 18550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10' OR '23'
                                                OR '24')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 18550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).
             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.

             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = '8'
                COMPUTE H-MIN-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                COMPUTE H-MAX-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                MOVE 0  TO H-RED-COIN

                GO TO 18550-CALC-STANDARD-EXIT
             END-IF.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' H' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       18550-CALC-STANDARD-EXIT.
           EXIT.


       18550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       18550-DEVICE-CREDIT-EXIT.
           EXIT.


       18550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       18550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       18550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.
             MOVE L-PSF-PYMT-CBSA TO PYMT-CBSA-FLAG.


             IF (RURAL-GEO OR RURAL-WI OR RURAL-PYMT) AND
                (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                (NOT BILL-TYPE-14X) AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8')

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.
             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       18550-SCH-ADJ-EXIT.
           EXIT.


       18550-CALC-RU.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 18550-SET-BLOOD-FRACTION
                     THRU 18550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 18550-ADJ-BLOOD-COST
                     THRU 18550-ADJ-BLOOD-COST-EXIT

                  PERFORM 18550-SCH-ADJ
                     THRU 18550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 18550-ADJ-PLATE-COST
                      THRU 18550-ADJ-PLATE-COST-EXIT

                   PERFORM 18550-SCH-ADJ
                      THRU 18550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 18550-SCH-ADJ
                      THRU 18550-SCH-ADJ-EXIT
                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' U'
                      PERFORM 18550-SCH-ADJ
                         THRU 18550-SCH-ADJ-EXIT
                   END-IF
                END-IF
             END-IF
             END-IF.

       18550-CALC-RU-EXIT.
           EXIT.


       18550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       18550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       18550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       18550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       18550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       18550-ADJ-PLATE-COST-EXIT.
           EXIT.


       18555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

              IF L-PSF-DEVICE-CCR = 0
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG *  L-PSF-OPCOST-RATIO)
              ELSE
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG * L-PSF-DEVICE-CCR)
              END-IF.

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 18556-CALC-PTD-OFFSET
                    THRU 18556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       18555-CALC-H-STANDARD-EXIT.
             EXIT.


       18556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 18556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       18556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       18560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9' OR '23'
                                                OR '24')
                GO TO 18560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       18560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       18600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' H' OR ' N') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8')
                   GO TO 18600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 18600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT

                   IF H-LITEM-OUTL-PYMT < 0
                      MOVE 0 TO H-LITEM-OUTL-PYMT
                   END-IF


                   IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '0'
                        COMPUTE H-CMHC-PYMT-TOTAL =
                          H-CMHC-PYMT-TOTAL + H-LITEM-PYMT-OUTL

                        COMPUTE H-CMHC-OUTL-TOTAL =
                          H-CMHC-OUTL-TOTAL + H-LITEM-OUTL-PYMT
                   END-IF

               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 4825)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF
               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT.


             IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6')
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT
                MOVE 02 TO A-CLM-RTN-CODE.


       18600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       18610-CMHC-OUTL-CAP.
             IF ( (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999') ) AND
                H-CMHC-OUTL-TOTAL > 0

                COMPUTE H-CMHC-PYMT-TOTAL =  H-CMHC-PYMT-TOTAL +
                        L-PRIOR-PYMT-TOTAL

                COMPUTE H-CMHC-OUTL-TOTAL =  H-CMHC-OUTL-TOTAL +
                        L-PRIOR-OUTL-TOTAL

                COMPUTE H-CMHC-OUTLIER-PCT ROUNDED =
                   H-CMHC-OUTL-TOTAL / H-CMHC-PYMT-TOTAL

                IF H-CMHC-OUTLIER-PCT > CMHC-OUTL-CAP-PCT
                   MOVE 0 TO H-OUTLIER-PYMT
                   MOVE 02 TO A-CLM-RTN-CODE
                END-IF
             END-IF.

       18610-CMHC-OUTL-CAP-EXIT.
           EXIT.


       18655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9021' OR
                                    'P9056' OR
                                    'P9010' OR
                                    'P9016' OR
                                    'P9051' OR
                                    'P9038' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9057' OR
                                    'P9054' OR
                                    'P9022' OR
                                    'P9039'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       18655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       18800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 18810-PROCESS-TYPE1
                   THRU 18810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 18840-PROCESS-TYPE2
                   THRU 18840-PROCESS-TYPE2-EXIT.

       18800-ADJ-STV-REIM-EXIT.
           EXIT.


       18810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-COIN1 (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-COIN1 (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       18810-PROCESS-TYPE1-EXIT.
           EXIT.


       18840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       18840-PROCESS-TYPE2-EXIT.
           EXIT.


       18900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       18900-END-PRICE-RTN-EXIT.
           EXIT.


       19000-PROCESS-MAIN-NEW.

              PERFORM 19100-INIT
                 THRU 19100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              PERFORM 19125-INIT
                 THRU 19125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX.

              PERFORM 19150-INIT
                 THRU 19150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 19400-CALCULATE
                 THRU 19400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 19600-ADJ-CHRG-OUTL
                 THRU 19600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.
              PERFORM 19610-CMHC-OUTL-CAP
                 THRU 19610-CMHC-OUTL-CAP-EXIT.

                IF BLOOD-FLAG = 'Y'
                   PERFORM 19800-ADJ-STV-REIM
                      THRU 19800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 19900-END-PRICE-RTN
                 THRU 19900-END-PRICE-RTN-EXIT.

       19000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       19100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO BLOOD-FLAG
                           ST0-FLAG
                           N-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 19100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 19100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 19100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION19 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF L-PSF-SPEC-PYMT-IND = 'D'
                      MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
                   ELSE
                      IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                         (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                          L-PSF-EFFDT <= W-CY-END-DATE)
                          MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                          MOVE L-PSF-SPEC-WGIDX TO H-WINX
                          MOVE 1408 TO H-IP-LIMIT
                          GO TO 19100-INIT-EXIT
                      ELSE
                         MOVE  52  TO A-CLM-RTN-CODE
                         GO TO 19100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 19100-INIT-EXIT.

             MOVE 1408 TO H-IP-LIMIT.

             SET W-FLOOR-LOOKUP TO TRUE.
             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 19200-CALC-WAGEINDX
                THRU 19200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.
                PERFORM 19200-CALC-WAGEINDX
                   THRU 19200-CALC-WAGEINDX-EXIT.

             IF ( L-PSF-WI-CBSA = '     ' OR
                  L-PSF-WI-CBSA = '00000') AND
                ( L-PSF-PYMT-CBSA = '     ' OR
                  L-PSF-PYMT-CBSA = '00000') AND
                  L-PSF-SPEC-PYMT-IND = ' '


                INITIALIZE OUTM-IND
                SET OUTM-IDX TO 1
                SEARCH OUTM-TAB VARYING OUTM-IDX
                   AT END
                      MOVE 0 TO OUTM-IND

                   WHEN OUTM-CNTY(OUTM-IDX) =
                    L-PSF-COUNTY-CODE
                    SET OUTM-IDX2 TO OUTM-IDX
                    MOVE 1 TO OUTM-IND
             END-IF.

               IF OUTM-IND = 1
                 PERFORM 19120-GET-OUTM-ADJ THRU
                           19120-GET-OUTM-ADJ-EXIT
                  VARYING OUTM-IDX2 FROM OUTM-IDX BY 1 UNTIL
                OUTM-CNTY(OUTM-IDX2) NOT = L-PSF-COUNTY-CODE
                COMPUTE H-WINX = H-WINX + HLD-OUTM-ADJ
               END-IF.
                 PERFORM 19121-WI-QUARTILE-ADJ THRU
                         19121-WI-QUARTILE-ADJ-EXIT.
                 PERFORM 19122-WI-TRANSITION-ADJ THRU
                         19122-WI-TRANSITION-ADJ-EXIT.

       19100-INIT-EXIT.
           EXIT.

       19120-GET-OUTM-ADJ.
             IF OUTM-EFF-DATE(OUTM-IDX2) <= L-SERVICE-FROM-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) >= W-CY-BEGIN-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) <= W-CY-END-DATE
                 MOVE OUTM-ADJ-FACT(OUTM-IDX2) TO HLD-OUTM-ADJ
             END-IF.
       19120-GET-OUTM-ADJ-EXIT.
           EXIT.


       19121-WI-QUARTILE-ADJ.

                IF H-WINX < WI-QUARTILE-CY2020
                   COMPUTE H-WINX ROUNDED =
                    ((WI-QUARTILE-CY2020 - H-WINX) / 2)
                     + H-WINX
                END-IF.

       19121-WI-QUARTILE-ADJ-EXIT.
           EXIT.

       19122-WI-TRANSITION-ADJ.

                PERFORM 19123-GET-PRIOR-CY-WI THRU
                        19123-GET-PRIOR-CY-WI-EXIT.

                IF  H-PREV-WINX = 0
                    GO TO 19122-WI-TRANSITION-ADJ-EXIT.

                IF (((H-WINX - H-PREV-WINX) / H-PREV-WINX)
                      < WI-PCT-REDUCT-CY2020)
                   COMPUTE H-WINX ROUNDED =
                      H-PREV-WINX * WI-PCT-ADJ-CY2020.

       19122-WI-TRANSITION-ADJ-EXIT.
           EXIT.


       19123-GET-PRIOR-CY-WI.
                SET PREV-IDX TO 1.
                SEARCH PREV-TAB VARYING PREV-IDX
                    AT END
                       MOVE 50 TO A-CLM-RTN-CODE
                    WHEN PREV-PROV(PREV-IDX) =  L-PSF-PROV-OSCAR
                       MOVE PREV-WI(PREV-IDX) TO H-PREV-WINX.
       19123-GET-PRIOR-CY-WI-EXIT.
           EXIT.


       19125-INIT.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       19125-INIT-EXIT.
           EXIT.


       19150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 19250-CALC-DISCOUNT
                THRU 19250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 19150-INIT-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PKG-BLD-DED-LINE-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 19150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' K' OR ' L' OR ' W' OR
                ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 19150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF  OPPS-LITEM-DR-FLAG (LN-SUB) = ('0' OR '3') OR

                       OPPS-LITEM-ACT-FLAG (LN-SUB) = '1'


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20' OR '21'
                             OR '22' OR '23' OR '24'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '9') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Z')


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 19170-COMPOSITES
                         THRU 19170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 19150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 19150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 19175-APC-LOOKUP

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR 'Y'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PFS-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y'
                         COMPUTE H-MIN-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         COMPUTE H-NAT-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         MOVE    PFS-REIM-RATE TO H-PPCT
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PMF-A-REDUCT-2020
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2017
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('21' OR '23')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-FILM-REDUCT-2017
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('22' OR '24')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-CRT-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'X' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'Y'
                         PERFORM 19180-REDUCE-APC-PYMT
                            THRU 19180-REDUCE-APC-PYMT-EXIT
                      END-IF


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 19150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 19150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 19150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 19150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 19150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 19150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 19300-COIN-DEDUCT
                   THRU 19300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W20BD-INDX TO 1
                SEARCH W20BD-ENTRY VARYING W20BD-INDX
                   AT END
                      GO TO 19150-INIT-EXIT
                   WHEN W-2020-BLOOD-HCPCS (W20BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2020-BLOOD-RANK (W20BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 19375-BLOOD-DEDUCT
                        THRU 19375-BLOOD-DEDUCT-EXIT
                    END-IF.

       19150-INIT-EXIT.
           EXIT.


       19170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 19171-SEARCH-CAF
                   THRU 19171-SEARCH-CAF-EXIT.

       19170-COMPOSITES-EXIT.
             EXIT.


       19171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 19172-ADD-ENTRY
                      THRU 19172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 19173-UPDATE-ENTRY
                      THRU 19173-UPDATE-ENTRY-EXIT.

       19171-SEARCH-CAF-EXIT.
             EXIT.


       19172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 19174-STAGE-CMP-ENTRY
                THRU 19174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       19172-ADD-ENTRY-EXIT.
           EXIT.


       19173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       19173-UPDATE-ENTRY-EXIT.
           EXIT.


       19174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       19174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       19175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 19175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       19175-APC-LOOKUP-EXIT.
           EXIT.


       19180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN

                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.981
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       19180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       19200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 19200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA
                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 19210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       19200-CALC-WAGEINDX-EXIT.
           EXIT.


       19210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )


                IF W-FLOOR-LOOKUP
                      MOVE WCW-WINX3 (W-SUB3) TO H-WINX
                END-IF
                IF W-WINX-LOOKUP
                   IF L-PSF-SPEC-PYMT-IND = 'Y' THEN
                      IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                         MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                      END-IF
                   ELSE
                      IF WCW-WINX1 (W-SUB3) > H-WINX
                         MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                      END-IF
                   END-IF
                END-IF

             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 19210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       19210-WAGE-LOOKUP-EXIT.
           EXIT.

       19250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 19250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       19250-CALC-DISCOUNT-EXIT.
           EXIT.


       19300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 19350-STAGE-ENTRY
                THRU 19350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       19300-COIN-DEDUCT-EXIT.
           EXIT.


       19350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       19350-STAGE-ENTRY-EXIT.
           EXIT.


       19375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 19385-STAGE-ENTRY
                THRU 19385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       19375-BLOOD-DEDUCT-EXIT.
           EXIT.


       19385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       19385-STAGE-ENTRY-EXIT.
           EXIT.


       19400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 19400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 19550-CALC-STANDARD
                   THRU 19550-CALC-STANDARD-EXIT
             ELSE
                GO TO 19400-CALCULATE-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30 AND
                NOT PKG-BLD-DED-LINE AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y'
                PERFORM 19450-ADJ-PROC-COIN
                   THRU 19450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 19500-ADJ-CHRGS
                THRU 19500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)

               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       19400-CALCULATE-EXIT.
           EXIT.


       19450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT

                MOVE 1 TO H-DCP-CODE

                PERFORM 19455-SEARCH-KEY
                   THRU 19455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO BLOOD-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 19455-SEARCH-KEY
                      THRU 19455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 19475-STAGE-DCP-ENTRY
                      THRU 19475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       19450-ADJ-PROC-COIN-EXIT.
           EXIT.


       19455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 19460-ADD-ENTRY
                      THRU 19460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 19465-UPDATE-ENTRY
                      THRU 19465-UPDATE-ENTRY-EXIT.

       19455-SEARCH-KEY-EXIT.
           EXIT.


       19460-ADD-ENTRY.

             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 19475-STAGE-DCP-ENTRY
                THRU 19475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       19460-ADD-ENTRY-EXIT.
           EXIT.


       19465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 19485-REPLACE-TYPE1
                     THRU 19485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 19480-RANK-COIN
                     THRU 19480-RANK-COIN-EXIT.

       19465-UPDATE-ENTRY-EXIT.
           EXIT.


       19475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       19475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       19480-RANK-COIN.

             IF H-NEW-COIN > W-DCP-COIN1 (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       19480-RANK-COIN-EXIT.
           EXIT.


       19485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       19485-REPLACE-TYPE1-EXIT.
           EXIT.


       19500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       19500-ADJ-CHRGS-EXIT.
           EXIT.


       19550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 19655-SET-BD-HCPCS-FLAG
                THRU 19655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 19550-DEVICE-CREDIT
                   THRU 19550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 19550-TERM-PROC-DEV-OFF
                   THRU 19550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 19550-SCH-ADJ
                     THRU 19550-SCH-ADJ-EXIT
                  PERFORM 19560-CALC-BENE-DEDUCT
                     THRU 19560-CALC-BENE-DEDUCT-EXIT


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 19555-CALC-H-STANDARD
                      THRU 19555-CALC-H-STANDARD-EXIT
                   PERFORM 19560-CALC-BENE-DEDUCT
                      THRU 19560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 19550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 19550-CALC-RU
                         THRU 19550-CALC-RU-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      PERFORM 19560-CALC-BENE-DEDUCT
                         THRU 19560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 19550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 19550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10' OR '23'
                                                OR '24')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 19550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).

             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.

             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y'
                COMPUTE H-MIN-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                COMPUTE H-MAX-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                MOVE 0  TO H-RED-COIN

                GO TO 19550-CALC-STANDARD-EXIT
             END-IF.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' H' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       19550-CALC-STANDARD-EXIT.
           EXIT.


       19550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       19550-DEVICE-CREDIT-EXIT.
           EXIT.


       19550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       19550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       19550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.
             MOVE L-PSF-PYMT-CBSA TO PYMT-CBSA-FLAG.


             IF (RURAL-GEO OR RURAL-WI OR RURAL-PYMT) AND
                (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                (NOT BILL-TYPE-14X) AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'X') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'Y')

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.
             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       19550-SCH-ADJ-EXIT.
           EXIT.


       19550-CALC-RU.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 19550-SET-BLOOD-FRACTION
                     THRU 19550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 19550-ADJ-BLOOD-COST
                     THRU 19550-ADJ-BLOOD-COST-EXIT

                  PERFORM 19550-SCH-ADJ
                     THRU 19550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 19550-ADJ-PLATE-COST
                      THRU 19550-ADJ-PLATE-COST-EXIT

                   PERFORM 19550-SCH-ADJ
                      THRU 19550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 19550-SCH-ADJ
                      THRU 19550-SCH-ADJ-EXIT
                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' U'
                      PERFORM 19550-SCH-ADJ
                         THRU 19550-SCH-ADJ-EXIT
                   END-IF
                END-IF
             END-IF
             END-IF.

       19550-CALC-RU-EXIT.
           EXIT.


       19550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       19550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       19550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       19550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       19550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       19550-ADJ-PLATE-COST-EXIT.
           EXIT.


       19555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

              IF L-PSF-DEVICE-CCR = 0
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG *  L-PSF-OPCOST-RATIO)
              ELSE
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG * L-PSF-DEVICE-CCR)
              END-IF.

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 19556-CALC-PTD-OFFSET
                    THRU 19556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       19555-CALC-H-STANDARD-EXIT.
             EXIT.


       19556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 19556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       19556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       19560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9' OR '23'
                                                OR '24')
                GO TO 19560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       19560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       19600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' H' OR ' N') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y')
                   GO TO 19600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 19600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT

                   IF H-LITEM-OUTL-PYMT < 0
                      MOVE 0 TO H-LITEM-OUTL-PYMT
                   END-IF


                   IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '0' OR 'Z'
                        COMPUTE H-CMHC-PYMT-TOTAL =
                          H-CMHC-PYMT-TOTAL + H-LITEM-PYMT-OUTL

                        COMPUTE H-CMHC-OUTL-TOTAL =
                          H-CMHC-OUTL-TOTAL + H-LITEM-OUTL-PYMT
                   END-IF

               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 5075)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF
               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT.


             IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6')
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT
                MOVE 02 TO A-CLM-RTN-CODE.


       19600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       19610-CMHC-OUTL-CAP.
             IF ( (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999') ) AND
                H-CMHC-OUTL-TOTAL > 0

                COMPUTE H-CMHC-PYMT-TOTAL =  H-CMHC-PYMT-TOTAL +
                        L-PRIOR-PYMT-TOTAL

                COMPUTE H-CMHC-OUTL-TOTAL =  H-CMHC-OUTL-TOTAL +
                        L-PRIOR-OUTL-TOTAL

                COMPUTE H-CMHC-OUTLIER-PCT ROUNDED =
                   H-CMHC-OUTL-TOTAL / H-CMHC-PYMT-TOTAL

                IF H-CMHC-OUTLIER-PCT > CMHC-OUTL-CAP-PCT
                   MOVE 0 TO H-OUTLIER-PYMT
                   MOVE 02 TO A-CLM-RTN-CODE
                END-IF
             END-IF.

       19610-CMHC-OUTL-CAP-EXIT.
           EXIT.


       19655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9010' OR
                                    'P9021' OR
                                    'P9051' OR
                                    'P9016' OR
                                    'P9038' OR
                                    'P9056' OR
                                    'P9057' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9054' OR
                                    'P9039' OR
                                    'P9022'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       19655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       19800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 19810-PROCESS-TYPE1
                   THRU 19810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 19840-PROCESS-TYPE2
                   THRU 19840-PROCESS-TYPE2-EXIT.

       19800-ADJ-STV-REIM-EXIT.
           EXIT.


       19810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-COIN1 (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-COIN1 (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       19810-PROCESS-TYPE1-EXIT.
           EXIT.


       19840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       19840-PROCESS-TYPE2-EXIT.
           EXIT.


       19900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       19900-END-PRICE-RTN-EXIT.
           EXIT.


       20000-PROCESS-MAIN-NEW.

              PERFORM 20100-INIT
                 THRU 20100-INIT-EXIT.

              IF H-WINX = 0 AND A-CLM-RTN-CODE = 01
                 MOVE 51 TO A-CLM-RTN-CODE.

              IF A-CLM-RTN-CODE >= 50
                 GOBACK.

              MOVE H-WINX TO A-WINX.


              PERFORM 20125-INIT
                 THRU 20125-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.


              MOVE 0 TO W-DCP-MAX    W-BLD-MAX    W-CMP-MAX.

              PERFORM 20150-INIT
                 THRU 20150-INIT-EXIT
                   VARYING LN-SUB FROM 1 BY 1
                     UNTIL LN-SUB > OPPS-LINE-CNT.

              IF H-TOT-38X-39X > 0
                 COMPUTE H-38X-39X-RATE ROUNDED =
                    H-TOT-38X / H-TOT-38X-39X.

             IF L-PAYER-ONLY-VC-QN > 0
                COMPUTE H-QN-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QN * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QN * .40)
             END-IF.

             IF L-PAYER-ONLY-VC-QO > 0
                COMPUTE H-QO-WA-PTD-OFFSET ROUNDED =
                        ((L-PAYER-ONLY-VC-QO * .60) * H-WINX) +
                        (L-PAYER-ONLY-VC-QO * .40)
             END-IF.

      *      IF L-PAYER-ONLY-VC-QP > 0
      *         COMPUTE H-QP-WA-PTD-OFFSET ROUNDED =
      *                 ((L-PAYER-ONLY-VC-QP * .60) * H-WINX) +
      *                 (L-PAYER-ONLY-VC-QP * .40)
      *      END-IF.


              MOVE 0 TO W-DCP-MAX.


              SET W-BD-INDX TO 1.

              MOVE 0 TO W-DCP-MAX.
              PERFORM 20400-CALCULATE
                 THRU 20400-CALCULATE-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.


              PERFORM 20600-ADJ-CHRG-OUTL
                 THRU 20600-ADJ-CHRG-OUTL-EXIT
                    VARYING W-LP-INDX FROM 1 BY 1
                      UNTIL W-LP-INDX > W-LNC-MAX.
              PERFORM 20610-CMHC-OUTL-CAP
                 THRU 20610-CMHC-OUTL-CAP-EXIT.

                IF BLOOD-FLAG = 'Y'
                   PERFORM 20800-ADJ-STV-REIM
                      THRU 20800-ADJ-STV-REIM-EXIT
                        VARYING W-DCP-INDX FROM 1 BY 1
                          UNTIL W-DCP-INDX > W-DCP-MAX
                END-IF.


              PERFORM 20900-END-PRICE-RTN
                 THRU 20900-END-PRICE-RTN-EXIT.

       20000-PROCESS-MAIN-NEW-EXIT.
           EXIT.


       20100-INIT.

             MOVE 01 TO A-CLM-RTN-CODE.

             MOVE 'N'   TO BLOOD-FLAG
                           ST0-FLAG
                           N-FLAG
                           BLD-DEDUC-HCPCS-FLAG
                           C-APC-CLAIM-FLAG
                           PKG-BLD-DED-LINE-FLAG.
             MOVE SPACE TO A-MSA A-CBSA.
             MOVE ZERO  TO A-OUTLIER-PYMT
                           A-TOTAL-CLM-DEDUCT
                           A-TOT-CLM-CHRG
                           A-TOT-CLM-PYMT
                           A-BLOOD-DEDUCT-DUE
                           A-BLOOD-PINTS-USED
                           A-WINX
                           W-LNC-MAX
                           A-DEVICE-CREDIT-QD.
             INITIALIZE H-ADDITIONAL-VARIABLES.
             INITIALIZE LINE-HOLD-ITEMS.
             INITIALIZE T-LITEM-PYMT.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-BEGIN-YYYY.
             MOVE L-SERVICE-FROM-DATE(1:4) TO W-CY-END-YYYY.

             IF L-SERVICE-FROM-DATE NOT NUMERIC
                MOVE 53 TO A-CLM-RTN-CODE
                GO TO 20100-INIT-EXIT
             ELSE
                IF L-SERVICE-FROM-DATE < L-PSF-EFFDT
                   MOVE 54 TO A-CLM-RTN-CODE
                   GO TO 20100-INIT-EXIT
                ELSE
                   IF L-PSF-TERMDT > 0
                      IF L-SERVICE-FROM-DATE > L-PSF-TERMDT
                         MOVE 54 TO A-CLM-RTN-CODE
                         GO TO 20100-INIT-EXIT
                      END-IF
                   END-IF.

             MOVE CAL-VERSION20 TO A-CALC-VERS.

             MOVE BENE-DEDUCT TO H-BENE-DEDUCT.
             MOVE BENE-BLOOD-PINTS TO H-BENE-BLOOD-PINTS
                                      H-BENE-PINTS-USED.

             MOVE WAD-MAX TO WAD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE
                     NOT < WAD-DATE (WAD-SUB)
                 SUBTRACT 1 FROM WAD-SUB
             END-PERFORM.

             IF L-PAYER-ONLY-VC-QU > 0 AND
                L-DEVICE-CREDIT > 0
                IF L-PAYER-ONLY-VC-QU < L-DEVICE-CREDIT
                   MOVE L-PAYER-ONLY-VC-QU TO H-CLAIM-DEVCR-AMT
                ELSE
                   MOVE L-DEVICE-CREDIT TO H-CLAIM-DEVCR-AMT
                END-IF
             END-IF.

             IF L-PSF-SPEC-PYMT-IND = 'Y'
                MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
             ELSE
                IF L-PSF-SPEC-PYMT-IND = ' '
                   MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA
                ELSE
                   IF L-PSF-SPEC-PYMT-IND = 'D'
                      MOVE L-PSF-WI-CBSA TO H-PSF-CBSA
                   ELSE
                      IF (L-PSF-SPEC-PYMT-IND = '1' OR '2') AND
                         (L-PSF-EFFDT >= W-CY-BEGIN-DATE AND
                          L-PSF-EFFDT <= W-CY-END-DATE)
                          MOVE L-PSF-GEO-CBSA TO H-PSF-CBSA A-CBSA
                          MOVE L-PSF-SPEC-WGIDX TO H-WINX
                          MOVE 1484 TO H-IP-LIMIT
                          GO TO 20100-INIT-EXIT
                      ELSE
                         MOVE  52  TO A-CLM-RTN-CODE
                         GO TO 20100-INIT-EXIT.

             IF H-PSF-CBSA = SPACE
                MOVE  52  TO A-CLM-RTN-CODE
                GO TO 20100-INIT-EXIT.

             MOVE 1484 TO H-IP-LIMIT.

             SET W-FLOOR-LOOKUP TO TRUE.
             MOVE L-PSF-STATE-CODE TO W-PSF-PROV-ST.

             MOVE H-PSF-CBSA TO A-CBSA.
             STRING '   ' DELIMITED BY SIZE
                   W-PSF-PROV-ST DELIMITED BY SIZE
                   INTO H-PSF-CBSA.
             PERFORM 20200-CALC-WAGEINDX
                THRU 20200-CALC-WAGEINDX-EXIT.
             MOVE A-CBSA TO H-PSF-CBSA.

             SET W-WINX-LOOKUP TO TRUE.
                PERFORM 20200-CALC-WAGEINDX
                   THRU 20200-CALC-WAGEINDX-EXIT.

             IF ( L-PSF-WI-CBSA = '     ' OR
                  L-PSF-WI-CBSA = '00000') AND
                ( L-PSF-PYMT-CBSA = '     ' OR
                  L-PSF-PYMT-CBSA = '00000') AND
                  L-PSF-SPEC-PYMT-IND = ' '


                INITIALIZE OUTM-IND
                SET OUTM-IDX TO 1
                SEARCH OUTM-TAB VARYING OUTM-IDX
                   AT END
                      MOVE 0 TO OUTM-IND

                   WHEN OUTM-CNTY(OUTM-IDX) =
                    L-PSF-COUNTY-CODE
                    SET OUTM-IDX2 TO OUTM-IDX
                    MOVE 1 TO OUTM-IND
             END-IF.

               IF OUTM-IND = 1
                 PERFORM 20120-GET-OUTM-ADJ THRU
                           20120-GET-OUTM-ADJ-EXIT
                  VARYING OUTM-IDX2 FROM OUTM-IDX BY 1 UNTIL
                OUTM-CNTY(OUTM-IDX2) NOT = L-PSF-COUNTY-CODE
                COMPUTE H-WINX = H-WINX + HLD-OUTM-ADJ
               END-IF.
                 PERFORM 20121-WI-QUARTILE-ADJ THRU
                         20121-WI-QUARTILE-ADJ-EXIT.
                 PERFORM 20122-WI-TRANSITION-ADJ THRU
                         20122-WI-TRANSITION-ADJ-EXIT.

       20100-INIT-EXIT.
           EXIT.

       20120-GET-OUTM-ADJ.
             IF OUTM-EFF-DATE(OUTM-IDX2) <= L-SERVICE-FROM-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) >= W-CY-BEGIN-DATE AND
                OUTM-EFF-DATE(OUTM-IDX2) <= W-CY-END-DATE
                 MOVE OUTM-ADJ-FACT(OUTM-IDX2) TO HLD-OUTM-ADJ
             END-IF.
       20120-GET-OUTM-ADJ-EXIT.
           EXIT.


       20121-WI-QUARTILE-ADJ.
                IF H-WINX < WI-QUARTILE-CY2021
                   COMPUTE H-WINX ROUNDED =
                    ((WI-QUARTILE-CY2021 - H-WINX) / 2)
                     + H-WINX
                END-IF.
       20121-WI-QUARTILE-ADJ-EXIT.
           EXIT.

       20122-WI-TRANSITION-ADJ.

            IF L-PSF-SUPPL-WI-IND = '1' AND
               (L-PSF-SUPPL-WI NOT > 0 OR
                L-PSF-SUPPL-WI NOT NUMERIC)
                  MOVE 50 TO A-CLM-RTN-CODE
                  GO TO 20122-WI-TRANSITION-ADJ-EXIT
            END-IF.


            IF L-PSF-SUPPL-WI-IND = '1' AND
               (L-PSF-EFFDT < W-CY-BEGIN-DATE OR
                  L-PSF-EFFDT > W-CY-END-DATE)
                  MOVE 50 TO A-CLM-RTN-CODE
                  GO TO 20122-WI-TRANSITION-ADJ-EXIT
            END-IF.

            IF L-PSF-SUPPL-WI-IND = '1' AND
               L-PSF-SUPPL-WI > 0

              IF (((H-WINX - L-PSF-SUPPL-WI) / L-PSF-SUPPL-WI)
                 < WI-PCT-REDUCT-CY2020)
                   COMPUTE H-WINX ROUNDED =
                      L-PSF-SUPPL-WI * WI-PCT-ADJ-CY2020
              END-IF
            END-IF.

       20122-WI-TRANSITION-ADJ-EXIT.
           EXIT.


       20125-INIT.

             IF OPPS-SRVC-IND (LN-SUB) = 'J1' OR
                OPPS-SRVC-IND (LN-SUB) = 'J2'
                MOVE 'Y' TO C-APC-CLAIM-FLAG
             END-IF.


       20125-INIT-EXIT.
           EXIT.


       20150-INIT.

             MOVE  01  TO A-RETURN-CODE (LN-SUB).


             MOVE OPPS-SRVC-UNITS (LN-SUB) TO H-SRVC-UNITS.
             PERFORM 20250-CALC-DISCOUNT
                THRU 20250-CALC-DISCOUNT-EXIT.

             IF A-RETURN-CODE (LN-SUB) = 42
                GO TO 20150-INIT-EXIT.


             SET W-LP-INDX TO LN-SUB.
             SET W-BD-INDX TO LN-SUB.
             INITIALIZE W-LP-ENTRY (W-LP-INDX).
             INITIALIZE W-BD-ENTRY (W-BD-INDX).

             MOVE ZERO TO A-LITEM-PYMT (LN-SUB)
                          A-LITEM-REIM (LN-SUB)
                          A-ADJ-COIN (LN-SUB)
                          A-RED-COIN (LN-SUB)
                          A-TOTAL-LN-DEDUCT (LN-SUB)
                          A-BLOOD-LN-DEDUCT (LN-SUB).

             MOVE 'N' TO PKG-BLD-DED-LINE-FLAG.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             END-IF.


             IF NOT (OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' H' OR ' K' OR ' L' OR
                ' N' OR ' P' OR ' R' OR ' S' OR ' T' OR ' U' OR
                ' V' OR ' X' OR ' W' OR ' Y' OR ' Z' OR ' M' OR
                'J1' OR 'J2')
                  MOVE  40  TO A-RETURN-CODE (LN-SUB)
                  GO TO 20150-INIT-EXIT
             ELSE
                  MOVE  01  TO A-RETURN-CODE (LN-SUB).


             IF OPPS-SRVC-IND (LN-SUB) = ' A' OR ' B' OR ' C' OR
                ' E' OR ' F' OR ' G' OR ' K' OR ' L' OR ' W' OR
                ' Y' OR ' Z' OR ' M'
                  MOVE  41  TO A-RETURN-CODE (LN-SUB)
                  GO TO 20150-INIT-EXIT.


               IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 6' OR
                                           ' 7' OR ' 8' OR ' 9'


                 IF OPPS-PKG-FLAG (LN-SUB) = '0'  OR '1'  OR '2'  OR
                                             '3'  OR '4'


                   IF  OPPS-LITEM-DR-FLAG (LN-SUB) = ('0' OR '3') OR

                       OPPS-LITEM-ACT-FLAG (LN-SUB) = '1'


                     IF NOT (OPPS-LITEM-ACT-FLAG (LN-SUB)
                                         EQUAL '2' OR '3')


                       IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 0' OR ' 1'
                             OR ' 2' OR ' 3' OR ' 4' OR ' 5' OR ' 6'
                             OR ' 7' OR ' 8' OR ' 9' OR '10' OR '11'
                             OR '12' OR '13' OR '14'         OR '16'
                             OR '17' OR '18' OR '19' OR '20' OR '21'
                             OR '22' OR '23' OR '24'


                         IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '0') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = '9') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Z') OR
                            (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'B')


                MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG

                COMPUTE H-TOT-CHRG = H-TOT-CHRG +
                                     H-SUB-CHRG

                IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG
                END-IF

                IF ( (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4') AND
                     (OPPS-COMP-ADJ-FLAG (LN-SUB) = '00') ) OR
                     PKG-BLD-DED-LINE
                      COMPUTE H-TOT-N-CHRG = H-SUB-CHRG +
                                             H-TOT-N-CHRG
                      MOVE 'Y' TO N-FLAG
                END-IF

             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-SRVC-IND (LN-SUB) = ' N' AND
               (OPPS-LITEM-RVCD (LN-SUB) = '0390' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0392' OR
                OPPS-LITEM-RVCD (LN-SUB) = '0399')
                  COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB) +
                                          H-TOT-38X-39X
             END-IF

                IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "00" AND
                   OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = "  " AND
                   OPPS-SRVC-IND (LN-SUB) = ' N'
                      PERFORM 20170-COMPOSITES
                         THRU 20170-COMPOSITES-EXIT
                END-IF

                IF (OPPS-APC (LN-SUB) = '0000') OR
                   (OPPS-PKG-FLAG (LN-SUB) = '1' OR '2' OR '4')
                      MOVE 42 TO A-RETURN-CODE (LN-SUB)
                      GO TO 20150-INIT-EXIT
                END-IF


                SEARCH ALL WAA-ENTRY
                   AT END
                      MOVE 30 TO A-RETURN-CODE (LN-SUB)
                      GO TO 20150-INIT-EXIT

                   WHEN WAA-APC (WAA-INDX) = OPPS-GRP (LN-SUB)

                      MOVE WAA-PTR (WAA-INDX) TO W-SUB2

                      PERFORM 20175-APC-LOOKUP

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR 'Y'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PFS-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y' OR
                         OPPS-SITE-SRVC-FLAG (LN-SUB) = 'B'
                         COMPUTE H-MIN-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         COMPUTE H-NAT-COIN ROUNDED =
                                 H-APC-PYMT * COIN-RATE-20
                         MOVE    PFS-REIM-RATE TO H-PPCT
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) = 'A'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * PMF-A-REDUCT-2020
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '14'
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * CT-REDUCT-2017
                      END-IF

                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('21' OR '23')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-FILM-REDUCT-2017
                      END-IF


                      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ('22' OR '24')
                         COMPUTE H-APC-PYMT ROUNDED =
                                 H-APC-PYMT * XRAY-CRT-REDUCT-2018
                      END-IF

                      IF OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'X' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'Y' AND
                         OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'B'
                         PERFORM 20180-REDUCE-APC-PYMT
                            THRU 20180-REDUCE-APC-PYMT-EXIT
                      END-IF


                         ELSE
                            MOVE  49  TO A-RETURN-CODE (LN-SUB)
                            GO TO 20150-INIT-EXIT
                       ELSE
                          MOVE  48  TO A-RETURN-CODE (LN-SUB)
                          GO TO 20150-INIT-EXIT
                     ELSE
                        MOVE  47  TO A-RETURN-CODE (LN-SUB)
                        GO TO 20150-INIT-EXIT
                   ELSE
                      MOVE  46  TO A-RETURN-CODE (LN-SUB)
                      GO TO 20150-INIT-EXIT
                 ELSE
                    MOVE  45  TO A-RETURN-CODE (LN-SUB)
                    GO TO 20150-INIT-EXIT
               ELSE
                  MOVE  43  TO A-RETURN-CODE (LN-SUB)
                  GO TO 20150-INIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE H-TOT-38X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' OR ' 6'
                COMPUTE H-TOT-38X-39X = OPPS-SUB-CHRG (LN-SUB)
                             + H-TOT-38X-39X.


             IF H-CLAIM-DEVCR-AMT > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17'
                COMPUTE H-TOT-DEVCR-PYMTS =
                        H-TOT-DEVCR-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF L-PAYER-ONLY-VC-QQ > 0 AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16'
                COMPUTE H-TOT-TPDO-PYMTS =
                        H-TOT-TPDO-PYMTS +
                        H-APC-PYMT
             END-IF.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
                COMPUTE H-QN-TOT-PTD-CHARGES =
                        H-QN-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
                COMPUTE H-QO-TOT-PTD-CHARGES =
                        H-QO-TOT-PTD-CHARGES +
                        OPPS-SUB-CHRG (LN-SUB)
             END-IF.

      *      IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *         COMPUTE H-QP-TOT-PTD-CHARGES =
      *                 H-QP-TOT-PTD-CHARGES +
      *                 OPPS-SUB-CHRG (LN-SUB)
      *      END-IF.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                PERFORM 20300-COIN-DEDUCT
                   THRU 20300-COIN-DEDUCT-EXIT.


             IF A-RETURN-CODE (LN-SUB) = 01 OR 11
                SET W21BD-INDX TO 1
                SEARCH W21BD-ENTRY VARYING W21BD-INDX
                   AT END
                      GO TO 20150-INIT-EXIT
                   WHEN W-2021-BLOOD-HCPCS (W21BD-INDX) =
                                            OPPS-HCPCS (LN-SUB)
                    IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-2021-BLOOD-RANK (W21BD-INDX) TO H-BLOOD-RANK
                     MOVE OPPS-LITEM-DOS (LN-SUB) TO H-BLD-DOS
                     PERFORM 20375-BLOOD-DEDUCT
                        THRU 20375-BLOOD-DEDUCT-EXIT
                    END-IF.

       20150-INIT-EXIT.
           EXIT.


       20170-COMPOSITES.

             MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF.

                PERFORM 20171-SEARCH-CAF
                   THRU 20171-SEARCH-CAF-EXIT.

       20170-COMPOSITES-EXIT.
             EXIT.


       20171-SEARCH-CAF.

             SET W-CMP-INDX TO 1.
             SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

                AT END
                   PERFORM 20172-ADD-ENTRY
                      THRU 20172-ADD-ENTRY-EXIT

                WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                   PERFORM 20173-UPDATE-ENTRY
                      THRU 20173-UPDATE-ENTRY-EXIT.

       20171-SEARCH-CAF-EXIT.
             EXIT.


       20172-ADD-ENTRY.

             ADD 1 TO W-CMP-MAX.

             SET W-CMP-INDX TO W-CMP-MAX.

             PERFORM 20174-STAGE-CMP-ENTRY
                THRU 20174-STAGE-CMP-ENTRY-EXIT
                  UNTIL W-CMP-INDX = 1 OR
                     H-CMP-CAF NOT < W-CMP-PAF (W-CMP-INDX - 1).

             MOVE H-CMP-CAF  TO W-CMP-PAF (W-CMP-INDX).
             MOVE H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       20172-ADD-ENTRY-EXIT.
           EXIT.


       20173-UPDATE-ENTRY.

             ADD H-SUB-CHRG TO W-CMP-TOT-SUB-CHRG (W-CMP-INDX).

       20173-UPDATE-ENTRY-EXIT.
           EXIT.


       20174-STAGE-CMP-ENTRY.

             MOVE W-CMP-ENTRY (W-CMP-INDX - 1) TO
                  W-CMP-ENTRY (W-CMP-INDX).
             SET W-CMP-INDX DOWN BY 1.

       20174-STAGE-CMP-ENTRY-EXIT.
             EXIT.


       20175-APC-LOOKUP.

             IF WAR-DTCD (W-SUB2) NOT > WAD-DTCD (WAD-SUB)

                IF WAR-RATEX (W-SUB2) = 'DELETED'
                   MOVE 30 TO A-RETURN-CODE (LN-SUB)
                   COMPUTE H-TOT-CHRG = H-TOT-CHRG -
                                        H-SUB-CHRG

                ELSE
                   MOVE WAR-RATE (W-SUB2) TO H-APC-PYMT
                   MOVE WAR-RANK (W-SUB2) TO H-RANK
                   MOVE WAR-MINC (W-SUB2) TO H-MIN-COIN
                   MOVE WAR-COIN (W-SUB2) TO H-NAT-COIN
                   MOVE WAR-PPCT (W-SUB2) TO H-PPCT


             ELSE
                   SUBTRACT 1 FROM W-SUB2

                   IF W-SUB2 > WAA-PTR (WAA-INDX - 1)
                      GO TO 20175-APC-LOOKUP

                   ELSE
                      MOVE 0 TO H-APC-PYMT
                                H-RANK
                                H-MIN-COIN
                                H-NAT-COIN
                                H-PPCT.

       20175-APC-LOOKUP-EXIT.
           EXIT.


       20180-REDUCE-APC-PYMT.

             IF ( L-PSF-HOSP-QUAL-IND = ' ' )  AND

                (  (OPPS-SRVC-IND (LN-SUB) = ' P')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' R')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' S' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01491' AND
                           OPPS-GRP (LN-SUB) <= '01537') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01575' AND
                           OPPS-GRP (LN-SUB) <= '01585') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908') AND
                      NOT (OPPS-GRP (LN-SUB) >= '06073' AND
                           OPPS-GRP (LN-SUB) <= '06105'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' T' AND
                      NOT (OPPS-GRP (LN-SUB) >= '01539' AND
                           OPPS-GRP (LN-SUB) <= '01574') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01589' AND
                           OPPS-GRP (LN-SUB) <= '01599') AND
                      NOT (OPPS-GRP (LN-SUB) >= '01901' AND
                           OPPS-GRP (LN-SUB) <= '01908'))  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' U')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' V')  OR

                   (OPPS-SRVC-IND (LN-SUB) = ' X')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J1')  OR

                   (OPPS-SRVC-IND (LN-SUB) = 'J2')  ) THEN
                COMPUTE H-APC-PYMT ROUNDED = H-APC-PYMT * 0.9805
                MOVE 11 TO A-RETURN-CODE (LN-SUB)

             END-IF.


       20180-REDUCE-APC-PYMT-EXIT.
           EXIT.


       20200-CALC-WAGEINDX.

             MOVE WCD-MAX TO WCD-SUB.
             PERFORM UNTIL L-SERVICE-FROM-DATE NOT < WCD-DATE (WCD-SUB)
                 SUBTRACT 1 FROM WCD-SUB
             END-PERFORM.


             SEARCH ALL WCM-ENTRY

                AT END
                   IF W-WINX-LOOKUP
                      MOVE  50  TO A-CLM-RTN-CODE
                   END-IF
                   GO TO 20200-CALC-WAGEINDX-EXIT

                WHEN WCM-CBSA (WCM-INDX) = H-PSF-CBSA
                  MOVE WCM-PTR (WCM-INDX) TO W-SUB3

                  PERFORM 20210-WAGE-LOOKUP.


             IF (H-WINX = 0 OR H-WINX NOT NUMERIC) AND
                 W-WINX-LOOKUP THEN
                MOVE  51  TO A-CLM-RTN-CODE.

       20200-CALC-WAGEINDX-EXIT.
           EXIT.


       20210-WAGE-LOOKUP.

             MOVE WCW-DTCD (W-SUB3) TO W-WCW-DTCD.

             IF W-WCW-DTCD NOT > WCD-DTCD (WCD-SUB) AND

                ( (WCD-DATE (W-WCW-DTCD) >= W-CY-BEGIN-DATE AND
                   WCD-DATE (W-WCW-DTCD) <= W-CY-END-DATE AND
                   H-PSF-CBSA NOT = '   98' AND
                   H-PSF-CBSA NOT = '   99') OR

                  (H-PSF-CBSA = '   98' OR
                   H-PSF-CBSA = '   99') )


                IF W-FLOOR-LOOKUP
                      MOVE WCW-WINX3 (W-SUB3) TO H-WINX
                END-IF
                IF W-WINX-LOOKUP
                   IF L-PSF-SPEC-PYMT-IND = 'Y' THEN
                      IF WCW-WINX2 (W-SUB3) > H-WINX THEN
                         MOVE WCW-WINX2 (W-SUB3) TO H-WINX
                      END-IF
                   ELSE
                      IF WCW-WINX1 (W-SUB3) > H-WINX
                         MOVE WCW-WINX1 (W-SUB3) TO H-WINX
                      END-IF
                   END-IF
                END-IF

             ELSE
                SUBTRACT 1 FROM W-SUB3

                IF W-SUB3 > WCM-PTR (WCM-INDX - 1)
                   GO TO 20210-WAGE-LOOKUP

                ELSE

                   IF W-WINX-LOOKUP
                      MOVE 0 TO H-WINX
                END-IF
             END-IF.

       20210-WAGE-LOOKUP-EXIT.
           EXIT.

       20250-CALC-DISCOUNT.

             IF (H-SRVC-UNITS = 0 AND
                 OPPS-APC (LN-SUB) = '0000')
                 MOVE 42 TO A-RETURN-CODE (LN-SUB)
                 GO TO 20250-CALC-DISCOUNT-EXIT
             ELSE
                IF (H-SRVC-UNITS = 0 AND
                    OPPS-APC (LN-SUB) > '0000')
                    MOVE 1 TO H-SRVC-UNITS.

             IF OPPS-DISC-FACT (LN-SUB) = 1 THEN
                MOVE 1 TO H-DISC-RATE
             ELSE
              IF OPPS-DISC-FACT (LN-SUB) = 2 THEN
                 COMPUTE H-DISC-RATE = (1 + DISC-FRACTION  *
                 (H-SRVC-UNITS - 1)) / H-SRVC-UNITS
              ELSE
               IF OPPS-DISC-FACT (LN-SUB) = 3 THEN
                  COMPUTE H-DISC-RATE = TERM-PROC-DISC
                                     / H-SRVC-UNITS
               ELSE
                IF OPPS-DISC-FACT (LN-SUB) = 4 THEN
                   COMPUTE H-DISC-RATE = (1 + DISC-FRACTION)
                                     / H-SRVC-UNITS
                ELSE
                 IF OPPS-DISC-FACT (LN-SUB) = 5 THEN
                    COMPUTE H-DISC-RATE = DISC-FRACTION
                 ELSE
                  IF OPPS-DISC-FACT (LN-SUB) = 6 THEN
                     COMPUTE H-DISC-RATE = (TERM-PROC-DISC *
                        DISC-FRACTION) / H-SRVC-UNITS
                  ELSE
                   IF OPPS-DISC-FACT (LN-SUB) = 7 THEN
                      COMPUTE H-DISC-RATE = (DISC-FRACTION *
                      (1 + DISC-FRACTION) / H-SRVC-UNITS)
                   ELSE
                    IF OPPS-DISC-FACT (LN-SUB) = 8 THEN
                       MOVE 2 TO H-DISC-RATE
                    ELSE
                     IF OPPS-DISC-FACT (LN-SUB) = 9 THEN
                        COMPUTE H-DISC-RATE = 1 / H-SRVC-UNITS
                     ELSE
                        MOVE  38  TO A-RETURN-CODE (LN-SUB).

       20250-CALC-DISCOUNT-EXIT.
           EXIT.


       20300-COIN-DEDUCT.

             ADD 1 TO W-LNC-MAX.

             SET W-LP-INDX TO W-LNC-MAX.

             PERFORM 20350-STAGE-ENTRY
                THRU 20350-STAGE-ENTRY-EXIT
                   UNTIL W-LP-INDX = 1 OR
                     H-RANK NOT < W-RANK (W-LP-INDX - 1).

             MOVE LN-SUB      TO W-LP-SUB (W-LP-INDX).
             MOVE H-NAT-COIN  TO W-NAT-COIN (W-LP-INDX).
             MOVE H-MIN-COIN  TO W-MIN-COIN (W-LP-INDX).
             MOVE H-SUB-CHRG  TO W-SUB-CHRG (W-LP-INDX).
             MOVE H-APC-PYMT  TO W-APC-PYMT (W-LP-INDX).
             MOVE H-WINX      TO W-WINX (W-LP-INDX).
             MOVE H-RANK      TO W-RANK (W-LP-INDX).
             MOVE H-PPCT      TO W-PPCT (W-LP-INDX).
             MOVE H-DISC-RATE TO W-DISC-RATE (W-LP-INDX).

             IF OPPS-SRVC-IND (LN-SUB) = ' P' THEN
                 MOVE 1 TO W-SRVC-UNITS (W-LP-INDX)

             ELSE
                 MOVE H-SRVC-UNITS TO W-SRVC-UNITS (W-LP-INDX).

             MOVE 0 TO W-RED-COIN (W-LP-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-RED-COIN (W-LP-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       20300-COIN-DEDUCT-EXIT.
           EXIT.


       20350-STAGE-ENTRY.

             MOVE W-LP-ENTRY (W-LP-INDX - 1) TO
                  W-LP-ENTRY (W-LP-INDX).
             SET W-LP-INDX DOWN BY 1.

       20350-STAGE-ENTRY-EXIT.
           EXIT.


       20375-BLOOD-DEDUCT.

             ADD 1 TO W-BLD-MAX.

             SET W-BD-INDX TO W-BLD-MAX.

             PERFORM 20385-STAGE-ENTRY
                THRU 20385-STAGE-ENTRY-EXIT
                   UNTIL W-BD-INDX = 1 OR
                     H-BLD-RNK NOT < W-BD-RNK (W-BD-INDX - 1).

             MOVE LN-SUB TO W-BD-SUB (W-BD-INDX).
             MOVE H-NAT-COIN TO W-BD-NAT-COIN (W-BD-INDX).
             MOVE H-MIN-COIN TO W-BD-MIN-COIN (W-BD-INDX).
             MOVE H-SUB-CHRG TO W-BD-SUB-CHRG (W-BD-INDX).
             MOVE H-APC-PYMT TO W-BD-APC-PYMT (W-BD-INDX).
             MOVE H-WINX     TO W-BD-WINX1 (W-BD-INDX).
             MOVE H-BLOOD-RANK  TO W-BD-RANK (W-BD-INDX).
             MOVE H-BLD-DOS TO W-BD-DOS (W-BD-INDX).
             MOVE H-PPCT     TO W-BD-PPCT (W-BD-INDX).
             MOVE H-DISC-RATE TO W-BD-DISC-RATE (W-BD-INDX).
             MOVE H-SRVC-UNITS TO W-BD-SRVC-UNITS (W-BD-INDX).


             MOVE 0 TO W-BD-RED-COIN (W-BD-INDX).
             PERFORM VARYING PS-SUB FROM 1 BY 1
               UNTIL PS-SUB > L-PSF-APC-LINE-CNT

                  IF L-PSF-APC (PS-SUB) = OPPS-APC (LN-SUB)
                     COMPUTE W-BD-RED-COIN (W-BD-INDX) ROUNDED =
                             L-PSF-RED-COIN (PS-SUB) * H-SRVC-UNITS *
                             H-DISC-RATE
                     MOVE 25 TO A-RETURN-CODE (LN-SUB)
                     MOVE L-PSF-APC-LINE-CNT TO PS-SUB
                  END-IF

             END-PERFORM.

       20375-BLOOD-DEDUCT-EXIT.
           EXIT.


       20385-STAGE-ENTRY.

             MOVE W-BD-ENTRY (W-BD-INDX - 1) TO
                  W-BD-ENTRY (W-BD-INDX).
             SET W-BD-INDX DOWN BY 1.

       20385-STAGE-ENTRY-EXIT.
           EXIT.


       20400-CALCULATE.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.

             IF A-RETURN-CODE (LN-SUB) >  25
                GO TO 20400-CALCULATE-EXIT.

             IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5'
                               OR ' 6' OR ' 7' OR ' 8'
                PERFORM 20550-CALC-STANDARD
                   THRU 20550-CALC-STANDARD-EXIT
             ELSE
                GO TO 20400-CALCULATE-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30 AND
                NOT PKG-BLD-DED-LINE AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' AND
                NOT OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y'

                PERFORM 20450-ADJ-PROC-COIN
                   THRU 20450-ADJ-PROC-COIN-EXIT
             ELSE
                NEXT SENTENCE.

             PERFORM 20500-ADJ-CHRGS
                THRU 20500-ADJ-CHRGS-EXIT.

             IF A-RETURN-CODE (LN-SUB) <  30

                COMPUTE A-TOTAL-CLM-DEDUCT =
                        H-TOTAL-LN-DEDUCT + A-TOTAL-CLM-DEDUCT

                COMPUTE H-TOT-PYMT = H-TOT-PYMT + H-LITEM-PYMT

                COMPUTE A-BLOOD-DEDUCT-DUE =
                        A-BLOOD-DEDUCT-DUE + H-LN-BLOOD-DEDUCT

                COMPUTE A-DEVICE-CREDIT-QD =
                        A-DEVICE-CREDIT-QD + H-LINE-DEVCR-AMT

               MOVE H-LITEM-PYMT      TO A-LITEM-PYMT (LN-SUB)
               MOVE H-LITEM-REIM      TO A-LITEM-REIM (LN-SUB)
               MOVE H-TOTAL-LN-DEDUCT TO A-TOTAL-LN-DEDUCT (LN-SUB)
               MOVE H-LN-BLOOD-DEDUCT TO A-BLOOD-LN-DEDUCT (LN-SUB)
               MOVE H-NAT-COIN        TO A-ADJ-COIN (LN-SUB)
               MOVE H-RED-COIN        TO A-RED-COIN (LN-SUB)


               IF H-RED-COIN > H-NAT-COIN
                  MOVE H-NAT-COIN TO A-RED-COIN (LN-SUB)
               END-IF

               IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                  MOVE 0 TO A-LITEM-PYMT (LN-SUB)
                  MOVE 0 TO A-LITEM-REIM (LN-SUB)
                  COMPUTE H-TOT-PYMT = H-TOT-PYMT - H-LITEM-PYMT
               END-IF
             END-IF.

             MOVE ZERO TO LINE-HOLD-ITEMS.

       20400-CALCULATE-EXIT.
           EXIT.


       20450-ADJ-PROC-COIN.

             MOVE OPPS-LITEM-DOS (LN-SUB) TO H-DCP-DOS.


             IF OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'

                COMPUTE H-NEW-WGNAT ROUNDED =
                      W-NAT-COIN (W-LP-INDX) *
                         (.6 * W-WINX (W-LP-INDX) + .4)

                IF H-NEW-WGNAT > H-IP-LIMIT
                   MOVE H-IP-LIMIT TO H-NEW-WGNAT
                END-IF

                COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                     H-TOTAL-LN-DEDUCT -
                                     H-LITEM-REIM -
                                     H-LN-BLOOD-DEDUCT
                MOVE 1 TO H-DCP-CODE

                PERFORM 20455-SEARCH-KEY
                   THRU 20455-SEARCH-KEY-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   COMPUTE H-NEW-COIN = H-LITEM-PYMT -
                                        H-TOTAL-LN-DEDUCT -
                                        H-LITEM-REIM -
                                        H-LN-BLOOD-DEDUCT

                   MOVE 'Y' TO BLOOD-FLAG

                   MOVE 1 TO H-DCP-CODE

                   PERFORM 20455-SEARCH-KEY
                      THRU 20455-SEARCH-KEY-EXIT

                   MOVE 2 TO H-DCP-CODE

                   ADD 1 TO W-DCP-MAX

                   SET W-DCP-INDX TO W-DCP-MAX

                   PERFORM 20475-STAGE-DCP-ENTRY
                      THRU 20475-STAGE-DCP-ENTRY-EXIT
                        UNTIL W-DCP-INDX = 1 OR
                         H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1)

                   MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                   MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                   MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                   MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                   MOVE OPPS-SRVC-IND (LN-SUB) TO
                               W-DCP-SRVC-IND (W-DCP-INDX).

       20450-ADJ-PROC-COIN-EXIT.
           EXIT.


       20455-SEARCH-KEY.

             SET W-DCP-INDX TO 1.
             SEARCH  W-DCP-ENTRY VARYING W-DCP-INDX

                AT END
                   PERFORM 20460-ADD-ENTRY
                      THRU 20460-ADD-ENTRY-EXIT

                WHEN W-DCP-STAGE (W-DCP-INDX) = H-DCP-STAGE
                   PERFORM 20465-UPDATE-ENTRY
                      THRU 20465-UPDATE-ENTRY-EXIT.

       20455-SEARCH-KEY-EXIT.
           EXIT.


       20460-ADD-ENTRY.
             ADD 1 TO W-DCP-MAX.

             SET W-DCP-INDX TO W-DCP-MAX.

             PERFORM 20475-STAGE-DCP-ENTRY
                THRU 20475-STAGE-DCP-ENTRY-EXIT
                  UNTIL W-DCP-INDX = 1 OR
                     H-DCP-STAGE NOT < W-DCP-STAGE (W-DCP-INDX - 1).

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
                MOVE ZERO TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE ZERO TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE ' X' TO W-DCP-SRVC-IND (W-DCP-INDX)

             ELSE
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-DCP-STAGE TO W-DCP-STAGE (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE ZERO TO W-DCP-COIN2 (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB) TO
                                  W-DCP-SRVC-IND (W-DCP-INDX).

       20460-ADD-ENTRY-EXIT.
           EXIT.


       20465-UPDATE-ENTRY.

             IF OPPS-SRVC-IND (LN-SUB) = ' R'
               ADD H-NEW-COIN TO W-DCP-COIN2 (W-DCP-INDX)

             ELSE
               IF W-DCP-SRVC-IND (W-DCP-INDX) = ' X'
                  PERFORM 20485-REPLACE-TYPE1
                     THRU 20485-REPLACE-TYPE1-EXIT

               ELSE
                  PERFORM 20480-RANK-COIN
                     THRU 20480-RANK-COIN-EXIT.

       20465-UPDATE-ENTRY-EXIT.
           EXIT.


       20475-STAGE-DCP-ENTRY.

             MOVE W-DCP-ENTRY (W-DCP-INDX - 1) TO
                  W-DCP-ENTRY (W-DCP-INDX).
             SET W-DCP-INDX DOWN BY 1.

       20475-STAGE-DCP-ENTRY-EXIT.
             EXIT.


       20480-RANK-COIN.

             IF H-NEW-COIN > W-DCP-COIN1 (W-DCP-INDX)
                MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
                MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
                MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
                MOVE OPPS-SRVC-IND (LN-SUB)
                           TO W-DCP-SRVC-IND (W-DCP-INDX).

       20480-RANK-COIN-EXIT.
           EXIT.


       20485-REPLACE-TYPE1.

             MOVE LN-SUB TO W-DCP-SUB (W-DCP-INDX)
             MOVE H-NEW-COIN TO W-DCP-COIN1 (W-DCP-INDX)
             MOVE H-NEW-WGNAT TO W-DCP-WGNAT (W-DCP-INDX)
             MOVE OPPS-SRVC-IND (LN-SUB)
                         TO W-DCP-SRVC-IND (W-DCP-INDX).

       20485-REPLACE-TYPE1-EXIT.
           EXIT.


       20500-ADJ-CHRGS.


             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (W-SUB-CHRG (W-LP-INDX) < 1.01)
                   MOVE 'Y' TO ST0-FLAG.

             IF ((OPPS-SRVC-IND (LN-SUB) = ' T') OR
                ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                 (OPPS-HCPCS (LN-SUB) > '09999' AND
                  OPPS-HCPCS (LN-SUB) < '70000'))) AND
                (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                   COMPUTE H-TOT-ST-CHRG = W-SUB-CHRG (W-LP-INDX) +
                                           H-TOT-ST-CHRG
                   COMPUTE H-TOT-ST-PYMT = H-LITEM-PYMT +
                                           H-TOT-ST-PYMT.

             IF (OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V'
                 OR ' X' OR ' P' OR ' R' OR ' U' OR 'J1' OR 'J2')
                AND (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')
                AND NOT PKG-BLD-DED-LINE
                   COMPUTE H-TOT-STVX-PYMT = H-LITEM-PYMT +
                                             H-TOT-STVX-PYMT.

       20500-ADJ-CHRGS-EXIT.
           EXIT.


       20550-CALC-STANDARD.


             MOVE 0 TO H-BLOOD-FRACTION.

             PERFORM 20655-SET-BD-HCPCS-FLAG
                THRU 20655-SET-BD-HCPCS-FLAG-EXIT.

             IF C-APC-CLAIM-FLAG = 'Y' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  SET PKG-BLD-DED-LINE TO TRUE
             ELSE
                  MOVE 'N' TO PKG-BLD-DED-LINE-FLAG
             END-IF.


             COMPUTE H-MAX-COIN ROUNDED = (H-IP-LIMIT *
               W-SRVC-UNITS (W-LP-INDX) * W-DISC-RATE (W-LP-INDX)).

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-CLAIM-DEVCR-AMT > 0 AND
                H-TOT-DEVCR-PYMTS > 0
                PERFORM 20550-DEVICE-CREDIT
                   THRU 20550-DEVICE-CREDIT-EXIT.


             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '16' AND
                L-PAYER-ONLY-VC-QQ > 0 AND
                H-TOT-TPDO-PYMTS > 0
                PERFORM 20550-TERM-PROC-DEV-OFF
                   THRU 20550-TERM-PROC-DEV-OFF-EXIT.


             IF (OPPS-SRVC-IND (LN-SUB) =
                 ' S' OR ' V' OR ' T' OR ' P' OR ' X' OR
                 'J1' OR 'J2') THEN
                  PERFORM 20550-SCH-ADJ
                     THRU 20550-SCH-ADJ-EXIT
                  PERFORM 20560-CALC-BENE-DEDUCT
                     THRU 20560-CALC-BENE-DEDUCT-EXIT


             ELSE
               IF (OPPS-SRVC-IND (LN-SUB) = ' H') THEN
                 IF (OPPS-SRVC-IND (LN-SUB) = ' H' AND
                       OPPS-PYMT-IND (LN-SUB) = ' 6')
                   PERFORM 20555-CALC-H-STANDARD
                      THRU 20555-CALC-H-STANDARD-EXIT
                   PERFORM 20560-CALC-BENE-DEDUCT
                      THRU 20560-CALC-BENE-DEDUCT-EXIT
                 ELSE
                   MOVE  44  TO A-RETURN-CODE (LN-SUB)
                   GO TO 20550-CALC-STANDARD-EXIT
                 END-IF


               ELSE
                 IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U' THEN
                   IF OPPS-PYMT-IND (LN-SUB) = ' 1' OR ' 5' OR ' 7' THEN
                      PERFORM 20550-CALC-RU
                         THRU 20550-CALC-RU-EXIT

                      IF PKG-BLD-DED-LINE
                         NEXT SENTENCE
                      END-IF

                      PERFORM 20560-CALC-BENE-DEDUCT
                         THRU 20560-CALC-BENE-DEDUCT-EXIT
                   ELSE
                      MOVE  41  TO A-RETURN-CODE (LN-SUB)
                      GO TO 20550-CALC-STANDARD-EXIT
                   END-IF
                 END-IF
               END-IF
             END-IF.


             IF PKG-BLD-DED-LINE
                MOVE 0 TO H-LITEM-REIM
                          H-TOTAL-LN-DEDUCT
                          H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 20550-CALC-STANDARD-EXIT
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 9' OR '10' OR '23'
                                                OR '24')
                COMPUTE H-LITEM-REIM ROUNDED =
                   H-LITEM-PYMT - H-TOTAL-LN-DEDUCT
                MOVE 0 TO H-NAT-COIN
                          H-MIN-COIN
                          H-MAX-COIN
                          H-RED-COIN
                GO TO 20550-CALC-STANDARD-EXIT
             END-IF.

             COMPUTE H-LITEM-REIM ROUNDED =
                ((H-LITEM-PYMT - H-TOTAL-LN-DEDUCT) -
                  H-LN-BLOOD-DEDUCT) * W-PPCT (W-LP-INDX).
             COMPUTE H-NAT-COIN = H-LITEM-PYMT -
                H-TOTAL-LN-DEDUCT - H-LITEM-REIM - H-LN-BLOOD-DEDUCT.

             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '7' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = '8' OR
                OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y'
                COMPUTE H-MIN-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                COMPUTE H-MAX-COIN ROUNDED =
                        H-LITEM-PYMT * COIN-RATE-20
                MOVE 0  TO H-RED-COIN
                GO TO 20550-CALC-STANDARD-EXIT
             END-IF.


             MOVE W-MIN-COIN (W-LP-INDX) TO  H-MIN-COIN.
             IF H-MIN-COIN > 0

               IF OPPS-SRVC-IND (LN-SUB) =
                  ' H' OR ' R' OR ' U'
                  COMPUTE H-MIN-COIN ROUNDED =
                     H-MIN-COIN * (W-SRVC-UNITS (W-LP-INDX) -
                     (W-SRVC-UNITS (W-LP-INDX) * H-BLOOD-FRACTION)) *
                     W-DISC-RATE (W-LP-INDX)

               ELSE
                  IF OPPS-APC (LN-SUB) = '0158' OR '0159'
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .25

                  ELSE
                     COMPUTE H-MIN-COIN ROUNDED = H-LITEM-PYMT * .2
                  END-IF
               END-IF
             END-IF.


             MOVE W-RED-COIN (W-LP-INDX) TO H-RED-COIN.

             IF (H-RED-COIN  > 0 AND < H-MIN-COIN)
                MOVE H-MIN-COIN TO H-RED-COIN
             ELSE
                IF H-RED-COIN < H-NAT-COIN AND > H-MIN-COIN
                   AND > H-MAX-COIN
                   COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                          (H-RED-COIN - H-MAX-COIN)
                END-IF
             END-IF.

             IF H-NAT-COIN > H-MAX-COIN AND H-RED-COIN = 0 THEN
                COMPUTE H-LITEM-REIM = H-LITEM-REIM +
                                       (H-NAT-COIN - H-MAX-COIN)
                MOVE H-MAX-COIN TO H-NAT-COIN.

       20550-CALC-STANDARD-EXIT.
           EXIT.


       20550-DEVICE-CREDIT.

           COMPUTE H-LINE-DEVCR-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-DEVCR-PYMTS.

           COMPUTE H-LINE-DEVCR-AMT ROUNDED =
                   H-CLAIM-DEVCR-AMT * H-LINE-DEVCR-PYMT-RATE.

       20550-DEVICE-CREDIT-EXIT.
           EXIT.


       20550-TERM-PROC-DEV-OFF.

           COMPUTE H-LINE-TPDO-PYMT-RATE ROUNDED =
                   W-APC-PYMT (W-LP-INDX) / H-TOT-TPDO-PYMTS.

           COMPUTE H-LINE-TPDO-AMT ROUNDED =
                   L-PAYER-ONLY-VC-QQ * H-LINE-TPDO-PYMT-RATE.

           IF W-APC-PYMT (W-LP-INDX) >= H-LINE-TPDO-AMT
              COMPUTE W-APC-PYMT (W-LP-INDX) ROUNDED =
                      W-APC-PYMT (W-LP-INDX) - H-LINE-TPDO-AMT
           ELSE
              MOVE 0 TO W-APC-PYMT (W-LP-INDX)
           END-IF.

       20550-TERM-PROC-DEV-OFF-EXIT.
           EXIT.


       20550-SCH-ADJ.

             MOVE L-PSF-GEO-CBSA TO GEO-CBSA-FLAG.
             MOVE L-PSF-WI-CBSA  TO WI-CBSA-FLAG.
             MOVE L-PSF-PYMT-CBSA TO PYMT-CBSA-FLAG.


             IF (RURAL-GEO OR RURAL-WI OR RURAL-PYMT) AND
                (L-PSF-PROV-TYPE = '16' OR '17' OR '21' OR '22') AND
                (NOT BILL-TYPE-14X) AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '7') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'X') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = '8') AND
                (OPPS-SITE-SRVC-FLAG (LN-SUB) NOT = 'Y')

                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-BD-APC-PYMT (W-BD-INDX) * 1.071)

                ELSE
                     COMPUTE H-SCH-PYMT ROUNDED =
                         (W-APC-PYMT (W-LP-INDX) * 1.071)
                END-IF

             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                     MOVE W-BD-APC-PYMT (W-BD-INDX) TO H-SCH-PYMT

                ELSE
                     MOVE W-APC-PYMT (W-LP-INDX) TO H-SCH-PYMT
                END-IF
             END-IF.


             IF OPPS-SRVC-IND (LN-SUB) = ' R' OR ' U'
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-BD-SRVC-UNITS (W-BD-INDX) *
                             W-BD-DISC-RATE (W-BD-INDX)
                ELSE
                   COMPUTE H-LITEM-PYMT ROUNDED =
                             H-SCH-PYMT *
                             W-SRVC-UNITS (W-LP-INDX) *
                             W-DISC-RATE (W-LP-INDX)
                END-IF

             ELSE
                COMPUTE H-LITEM-PYMT ROUNDED =
                          (((H-SCH-PYMT * .60) *
                               W-WINX (W-LP-INDX)) +
                            (H-SCH-PYMT * .40)) *
                          W-SRVC-UNITS (W-LP-INDX) *
                          W-DISC-RATE (W-LP-INDX)
             END-IF.
             IF OPPS-SITE-SRVC-FLAG (LN-SUB) = 'B' AND
                      L-PSF-PYMT-MODEL-ADJ NUMERIC AND
                      L-PSF-PYMT-MODEL-ADJ > 0

                COMPUTE H-LITEM-PYMT ROUNDED =
                        H-LITEM-PYMT * L-PSF-PYMT-MODEL-ADJ
             END-IF.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '17' AND
                H-LINE-DEVCR-AMT > 0
                IF H-LITEM-PYMT >= H-LINE-DEVCR-AMT
                   COMPUTE H-LITEM-PYMT ROUNDED =
                           H-LITEM-PYMT - H-LINE-DEVCR-AMT
                ELSE
                   MOVE 0 TO H-LITEM-PYMT
                END-IF
             END-IF.


       20550-SCH-ADJ-EXIT.
           EXIT.


       20550-CALC-RU.

             IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                BLD-DEDUC-HCPCS-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                  PERFORM 20550-SET-BLOOD-FRACTION
                     THRU 20550-SET-BLOOD-FRACTION-EXIT

                  PERFORM 20550-ADJ-BLOOD-COST
                     THRU 20550-ADJ-BLOOD-COST-EXIT

                  PERFORM 20550-SCH-ADJ
                     THRU 20550-SCH-ADJ-EXIT

                  COMPUTE H-LN-BLOOD-DEDUCT ROUNDED =
                      H-LITEM-PYMT * H-BLOOD-FRACTION

                  IF PKG-BLD-DED-LINE
                      MOVE H-LN-BLOOD-DEDUCT TO H-LITEM-PYMT
                  END-IF

                  SET W-BD-INDX UP BY 1


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R' AND
                   OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 5' OR ' 6')

                   PERFORM 20550-ADJ-PLATE-COST
                      THRU 20550-ADJ-PLATE-COST-EXIT

                   PERFORM 20550-SCH-ADJ
                      THRU 20550-SCH-ADJ-EXIT


             ELSE
                IF OPPS-SRVC-IND (LN-SUB) = ' R'

                   PERFORM 20550-SCH-ADJ
                      THRU 20550-SCH-ADJ-EXIT
                ELSE
                   IF OPPS-SRVC-IND (LN-SUB) = ' U'
                      PERFORM 20550-SCH-ADJ
                         THRU 20550-SCH-ADJ-EXIT
                   END-IF
                END-IF
             END-IF
             END-IF.

       20550-CALC-RU-EXIT.
           EXIT.


       20550-SET-BLOOD-FRACTION.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                IF H-BENE-PINTS-USED > 0

                   IF W-BD-SRVC-UNITS (W-BD-INDX) <= H-BENE-PINTS-USED
                      MOVE 1 TO H-BLOOD-FRACTION
                      COMPUTE H-BENE-PINTS-USED =
                         H-BENE-PINTS-USED - W-BD-SRVC-UNITS (W-BD-INDX)

                   ELSE
                     IF W-BD-SRVC-UNITS (W-BD-INDX) > H-BENE-PINTS-USED
                        COMPUTE H-BLOOD-FRACTION =
                         H-BENE-PINTS-USED / W-BD-SRVC-UNITS (W-BD-INDX)
                        MOVE 0 TO H-BENE-PINTS-USED
                     ELSE
                        MOVE 0 TO H-BLOOD-FRACTION

                ELSE
                   MOVE 0 TO H-BLOOD-FRACTION

             ELSE
                MOVE 0 TO H-BLOOD-FRACTION.

       20550-SET-BLOOD-FRACTION-EXIT.
           EXIT.


       20550-ADJ-BLOOD-COST.

             MOVE W-BD-SUB (W-BD-INDX) TO LN-SUB.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * H-38X-39X-RATE.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
                COMPUTE W-BD-APC-PYMT (W-BD-INDX) =
                  W-BD-APC-PYMT (W-BD-INDX) * (1 - H-38X-39X-RATE).

       20550-ADJ-BLOOD-COST-EXIT.
           EXIT.


       20550-ADJ-PLATE-COST.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * H-38X-39X-RATE.

           IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 6'
              COMPUTE W-APC-PYMT (W-LP-INDX) =
                W-APC-PYMT (W-LP-INDX) * (1 - H-38X-39X-RATE).

       20550-ADJ-PLATE-COST-EXIT.
           EXIT.


       20555-CALC-H-STANDARD.

             MOVE OPPS-SUB-CHRG (LN-SUB) TO H-SUB-CHRG.

              IF L-PSF-DEVICE-CCR = 0
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG *  L-PSF-OPCOST-RATIO)
              ELSE
                 COMPUTE T-LITEM-PYMT ROUNDED =
                         (H-SUB-CHRG * L-PSF-DEVICE-CCR)
              END-IF.

              IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12' OR
                 OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13' OR
      *          OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
                 PERFORM 20556-CALC-PTD-OFFSET
                    THRU 20556-CALC-PTD-OFFSET-EXIT
              END-IF.

             IF T-LITEM-PYMT < 0 THEN
                MOVE 0 TO H-LITEM-PYMT
             ELSE
                MOVE T-LITEM-PYMT TO H-LITEM-PYMT.

       20555-CALC-H-STANDARD-EXIT.
             EXIT.


       20556-CALC-PTD-OFFSET.

            INITIALIZE H-TOT-PTD-CHARGES
                       H-WA-PTD-OFFSET.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '12'
               MOVE H-QN-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QN-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

            IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '13'
               MOVE H-QO-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
               MOVE H-QO-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
            END-IF.

      *     IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = '15'
      *        MOVE H-QP-TOT-PTD-CHARGES TO H-TOT-PTD-CHARGES
      *        MOVE H-QP-WA-PTD-OFFSET   TO H-WA-PTD-OFFSET
      *     END-IF.

            IF H-TOT-PTD-CHARGES > 0
               COMPUTE W-PTDO-CHRG-RATE ROUNDED =
                       H-SUB-CHRG / H-TOT-PTD-CHARGES
            ELSE
               GO TO 20556-CALC-PTD-OFFSET-EXIT
            END-IF.

            COMPUTE W-PTDO-LINE-OFFSET ROUNDED =
                    W-PTDO-CHRG-RATE *
                    H-WA-PTD-OFFSET.

            IF W-PTDO-LINE-OFFSET <= T-LITEM-PYMT
               COMPUTE T-LITEM-PYMT ROUNDED =
                       T-LITEM-PYMT - W-PTDO-LINE-OFFSET
            ELSE
               MOVE 0 TO T-LITEM-PYMT
            END-IF.


       20556-CALC-PTD-OFFSET-EXIT.
           EXIT.


       20560-CALC-BENE-DEDUCT.

             IF OPPS-PYMT-ADJ-FLAG (LN-SUB) = (' 4' OR ' 9' OR '23'
                                                OR '24')
                GO TO 20560-CALC-BENE-DEDUCT-EXIT.

             IF H-BENE-DEDUCT > 0 THEN
                COMPUTE H-LN-BLD-PYMT =
                        H-LITEM-PYMT - H-LN-BLOOD-DEDUCT

               IF H-BENE-DEDUCT <= H-LN-BLD-PYMT THEN
                 MOVE H-BENE-DEDUCT TO H-TOTAL-LN-DEDUCT
                 MOVE 0 TO H-BENE-DEDUCT

               ELSE
                  COMPUTE H-BENE-DEDUCT =
                          H-BENE-DEDUCT - H-LN-BLD-PYMT
                  MOVE H-LN-BLD-PYMT TO H-TOTAL-LN-DEDUCT
                  MOVE  20  TO A-RETURN-CODE (LN-SUB)
               END-IF
             END-IF.

       20560-CALC-BENE-DEDUCT-EXIT.
           EXIT.


       20600-ADJ-CHRG-OUTL.

             MOVE W-LP-SUB (W-LP-INDX) TO LN-SUB.


             IF (OPPS-SRVC-IND (LN-SUB) = ' H' OR ' N') OR
                (OPPS-PKG-FLAG (LN-SUB) = '4') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '7') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'X') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = '8') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'Y') OR
                (OPPS-SITE-SRVC-FLAG (LN-SUB) = 'B')
                   GO TO 20600-ADJ-CHRG-OUTL-EXIT.


             IF C-APC-CLAIM-FLAG = 'Y' AND
                OPPS-PYMT-ADJ-FLAG (LN-SUB) = ' 5' AND
                OPPS-SRVC-IND (LN-SUB) = ' R'
                  GO TO 20600-ADJ-CHRG-OUTL-EXIT
             END-IF.


             IF (ST0-FLAG = 'Y') AND

                ((OPPS-SRVC-IND (LN-SUB)  = ' T') OR

                 ((OPPS-SRVC-IND (LN-SUB) = ' S') AND
                   (OPPS-HCPCS (LN-SUB) > '09999' AND
                    OPPS-HCPCS (LN-SUB) < '70000'))) AND

                (H-TOT-ST-PYMT > 0)

                  COMPUTE H-CHRG-RATE ROUNDED =
                      (A-LITEM-PYMT (LN-SUB) / H-TOT-ST-PYMT)

                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                      (H-CHRG-RATE * H-TOT-ST-CHRG)


             ELSE
               IF (N-FLAG = 'Y' AND ST0-FLAG = 'N') AND

                  ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                           ' X' OR ' P' OR ' R' OR
                                           ' U' OR 'J1' OR 'J2') AND
                   (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                  (H-TOT-STVX-PYMT > 0)

                    COMPUTE H-CHRG-RATE ROUNDED =
                        (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                    COMPUTE H-SUB-CHRG ROUNDED =
                        (H-CHRG-RATE * H-TOT-N-CHRG)

                    COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                        W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


              IF (N-FLAG = 'Y' AND ST0-FLAG = 'Y') AND

                 ((OPPS-SRVC-IND (LN-SUB) = ' S' OR ' T' OR ' V' OR
                                          ' X' OR ' P' OR ' R' OR
                                          ' U' OR 'J1' OR 'J2') AND
                  (OPPS-PKG-FLAG (LN-SUB) = '0' OR '3')) AND

                 (H-TOT-STVX-PYMT > 0)

                   COMPUTE H-CHRG-RATE ROUNDED =
                       (A-LITEM-PYMT (LN-SUB) / H-TOT-STVX-PYMT)

                   COMPUTE H-SUB-CHRG ROUNDED =
                       (H-CHRG-RATE * H-TOT-N-CHRG)

                   COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                       W-SUB-CHRG (W-LP-INDX) + H-SUB-CHRG.


           IF OPPS-COMP-ADJ-FLAG (LN-SUB) NOT = '00'

              MOVE OPPS-COMP-ADJ-FLAG (LN-SUB) TO H-CMP-CAF
              SET W-CMP-INDX TO 1
              SEARCH W-CMP-ENTRY VARYING W-CMP-INDX

               AT END
                  ADD 0 TO W-SUB-CHRG (W-LP-INDX)

               WHEN W-CMP-PAF (W-CMP-INDX) = H-CMP-CAF
                  COMPUTE W-SUB-CHRG (W-LP-INDX) ROUNDED =
                          W-SUB-CHRG (W-LP-INDX) +
                          W-CMP-TOT-SUB-CHRG (W-CMP-INDX)
           END-IF.


           MOVE ZEROS TO H-LITEM-PYMT-OUTL.
           MOVE A-LITEM-PYMT (LN-SUB) TO H-LITEM-PYMT-OUTL.


               MOVE 1.75 TO H-OUTLIER-FACTOR.
               MOVE .50 TO H-OUTLIER-PCT.

               COMPUTE H-COST ROUNDED =
                  W-SUB-CHRG (W-LP-INDX) * L-PSF-OPCOST-RATIO.

               COMPUTE H-APC-ADJ-PYMT ROUNDED =
                  H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL.

               IF (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999')
                  MOVE 3.4 TO H-OUTLIER-FACTOR
                  COMPUTE H-LITEM-OUTL-PYMT ROUNDED = (H-COST -
                    (H-OUTLIER-FACTOR * H-LITEM-PYMT-OUTL)) *
                     H-OUTLIER-PCT

                   IF H-LITEM-OUTL-PYMT < 0
                      MOVE 0 TO H-LITEM-OUTL-PYMT
                   END-IF


                   IF OPPS-SITE-SRVC-FLAG (LN-SUB) = '0' OR 'Z'
                        COMPUTE H-CMHC-PYMT-TOTAL =
                          H-CMHC-PYMT-TOTAL + H-LITEM-PYMT-OUTL

                        COMPUTE H-CMHC-OUTL-TOTAL =
                          H-CMHC-OUTL-TOTAL + H-LITEM-OUTL-PYMT
                   END-IF

               ELSE

                  IF (H-COST > H-APC-ADJ-PYMT) AND
                     (H-COST > H-LITEM-PYMT-OUTL + 5300)
                       COMPUTE H-LITEM-OUTL-PYMT ROUNDED =
                          (H-COST - H-APC-ADJ-PYMT) * H-OUTLIER-PCT
                  ELSE
                     MOVE ZERO TO H-LITEM-OUTL-PYMT
                  END-IF
               END-IF.

             IF H-LITEM-OUTL-PYMT > 0
               COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT +
                       H-LITEM-OUTL-PYMT.

             IF OPPS-LITEM-ACT-FLAG (LN-SUB) = '4'
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT.


             IF (OPPS-SITE-SRVC-FLAG (LN-SUB) = '6')
                AND H-LITEM-OUTL-PYMT > 0
                COMPUTE H-OUTLIER-PYMT = H-OUTLIER-PYMT -
                        H-LITEM-OUTL-PYMT
                MOVE 0 TO H-LITEM-OUTL-PYMT
                MOVE 02 TO A-CLM-RTN-CODE.


       20600-ADJ-CHRG-OUTL-EXIT.
           EXIT.


       20610-CMHC-OUTL-CAP.
             IF ( (L-PSF-PROV-3456 >= '1400' AND
                   L-PSF-PROV-3456 <= '1499') OR
                  (L-PSF-PROV-3456 >= '4600' AND
                   L-PSF-PROV-3456 <= '4799') OR
                  (L-PSF-PROV-3456 >= '4900' AND
                   L-PSF-PROV-3456 <= '4999') ) AND
                H-CMHC-OUTL-TOTAL > 0

                COMPUTE H-CMHC-PYMT-TOTAL =  H-CMHC-PYMT-TOTAL +
                        L-PRIOR-PYMT-TOTAL

                COMPUTE H-CMHC-OUTL-TOTAL =  H-CMHC-OUTL-TOTAL +
                        L-PRIOR-OUTL-TOTAL

                COMPUTE H-CMHC-OUTLIER-PCT ROUNDED =
                   H-CMHC-OUTL-TOTAL / H-CMHC-PYMT-TOTAL

                IF H-CMHC-OUTLIER-PCT > CMHC-OUTL-CAP-PCT
                   MOVE 0 TO H-OUTLIER-PYMT
                   MOVE 02 TO A-CLM-RTN-CODE
                END-IF
             END-IF.

       20610-CMHC-OUTL-CAP-EXIT.
           EXIT.


       20655-SET-BD-HCPCS-FLAG.

           MOVE 'N' TO BLD-DEDUC-HCPCS-FLAG.

           IF OPPS-HCPCS(LN-SUB) = ('P9010' OR
                                    'P9021' OR
                                    'P9051' OR
                                    'P9016' OR
                                    'P9038' OR
                                    'P9056' OR
                                    'P9057' OR
                                    'P9058' OR
                                    'P9040' OR
                                    'P9054' OR
                                    'P9039' OR
                                    'P9022'   )

              MOVE 'Y' TO BLD-DEDUC-HCPCS-FLAG
           END-IF.

       20655-SET-BD-HCPCS-FLAG-EXIT.
           EXIT.


       20800-ADJ-STV-REIM.

             IF W-DCP-CODE (W-DCP-INDX) = 1
                PERFORM 20810-PROCESS-TYPE1
                   THRU 20810-PROCESS-TYPE1-EXIT
             ELSE
                PERFORM 20840-PROCESS-TYPE2
                   THRU 20840-PROCESS-TYPE2-EXIT.

       20800-ADJ-STV-REIM-EXIT.
           EXIT.


       20810-PROCESS-TYPE1.

             IF W-DCP-COIN2 (W-DCP-INDX) > 0

                MOVE W-DCP-DOS (W-DCP-INDX) TO H-DCP-DOS
                MOVE W-DCP-COIN1 (W-DCP-INDX) TO H-TOTAL

                COMPUTE H-RATIO =
                   (H-IP-LIMIT - W-DCP-COIN1 (W-DCP-INDX)) /
                                 W-DCP-COIN2 (W-DCP-INDX)

                IF H-RATIO < 0
                    MOVE 0 TO H-RATIO.

             IF H-RATIO > 1
                MOVE 1 TO H-RATIO.

       20810-PROCESS-TYPE1-EXIT.
           EXIT.


       20840-PROCESS-TYPE2.

             IF W-DCP-DOS (W-DCP-INDX) = H-DCP-DOS

                MOVE W-DCP-SUB (W-DCP-INDX) TO LN-SUB

                COMPUTE H-SHIFT =
                    W-DCP-COIN2 (W-DCP-INDX) * (1 - H-RATIO)

                COMPUTE H-TOTAL =
                     A-ADJ-COIN (LN-SUB) + H-TOTAL - H-SHIFT

                IF H-TOTAL > H-IP-LIMIT
                   COMPUTE H-SHIFT = H-SHIFT + H-TOTAL - H-IP-LIMIT
                END-IF

                COMPUTE A-ADJ-COIN (LN-SUB) =
                    A-ADJ-COIN (LN-SUB) - H-SHIFT

                COMPUTE A-LITEM-REIM (LN-SUB) =
                    A-LITEM-REIM (LN-SUB) + H-SHIFT

                   MOVE 22 TO A-RETURN-CODE (LN-SUB)

             END-IF.

       20840-PROCESS-TYPE2-EXIT.
           EXIT.


       20900-END-PRICE-RTN.

             MOVE H-TOT-CHRG TO A-TOT-CLM-CHRG.
             MOVE H-TOT-PYMT TO A-TOT-CLM-PYMT.

             COMPUTE A-BLOOD-PINTS-USED =
                     H-BENE-BLOOD-PINTS - H-BENE-PINTS-USED.

             IF H-OUTLIER-PYMT > 0
                MOVE H-OUTLIER-PYMT TO A-OUTLIER-PYMT.

       20900-END-PRICE-RTN-EXIT.
           EXIT.
