      *> Exercício 1: Olá, COBOL!
      *>
      *> Um programa em COBOL é feito de partes chamadas divisões. A
      *> IDENTIFICATION DIVISION dá nome ao programa, e a PROCEDURE
      *> DIVISION traz os comandos. O DISPLAY mostra um texto na tela, e
      *> o STOP RUN encerra.
      *>
      *> Falta avisar onde os comandos começam.
      *>
      *> Saída esperada:
      *>   Olá, mundo!

       IDENTIFICATION DIVISION.
       PROGRAM-ID. OLA.

       PROCEDURE DIVISION.
           DISPLAY "Olá, mundo!"
           STOP RUN.
