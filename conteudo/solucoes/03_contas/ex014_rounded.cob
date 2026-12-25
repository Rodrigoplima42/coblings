      *> Exercício 14: Os centavos cortados
      *>
      *> Quando um resultado tem mais casas do que o molde, o COBOL
      *> corta as que sobram, sem arredondar. Para arredondar, escreva
      *> ROUNDED logo depois do dado que recebe o resultado.
      *>
      *> O imposto é de 1,5992. Deveria sair 1,60.
      *>
      *> Saída esperada:
      *>   Imposto: 001.60

       IDENTIFICATION DIVISION.
       PROGRAM-ID. IMPOSTO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 PRECO PIC 9(3)V99 VALUE 19.99.
       01 VALOR PIC 9(3)V99.

       PROCEDURE DIVISION.
           COMPUTE VALOR ROUNDED = PRECO * 0.08
           DISPLAY "Imposto: " VALOR
           STOP RUN.
