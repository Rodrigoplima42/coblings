      *> Exercício 28: Juntando pedaços
      *>
      *> O STRING junta vários textos em um dado só. O DELIMITED BY diz
      *> onde cada um para: com SIZE, ele vai inteiro, com os espaços
      *> que completam o molde, e com SPACE, só até o primeiro espaço.
      *>
      *> Um endereço de e-mail não tem espaços.
      *>
      *> Saída esperada:
      *>   maria.silva@empresa.com

       IDENTIFICATION DIVISION.
       PROGRAM-ID. EMAIL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOME      PIC X(10) VALUE "maria".
       01 SOBRENOME PIC X(10) VALUE "silva".
       01 ENDERECO  PIC X(40) VALUE SPACES.

       PROCEDURE DIVISION.
           STRING NOME           DELIMITED BY SPACE
                  "."            DELIMITED BY SIZE
                  SOBRENOME      DELIMITED BY SPACE
                  "@empresa.com" DELIMITED BY SIZE
               INTO ENDERECO
           END-STRING
           DISPLAY ENDERECO
           STOP RUN.
