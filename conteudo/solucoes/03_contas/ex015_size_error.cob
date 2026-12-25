      *> Exercício 15: A conta que não coube
      *>
      *> Uma divisão por zero, ou um resultado grande demais, não
      *> derruba o programa. A conta é ignorada, ou o número perde o
      *> começo, e tudo segue como se nada fosse. Quem avisa é o ON SIZE
      *> ERROR, com o que fazer nesse caso. O NOT ON SIZE ERROR é para
      *> quando dá certo.
      *>
      *> A loja 2 não teve clientes, mas aparece com a média da loja 1.
      *>
      *> Saída esperada:
      *>   Loja 1: 00030
      *>   Loja 2: sem clientes

       IDENTIFICATION DIVISION.
       PROGRAM-ID. MEDIAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 VENDAS   PIC 9(5) VALUE 900.
       01 CLIENTES PIC 9(3) VALUE 30.
       01 MEDIA    PIC 9(5).

       PROCEDURE DIVISION.
           DIVIDE VENDAS BY CLIENTES GIVING MEDIA
           DISPLAY "Loja 1: " MEDIA

           MOVE 0 TO VENDAS CLIENTES
           DIVIDE VENDAS BY CLIENTES GIVING MEDIA
               ON SIZE ERROR
                   DISPLAY "Loja 2: sem clientes"
               NOT ON SIZE ERROR
                   DISPLAY "Loja 2: " MEDIA
           END-DIVIDE
           STOP RUN.
