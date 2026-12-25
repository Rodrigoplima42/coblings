      *> Exercício 21: O contador que dá a volta
      *>
      *> PERFORM VARYING cuida do contador: FROM é o começo, BY é o
      *> passo, e UNTIL diz quando parar. O contador é um dado como
      *> outro qualquer, com um molde, e depois do 9 um PIC 9 volta ao
      *> 0.
      *>
      *> Este laço espera um valor que nunca vai chegar.
      *>
      *> Saída esperada:
      *>   7 x 07 = 49
      *>   7 x 08 = 56
      *>   7 x 09 = 63
      *>   7 x 10 = 70

       IDENTIFICATION DIVISION.
       PROGRAM-ID. TABUADA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I         PIC 99.
       01 RESULTADO PIC 99.

       PROCEDURE DIVISION.
           PERFORM VARYING I FROM 7 BY 1 UNTIL I > 10
               MULTIPLY I BY 7 GIVING RESULTADO
               DISPLAY "7 x " I " = " RESULTADO
           END-PERFORM
           STOP RUN.
