      *> Exercício 39: Declarações em um arquivo só
      *>
      *> O COPY cola no programa o conteúdo de um copybook, um arquivo
      *> de declarações que vários programas usam. O REPLACING troca um
      *> pedaço do texto durante a cópia, e assim o mesmo copybook serve
      *> duas vezes, com nomes diferentes.
      *>
      *> O copybooks/CLIENTE.cpy tem isto:
      *>
      *>   01 :P:-CLIENTE.
      *>      05 :P:-NOME   PIC X(10).
      *>      05 :P:-CIDADE PIC X(10).
      *>
      *> Falta o cliente NOVO.
      *>
      *> Saída esperada:
      *>   Antes: Ana       Recife
      *>   Agora: Ana       Natal

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CADASTRO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY CLIENTE REPLACING ==:P:== BY ==ANTIGO==.
       COPY CLIENTE REPLACING ==:P:== BY ==NOVO==.

       PROCEDURE DIVISION.
           MOVE "Ana" TO ANTIGO-NOME
           MOVE "Recife" TO ANTIGO-CIDADE
           MOVE ANTIGO-CLIENTE TO NOVO-CLIENTE
           MOVE "Natal" TO NOVO-CIDADE
           DISPLAY "Antes: " ANTIGO-CLIENTE
           DISPLAY "Agora: " NOVO-CLIENTE
           STOP RUN.
