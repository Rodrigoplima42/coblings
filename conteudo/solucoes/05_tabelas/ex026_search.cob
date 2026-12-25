      *> Exercício 26: De onde a busca começa
      *>
      *> O SEARCH percorre uma tabela que tem um índice, declarado com
      *> INDEXED BY. Ele começa de onde o índice estiver, e não do
      *> início, e para no primeiro WHEN que servir. Quem põe o índice
      *> no lugar é o SET.
      *>
      *> A Bahia está na tabela, mas não é encontrada.
      *>
      *> Saída esperada:
      *>   RJ está na tabela
      *>   BA está na tabela

       IDENTIFICATION DIVISION.
       PROGRAM-ID. ESTADOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SIGLAS PIC X(8) VALUE "BAMGRJSP".
       01 TABELA REDEFINES SIGLAS.
          05 UF PIC XX OCCURS 4 TIMES INDEXED BY I.
       01 PROCURADA PIC XX.

       PROCEDURE DIVISION.
       PRINCIPAL.
           MOVE "RJ" TO PROCURADA
           PERFORM PROCURAR
           MOVE "BA" TO PROCURADA
           PERFORM PROCURAR
           STOP RUN.

       PROCURAR.
           SET I TO 1
           SEARCH UF
               AT END
                   DISPLAY PROCURADA " não está na tabela"
               WHEN UF(I) = PROCURADA
                   DISPLAY PROCURADA " está na tabela"
           END-SEARCH.
