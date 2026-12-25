      *> Exercício 30: Quem zera a conta
      *>
      *> O INSPECT examina um texto letra por letra. Com TALLYING, conta
      *> quantas vezes algo aparece, mas soma ao que o contador já
      *> tinha. Zerar é por sua conta.
      *>
      *> BANANA tem três letras A, e ABACAXI também tem três.
      *>
      *> Saída esperada:
      *>   BANANA    3
      *>   ABACAXI   3

       IDENTIFICATION DIVISION.
       PROGRAM-ID. LETRAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 PALAVRA PIC X(10).
       01 QUANTAS PIC 9 VALUE 0.

       PROCEDURE DIVISION.
           MOVE "BANANA" TO PALAVRA
           INSPECT PALAVRA TALLYING QUANTAS FOR ALL "A"
           DISPLAY PALAVRA QUANTAS

           MOVE "ABACAXI" TO PALAVRA
           MOVE 0 TO QUANTAS
           INSPECT PALAVRA TALLYING QUANTAS FOR ALL "A"
           DISPLAY PALAVRA QUANTAS
           STOP RUN.
