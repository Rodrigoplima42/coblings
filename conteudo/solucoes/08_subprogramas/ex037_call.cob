      *> Exercício 37: Um programa chama outro
      *>
      *> O CALL chama outro programa pelo PROGRAM-ID e, com USING,
      *> empresta a ele alguns dados. Quem recebe os descreve na LINKAGE
      *> SECTION, que não guarda nada: só diz como ler o que veio
      *> emprestado. Ele também precisa dizer, no cabeçalho da PROCEDURE
      *> DIVISION, quais são e em que ordem.
      *>
      *> O DOBRO não sabe o que recebeu.
      *>
      *> Saída esperada:
      *>   O dobro: 0042

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PRINCIPAL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 QUANTIA PIC 9(4) VALUE 21.

       PROCEDURE DIVISION.
           CALL "DOBRO" USING QUANTIA
           DISPLAY "O dobro: " QUANTIA
           STOP RUN.
       END PROGRAM PRINCIPAL.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. DOBRO.

       DATA DIVISION.
       LINKAGE SECTION.
       01 NUMERO PIC 9(4).

       PROCEDURE DIVISION USING NUMERO.
           MULTIPLY 2 BY NUMERO
           GOBACK.
       END PROGRAM DOBRO.
