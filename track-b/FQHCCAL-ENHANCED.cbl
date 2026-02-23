       IDENTIFICATION DIVISION.
       PROGRAM-ID.        FQHCCAL.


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

       01  W-STORAGE-REF                  PIC X(44)  VALUE
           'FQHCV2016.1 - W O R K I N G   S T O R A G E'.


       01  CAL-VERSION                    PIC X(07)  VALUE 'C2018.1'.


       COPY COPYGAF.


       COPY COPYBASE.


       COPY COPYADD.


       COPY COPYGFTF.


       COPY COPYCALC REPLACING ==CALC== BY ==FQHC-CALC==.


       01  WORK-AREA.
           05  PROGRAM-CONSTANTS.
               10  W-FQHC-PPS-START-DATE  PIC 9(08) VALUE 20141001.
               10  W-GFTF-PPS-START-DATE  PIC 9(08) VALUE 20160101.
               10  W-COIN-RATE            PIC 9V99  VALUE 0.20.
           05  TABLE-INDEXES.
               10  LN-SUB                 PIC S9(07) COMP-3  VALUE ZERO.
               10  GAF-INDX2              PIC S9(07) COMP-3  VALUE ZERO.


       01  W-RATE-DETAIL.
           05  W-RATE-EFF-DATE            PIC 9(8).
           05  W-RATE-AMOUNT              PIC 9(5)V9(2).
           05  W-RATE-ADJ-FACTOR          PIC 9(1)V9(4).
       01  W-RATE-FLAT REDEFINES W-RATE-DETAIL PIC X(20).

       01  W-AUDIT-LOG-LINE               PIC X(80).
       01  W-AUDIT-LABEL                  PIC X(15)
                                          VALUE 'RATE-EFF:'.

       01  WS-CALC-PROGRAM                PIC X(8).

       01  WS-ERROR-COUNT                 PIC 9(5)   VALUE ZERO.
       01  WS-ERROR-TYPE                  PIC X(1)   VALUE SPACES.
           88  WS-VALIDATION-ERROR        VALUE 'V'.
           88  WS-RATE-ERROR              VALUE 'R'.
           88  WS-SYSTEM-ERROR            VALUE 'E'.

       01  WS-HCPCS-VALID-FLAG            PIC X(1)   VALUE 'N'.
           88  WS-HCPCS-IS-VALID          VALUE 'Y'.
           88  WS-HCPCS-IS-INVALID        VALUE 'N'.


       01  HOLD-VARIABLES.


           05  HOLD-CLAIM-LEVEL-ITEMS.

               10  HC-CLAIM-O.
                   15  HC-CALC-VERS          PIC X(07).
                   15  HC-TOT-CLM-PYMT       PIC 9(09)V99.
                   15  HC-TOT-CLM-COIN       PIC 9(09)V99.
                   15  HC-GEO-ADJ-FACT       PIC 9(01)V9(04).
                   15  HC-CLM-RETURN-CODE    PIC 9(02).

               10  HC-TOT-CLM-REIM           PIC 9(09)V99.

               10  HC-MA-CLAIM-FLAG          PIC X.
                   88  MA-CLAIM                VALUE 'Y'.
               10  HC-GFTF-CLAIM-FLAG        PIC X.
                   88  GFTF-CLAIM              VALUE 'Y'.


           05  HOLD-LINE-LEVEL-ITEMS.

               10  HL-LINE-O.
                   15  HL-LITEM-PYMT         PIC 9(09)V99.
                   15  HL-LITEM-ADD-ON-PYMT  PIC 9(09)V99.
                   15  HL-LITEM-COIN         PIC 9(09)V99.
                   15  HL-LITEM-RETURN-CODE  PIC 9(02).

               10  HL-LITEM-REIM             PIC 9(09)V99.
               10  HL-PPS-RATE               PIC 9(09)V99.
               10  HL-PPS-RATE-PRE-ADD-ON    PIC 9(09)V99.
               10  HL-MEDICARE-APPROVED-AMT  PIC 9(09)V99.
               10  HL-BASE-COIN-AMT          PIC 9(09)V99.

               10  HL-SERVICE-LINE.
                   15  HL-LINE-LEVEL-INPUT.
                       20  HL-HCPCS               PIC X(05).
                           88  MEDICAL-VISIT        VALUE 'G0466',
                                                          'G0467',
                                                          'G0468'.
                           88  MENTAL-VISIT         VALUE 'G0469',
                                                          'G0470'.
                           88  MEDICAL-NEW          VALUE 'G0466'.
                           88  MEDICAL-ESTAB        VALUE 'G0467'.
                           88  MEDICAL-IPPE-AWV     VALUE 'G0468'.
                           88  MENTAL-HEALTH-NEW    VALUE 'G0469'.
                           88  MENTAL-HEALTH-ESTAB  VALUE 'G0470'.
                       20  HL-MODIFIERS.
                           25  HL-MODIFIER-1      PIC X(02).
                           25  HL-MODIFIER-2      PIC X(02).
                           25  HL-MODIFIER-3      PIC X(02).
                           25  HL-MODIFIER-4      PIC X(02).
                           25  HL-MODIFIER-5      PIC X(02).
                       20  HL-LINE-SRVC-DATE      PIC 9(08).
                       20  HL-REVENUE-CODE        PIC X(04).
                           88 MA-CLAIM-REV       VALUE '0519'.
                       20  HL-TOT-UNITS           PIC 9(09).
                       20  HL-COV-UNITS           PIC 9(09).
                       20  HL-COV-CHARGES         PIC 9(09)V99.
                   15  HL-IOCE-LINE-FLAGS.
                       20  HL-SRVC-IND            PIC X(02).
                       20  HL-PYMT-IND            PIC X(02).
                           88  TELEHEALTH        VALUE ' 2'.
                           88  PAID-LINE         VALUE '10', '13', '14'.
                           88  PAID-ENCOUNTER    VALUE '10'.
                           88  NOT-PAID          VALUE '11'.
                           88  NO-ADDTNL-PYMT    VALUE '12'.
                           88  PAID-WITH-ADD-ON  VALUE '13'.
                           88  PAID-GFTF         VALUE '14'.
                       20  HL-DISCOUNT-FACT       PIC 9(01).
                       20  HL-LITEM-DENY-REJ-FLAG PIC X(01).
                           88  NOT-DENY-REJECT   VALUE '0'.
                       20  HL-PKG-FLAG            PIC X(01).
                           88  NOT-PKG           VALUE '0'.
                           88  PKG-ENCOUNTER     VALUE '5'.
                           88  PKG-PREVENTIVE    VALUE '6'.
                       20  HL-PYMT-ADJ-FLAG       PIC X(02).
                       20  HL-PYMT-METHOD-FLAG    PIC X(01).
                           88  FQHC-PPS-SERVICE  VALUE '5'.
                       20  HL-LITEM-ACT-FLAG      PIC X(01).
                           88  NON-COVERED       VALUE '5'.
                       20  HL-COMP-ADJ-FLAG       PIC X(02).
                           88  OTHER-LINE        VALUE '00'.
                           88  MEDICAL-LINE      VALUE '01'.
                           88  MENTAL-LINE       VALUE '02'.
                           88  MOD59-LINE        VALUE '03'.

               10  HL-DAY-SUMMARY.
                   15  HL-DS-DATE                       PIC 9(08).
                   15  HL-DS-BASE-PMT-RATE              PIC 9(05)V99.
                   15  HL-DS-GAF                        PIC 9(02)V9(03).
                   15  HL-DS-ADD-ON-PMT-RATE            PIC 9(02)V9(04).
                   15  HL-DS-TOT-MEDICAL-CHRGS          PIC 9(09)V99.
                   15  HL-DS-TOT-MENTAL-CHRGS           PIC 9(09)V99.
                   15  HL-DS-TOT-MOD59-CHRGS            PIC 9(09)V99.
                   15  HL-DS-TOT-PREVENTIVE-CHRGS       PIC 9(09)V99.
                   15  HL-DS-MEDICAL-PAID-LINE-FLAG     PIC X.
                       88  MEDICAL-PAID-LINE-PRESENT        VALUE 'Y'.
                   15  HL-DS-MENTAL-PAID-LINE-FLAG      PIC X.
                       88  MENTAL-PAID-LINE-PRESENT         VALUE 'Y'.
                   15  HL-DS-MOD59-PAID-LINE-FLAG       PIC X.
                       88  MOD59-PAID-LINE-PRESENT          VALUE 'Y'.
                   15  HL-DS-OTHER-PKG-LINE-FLAG        PIC X.
                       88  OTHER-PKG-LINE-PRESENT           VALUE 'Y'.
                   15  HL-DS-PREVENTIVE-LINE-FLAG       PIC X.
                       88  PREVENTIVE-LINE-PRESENT          VALUE 'Y'.


       01  W-DAY-SUM-MAX                   PIC S9(07)  COMP-3 VALUE +0.
       01  W-DAY-SUM-TBL.
           05  W-DAY-SUM-ENTRY OCCURS 0 TO 450 TIMES
                 DEPENDING ON W-DAY-SUM-MAX
                 INDEXED BY W-DS-INDX.
               10 W-DS-DATE                         PIC 9(08).
               10 W-DS-BASE-PMT-RATE                PIC 9(05)V99.
               10 W-DS-GAF                          PIC 9(02)V9(03).
               10 W-DS-ADD-ON-PMT-RATE              PIC 9(02)V9(04).
               10 W-DS-TOT-MEDICAL-CHRGS            PIC 9(09)V99.
               10 W-DS-TOT-MENTAL-CHRGS             PIC 9(09)V99.
               10 W-DS-TOT-MOD59-CHRGS              PIC 9(09)V99.
               10 W-DS-TOT-PREVENTIVE-CHRGS         PIC 9(09)V99.
               10 W-DS-MEDICAL-PAID-LINE-FLAG       PIC X.
               10 W-DS-MENTAL-PAID-LINE-FLAG        PIC X.
               10 W-DS-MOD59-PAID-LINE-FLAG         PIC X.
               10 W-DS-OTHER-PKG-LINE-FLAG          PIC X.
               10 W-DS-PREVENTIVE-LINE-FLAG         PIC X.


       LINKAGE SECTION.


       01  INPUT-RECORD.
           05  I-CLAIM-LEVEL-INPUT.
               10  I-PROVIDER-NUMBER          PIC X(06).
               10  I-CARRIER-LOCALITY.
                   15  I-CARRIER              PIC X(05).
                   15  I-LOCALITY             PIC X(02).
               10  I-MA-PLAN-AMT              PIC 9(09)V99.
               10  I-SRVC-FROM-DATE           PIC 9(08).
               10  I-SRVC-THRU-DATE           PIC 9(08).
               10  I-SRVC-LINE-CNT            PIC 9(03).
           05  I-SERVICE-LINE OCCURS 450 TIMES
                     DEPENDING ON I-SRVC-LINE-CNT.
               10  I-LINE-LEVEL-INPUT.
                   15  I-HCPCS                PIC X(05).
                   15  I-MODIFIERS.
                       20  I-MODIFIER-1       PIC X(02).
                       20  I-MODIFIER-2       PIC X(02).
                       20  I-MODIFIER-3       PIC X(02).
                       20  I-MODIFIER-4       PIC X(02).
                       20  I-MODIFIER-5       PIC X(02).
                   15  I-LINE-SRVC-DATE       PIC 9(08).
                   15  I-REVENUE-CODE         PIC X(04).
                   15  I-TOT-UNITS            PIC 9(09).
                   15  I-COV-UNITS            PIC 9(09).
                   15  I-COV-CHARGES          PIC 9(09)V99.
               10  I-IOCE-LINE-FLAGS.
                   15  I-SRVC-IND             PIC X(02).
                   15  I-PYMT-IND             PIC X(02).
                   15  I-DISCOUNT-FACT        PIC 9(01).
                   15  I-LITEM-DENY-REJ-FLAG  PIC X(01).
                   15  I-PKG-FLAG             PIC X(01).
                   15  I-PYMT-ADJ-FLAG        PIC X(02).
                   15  I-PYMT-METHOD-FLAG     PIC X(01).
                   15  I-LITEM-ACT-FLAG       PIC X(01).
                   15  I-COMP-ADJ-FLAG        PIC X(02).


       01  OUTPUT-RECORD.
           05  O-CLAIM-LEVEL-OUTPUT.
               10  O-CALC-VERS                PIC X(07).
               10  O-TOT-CLM-PYMT             PIC 9(09)V99.
               10  O-TOT-CLM-COIN             PIC 9(09)V99.
               10  O-GEO-ADJ-FACT             PIC 9(01)V9(04).
               10  O-CLM-RETURN-CODE          PIC 9(02).
           05  O-LINE-LEVEL-OUTPUT OCCURS 450 TIMES
                   DEPENDING ON I-SRVC-LINE-CNT.
               10  O-LITEM-PYMT               PIC 9(09)V99.
               10  O-LITEM-ADD-ON-PYMT        PIC 9(09)V99.
               10  O-LITEM-COIN               PIC 9(09)V99.
               10  O-LITEM-RETURN-CODE        PIC 9(02).


       PROCEDURE DIVISION  USING INPUT-RECORD
                                 OUTPUT-RECORD.


       0000-MAIN-CONTROL.


             PERFORM 1000-INITIALIZE-ALL
                THRU 1000-INITIALIZE-ALL-EXIT.


              IF I-SRVC-FROM-DATE NUMERIC AND
                 I-SRVC-FROM-DATE >= W-FQHC-PPS-START-DATE
                 MOVE 01 TO O-CLM-RETURN-CODE
                            HC-CLM-RETURN-CODE
                 PERFORM 2000-PROCESS-CLAIM
                    THRU 2000-PROCESS-CLAIM-EXIT


              ELSE
                 MOVE 02 TO O-CLM-RETURN-CODE
              END-IF.


              GOBACK.


       1000-INITIALIZE-ALL.


             INITIALIZE HOLD-VARIABLES
                        O-CLAIM-LEVEL-OUTPUT.

             INITIALIZE W-RATE-DETAIL.
             MOVE ZERO TO WS-ERROR-COUNT.
             MOVE SPACES TO WS-ERROR-TYPE.
             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

             MOVE 1.0000 TO FQHC-CALC-RURAL-ADJ.
             MOVE 1.0000 TO FQHC-CALC-URBAN-ADJ.
             MOVE 00250.00 TO FQHC-CALC-THRESHOLD.
             SET FQHC-CALC-OVERRIDE-OFF TO TRUE.


             PERFORM VARYING LN-SUB FROM 1 BY 1
               UNTIL LN-SUB > 450
                     INITIALIZE O-LINE-LEVEL-OUTPUT (LN-SUB)
                     INITIALIZE W-DAY-SUM-ENTRY (LN-SUB)
             END-PERFORM.


             MOVE CAL-VERSION TO O-CALC-VERS
                                 HC-CALC-VERS.

       1000-INITIALIZE-ALL-EXIT.
           EXIT.


       2000-PROCESS-CLAIM.


             PERFORM 3000-VALIDATE-LINE
                THRU 3000-VALIDATE-LINE-EXIT
                  VARYING LN-SUB FROM 1 BY 1
                    UNTIL LN-SUB > I-SRVC-LINE-CNT.

             SET W-DS-INDX TO W-DAY-SUM-MAX.
             MOVE W-DS-GAF (W-DS-INDX) TO HC-GEO-ADJ-FACT.


             IF W-DAY-SUM-MAX > 0
                PERFORM 4000-PROCESS-LINE
                   THRU 4000-PROCESS-LINE-EXIT
                     VARYING LN-SUB FROM 1 BY 1
                       UNTIL LN-SUB > I-SRVC-LINE-CNT.


             PERFORM 5000-END-PRICE-RTN
                THRU 5000-END-PRICE-RTN-EXIT.

       2000-PROCESS-CLAIM-EXIT.
           EXIT.


       3000-VALIDATE-LINE.

             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.


             IF PAID-GFTF
                SET GFTF-CLAIM TO TRUE
                IF I-SRVC-FROM-DATE < W-GFTF-PPS-START-DATE
                   MOVE 02 TO O-CLM-RETURN-CODE
                   INITIALIZE HL-SERVICE-LINE
                   GOBACK
                END-IF
             END-IF.


             IF MA-CLAIM-REV
                IF I-MA-PLAN-AMT > 0
                   SET MA-CLAIM TO TRUE
                ELSE
                   MOVE 17 TO O-LITEM-RETURN-CODE (LN-SUB)
                   MOVE 'V' TO WS-ERROR-TYPE
                   INITIALIZE HL-SERVICE-LINE
                   GO TO 6000-ERROR-HANDLER
                END-IF
             END-IF.


             PERFORM 3100-CHECK-IOCE-FLAGS
                THRU 3100-CHECK-IOCE-FLAGS-EXIT.

             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10 OR
                NOT-PAID OR
                TELEHEALTH
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.


             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.

             IF WS-HCPCS-IS-INVALID
                MOVE 25 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.


             IF GFTF-CLAIM
                SET GFTF-INDX TO 1
                PERFORM 3220-GET-GFTF-PMT-RATE
                   THRU 3220-GET-GFTF-PMT-RATE-EXIT
                   VARYING GFTF-INDX FROM 1 BY 1
                   UNTIL (GFTF-INDX > GFTF-MAX) OR
                         (GFTF-EFFDATE (GFTF-INDX) > HL-LINE-SRVC-DATE)


             ELSE
                SET BASE-INDX TO 1
                PERFORM 3200-GET-BASE-PMT-RATE
                   THRU 3200-GET-BASE-PMT-RATE-EXIT
                   VARYING BASE-INDX FROM 1 BY 1
                   UNTIL (BASE-INDX > BASE-MAX) OR
                         (BASE-EFFDATE (BASE-INDX) > HL-LINE-SRVC-DATE)
             END-IF.


             IF HL-DS-BASE-PMT-RATE = 0
                MOVE 18 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.


             IF GFTF-CLAIM
                MOVE 1 TO HL-DS-ADD-ON-PMT-RATE
             ELSE
                SET ADD-INDX TO 1
                PERFORM 3300-GET-ADD-ON-PMT-RATE
                   THRU 3300-GET-ADD-ON-PMT-RATE-EXIT
                   VARYING ADD-INDX FROM 1 BY 1
                   UNTIL (ADD-INDX > ADD-MAX) OR
                         (ADD-EFFDATE (ADD-INDX) > HL-LINE-SRVC-DATE)
             END-IF.

             IF HL-DS-ADD-ON-PMT-RATE = 0
                MOVE 20 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.


             IF GFTF-CLAIM
                MOVE 1 TO HL-DS-GAF
             ELSE
                SET GAF-INDX TO 1
                PERFORM 3400-GET-GAF
                   THRU 3400-GET-GAF-EXIT
             END-IF.

             IF HL-DS-GAF = 0
                MOVE 19 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.


             MOVE HL-LINE-SRVC-DATE TO W-RATE-EFF-DATE.
             MOVE HL-DS-BASE-PMT-RATE TO W-RATE-AMOUNT.
             MOVE HL-DS-GAF TO W-RATE-ADJ-FACTOR.


             PERFORM 3500-LOAD-DAY-SUMMARY-TBL
                THRU 3500-LOAD-DAY-SUMMARY-TBL-EXIT.


             INITIALIZE HL-SERVICE-LINE.

       3000-VALIDATE-LINE-EXIT.
           EXIT.


       3100-CHECK-IOCE-FLAGS.

             IF NON-COVERED
                MOVE 15 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.


             IF NOT NOT-DENY-REJECT
                MOVE 14 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.


             IF NOT ( TELEHEALTH       OR
                      PAID-ENCOUNTER   OR
                      NOT-PAID         OR
                      NO-ADDTNL-PYMT   OR
                      PAID-WITH-ADD-ON OR
                      PAID-GFTF )
                MOVE 11 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.


             IF NOT ( NOT-PKG        OR
                      PKG-ENCOUNTER  OR
                      PKG-PREVENTIVE    )
                MOVE 13 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.


             IF NOT FQHC-PPS-SERVICE
                MOVE 10 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.


             IF NOT ( OTHER-LINE   OR
                      MEDICAL-LINE OR
                      MENTAL-LINE  OR
                      MOD59-LINE      )
                MOVE 12 TO O-LITEM-RETURN-CODE (LN-SUB).

       3100-CHECK-IOCE-FLAGS-EXIT.
             EXIT.


       3200-GET-BASE-PMT-RATE.

             MOVE BASE-PMT-RATE (BASE-INDX) TO HL-DS-BASE-PMT-RATE.

       3200-GET-BASE-PMT-RATE-EXIT.
             EXIT.


       3220-GET-GFTF-PMT-RATE.

             MOVE GFTF-PMT-RATE (GFTF-INDX) TO HL-DS-BASE-PMT-RATE.

       3220-GET-GFTF-PMT-RATE-EXIT.
             EXIT.


       3300-GET-ADD-ON-PMT-RATE.

             MOVE ADD-ON-PMT-RATE (ADD-INDX) TO HL-DS-ADD-ON-PMT-RATE.

       3300-GET-ADD-ON-PMT-RATE-EXIT.
             EXIT.


       3400-GET-GAF.

           SET GAF-INDX TO 1.
           SEARCH GAF-ENTRY VARYING GAF-INDX

              AT END
                 GO TO 3400-GET-GAF-EXIT

              WHEN GAF-CARRIER-LOC (GAF-INDX) = I-CARRIER-LOCALITY
                 SET GAF-INDX2 TO GAF-INDX

                     PERFORM 3410-GET-EFFECTIVE-GAF
                        THRU 3410-GET-EFFECTIVE-GAF-EXIT
                        VARYING GAF-INDX2 FROM GAF-INDX BY 1
                        UNTIL GAF-CARRIER-LOC (GAF-INDX2) NOT =
                              I-CARRIER-LOCALITY OR
                              GAF-INDX2 > GAF-MAX.

       3400-GET-GAF-EXIT.
             EXIT.


       3410-GET-EFFECTIVE-GAF.

             IF GAF-EFFDATE (GAF-INDX2) <= HL-LINE-SRVC-DATE
                MOVE GAF-RATE (GAF-INDX2) TO HL-DS-GAF.

       3410-GET-EFFECTIVE-GAF-EXIT.
             EXIT.


       3500-LOAD-DAY-SUMMARY-TBL.

             PERFORM 3510-SEARCH-DAY-SUM-TBL
                THRU 3510-SEARCH-DAY-SUM-TBL-EXIT.

             INITIALIZE HL-DAY-SUMMARY.

       3500-LOAD-DAY-SUMMARY-TBL-EXIT.
             EXIT.


       3510-SEARCH-DAY-SUM-TBL.

             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

                AT END
                   PERFORM 3520-ADD-ENTRY
                      THRU 3520-ADD-ENTRY-EXIT

                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   PERFORM 3530-UPDATE-ENTRY
                      THRU 3530-UPDATE-ENTRY-EXIT.

       3510-SEARCH-DAY-SUM-TBL-EXIT.
             EXIT.


       3520-ADD-ENTRY.

             ADD 1 TO W-DAY-SUM-MAX.

             SET W-DS-INDX TO W-DAY-SUM-MAX.
             INITIALIZE W-DAY-SUM-ENTRY (W-DS-INDX).

             PERFORM 3540-STAGE-ENTRY
                THRU 3540-STAGE-ENTRY-EXIT
                  UNTIL W-DS-INDX = 1 OR
                     HL-LINE-SRVC-DATE NOT <
                       W-DS-DATE (W-DS-INDX - 1).

             MOVE HL-LINE-SRVC-DATE TO HL-DS-DATE.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.

       3520-ADD-ENTRY-EXIT.
           EXIT.


       3530-UPDATE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO HL-DAY-SUMMARY.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.

       3530-UPDATE-ENTRY-EXIT.
           EXIT.


       3540-STAGE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX - 1) TO
                  W-DAY-SUM-ENTRY (W-DS-INDX).
             SET  W-DS-INDX DOWN BY 1.

       3540-STAGE-ENTRY-EXIT.
             EXIT.


       3550-UPDATE-FLAGS-CHARGES.

             IF MEDICAL-LINE
                COMPUTE HL-DS-TOT-MEDICAL-CHRGS =
                        HL-DS-TOT-MEDICAL-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MEDICAL-PAID-LINE-PRESENT TO TRUE.

             IF MENTAL-LINE
                COMPUTE HL-DS-TOT-MENTAL-CHRGS =
                        HL-DS-TOT-MENTAL-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MENTAL-PAID-LINE-PRESENT TO TRUE.

             IF MOD59-LINE
                COMPUTE HL-DS-TOT-MOD59-CHRGS =
                        HL-DS-TOT-MOD59-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MOD59-PAID-LINE-PRESENT TO TRUE.

             IF NO-ADDTNL-PYMT AND PKG-ENCOUNTER
                SET OTHER-PKG-LINE-PRESENT TO TRUE.

             IF NO-ADDTNL-PYMT AND PKG-PREVENTIVE
                SET PREVENTIVE-LINE-PRESENT TO TRUE
                COMPUTE HL-DS-TOT-PREVENTIVE-CHRGS =
                        HL-DS-TOT-PREVENTIVE-CHRGS +
                        HL-COV-CHARGES.

             MOVE HL-DAY-SUMMARY TO W-DAY-SUM-ENTRY (W-DS-INDX).

       3550-UPDATE-FLAGS-CHARGES-EXIT.
             EXIT.


       3600-VALIDATE-HCPCS.

             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

             IF HL-HCPCS (1:3) NOT = 'G04'
                GO TO 3699-VALIDATE-HCPCS-EXIT.


       3610-VALIDATE-MEDICAL-HCPCS.

             IF MEDICAL-NEW
                IF HL-COV-UNITS >= 1
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.

             IF MEDICAL-ESTAB
                IF HL-COV-CHARGES > 0
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.

             IF MEDICAL-IPPE-AWV
                IF HL-MODIFIER-1 = '33' OR
                   HL-MODIFIER-2 = '33' OR
                   HL-REVENUE-CODE = '0770'
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.


       3620-VALIDATE-MENTAL-HCPCS.

             IF MENTAL-HEALTH-NEW
                IF HL-COV-UNITS >= 1 AND
                   HL-SRVC-IND NOT = '00'
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.

             IF MENTAL-HEALTH-ESTAB
                IF HL-COV-CHARGES > 0 AND
                   HL-LINE-SRVC-DATE >= W-FQHC-PPS-START-DATE
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.


       3630-VALIDATE-OTHER-HCPCS.

             CONTINUE.

       3699-VALIDATE-HCPCS-EXIT.
             EXIT.


       4000-PROCESS-LINE.

             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10
                GO TO 4000-PROCESS-LINE-EXIT.

             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.

             IF NOT-PAID OR TELEHEALTH
                MOVE 08 TO HL-LITEM-RETURN-CODE.

             IF NO-ADDTNL-PYMT AND (PKG-ENCOUNTER OR PKG-PREVENTIVE)
                MOVE 09 TO HL-LITEM-RETURN-CODE.

             IF PAID-LINE
                PERFORM 4100-GET-DAY-SUM-REC
                   THRU 4100-GET-DAY-SUM-REC-EXIT

                IF HL-DS-DATE NOT = ZEROS

                   PERFORM 4200-CALC-LINE-PYMT
                      THRU 4200-CALC-LINE-PYMT-EXIT

                   PERFORM 4300-CALC-COIN-REIM
                      THRU 4300-CALC-COIN-REIM-EXIT

                   PERFORM 4400-UPDATE-CLAIM-TOTALS
                      THRU 4400-UPDATE-CLAIM-TOTALS-EXIT
                END-IF
             END-IF.

             MOVE HL-LINE-O TO O-LINE-LEVEL-OUTPUT (LN-SUB).

             INITIALIZE HOLD-LINE-LEVEL-ITEMS.

       4000-PROCESS-LINE-EXIT.
             EXIT.


       4100-GET-DAY-SUM-REC.

             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

                AT END
                   GO TO 4100-GET-DAY-SUM-REC-EXIT

                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO
                   HL-DAY-SUMMARY.

       4100-GET-DAY-SUM-REC-EXIT.
             EXIT.


       4200-CALC-LINE-PYMT.

             IF PAID-ENCOUNTER OR PAID-GFTF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF.


             IF PAID-WITH-ADD-ON
                COMPUTE HL-PPS-RATE-PRE-ADD-ON ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-PPS-RATE-PRE-ADD-ON * HL-DS-ADD-ON-PMT-RATE
                COMPUTE HL-LITEM-ADD-ON-PYMT =
                        HL-PPS-RATE-PRE-ADD-ON - HL-PPS-RATE.


             IF FQHC-CALC-OVERRIDE-ON
                IF HL-PPS-RATE > FQHC-CALC-THRESHOLD
                   MOVE FQHC-CALC-THRESHOLD TO HL-PPS-RATE
                END-IF
             END-IF.


             IF PAID-GFTF
                SET GFTF-CLAIM TO TRUE
                IF NOT GFTF-CLAIM
                   COMPUTE HL-PPS-RATE =
                           HL-PPS-RATE * 1.15
                   MOVE 25 TO HL-LITEM-RETURN-CODE
                END-IF
             END-IF.


      *            COMPUTE HL-PPS-RATE ROUNDED =
      *                    HL-DS-BASE-PMT-RATE * 1.025 * HL-DS-GAF.
      *            IF HL-PPS-RATE > 250.00
      *               COMPUTE HL-PPS-RATE =
      *                       HL-PPS-RATE - 12.50
      *            END-IF.
      *            IF PAID-WITH-ADD-ON
      *               COMPUTE HL-PPS-RATE ROUNDED =
      *                       HL-PPS-RATE * HL-DS-ADD-ON-PMT-RATE
      *               COMPUTE HL-LITEM-ADD-ON-PYMT =
      *                       HL-PPS-RATE-PRE-ADD-ON - HL-PPS-RATE
      *            END-IF.


             IF MA-CLAIM AND MA-CLAIM-REV

                IF HL-PPS-RATE > I-MA-PLAN-AMT
                   COMPUTE HL-LITEM-PYMT =
                           HL-PPS-RATE - I-MA-PLAN-AMT
                   MOVE 06 TO HL-LITEM-RETURN-CODE

                ELSE
                   MOVE 0  TO HL-LITEM-PYMT
                   MOVE 07 TO HL-LITEM-RETURN-CODE
                END-IF
                GO TO 4200-CALC-LINE-PYMT-EXIT
             END-IF.


             IF MEDICAL-LINE
                IF HL-DS-TOT-MEDICAL-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MEDICAL-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.


             IF MENTAL-LINE
                IF HL-DS-TOT-MENTAL-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MENTAL-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.


             IF MOD59-LINE
                IF HL-DS-TOT-MOD59-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MOD59-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.


             IF PAID-ENCOUNTER
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 01 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 02 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.

             IF PAID-WITH-ADD-ON
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 05 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 02 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.

             IF PAID-GFTF
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 21 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 22 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.


       4200-CALC-LINE-PYMT-EXIT.
             EXIT.


       4210-APPLY-GEO-ADJUSTMENT.

             MOVE HL-LINE-SRVC-DATE TO W-RATE-EFF-DATE.
             MOVE HL-PPS-RATE       TO W-RATE-AMOUNT.
             MOVE HL-DS-GAF         TO W-RATE-ADJ-FACTOR.

             STRING W-AUDIT-LABEL DELIMITED BY SIZE
                    W-RATE-FLAT   DELIMITED BY SIZE
                    INTO W-AUDIT-LOG-LINE.

             MOVE 'FQHCADJ' TO WS-CALC-PROGRAM.
             CALL WS-CALC-PROGRAM USING W-RATE-DETAIL
                                        OUTPUT-RECORD.

             MOVE W-RATE-AMOUNT TO HL-PPS-RATE.

       4210-APPLY-GEO-ADJUSTMENT-EXIT.
             EXIT.


       4300-CALC-COIN-REIM.

             IF MA-CLAIM AND MA-CLAIM-REV
                MOVE 0 TO HL-LITEM-COIN
                MOVE HL-LITEM-PYMT TO HL-LITEM-REIM
                GO TO 4300-CALC-COIN-REIM-EXIT
             END-IF.


             IF NOT PREVENTIVE-LINE-PRESENT
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT
             END-IF.


             IF PREVENTIVE-LINE-PRESENT AND
                NOT OTHER-PKG-LINE-PRESENT

                PERFORM 4330-ALL-PREVENTIVE
                   THRU 4330-ALL-PREVENTIVE-EXIT
             END-IF.


             IF PREVENTIVE-LINE-PRESENT AND
                OTHER-PKG-LINE-PRESENT

                PERFORM 4340-SOME-PREVENTIVE
                   THRU 4340-SOME-PREVENTIVE-EXIT
             END-IF.


             COMPUTE HL-LITEM-REIM =
                     HL-LITEM-PYMT - HL-LITEM-COIN.

       4300-CALC-COIN-REIM-EXIT.
             EXIT.


       4320-STANDARD-COIN.

             COMPUTE HL-LITEM-COIN ROUNDED =
                     HL-LITEM-PYMT * W-COIN-RATE.

       4320-STANDARD-COIN-EXIT.
             EXIT.


       4330-ALL-PREVENTIVE.

             MOVE 0 TO HL-LITEM-COIN.

             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.

             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.

       4330-ALL-PREVENTIVE-EXIT.
             EXIT.


       4340-SOME-PREVENTIVE.

             IF (MENTAL-LINE AND MEDICAL-PAID-LINE-PRESENT) OR
                (MOD59-LINE AND (MEDICAL-PAID-LINE-PRESENT OR
                 MENTAL-PAID-LINE-PRESENT))
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT

             ELSE
                PERFORM 4341-ADJ-FOR-PREVENTIVE
                   THRU 4341-ADJ-FOR-PREVENTIVE-EXIT
             END-IF.

       4340-SOME-PREVENTIVE-EXIT.
             EXIT.


       4341-ADJ-FOR-PREVENTIVE.

             IF HL-LITEM-PYMT > HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-BASE-COIN-AMT ROUNDED =
                        HL-LITEM-PYMT - HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-LITEM-COIN ROUNDED =
                        HL-BASE-COIN-AMT * W-COIN-RATE

             ELSE
                MOVE 0 TO HL-LITEM-COIN
             END-IF.


             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.

             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.

       4341-ADJ-FOR-PREVENTIVE-EXIT.
             EXIT.


       4400-UPDATE-CLAIM-TOTALS.

             COMPUTE HC-TOT-CLM-PYMT =
                     HC-TOT-CLM-PYMT + HL-LITEM-PYMT.

             COMPUTE HC-TOT-CLM-COIN =
                     HC-TOT-CLM-COIN + HL-LITEM-COIN.

             COMPUTE HC-TOT-CLM-REIM =
                     HC-TOT-CLM-REIM + HL-LITEM-REIM.

       4400-UPDATE-CLAIM-TOTALS-EXIT.
             EXIT.


       5000-END-PRICE-RTN.

             MOVE HC-CLAIM-O TO O-CLAIM-LEVEL-OUTPUT.
             INITIALIZE HOLD-CLAIM-LEVEL-ITEMS.

       5000-END-PRICE-RTN-EXIT.
             EXIT.


       6000-ERROR-HANDLER.

             IF WS-ERROR-TYPE = SPACES
                MOVE 'E' TO WS-ERROR-TYPE.

       6010-LOG-ERROR.

             ADD 1 TO WS-ERROR-COUNT.
             IF WS-ERROR-COUNT > 99
                MOVE 99 TO WS-ERROR-COUNT.

       6020-ERROR-HANDLER-EXIT.

             INITIALIZE HL-SERVICE-LINE.
             GO TO 3000-VALIDATE-LINE-EXIT.
