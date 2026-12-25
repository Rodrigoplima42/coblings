      *> Exercício 31: Abra antes de ler
      *>
      *> O SELECT liga um nome do programa a um arquivo do disco, e o FD
      *> descreve o registro, o molde de cada linha. Para usar o
      *> arquivo, é preciso abri-lo: OPEN INPUT é para ler, e OPEN
      *> OUTPUT, para gravar. O READ traz a próxima linha para dentro do
      *> registro, e o CLOSE fecha.
      *>
      *> Falta um passo.
      *>
      *> Arquivo recado.txt:
      *>   Volto às cinco.
      *>
      *> Saída esperada:
      *>   Recado: Volto às cinco.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. RECADO.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT RECADOS ASSIGN TO "recado.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD RECADOS.
       01 LINHA PIC X(40).

       PROCEDURE DIVISION.
           OPEN INPUT RECADOS
           READ RECADOS
           DISPLAY "Recado: " LINHA
           CLOSE RECADOS
           STOP RUN.
