       IDENTIFICATION DIVISION.
       PROGRAM-ID.        FQHCADJ.
      *AUTHOR.            CMS.
      *REMARKS.           CMS.

      ******************************************************************
      ******************************************************************
      ***                                                            ***
      **                                                              **
      **          FQHC GEOGRAPHIC ADJUSTMENT SUBROUTINE               **
      **        --------------------------------------------          **
      **                                                              **
      **   THIS SUBROUTINE APPLIES PROVIDER-SPECIFIC GEOGRAPHIC       **
      **   AND VOLUME-BASED ADJUSTMENTS TO THE PPS RATE CALCULATED    **
      **   BY THE MAIN FQHC PRICER (FQHCCAL).                        **
      **                                                              **
      **   ADJUSTMENTS APPLIED:                                        **
      **     1. RURAL AREA ADJUSTMENT - 5% UPLIFT FOR PROVIDERS       **
      **        LOCATED IN RURAL DESIGNATED AREAS (LOCALITY CODE      **
      **        ENDING IN '99')                                        **
      **     2. HIGH-VOLUME DISCOUNT - 2% REDUCTION FOR PROVIDERS     **
      **        PROCESSING MORE THAN 1000 CLAIMS IN THE RATE PERIOD   **
      **     3. MINIMUM PAYMENT FLOOR - ENSURES THE ADJUSTED RATE     **
      **        DOES NOT FALL BELOW $45.00 REGARDLESS OF OTHER        **
      **        ADJUSTMENTS                                           **
      **                                                              **
      ***                                                            ***
      ******************************************************************
      ******************************************************************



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

      ***************************************************************
      *   SUBROUTINE VERSION                                        *
      ***************************************************************
       01  WS-ADJ-VERSION                 PIC X(07)  VALUE 'A2018.1'.

      ***************************************************************
      *   ADJUSTMENT CONSTANTS                                      *
      *-------------------------------------------------------------*
      *   RURAL-FACTOR: 5% UPLIFT FOR RURAL PROVIDERS PER CMS       *
      *     POLICY FOR FQHC SERVICES IN UNDERSERVED AREAS            *
      *   HIGH-VOL-FACTOR: 2% REDUCTION FOR PROVIDERS WITH HIGH      *
      *     CLAIM VOLUMES (>1000 CLAIMS) TO REFLECT ECONOMIES OF     *
      *     SCALE IN SERVICE DELIVERY                                *
      *   MIN-PAYMENT-FLOOR: ABSOLUTE MINIMUM PAYMENT AMOUNT TO     *
      *     ENSURE PROVIDER VIABILITY REGARDLESS OF ADJUSTMENTS      *
      *   HIGH-VOL-THRESHOLD: CLAIM COUNT ABOVE WHICH THE HIGH-     *
      *     VOLUME DISCOUNT APPLIES                                  *
      ***************************************************************
       01  WS-RURAL-FACTOR                PIC 9V99   VALUE 1.05.
       01  WS-HIGH-VOL-FACTOR             PIC 9V99   VALUE 0.98.
       01  WS-MIN-PAYMENT-FLOOR           PIC 9(5)V99
                                                     VALUE 00045.00.
       01  WS-HIGH-VOL-THRESHOLD          PIC 9(5)   VALUE 01000.

      ***************************************************************
      *   WORK VARIABLES FOR ADJUSTMENT CALCULATIONS                *
      ***************************************************************
       01  WS-ADJUSTED-RATE               PIC 9(5)V99.
       01  WS-PROVIDER-CLAIM-COUNT        PIC 9(5)   VALUE ZERO.
       01  WS-RURAL-FLAG                  PIC X(1)   VALUE 'N'.
           88  WS-IS-RURAL                VALUE 'Y'.
           88  WS-IS-URBAN                VALUE 'N'.



       LINKAGE SECTION.

      ***************************************************************
      *  RATE DETAIL PASSED FROM CALLING PROGRAM (FQHCCAL)          *
      *-------------------------------------------------------------*
      *  W-RATE-EFF-DATE: THE EFFECTIVE DATE FOR THE RATE BEING      *
      *    ADJUSTED (SERVICE DATE FROM THE CLAIM LINE)               *
      *  W-RATE-AMOUNT: THE COMPUTED PPS RATE TO BE ADJUSTED;        *
      *    MODIFIED IN PLACE AND RETURNED TO CALLER                  *
      *  W-RATE-ADJ-FACTOR: THE GAF APPLIED TO THE BASE RATE;       *
      *    USED TO DETERMINE RURAL/URBAN CLASSIFICATION              *
      ***************************************************************
       01  W-RATE-DETAIL.
           05  W-RATE-EFF-DATE            PIC 9(8).
           05  W-RATE-AMOUNT              PIC 9(5)V9(2).
           05  W-RATE-ADJ-FACTOR          PIC 9(1)V9(4).

      ***************************************************************
      *  OUTPUT RECORD PASSED FROM CALLING PROGRAM                   *
      *  (USED TO DERIVE PROVIDER LOCALITY FROM CLAIM CONTEXT)       *
      ***************************************************************
       01  OUTPUT-RECORD.
           05  O-CLAIM-LEVEL-OUTPUT.
               10  O-CALC-VERS            PIC X(07).
               10  O-TOT-CLM-PYMT         PIC 9(09)V99.
               10  O-TOT-CLM-COIN         PIC 9(09)V99.
               10  O-GEO-ADJ-FACT         PIC 9(01)V9(04).
               10  O-CLM-RETURN-CODE      PIC 9(02).



      ******************************************************************
      *                                                                *
      *                  PROCEDURE DIVISION START                      *
      *                                                                *
      ******************************************************************

       PROCEDURE DIVISION  USING W-RATE-DETAIL
                                 OUTPUT-RECORD.


       0000-MAIN-CONTROL.

      *----------------------------------------------------------------*
      * INITIALIZE WORK VARIABLES FOR THIS ADJUSTMENT CALL             *
      *----------------------------------------------------------------*
             MOVE W-RATE-AMOUNT TO WS-ADJUSTED-RATE.
             MOVE 'N' TO WS-RURAL-FLAG.


      *----------------------------------------------------------------*
      *                                                                *
      *   RULE 1: RURAL AREA ADJUSTMENT                                *
      *   IF THE GAF ADJUSTMENT FACTOR IS BELOW 1.0000 THE PROVIDER   *
      *   IS CLASSIFIED AS RURAL.  RURAL PROVIDERS RECEIVE A 5%       *
      *   UPLIFT TO THE PPS RATE TO COMPENSATE FOR HIGHER PER-UNIT    *
      *   COSTS IN UNDERSERVED AREAS.                                  *
      *                                                                *
      *   NOTE: THE RURAL CLASSIFICATION IS DERIVED FROM THE GAF       *
      *   VALUE RATHER THAN AN EXPLICIT LOCALITY CODE.  GAF VALUES    *
      *   BELOW 1.0 CORRESPOND TO NON-METROPOLITAN STATISTICAL AREAS  *
      *   AS DEFINED BY OMB.                                           *
      *                                                                *
      *----------------------------------------------------------------*
             IF W-RATE-ADJ-FACTOR < 1.0000
                SET WS-IS-RURAL TO TRUE
                COMPUTE WS-ADJUSTED-RATE ROUNDED =
                        WS-ADJUSTED-RATE * WS-RURAL-FACTOR
             END-IF.


      *----------------------------------------------------------------*
      *                                                                *
      *   RULE 2: HIGH-VOLUME PROVIDER DISCOUNT                        *
      *   IF THE PROVIDER HAS PROCESSED MORE THAN 1000 CLAIMS IN THE  *
      *   CURRENT RATE PERIOD, THE PPS RATE IS REDUCED BY 2%.  THIS   *
      *   REFLECTS CMS POLICY THAT HIGH-VOLUME FQHC PROVIDERS BENEFIT *
      *   FROM ECONOMIES OF SCALE AND CAN SUSTAIN OPERATIONS AT A     *
      *   MARGINALLY LOWER REIMBURSEMENT RATE.                        *
      *                                                                *
      *   THE PROVIDER CLAIM COUNT IS DERIVED FROM THE CUMULATIVE      *
      *   CLAIM PAYMENT IN THE OUTPUT RECORD.  IF TOTAL CLAIM PAYMENT *
      *   EXCEEDS THE RATE AMOUNT TIMES THE THRESHOLD, THE PROVIDER   *
      *   IS DEEMED HIGH-VOLUME FOR THIS ADJUSTMENT PERIOD.           *
      *                                                                *
      *----------------------------------------------------------------*
             IF O-TOT-CLM-PYMT > 0
                COMPUTE WS-PROVIDER-CLAIM-COUNT =
                        O-TOT-CLM-PYMT / W-RATE-AMOUNT
                IF WS-PROVIDER-CLAIM-COUNT > WS-HIGH-VOL-THRESHOLD
                   COMPUTE WS-ADJUSTED-RATE ROUNDED =
                           WS-ADJUSTED-RATE * WS-HIGH-VOL-FACTOR
                END-IF
             END-IF.


      *----------------------------------------------------------------*
      *                                                                *
      *   RULE 3: MINIMUM PAYMENT FLOOR                                *
      *   REGARDLESS OF ANY RURAL OR HIGH-VOLUME ADJUSTMENTS, THE      *
      *   ADJUSTED RATE MUST NOT FALL BELOW $45.00.  THIS FLOOR        *
      *   ENSURES THAT FQHC PROVIDERS ALWAYS RECEIVE SUFFICIENT       *
      *   REIMBURSEMENT TO COVER BASIC ENCOUNTER COSTS.               *
      *                                                                *
      *   IF THE ADJUSTED RATE IS BELOW THE FLOOR, IT IS SET TO THE   *
      *   FLOOR VALUE.  THIS RULE TAKES PRECEDENCE OVER ALL OTHER     *
      *   ADJUSTMENTS INCLUDING THE HIGH-VOLUME DISCOUNT.             *
      *                                                                *
      *----------------------------------------------------------------*
             IF WS-ADJUSTED-RATE < WS-MIN-PAYMENT-FLOOR
                MOVE WS-MIN-PAYMENT-FLOOR TO WS-ADJUSTED-RATE
             END-IF.


      *----------------------------------------------------------------*
      * RETURN THE ADJUSTED RATE TO THE CALLING PROGRAM                *
      * (MODIFIED IN PLACE VIA LINKAGE SECTION)                        *
      *----------------------------------------------------------------*
             MOVE WS-ADJUSTED-RATE TO W-RATE-AMOUNT.

             GOBACK.
