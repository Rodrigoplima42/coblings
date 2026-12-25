      *> Exercício 16: Dois algarismos por byte
      *>
      *> Um PIC 9 comum gasta um byte por algarismo. Com COMP-3 no fim
      *> da declaração, cabem dois em cada byte, e o sinal ocupa só
      *> metade de um. Os arquivos dos bancos estão cheios de campos
      *> assim.
      *>
      *> Compacte os dois valores em dinheiro. O número da conta
      *> continua como está.
      *>
      *> Saída esperada:
      *>   Cada conta ocupa 18 bytes

       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPACTO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 CONTA.
          05 NUMERO PIC 9(6).
          05 SALDO  PIC S9(9)V99 COMP-3.
          05 LIMITE PIC S9(9)V99 COMP-3.

       PROCEDURE DIVISION.
           DISPLAY "Cada conta ocupa " LENGTH OF CONTA " bytes"
           STOP RUN.
