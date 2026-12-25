      *> Exercício 22: Ler antes de testar
      *>
      *> O ACCEPT lê uma linha do teclado. O modo clássico de ler até um
      *> valor de parada é ler uma vez antes do laço e de novo no fim de
      *> cada volta. Assim, a condição sempre testa a linha que acabou
      *> de chegar, e o FIM não entra na conta.
      *>
      *> O programa cumprimenta a Ana para sempre.
      *>
      *> Entrada do programa:
      *>   Ana
      *>   Bruno
      *>   Carla
      *>   FIM
      *>
      *> Saída esperada:
      *>   Oi, Ana
      *>   Oi, Bruno
      *>   Oi, Carla
      *>   03 pessoas

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CHEGADA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOME  PIC X(10).
       01 TOTAL PIC 99 VALUE 0.

       PROCEDURE DIVISION.
           ACCEPT NOME
           PERFORM UNTIL NOME = "FIM"
               ADD 1 TO TOTAL
               DISPLAY "Oi, " NOME
               ACCEPT NOME
           END-PERFORM
           DISPLAY TOTAL " pessoas"
           STOP RUN.
