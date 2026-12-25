      *> Exercício 9: Fatias de um registro
      *>
      *> Um dado sem PIC, com outros de nível maior embaixo, é um grupo.
      *> Ele é um pedaço só da memória, e cada campo é uma fatia, na
      *> ordem em que foi escrito. O nome da fatia não muda o que há
      *> nela.
      *>
      *> A data chega como ano, mês e dia. Arrume as fatias.
      *>
      *> Saída esperada:
      *>   15/08/1990

       IDENTIFICATION DIVISION.
       PROGRAM-ID. FATIAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NASCIMENTO.
          05 ANO PIC 9(4).
          05 MES PIC 99.
          05 DIA PIC 99.

       PROCEDURE DIVISION.
           MOVE "19900815" TO NASCIMENTO
           DISPLAY DIA "/" MES "/" ANO
           STOP RUN.
