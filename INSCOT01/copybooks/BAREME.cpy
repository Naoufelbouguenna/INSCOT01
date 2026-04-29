      ******************************************************************
      * COPYBOOK : BAREME.CPY
      * OBJET     : DEFINITION DE LA TABLE DES TAUX DE TAXE
      ******************************************************************
       01 BAREME-TABLE.
          05 BAREME-ENTRY OCCURS 4 TIMES INDEXED BY IDX-BAREME.
             10 BAREME-AGE-LIMIT   PIC 9(3).
             10 BAREME-TAUX        PIC 9(3)V9(5).
      ******************************************************************
