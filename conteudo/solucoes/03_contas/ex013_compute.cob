      *> Exercício 13: O hífen também é letra
      *>
      *> O COMPUTE aceita uma conta inteira, com +, -, *, / e ** para
      *> potência. Só que, em COBOL, o hífen pode fazer parte de um
      *> nome, então o sinal de menos precisa de espaço dos dois lados.
      *>
      *> O cobc procura um dado que não existe.
      *>
      *> Saída esperada:
      *>   Total: 00130

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PROMOCAO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 PRECO      PIC 9(3) VALUE 80.
       01 DESCONTO   PIC 9(3) VALUE 15.
       01 QUANTIDADE PIC 9(3) VALUE 2.
       01 TOTAL      PIC 9(5).

       PROCEDURE DIVISION.
           COMPUTE TOTAL = (PRECO - DESCONTO) * QUANTIDADE
           DISPLAY "Total: " TOTAL
           STOP RUN.
