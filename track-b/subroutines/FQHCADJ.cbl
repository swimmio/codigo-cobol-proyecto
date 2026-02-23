       IDENTIFICATION DIVISION.
       PROGRAM-ID.        FQHCADJ.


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

       01  WS-ADJ-VERSION                 PIC X(07)  VALUE 'A2018.1'.

       01  WS-RURAL-FACTOR                PIC 9V99   VALUE 1.05.
       01  WS-HIGH-VOL-FACTOR             PIC 9V99   VALUE 0.98.
       01  WS-MIN-PAYMENT-FLOOR           PIC 9(5)V99
                                                     VALUE 00045.00.
       01  WS-HIGH-VOL-THRESHOLD          PIC 9(5)   VALUE 01000.

       01  WS-ADJUSTED-RATE               PIC 9(5)V99.
       01  WS-PROVIDER-CLAIM-COUNT        PIC 9(5)   VALUE ZERO.
       01  WS-RURAL-FLAG                  PIC X(1)   VALUE 'N'.
           88  WS-IS-RURAL                VALUE 'Y'.
           88  WS-IS-URBAN                VALUE 'N'.


       LINKAGE SECTION.

       01  W-RATE-DETAIL.
           05  W-RATE-EFF-DATE            PIC 9(8).
           05  W-RATE-AMOUNT              PIC 9(5)V9(2).
           05  W-RATE-ADJ-FACTOR          PIC 9(1)V9(4).

       01  OUTPUT-RECORD.
           05  O-CLAIM-LEVEL-OUTPUT.
               10  O-CALC-VERS            PIC X(07).
               10  O-TOT-CLM-PYMT         PIC 9(09)V99.
               10  O-TOT-CLM-COIN         PIC 9(09)V99.
               10  O-GEO-ADJ-FACT         PIC 9(01)V9(04).
               10  O-CLM-RETURN-CODE      PIC 9(02).


       PROCEDURE DIVISION  USING W-RATE-DETAIL
                                 OUTPUT-RECORD.


       0000-MAIN-CONTROL.

             MOVE W-RATE-AMOUNT TO WS-ADJUSTED-RATE.
             MOVE 'N' TO WS-RURAL-FLAG.


             IF W-RATE-ADJ-FACTOR < 1.0000
                SET WS-IS-RURAL TO TRUE
                COMPUTE WS-ADJUSTED-RATE ROUNDED =
                        WS-ADJUSTED-RATE * WS-RURAL-FACTOR
             END-IF.


             IF O-TOT-CLM-PYMT > 0
                COMPUTE WS-PROVIDER-CLAIM-COUNT =
                        O-TOT-CLM-PYMT / W-RATE-AMOUNT
                IF WS-PROVIDER-CLAIM-COUNT > WS-HIGH-VOL-THRESHOLD
                   COMPUTE WS-ADJUSTED-RATE ROUNDED =
                           WS-ADJUSTED-RATE * WS-HIGH-VOL-FACTOR
                END-IF
             END-IF.


             IF WS-ADJUSTED-RATE < WS-MIN-PAYMENT-FLOOR
                MOVE WS-MIN-PAYMENT-FLOOR TO WS-ADJUSTED-RATE
             END-IF.


             MOVE WS-ADJUSTED-RATE TO W-RATE-AMOUNT.

             GOBACK.
