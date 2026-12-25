      *> Exercício 5: O molde de cada dado
      *>
      *> Os dados ficam na WORKING-STORAGE SECTION. Cada um tem um
      *> nível, um nome e um PIC, o molde do que cabe nele: X é um
      *> caractere qualquer, e 9 é um algarismo. PIC X(6) são seis
      *> caracteres, e PIC 9(3), três algarismos. O VALUE dá o valor
      *> inicial.
      *>
      *> Falta a IDADE: três algarismos, começando em 35.
      *>
      *> Saída esperada:
      *>   Ana    tem 035 anos

       IDENTIFICATION DIVISION.
       PROGRAM-ID. MOLDES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOME  PIC X(6) VALUE "Ana".
       01 IDADE PIC 9(3) VALUE 35.

       PROCEDURE DIVISION.
           DISPLAY NOME " tem " IDADE " anos"
           STOP RUN.
