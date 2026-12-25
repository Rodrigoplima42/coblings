      *> Exercício 2: Cada coisa em sua coluna
      *>
      *> O COBOL nasceu nos cartões perfurados, em que cada coluna tinha
      *> um papel, e isso ficou. As colunas de 1 a 6 eram para numerar
      *> os cartões. A 7 é para marcas, como o * dos comentários. As
      *> divisões começam na 8, e os comandos, na 12.
      *>
      *> Dois comandos estão fora do lugar.
      *>
      *> Saída esperada:
      *>   Na coluna 12
      *>   Eu também
      *>   E eu

       IDENTIFICATION DIVISION.
       PROGRAM-ID. COLUNAS.

       PROCEDURE DIVISION.
           DISPLAY "Na coluna 12"
           DISPLAY "Eu também"
           DISPLAY "E eu"
           STOP RUN.
