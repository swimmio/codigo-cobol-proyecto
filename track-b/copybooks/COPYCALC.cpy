       01  CALC-FACTORS.
           05  CALC-RURAL-ADJ              PIC 9(1)V9(4).
           05  CALC-URBAN-ADJ              PIC 9(1)V9(4).
           05  CALC-THRESHOLD              PIC 9(5)V9(2).
           05  CALC-OVERRIDE-FLAG          PIC X(1).
               88  CALC-OVERRIDE-ON        VALUE 'Y'.
               88  CALC-OVERRIDE-OFF       VALUE 'N'.
