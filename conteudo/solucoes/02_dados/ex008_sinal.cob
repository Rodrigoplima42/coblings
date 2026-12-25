      *> Exercício 8: Cadê o menos?
      *>
      *> Um molde só com 9 não guarda sinal. Um resultado negativo perde
      *> o menos e vira positivo, sem nenhum aviso. Para guardá-lo, o
      *> molde começa com S.
      *>
      *> A conta ficou no vermelho, e o programa diz que sobrou
      *> dinheiro.
      *>
      *> Saída esperada:
      *>   Depois do saque: -0050
      *>   Depois do depósito: +0030

       IDENTIFICATION DIVISION.
       PROGRAM-ID. EXTRATO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SALDO PIC S9(4) VALUE 100.

       PROCEDURE DIVISION.
           SUBTRACT 150 FROM SALDO
           DISPLAY "Depois do saque: " SALDO
           ADD 80 TO SALDO
           DISPLAY "Depois do depósito: " SALDO
           STOP RUN.
