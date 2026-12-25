      *> Exercício 18: O primeiro que servir
      *>
      *> O EVALUATE escolhe um caminho entre vários. Com EVALUATE TRUE,
      *> cada WHEN traz uma condição, e vale só o primeiro que for
      *> verdadeiro. O WHEN OTHER pega o que sobrou.
      *>
      *> Com 9,5, a distinção é merecida.
      *>
      *> Saída esperada:
      *>   Aprovado com distinção

       IDENTIFICATION DIVISION.
       PROGRAM-ID. BOLETIM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOTA PIC 99V9 VALUE 9.5.

       PROCEDURE DIVISION.
           EVALUATE TRUE
               WHEN NOTA >= 6
                   DISPLAY "Aprovado"
               WHEN NOTA >= 9
                   DISPLAY "Aprovado com distinção"
               WHEN OTHER
                   DISPLAY "Reprovado"
           END-EVALUATE
           STOP RUN.
