      *> Exercício 17: Nem um nem outro
      *>
      *> O COBOL deixa abreviar: IF DIA = 6 OR 7 quer dizer IF DIA = 6
      *> OR DIA = 7. Com NOT, a abreviação engana, porque DIA NOT = 6 OR
      *> 7 é "diferente de 6 ou diferente de 7", e todo dia é diferente
      *> de pelo menos um dos dois.
      *>
      *> O dia 6 é sábado, e o 7, domingo. Neles, a loja não abre.
      *>
      *> Saída esperada:
      *>   Fechado

       IDENTIFICATION DIVISION.
       PROGRAM-ID. ABERTO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 DIA PIC 9 VALUE 7.

       PROCEDURE DIVISION.
           IF DIA NOT = 6 AND 7
               DISPLAY "Aberto"
           ELSE
               DISPLAY "Fechado"
           END-IF
           STOP RUN.
