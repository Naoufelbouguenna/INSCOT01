      ******************************************************************
      * COPYBOOK : COTBASE.CPY
      * OBJET     : DEFINITION DES ENREGISTREMENTS DE CONTRAT
      ******************************************************************
       01 CONTRAT-RECORD.
          05 COT-NUMERO          PIC X(10).
          05 COT-NOM             PIC X(30).
          05 COT-DATE-NAISS      PIC 9(8).  *> YYYYMMDD
          05 COT-AGE             PIC 9(3).
          05 COT-MONTANT-PRIME   PIC 9(9)V99.
          05 COT-TAUX-TAXE       PIC 9(3)V9(5).
          05 COT-MONTANT-TAXE    PIC 9(9)V99.
      ******************************************************************
