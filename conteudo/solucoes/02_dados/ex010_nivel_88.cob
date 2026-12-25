      *> Exercício 10: Um nome para uma condição
      *>
      *> O nível 88 dá nome a um valor do dado que está acima dele. Aí o
      *> IF CRIANCA pergunta se a IDADE tem um dos valores de CRIANCA. O
      *> THRU indica um intervalo, com as duas pontas incluídas.
      *>
      *> Quem tem 35 anos também é adulto.
      *>
      *> Saída esperada:
      *>   Pode entrar

       IDENTIFICATION DIVISION.
       PROGRAM-ID. IDADES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 IDADE PIC 9(3) VALUE 35.
          88 CRIANCA     VALUE 0 THRU 11.
          88 ADOLESCENTE VALUE 12 THRU 17.
          88 ADULTO      VALUE 18 THRU 999.

       PROCEDURE DIVISION.
           IF CRIANCA
               DISPLAY "Meia-entrada"
           END-IF
           IF ADOLESCENTE
               DISPLAY "Entra com um responsável"
           END-IF
           IF ADULTO
               DISPLAY "Pode entrar"
           END-IF
           STOP RUN.
