      *> Exercício 35: Direto ao registro
      *>
      *> Em um arquivo INDEXED, cada registro tem uma chave, e dá para
      *> ir direto a ele: ponha a chave no campo dela e faça o READ. O
      *> INVALID KEY diz o que fazer se não houver nenhum. Com o arquivo
      *> aberto em I-O, que lê e grava, REWRITE regrava o registro que
      *> acabou de ser lido.
      *>
      *> O preço mudou só na memória.
      *>
      *> Saída esperada:
      *>   Caderno   013.50
      *>   Não existe o produto 099

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PRECOS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT PRODUTOS ASSIGN TO "produtos.dat"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS RANDOM
               RECORD KEY IS CODIGO.

       DATA DIVISION.
       FILE SECTION.
       FD PRODUTOS.
       01 PRODUTO.
          05 CODIGO PIC 9(3).
          05 NOME   PIC X(10).
          05 PRECO  PIC 9(3)V99.

       PROCEDURE DIVISION.
       PRINCIPAL.
           PERFORM CADASTRAR

           OPEN I-O PRODUTOS
           MOVE 25 TO CODIGO
           PERFORM LER
           ADD 1.50 TO PRECO
           REWRITE PRODUTO

           PERFORM LER
           DISPLAY NOME PRECO
           MOVE 99 TO CODIGO
           PERFORM LER
           CLOSE PRODUTOS
           STOP RUN.

       LER.
           READ PRODUTOS
               INVALID KEY
                   DISPLAY "Não existe o produto " CODIGO
           END-READ.

       CADASTRAR.
           OPEN OUTPUT PRODUTOS
           MOVE "025Caderno   01200" TO PRODUTO
           WRITE PRODUTO
           MOVE "010Caneta    00250" TO PRODUTO
           WRITE PRODUTO
           CLOSE PRODUTOS.
