      *> Exercício 19: O programa segue em frente
      *>
      *> Um parágrafo é um nome na coluna 8, com os comandos dele
      *> embaixo. O PERFORM vai até lá, faz o que está escrito e volta.
      *> Mas o parágrafo não é uma barreira: quem chega ao fim de um
      *> deles continua no seguinte.
      *>
      *> Um cliente foi atendido depois de fechar.
      *>
      *> Saída esperada:
      *>   Abrindo
      *>   Cliente atendido
      *>   Cliente atendido
      *>   Fechando

       IDENTIFICATION DIVISION.
       PROGRAM-ID. BALCAO.

       PROCEDURE DIVISION.
       PRINCIPAL.
           DISPLAY "Abrindo"
           PERFORM ATENDER
           PERFORM ATENDER
           DISPLAY "Fechando"
           STOP RUN.

       ATENDER.
           DISPLAY "Cliente atendido".
