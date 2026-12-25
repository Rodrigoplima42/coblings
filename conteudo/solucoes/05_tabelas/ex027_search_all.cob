      *> Exercício 27: Dividindo ao meio
      *>
      *> O SEARCH ALL procura como quem abre um dicionário: olha o meio,
      *> descarta metade e repete. É muito mais rápido em tabelas
      *> grandes, mas elas precisam estar em ordem, e a declaração diz
      *> por qual campo, com ASCENDING KEY IS.
      *>
      *> Os produtos já estão em ordem de código. Só falta dizer.
      *>
      *> Saída esperada:
      *>   Achei: Mochila

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CATALOGO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 DADOS.
          05 PIC X(12) VALUE "010Caneta".
          05 PIC X(12) VALUE "025Caderno".
          05 PIC X(12) VALUE "040Mochila".
          05 PIC X(12) VALUE "077Estojo".
       01 TABELA REDEFINES DADOS.
          05 PRODUTO OCCURS 4 TIMES
                ASCENDING KEY IS CODIGO
                INDEXED BY I.
             10 CODIGO PIC 9(3).
             10 NOME   PIC X(9).

       PROCEDURE DIVISION.
           SEARCH ALL PRODUTO
               AT END
                   DISPLAY "Não achei"
               WHEN CODIGO(I) = 40
                   DISPLAY "Achei: " NOME(I)
           END-SEARCH
           STOP RUN.
