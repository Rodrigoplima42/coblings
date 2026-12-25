      *> Exercício 7: A vírgula que ninguém guarda
      *>
      *> O V marca no molde onde fica a vírgula, sem gastar espaço com
      *> ela: 9(3)V99 guarda cinco algarismos, e os dois últimos são os
      *> centavos. No código, os decimais são escritos com ponto, a
      *> menos que se peça o contrário.
      *>
      *> O programa está jogando fora os centavos.
      *>
      *> Saída esperada:
      *>   019.90 x 3 = 0059.70

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CENTAVOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 PRECO PIC 9(3)V99.
       01 TOTAL PIC 9(4)V99.

       PROCEDURE DIVISION.
           MOVE 19.90 TO PRECO
           MULTIPLY PRECO BY 3 GIVING TOTAL
           DISPLAY PRECO " x 3 = " TOTAL
           STOP RUN.
