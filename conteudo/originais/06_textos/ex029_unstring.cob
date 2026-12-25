      *> Exercício 29: Separando pedaços
      *>
      *> O UNSTRING faz o caminho de volta: corta um texto no separador
      *> que você indicar, com DELIMITED BY, e põe cada pedaço em um
      *> dado, na ordem do INTO, já ajustado ao molde.
      *>
      *> A linha veio de um arquivo CSV, com ponto e vírgula.
      *>
      *> Saída esperada:
      *>   Código: 42
      *>   Produto: Teclado sem fio
      *>   Preço: 00159

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PLANILHA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 LINHA   PIC X(40) VALUE "42;Teclado sem fio;159".
       01 CODIGO  PIC X(4).
       01 PRODUTO PIC X(20).
       01 PRECO   PIC 9(5).

       PROCEDURE DIVISION.
           UNSTRING LINHA DELIMITED BY SPACE
               INTO CODIGO PRODUTO PRECO
           END-UNSTRING
           DISPLAY "Código: " CODIGO
           DISPLAY "Produto: " PRODUTO
           DISPLAY "Preço: " PRECO
           STOP RUN.
