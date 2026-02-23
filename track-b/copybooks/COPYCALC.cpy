      *******************************************************
      *        CALCULATION FACTORS COPYBOOK (COPYCALC)      *
      *-----------------------------------------------------*
      *  VERSION 2018.1                                     *
      *  TO BE USED WITH FQHCCAL VERSION 2018.1             *
      *-----------------------------------------------------*
      *                                                     *
      *  PROVIDES GEOGRAPHIC AREA ADJUSTMENT FACTORS AND    *
      *  PAYMENT THRESHOLD VALUES FOR FQHC PPS RATE         *
      *  CALCULATION.                                       *
      *                                                     *
      *  RURAL-ADJ: MULTIPLIER FOR PROVIDERS IN RURAL       *
      *    DESIGNATED AREAS (TYPICALLY 1.05 FOR 5% UPLIFT)  *
      *                                                     *
      *  URBAN-ADJ: MULTIPLIER FOR PROVIDERS IN URBAN       *
      *    DESIGNATED AREAS (TYPICALLY 1.00, NO CHANGE)     *
      *                                                     *
      *  THRESHOLD: MAXIMUM ALLOWABLE PPS RATE BEFORE       *
      *    OVERRIDE LOGIC APPLIES A CAP                     *
      *                                                     *
      *  OVERRIDE-FLAG: WHEN 'Y', ENABLES THE THRESHOLD     *
      *    CAP LOGIC IN THE PAYMENT CALCULATION              *
      *                                                     *
      *******************************************************
       01  CALC-FACTORS.
           05  CALC-RURAL-ADJ              PIC 9(1)V9(4).
           05  CALC-URBAN-ADJ              PIC 9(1)V9(4).
           05  CALC-THRESHOLD              PIC 9(5)V9(2).
           05  CALC-OVERRIDE-FLAG          PIC X(1).
               88  CALC-OVERRIDE-ON        VALUE 'Y'.
               88  CALC-OVERRIDE-OFF       VALUE 'N'.
