      *> Exercício 23: Aqui se conta do um
      *>
      *> OCCURS repete um campo e faz dele uma tabela. A posição vai
      *> entre parênteses, e a primeira é a 1, não a 0.
      *>
      *> O laço procura um dia que não existe.
      *>
      *> Saída esperada:
      *>   Dia 1: 21 graus
      *>   Dia 2: 25 graus
      *>   Dia 3: 19 graus
      *>   Dia 4: 30 graus

       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEMPERATURAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SEMANA.
          05 GRAUS PIC 99 OCCURS 4 TIMES.
       01 I PIC 9.

       PROCEDURE DIVISION.
           MOVE "21251930" TO SEMANA
           PERFORM VARYING I FROM 0 BY 1 UNTIL I > 3
               DISPLAY "Dia " I ": " GRAUS(I) " graus"
           END-PERFORM
           STOP RUN.
