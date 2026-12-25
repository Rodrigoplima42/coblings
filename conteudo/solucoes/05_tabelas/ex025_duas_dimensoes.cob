      *> Exercício 25: Loja e mês
      *>
      *> Um OCCURS dentro de outro dá uma tabela com duas posições:
      *> VENDA(2 3) é a da loja 2 no mês 3. Para passar por todas, o
      *> PERFORM VARYING aceita um segundo contador, depois de AFTER,
      *> que dá todas as voltas dele a cada passo do primeiro.
      *>
      *> O total só somou o primeiro mês de cada loja.
      *>
      *> Saída esperada:
      *>   Total: 00660

       IDENTIFICATION DIVISION.
       PROGRAM-ID. FILIAIS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TABELA.
          05 LOJA OCCURS 2 TIMES.
             10 VENDA PIC 9(3) OCCURS 3 TIMES.
       01 L     PIC 9.
       01 M     PIC 9 VALUE 1.
       01 TOTAL PIC 9(5) VALUE 0.

       PROCEDURE DIVISION.
           MOVE "100200300010020030" TO TABELA
           PERFORM VARYING L FROM 1 BY 1 UNTIL L > 2
                   AFTER M FROM 1 BY 1 UNTIL M > 3
               ADD VENDA(L M) TO TOTAL
           END-PERFORM
           DISPLAY "Total: " TOTAL
           STOP RUN.
