      *> Exercício 40: Quebra de controle
      *>
      *> Este é o relatório que o COBOL imprime há mais de sessenta
      *> anos. As vendas vêm em ordem de loja, e cada mudança de loja é
      *> uma quebra: hora de mostrar o subtotal da que acabou e o nome
      *> da que começa. No fim, vem o total geral.
      *>
      *> Já estão prontas a leitura e a linha de cada venda. Falta o que
      *> está marcado com FALTA. Lembre que a última loja também tem
      *> subtotal, e que na primeira linha ainda não há nenhuma loja
      *> para fechar.
      *>
      *> Arquivo vendas.txt:
      *>   Centro  Ana     0015050
      *>   Centro  Bruno   0132000
      *>   Norte   Carla   0008990
      *>   Sul     Davi    0050000
      *>   Sul     Elisa   0021025
      *>
      *> Saída esperada:
      *>   Centro
      *>     Ana           150,50
      *>     Bruno       1.320,00
      *>     Subtotal    1.470,50
      *>   Norte
      *>     Carla          89,90
      *>     Subtotal       89,90
      *>   Sul
      *>     Davi          500,00
      *>     Elisa         210,25
      *>     Subtotal      710,25
      *>   TOTAL         2.270,65

       IDENTIFICATION DIVISION.
       PROGRAM-ID. RELATORIO.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VENDAS ASSIGN TO "vendas.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD VENDAS.
       01 VENDA.
          05 LOJA     PIC X(8).
          05 VENDEDOR PIC X(8).
          05 VALOR    PIC 9(5)V99.

       WORKING-STORAGE SECTION.
       01 LOJA-ATUAL PIC X(8) VALUE SPACES.
       01 SUBTOTAL   PIC 9(6)V99 VALUE 0.
       01 TOTAL      PIC 9(7)V99 VALUE 0.
       01 NA-TELA    PIC Z.ZZZ.ZZ9,99.
       01 CHAVE      PIC X VALUE "N".
          88 ACABOU  VALUE "S".

       PROCEDURE DIVISION.
       PRINCIPAL.
           OPEN INPUT VENDAS
           PERFORM UNTIL ACABOU
               READ VENDAS
                   AT END
                       SET ACABOU TO TRUE
                   NOT AT END
                       PERFORM TRATAR-VENDA
               END-READ
           END-PERFORM
           CLOSE VENDAS
           PERFORM FECHAR-LOJA
           MOVE TOTAL TO NA-TELA
           DISPLAY "TOTAL     " NA-TELA
           STOP RUN.

       TRATAR-VENDA.
           IF LOJA NOT = LOJA-ATUAL
               IF LOJA-ATUAL NOT = SPACES
                   PERFORM FECHAR-LOJA
               END-IF
               MOVE LOJA TO LOJA-ATUAL
               DISPLAY LOJA
           END-IF
           ADD VALOR TO SUBTOTAL
           MOVE VALOR TO NA-TELA
           DISPLAY "  " VENDEDOR NA-TELA.

       FECHAR-LOJA.
           MOVE SUBTOTAL TO NA-TELA
           DISPLAY "  Subtotal" NA-TELA
           ADD SUBTOTAL TO TOTAL
           MOVE 0 TO SUBTOTAL.
