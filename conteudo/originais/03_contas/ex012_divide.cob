      *> Exercício 12: Quem divide quem
      *>
      *> DIVIDE A BY B é A dividido por B. DIVIDE A INTO B é o
      *> contrário: quantas vezes A cabe em B. O GIVING diz onde fica o
      *> resultado, e o REMAINDER, o resto.
      *>
      *> São 135 minutos, ou seja, 2 horas e 15 minutos.
      *>
      *> Saída esperada:
      *>   02h15

       IDENTIFICATION DIVISION.
       PROGRAM-ID. RELOGIO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TEMPO   PIC 9(3) VALUE 135.
       01 HORAS   PIC 99.
       01 MINUTOS PIC 99.

       PROCEDURE DIVISION.
           DIVIDE TEMPO INTO 60 GIVING HORAS REMAINDER MINUTOS
           DISPLAY HORAS "h" MINUTOS
           STOP RUN.
