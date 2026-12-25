      *> Exercício 3: Tudo grudado
      *>
      *> O DISPLAY aceita vários valores e mostra um colado no outro,
      *> sem pôr espaço nenhum. No fim, ele pula de linha, a não ser que
      *> o comando termine com WITH NO ADVANCING.
      *>
      *> Deixe a saída como a esperada.
      *>
      *> Saída esperada:
      *>   Total: 10 itens
      *>   Carregando... pronto!

       IDENTIFICATION DIVISION.
       PROGRAM-ID. GRUDADO.

       PROCEDURE DIVISION.
           DISPLAY "Total: " 10 " itens"
           DISPLAY "Carregando..." WITH NO ADVANCING
           DISPLAY " pronto!"
           STOP RUN.
