"""Explica em português, sem jargão, o que cada erro do cobc e cada queda querem dizer."""

from executor import Situacao


def explicar(resultado):
    """A explicação do erro, ou None se não houver uma."""
    match resultado.situacao:
        case Situacao.NAO_COMPILA:
            return _procurar(MENSAGENS, resultado.erro) or ERRO_QUALQUER.strip()
        case Situacao.CAIU:
            return _procurar(QUEDAS, resultado.erro) or QUEDA_QUALQUER.strip()
        case Situacao.AVISO:
            return _procurar(AVISOS, resultado.erro)
        case Situacao.CODIGO_DE_ERRO:
            return CODIGO_DE_ERRO.strip()
        case Situacao.NAO_TERMINA:
            return NAO_TERMINA.strip()
    return None


def _procurar(tabela, erro):
    """A chave é um trecho da mensagem. A ordem importa: vale a primeira que servir."""
    return next((explicacao.strip() for chave, explicacao in tabela if chave in erro.mensagem), None)


NAO_TERMINA = """
O programa não parou sozinho e precisei encerrá-lo. Procure um laço cuja condição do UNTIL nunca
fica verdadeira: ou nada dentro dele muda o dado que ela testa, ou o dado não tem molde para chegar
ao valor esperado.
"""

CODIGO_DE_ERRO = """
O programa terminou dizendo ao sistema que algo deu errado. O código é o que estava em RETURN-CODE,
ou o número depois de STOP RUN.
"""

ERRO_QUALQUER = """
O cobc não entendeu esta linha. O problema pode estar um pouco antes: um ponto final a mais ou a
menos, uma palavra errada ou um comando que ficou pela metade.
"""

QUEDA_QUALQUER = """
A biblioteca do GnuCOBOL encontrou algo que não podia continuar e encerrou o programa nesta linha.
"""

NAO_CABE = """
O valor é maior do que o molde que vai recebê-lo. Em texto, o que passa do tamanho some do fim. Em
número, some do começo, e as casas depois da vírgula só ficam se houver um V. Aumente o PIC. O COBOL
aceitaria, mas aqui isso reprova.
"""
FECHOU_CEDO = """
Isto fecha ou continua um comando que não está mais aberto. Em geral, há um ponto final antes dele,
e o ponto fecha tudo de uma vez. Tire o ponto de dentro do bloco. Outra possibilidade é o comando
que ele fecharia não existir.
"""
FALTA_CABECALHO = """
Falta o cabeçalho de uma divisão ou de uma seção, ou ele está escrito errado. Cada um fica em uma
linha só dele, a partir da coluna 8, e termina com ponto. A ordem é IDENTIFICATION, ENVIRONMENT,
DATA e PROCEDURE DIVISION.
"""
SO_NUMERO = """
Só dá para fazer contas com um dado numérico, com 9 no molde. Este é um texto, um grupo ou um dado
editado para a tela, com Z, ponto ou vírgula.
"""
MOLDE = """
O molde do PIC tem algo que o COBOL não aceita. Os símbolos mais comuns são X para qualquer
caractere, 9 para um algarismo, S no começo para o sinal, e V no lugar da vírgula. O número entre
parênteses repete o símbolo que vem antes dele.
"""

MENSAGENS = [
    # Colunas e escrita
    (
        "invalid indicator",
        """
A coluna 7 é só para marcas, como o * de um comentário, e aqui há uma letra nela. O texto desta
linha começa cedo demais: os comandos ficam a partir da coluna 12, ou seja, com 11 espaços antes.
""",
    ),
    (
        "source text after program-text area",
        """
Esta linha passa da coluna 72, e o COBOL ignora o que vem depois dela. Continue na linha de baixo,
que um comando pode ocupar várias. Uma letra com acento conta como duas colunas.
""",
    ),
    (
        "continuation character expected",
        """
Há aspas que não fecham, provavelmente na linha de cima. Um texto precisa terminar na mesma linha em
que começa.
""",
    ),
    (
        "invalid literal",
        """
Este texto entre aspas não termina. Faltam as aspas do fim, ou elas passaram da coluna 72, e o COBOL
não vê o que vem depois dela.
""",
    ),
    (
        "invalid symbol",
        """
Há um símbolo que o COBOL não usa. Aqui, "diferente" é NOT =, e "e" e "ou" são AND e OR.
""",
    ),
    # Cabeçalhos
    ("header missing", FALTA_CABECALHO),
    ("invalid system-name", FALTA_CABECALHO),
    ("unexpected DATA", FALTA_CABECALHO),
    ("unexpected WORKING-STORAGE", FALTA_CABECALHO),
    ("unexpected PROCEDURE", FALTA_CABECALHO),
    # Nomes
    (
        "is not defined",
        """
O cobc não conhece este nome. Ele pode não ter sido declarado, estar escrito de outro jeito ou ser
um comando com erro de digitação. Se há um sinal de menos sem espaços em volta, ele virou parte do
nome.
""",
    ),
    (
        "unknown statement",
        """
Esta palavra não é um comando do COBOL. Confira a grafia. Se for o nome de um parágrafo, ele fica na
coluna 8 e termina com ponto.
""",
    ),
    (
        "redefinition of",
        """
Já existe um dado com este nome. Se a ideia era mudar o valor dele, o comando é MOVE valor TO dado
ou COMPUTE dado = conta.
""",
    ),
    (
        "is ambiguous",
        """
Há mais de um dado ou parágrafo com este nome, e o cobc não sabe qual é. Mude um dos nomes ou diga
de qual grupo ele é: NOME OF CLIENTE
""",
    ),
    (
        "is not a procedure name",
        """
O PERFORM precisa do nome de um parágrafo, e este é o nome de um dado.
""",
    ),
    (
        "is not a file name",
        """
Aqui vai o nome do arquivo, o que está no SELECT e no FD, e não o do registro. OPEN, READ e CLOSE
usam o do arquivo. Só WRITE e REWRITE usam o do registro.
""",
    ),
    (
        "requires a record name",
        """
WRITE e REWRITE gravam um registro, e por isso levam o nome dele, o do nível 01 embaixo do FD. OPEN,
READ e CLOSE é que levam o nome do arquivo.
""",
    ),
    (
        "missing file description",
        """
O SELECT anuncia um arquivo que não tem um FD com o mesmo nome na FILE SECTION. Para o arquivo de
trabalho de um SORT, é SD.
""",
    ),
    (
        "No such file or directory",
        """
O COPY não achou esse copybook. Confira o nome: os do coblings ficam na pasta copybooks.
""",
    ),
    (
        ".cpy, linha",
        """
O problema apareceu dentro do copybook que o COPY colou aqui. Se ele tem marcas como :P: nos nomes,
falta trocá-las com REPLACING.
""",
    ),
    # Moldes e declarações
    (
        "PICTURE clause required",
        """
Este dado não tem PIC nem campos embaixo dele. Dê a ele um molde, como PIC 9(3) ou PIC X(10). Se era
para ser um grupo, os campos precisam de um número de nível maior.
""",
    ),
    (
        "cannot have PICTURE clause",
        """
Um grupo não tem PIC: o tamanho dele é a soma dos campos. Tire o PIC, ou suba o nível dos campos, se
eles não eram para estar dentro deste dado.
""",
    ),
    (
        "data item not signed",
        """
O valor é negativo, mas o molde não guarda sinal. Ponha um S no começo dele: PIC S9(4)
""",
    ),
    (
        "level number must begin",
        """
Todo registro começa no nível 01. Os campos dentro dele usam números maiores, como 05 e 10.
""",
    ),
    (
        "no previous data item of level",
        """
Os campos de um mesmo grupo precisam ter o mesmo número de nível.
""",
    ),
    (
        "REDEFINES must follow",
        """
O REDEFINES precisa vir logo depois do dado que ele relê, sem nenhum outro no meio.
""",
    ),
    (
        "larger than size of",
        """
A nova leitura é maior do que o dado original. Some os campos: os dois precisam ter o mesmo tamanho.
""",
    ),
    (
        "level number of REDEFINES",
        """
O dado com REDEFINES precisa ter o mesmo número de nível do que ele relê.
""",
    ),
    (
        "which is after the decimal point",
        """
Neste molde, o cobc entendeu que a vírgula dos centavos já passou. Sem DECIMAL-POINT IS COMMA, o
ponto separa os centavos, e a vírgula, os milhares. Com ele, é o contrário.
""",
    ),
    ("invalid PICTURE", MOLDE),
    ("PICTURE string", MOLDE),
    ("unbalanced parentheses", MOLDE),
    ("uncommon parentheses", MOLDE),
    # Valores
    ("value size exceeds data size", NAO_CABE),
    (
        "alphanumeric value is expected",
        """
O molde é de texto, com X, e o valor é um número. Ponha o valor entre aspas, ou troque o molde por
9.
""",
    ),
    (
        "numeric value is expected",
        """
O molde é de número, com 9, e o valor é um texto. Tire as aspas, ou troque o molde por X.
""",
    ),
    ("is not a numeric name", SO_NUMERO),
    ("is not numeric", SO_NUMERO),
    ("is not a numeric", SO_NUMERO),
    (
        "divide by constant ZERO",
        """
Esta divisão é sempre por zero.
""",
    ),
    # Condições
    (
        "has more digits than",
        """
O dado nunca vai chegar a esse valor, porque o molde dele tem menos algarismos. Um PIC 9 vai só até
9. Se é um contador, dê a ele mais um algarismo.
""",
    ),
    (
        "may not be",
        """
O dado nunca vai passar desse valor, que é o maior ou o menor que cabe no molde dele. Se é um
contador, dê a ele mais um algarismo. Se pode ficar negativo, ponha um S no molde.
""",
    ),
    (
        "expression is always",
        """
Esta condição dá sempre o mesmo resultado, então não decide nada. Confira se os moldes comportam os
valores comparados.
""",
    ),
    (
        "suggest parentheses",
        """
Há AND e OR misturados. O AND vale primeiro, o que nem sempre é a ideia. Ponha parênteses.
""",
    ),
    (
        "unfinished expression",
        """
A condição ficou pela metade. Compare com =, <, >, <= ou >=. Para "diferente", use NOT =
""",
    ),
    (
        "incomplete expression",
        """
Esta condição não compara nada. Um nome sozinho só serve depois do IF se for uma condição de nível
88.
""",
    ),
    (
        "without imperative statement",
        """
Falta um comando aqui dentro. Se não há nada a fazer, escreva CONTINUE.
""",
    ),
    (
        "invalid SET statement",
        """
SET ... TO TRUE só vale para um nome de nível 88. Para dar um valor a um dado comum, use MOVE.
""",
    ),
    # Tabelas
    (
        "SEARCH ALL requires KEY phrase",
        """
Para dividir a tabela ao meio, o SEARCH ALL precisa saber por qual campo ela está em ordem. Isso vai
na declaração dela, depois do OCCURS: ASCENDING KEY IS campo
""",
    ),
    (
        "invalid SEARCH ALL condition",
        """
No SEARCH ALL, o WHEN só aceita a chave da tabela comparada com =, com a chave do lado esquerdo.
""",
    ),
    (
        "not indexed",
        """
O SEARCH só funciona em uma tabela com índice. Ponha INDEXED BY e um nome na declaração dela, depois
do OCCURS.
""",
    ),
    (
        "requires one subscript",
        """
Isto é uma tabela. Diga entre parênteses qual posição você quer: NOME(1) ou NOME(I)
""",
    ),
    (
        "subscripts",
        """
Esta tabela tem mais de uma dimensão. Diga uma posição para cada OCCURS, da de fora para a de
dentro, separadas por espaço: VENDA(LOJA MES)
""",
    ),
    (
        "cannot be subscripted",
        """
Este dado não é uma tabela, então não tem posições. Só quem tem OCCURS, ou está dentro de um grupo
que tem, leva um número entre parênteses.
""",
    ),
    (
        "out of bounds",
        """
Essa posição não existe. As posições de uma tabela, e as letras de um texto, começam em 1 e vão até
o tamanho dela.
""",
    ),
    (
        "operands differ in size",
        """
O INSPECT não muda o tamanho do texto, então o que sai e o que entra precisam ter o mesmo número de
letras. Uma letra com acento conta como duas.
""",
    ),
    (
        "condition-name not allowed",
        """
Este é um nome de nível 88, que é uma condição, e não um dado. Para torná-la verdadeira, use
SET nome TO TRUE.
""",
    ),
    # Blocos e frases
    (
        "not terminated by END-PERFORM",
        """
Este laço não tem fim. Ou falta o END-PERFORM, ou há um ponto final dentro dele, que fecha tudo
antes da hora.
""",
    ),
    ("unexpected END-", FECHOU_CEDO),
    ("unexpected ELSE", FECHOU_CEDO),
    ("unexpected WHEN", FECHOU_CEDO),
    ("unexpected AT", FECHOU_CEDO),
    ("unexpected NOT", FECHOU_CEDO),
    ("unexpected ON", FECHOU_CEDO),
    ("unexpected INVALID", FECHOU_CEDO),
    (
        "ignoring redundant .",
        """
Este ponto final está sobrando: a frase já tinha acabado.
""",
    ),
    (
        "unexpected ROUNDED",
        """
O ROUNDED vai logo depois do dado que recebe o resultado, antes do sinal de igual: COMPUTE TOTAL
ROUNDED = conta
""",
    ),
    (
        "expecting GIVING",
        """
Falta dizer onde guardar o resultado. DIVIDE A BY B e MULTIPLY A BY 2 precisam de GIVING e de um dado
no fim.
""",
    ),
    (
        "unexpected =, expecting TO",
        """
O MOVE não usa o sinal de igual: é MOVE valor TO dado.
""",
    ),
    (
        "expecting TO",
        """
Falta o TO. O MOVE copia o que vem antes dele para o que vem depois: MOVE valor TO dado
""",
    ),
    (
        "unexpected =, expecting SECTION",
        """
O COBOL não dá valor a um dado só com o sinal de igual. Use MOVE valor TO dado ou COMPUTE dado =
conta.
""",
    ),
    (
        "unexpected /",
        """
Os comentários do COBOL não usam barras. São *>, em qualquer lugar da linha, ou um * na coluna 7.
""",
    ),
    (
        "expecting SECTION or .",
        """
A primeira palavra desta linha não é um comando que o cobc conheça, então ele achou que era o nome
de um parágrafo. Confira a grafia. Para mostrar algo na tela, é DISPLAY.
""",
    ),
    (
        "expecting end of file or .",
        """
Falta o ponto final no cabeçalho que está logo acima.
""",
    ),
    (
        "unexpected Identifier, expecting .",
        """
Falta um ponto final. PROGRAM-ID, por exemplo, tem um ponto antes do nome e outro depois.
""",
    ),
    (
        "unexpected Literal",
        """
Há um valor onde o cobc não esperava. Se é o número de nível de uma declaração, falta o ponto final
na linha de cima. Se é um texto ou um número, falta uma palavra antes dele.
""",
    ),
    (
        "syntax error, unexpected Identifier",
        """
Há um nome onde o cobc não esperava. Falta uma palavra antes dele, ou a palavra de antes está
escrita errado, como PIC, VALUE ou BY.
""",
    ),
    (
        "unexpected .",
        """
O ponto final chegou antes de o comando estar completo. Se é um número com vírgula, o COBOL usa
ponto, a menos que haja DECIMAL-POINT IS COMMA.
""",
    ),
    (
        "syntax error",
        """
O cobc não esperava esta palavra aqui. Se é um nome que você inventou, ela pode ser reservada, como
COUNT, DATE e TIME: mude o nome. Se não, confira o fim da linha de cima, onde pode faltar algo ou
haver um ponto a mais.
""",
    ),
]

QUEDAS = [
    (
        "subscript of",
        """
O programa procurou uma posição que a tabela não tem. A primeira é a 1, e a última é o número do
OCCURS. Confira onde o contador começa e quando ele para.
""",
    ),
    (
        "out of bounds",
        """
O pedaço pedido não cabe no texto. Em TEXTO(3:2), o 3 é a letra em que o pedaço começa, contando do
1, e o 2 é quantas letras ele tem.
""",
    ),
    (
        "not numeric",
        """
O campo é de número, mas o que está guardado nele não é, e o COBOL não consegue fazer a conta.
Costuma vir de um arquivo, de um grupo ou de um REDEFINES com as fatias no lugar errado. Espaços
também não são números.
""",
    ),
    (
        "PERFORM depth exceeded",
        """
Os PERFORM se empilharam sem nunca voltar. Um parágrafo está chamando a si mesmo, direto ou por
outro.
""",
    ),
    # Arquivos
    (
        "status = 35",
        """
O arquivo não existe na pasta em que o programa roda, e o programa não disse o que fazer nesse caso.
Com FILE STATUS IS no SELECT, o erro vira um código que ele pode testar.
""",
    ),
    (
        "status = 10",
        """
O arquivo acabou, e o programa tentou ler mais uma linha. O AT END do READ diz o que fazer no fim.
""",
    ),
    (
        "status = 47",
        """
Este READ precisa do arquivo aberto para leitura. Falta um OPEN INPUT antes dele, ou o arquivo foi
aberto só para gravar.
""",
    ),
    (
        "status = 48",
        """
Este WRITE precisa do arquivo aberto para gravação, com OPEN OUTPUT, OPEN EXTEND ou, em um indexado,
OPEN I-O.
""",
    ),
    (
        "status = 49",
        """
REWRITE e DELETE precisam do arquivo aberto com OPEN I-O, que serve para ler e gravar.
""",
    ),
    (
        "status = 43",
        """
Antes de mudar ou apagar um registro, é preciso lê-lo com READ.
""",
    ),
    (
        "status = 42",
        """
O programa tentou fechar um arquivo que não está aberto.
""",
    ),
    (
        "status = 41",
        """
O arquivo já estava aberto. Feche-o com CLOSE antes de abrir de novo de outro modo.
""",
    ),
    (
        "status = 2",
        """
A chave deu problema: não existe nenhum registro com ela, já existe um igual ou ela veio fora de
ordem. O INVALID KEY diz o que fazer nesse caso.
""",
    ),
    (
        "(status = ",
        """
A operação com o arquivo não deu certo, e o programa não disse o que fazer nesse caso. Com FILE
STATUS IS no SELECT, o erro vira um código que ele pode testar.
""",
    ),
    # Subprogramas
    (
        "has NULL address",
        """
Este dado está na LINKAGE SECTION, que não guarda nada: só descreve o que outro programa emprestou.
Ele precisa aparecer no USING da PROCEDURE DIVISION deste programa.
""",
    ),
    (
        "not passed by caller",
        """
Quem chamou este programa não passou tudo o que ele espera. O USING do CALL e o da PROCEDURE
DIVISION precisam ter os mesmos dados, na mesma ordem.
""",
    ),
    (
        "too small in the caller",
        """
O dado emprestado é menor do que o molde que o recebe na LINKAGE SECTION. Os dois precisam ter o
mesmo PIC, e a ordem no USING precisa ser a mesma dos dois lados.
""",
    ),
    (
        "not found",
        """
Não existe nenhum programa com esse nome. O texto do CALL precisa ser igual ao PROGRAM-ID.
""",
    ),
    (
        "recursive",
        """
O programa chamou a si mesmo, direto ou por outro. Em COBOL, isso só é permitido se o PROGRAM-ID
disser IS RECURSIVE.
""",
    ),
]

AVISOS = [
    (
        "implicit CLOSE",
        """
O programa terminou com este arquivo ainda aberto. O COBOL o fecha sozinho, mas aqui isso reprova: se
o programa caísse, parte do que foi gravado poderia se perder. Use CLOSE antes do STOP RUN.
""",
    ),
]
