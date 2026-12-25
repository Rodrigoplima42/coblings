      *> Exercício 33: No fim do arquivo
      *>
      *> OPEN OUTPUT sempre começa um arquivo novo: se já existia um com
      *> esse nome, tudo o que havia nele some. OPEN EXTEND abre no fim
      *> e acrescenta. O WRITE grava o registro, e por isso leva o nome
      *> dele, e não o do arquivo.
      *>
      *> O diário perdeu os dois primeiros dias.
      *>
      *> Arquivo diario.txt:
      *>   Segunda: comecei a estudar COBOL.
      *>   Terça: aprendi o PIC.
      *>
      *> Saída esperada:
      *>   Segunda: comecei a estudar COBOL.
      *>   Terça: aprendi o PIC.
      *>   Quarta: gravei um arquivo.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. ANOTAR.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT DIARIO ASSIGN TO "diario.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD DIARIO.
       01 LINHA PIC X(50).

       WORKING-STORAGE SECTION.
       01 CHAVE PIC X VALUE "N".
          88 ACABOU VALUE "S".

       PROCEDURE DIVISION.
           OPEN EXTEND DIARIO
           MOVE "Quarta: gravei um arquivo." TO LINHA
           WRITE LINHA
           CLOSE DIARIO

           OPEN INPUT DIARIO
           PERFORM UNTIL ACABOU
               READ DIARIO
                   AT END
                       SET ACABOU TO TRUE
                   NOT AT END
                       DISPLAY LINHA
               END-READ
           END-PERFORM
           CLOSE DIARIO
           STOP RUN.
