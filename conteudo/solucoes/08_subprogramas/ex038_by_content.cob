      *> Exercício 38: Emprestar ou copiar
      *>
      *> O CALL empresta o próprio dado, e o que o outro programa mudar
      *> nele fica mudado. Com BY CONTENT antes do nome, vai só uma
      *> cópia. O BY REFERENCE volta ao normal para os que vêm depois.
      *>
      *> Depois do desconto, o preço original se perdeu.
      *>
      *> Saída esperada:
      *>   De 200 por 150

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PRINCIPAL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 PRECO PIC 9(3) VALUE 200.
       01 FINAL-CLIENTE PIC 9(3).

       PROCEDURE DIVISION.
           CALL "DESCONTAR" USING BY CONTENT PRECO
                                  BY REFERENCE FINAL-CLIENTE
           DISPLAY "De " PRECO " por " FINAL-CLIENTE
           STOP RUN.
       END PROGRAM PRINCIPAL.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESCONTAR.

       DATA DIVISION.
       LINKAGE SECTION.
       01 VALOR     PIC 9(3).
       01 RESULTADO PIC 9(3).

       PROCEDURE DIVISION USING VALOR RESULTADO.
           SUBTRACT 50 FROM VALOR
           MOVE VALOR TO RESULTADO
           GOBACK.
       END PROGRAM DESCONTAR.
