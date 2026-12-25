      *> Exercício 32: A última linha, duas vezes
      *>
      *> Quando não há mais linhas, o READ faz o que está no AT END, e o
      *> registro fica com o que já tinha. O que é para fazer com cada
      *> linha vai no NOT AT END, que só vale quando a leitura deu
      *> certo.
      *>
      *> As vendas somam 400.
      *>
      *> Arquivo vendas.txt:
      *>   Ana   100
      *>   Bruno 250
      *>   Carla 050
      *>
      *> Saída esperada:
      *>   Total: 00400

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SOMAR.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VENDAS ASSIGN TO "vendas.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD VENDAS.
       01 VENDA.
          05 NOME  PIC X(6).
          05 VALOR PIC 9(3).

       WORKING-STORAGE SECTION.
       01 TOTAL PIC 9(5) VALUE 0.
       01 CHAVE PIC X VALUE "N".
          88 ACABOU VALUE "S".

       PROCEDURE DIVISION.
           OPEN INPUT VENDAS
           PERFORM UNTIL ACABOU
               READ VENDAS
                   AT END
                       SET ACABOU TO TRUE
                   NOT AT END
                       ADD VALOR TO TOTAL
               END-READ
           END-PERFORM
           CLOSE VENDAS
           DISPLAY "Total: " TOTAL
           STOP RUN.
