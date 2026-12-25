      *> Exercício 6: O que não cabe, some
      *>
      *> O MOVE copia um valor para um dado, ajustando-o ao molde. Texto
      *> que não cabe perde o fim, e número que não cabe perde o começo,
      *> que é a parte que mais vale.
      *>
      *> Aumente os moldes até caberem o nome e o salário, sem sobra.
      *>
      *> Saída esperada:
      *>   Fernanda ganha 12500

       IDENTIFICATION DIVISION.
       PROGRAM-ID. MUDANCA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOME    PIC X(5).
       01 SALARIO PIC 9(4).

       PROCEDURE DIVISION.
           MOVE "Fernanda" TO NOME
           MOVE 12500 TO SALARIO
           DISPLAY NOME " ganha " SALARIO
           STOP RUN.
