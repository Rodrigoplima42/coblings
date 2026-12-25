      *> Exercício 11: Número com cara de número
      *>
      *> Com Z, ponto e vírgula, o PIC desenha o número para a tela. O Z
      *> troca um zero à esquerda por espaço, e o ponto e a vírgula
      *> aparecem onde você os puser. O DECIMAL-POINT IS COMMA, no alto,
      *> liga o jeito daqui: ponto no milhar e vírgula nos centavos.
      *>
      *> O MOVE já está pronto. Falta desenhar o molde.
      *>
      *> Saída esperada:
      *>   R$  1.234,50
      *>   R$      0,75

       IDENTIFICATION DIVISION.
       PROGRAM-ID. EDITADO.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 VALOR   PIC 9(5)V99.
       01 NA-TELA PIC ZZ.ZZ9,99.

       PROCEDURE DIVISION.
           MOVE 1234,5 TO VALOR
           MOVE VALOR TO NA-TELA
           DISPLAY "R$ " NA-TELA
           MOVE 0,75 TO VALOR
           MOVE VALOR TO NA-TELA
           DISPLAY "R$ " NA-TELA
           STOP RUN.
