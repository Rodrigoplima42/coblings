      *> Exercício 4: O ponto que fecha tudo
      *>
      *> Em COBOL, o ponto final encerra a frase inteira, com tudo o que
      *> estiver aberto nela. Um ponto dentro de um IF fecha esse IF ali
      *> mesmo, e o recuo das linhas seguintes não quer dizer nada.
      *>
      *> Quem tem 25 anos pode entrar. O programa não acha.
      *>
      *> Saída esperada:
      *>   Próximo da fila

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PORTARIA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 IDADE PIC 99 VALUE 25.

       PROCEDURE DIVISION.
           IF IDADE < 18
               DISPLAY "Menor de idade"
               DISPLAY "Entrada proibida"
           END-IF
           DISPLAY "Próximo da fila"
           STOP RUN.
