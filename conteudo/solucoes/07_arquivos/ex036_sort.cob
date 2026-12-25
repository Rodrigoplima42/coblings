      *> Exercício 36: Em ordem
      *>
      *> O SORT lê o arquivo do USING, põe em ordem e grava no do
      *> GIVING, sem precisar de OPEN nem de CLOSE. O trabalho é feito
      *> em um terceiro arquivo, descrito com SD. As chaves vão da mais
      *> para a menos importante, cada uma com ASCENDING ou DESCENDING.
      *>
      *> No ranking, quem tem mais pontos vem primeiro, e quem empata
      *> fica em ordem alfabética.
      *>
      *> Arquivo pontos.txt:
      *>   Davi  080
      *>   Carla 095
      *>   Ana   080
      *>   Bruno 100
      *>
      *> Saída esperada:
      *>   Bruno 100
      *>   Carla 095
      *>   Ana   080
      *>   Davi  080

       IDENTIFICATION DIVISION.
       PROGRAM-ID. RANKING.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT PONTOS ASSIGN TO "pontos.txt"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT RANKING ASSIGN TO "ranking.txt"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT TRABALHO ASSIGN TO "trabalho.tmp".

       DATA DIVISION.
       FILE SECTION.
       FD PONTOS.
       01 PIC X(9).
       FD RANKING.
       01 COLOCADO PIC X(9).
       SD TRABALHO.
       01 JOGADOR.
          05 NOME  PIC X(6).
          05 TOTAL PIC 9(3).

       WORKING-STORAGE SECTION.
       01 CHAVE PIC X VALUE "N".
          88 ACABOU VALUE "S".

       PROCEDURE DIVISION.
           SORT TRABALHO
               ON DESCENDING KEY TOTAL
               ON ASCENDING KEY NOME
               USING PONTOS GIVING RANKING

           OPEN INPUT RANKING
           PERFORM UNTIL ACABOU
               READ RANKING
                   AT END
                       SET ACABOU TO TRUE
                   NOT AT END
                       DISPLAY COLOCADO
               END-READ
           END-PERFORM
           CLOSE RANKING
           STOP RUN.
