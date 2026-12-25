      *> Exercício 34: Dois algarismos que contam tudo
      *>
      *> Cada operação em um arquivo deixa um código de dois algarismos:
      *> 00 é sucesso, 10 é fim do arquivo, e 35, arquivo que não
      *> existe. Se o SELECT tem FILE STATUS IS, o código vai para o
      *> dado indicado, e o programa decide o que fazer. Se não tem, o
      *> erro derruba o programa.
      *>
      *> O programa já sabe o que fazer sem o arquivo, mas não chega lá.
      *>
      *> Saída esperada:
      *>   Sem opções gravadas, uso as de fábrica

       IDENTIFICATION DIVISION.
       PROGRAM-ID. PREFERENCIAS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT OPCOES ASSIGN TO "opcoes.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS SITUACAO.

       DATA DIVISION.
       FILE SECTION.
       FD OPCOES.
       01 LINHA PIC X(40).

       WORKING-STORAGE SECTION.
       01 SITUACAO PIC XX.

       PROCEDURE DIVISION.
           OPEN INPUT OPCOES
           EVALUATE SITUACAO
               WHEN "00"
                   READ OPCOES
                   DISPLAY "Opções: " LINHA
                   CLOSE OPCOES
               WHEN "35"
                   DISPLAY "Sem opções gravadas, uso as de fábrica"
               WHEN OTHER
                   DISPLAY "Erro ao abrir: " SITUACAO
           END-EVALUATE
           STOP RUN.
