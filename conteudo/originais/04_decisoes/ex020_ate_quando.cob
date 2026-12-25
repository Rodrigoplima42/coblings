      *> Exercício 20: Até quando
      *>
      *> PERFORM UNTIL repete até a condição ficar verdadeira. É o
      *> contrário do while de outras linguagens, que repete enquanto
      *> ela for verdadeira. A condição é conferida antes de cada volta.
      *>
      *> Tire 30 do saldo enquanto houver pelo menos 30.
      *>
      *> Saída esperada:
      *>   Saque de 30, restam 070
      *>   Saque de 30, restam 040
      *>   Saque de 30, restam 010
      *>   Acabou

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAQUES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SALDO PIC 9(3) VALUE 100.

       PROCEDURE DIVISION.
           PERFORM UNTIL SALDO >= 30
               SUBTRACT 30 FROM SALDO
               DISPLAY "Saque de 30, restam " SALDO
           END-PERFORM
           DISPLAY "Acabou"
           STOP RUN.
