      *> Exercício 24: A mesma memória, outro nome
      *>
      *> REDEFINES dá uma segunda leitura a um dado que já existe, no
      *> mesmo lugar da memória. É assim que uma tabela nasce
      *> preenchida: os valores são escritos em um texto, e a tabela é
      *> outra maneira de olhar para ele.
      *>
      *> A tabela MESES está vazia. Ligue-a a NOMES, que está logo
      *> acima.
      *>
      *> Saída esperada:
      *>   Mês 2: FEV
      *>   Mês 10: OUT

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CALENDARIO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NOMES.
          05 PIC X(18) VALUE "JANFEVMARABRMAIJUN".
          05 PIC X(18) VALUE "JULAGOSETOUTNOVDEZ".
       01 MESES REDEFINES NOMES.
          05 MES PIC X(3) OCCURS 12 TIMES.

       PROCEDURE DIVISION.
           DISPLAY "Mês 2: " MES(2)
           DISPLAY "Mês 10: " MES(10)
           STOP RUN.
