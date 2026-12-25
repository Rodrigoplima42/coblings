"""Tudo o que é impresso na tela."""

from itertools import zip_longest
from pathlib import Path

from executor import Situacao
from explicador import explicar
from realce import colorir
from terminal import amarelo, apagado, ciano, negrito, verde, vermelho

MAX_LINHAS_SEM_FIM = 8
LARGURA_BARRA = 30


def cabecalho(curso, exercicio):
    feitos, total = curso.total_feitos, len(curso.exercicios)
    cheio = feitos * LARGURA_BARRA // total
    barra = verde("█" * cheio) + apagado("░" * (LARGURA_BARRA - cheio))
    print(f"{negrito('COBLINGS')}  {barra}  {feitos}/{total}\n")
    print(negrito(f"Exercício {exercicio.numero}: {exercicio.titulo}"))
    print(ciano(caminho(exercicio.arquivo)) + "\n")


def resultado(r):
    saida = r.saida
    if r.situacao is Situacao.NAO_TERMINA:
        saida = "\n".join(saida.split("\n")[:MAX_LINHAS_SEM_FIM])
    _saida(saida)

    match r.situacao:
        case Situacao.PASSOU:
            print(verde(negrito("✓ Passou!")))
        case Situacao.NAO_COMPILA:
            print(vermelho(negrito("✗ Ainda não compila")))
            _erro(r.erro)
            if len(r.erros) > 1:
                resto = f"e mais {len(r.erros) - 1} erro(s) depois deste, que podem ser consequência dele"
                print(apagado(resto) + "\n")
        case Situacao.CAIU:
            print(vermelho(negrito("✗ Um erro derrubou o programa")))
            _erro(r.erro)
        case Situacao.AVISO:
            print(vermelho(negrito("✗ A saída está certa, mas algo ficou por fazer")))
            _erro(r.erro)
        case Situacao.CODIGO_DE_ERRO:
            print(vermelho(negrito(f"✗ O programa terminou com o código {r.codigo}, e não com 0")))
        case Situacao.SAIDA_DIFERENTE:
            print(vermelho(negrito("✗ Roda, mas a saída não é a esperada")))
            _primeira_diferenca(r.esperada, r.saida)
        case Situacao.NAO_TERMINA:
            print(vermelho(negrito("✗ O programa não termina")))


def _erro(erro):
    print()
    if not erro.linha:
        print(erro.mensagem + "\n")
        return
    print(vermelho(f"linha {erro.linha}: ") + erro.mensagem)
    margem = f"{erro.linha:5} | "
    print(apagado(margem) + erro.trecho)
    if erro.coluna > 0:
        # O cobc conta a coluna em bytes, e uma letra com acento tem mais de um.
        antes = erro.trecho.encode()[: erro.coluna - 1].decode(errors="ignore")
        print(" " * (len(margem) + len(antes)) + vermelho("^"))
    print()


def _saida(texto):
    if not texto.strip():
        return
    print(apagado("Saída do programa:"))
    for linha in texto.split("\n"):
        print("  " + linha)
    print()


def _primeira_diferenca(esperada, obtida):
    pares = zip_longest(esperada.split("\n"), obtida.split("\n") if obtida else [])
    for numero, (a, b) in enumerate(pares, start=1):
        if a != b:
            print(f"  A primeira diferença está na linha {numero} da saída:")
            print("    esperado:", "(nada)" if a is None else f'"{a}"')
            print("    obtido:  ", "(nada)" if b is None else f'"{b}"')
            return


def dicas(exercicio, r, quantas):
    """O botão de dica: explica o erro atual e mostra as primeiras dicas do exercício."""
    print()
    if explicacao := explicar(r):
        print(amarelo(negrito("O que esse erro quer dizer")))
        _recuado(explicacao)
    total = len(exercicio.dicas)
    for numero, dica in enumerate(exercicio.dicas[: max(quantas, 0)], start=1):
        print(amarelo(negrito(f"Dica {numero} de {total}")))
        _recuado(dica)


def teoria(exercicio):
    """O botão de teoria: o que está por trás do exercício, sem entregar a resposta."""
    titulo, _, texto = exercicio.teoria.partition("\n")
    print(amarelo(negrito(f"Teoria: {titulo}")) + "\n")
    for linha in texto.strip("\n").split("\n"):
        # Os exemplos de código são as linhas recuadas.
        print("  " + (colorir(linha) if linha.startswith("    ") else linha) if linha else "")


def _recuado(texto):
    for linha in texto.split("\n"):
        print("  " + linha)
    print()


def solucao(exercicio):
    print(apagado(f"Compare com uma solução possível: {caminho(exercicio.solucao)}"))


def mapa(curso, atual):
    """Uma linha por tópico, para caber na tela."""
    print(negrito(f"Progresso: {curso.total_feitos}/{len(curso.exercicios)}") + "\n")
    for topico, grupo in curso.por_topico:
        marcas = "".join(amarelo("▶") if e == atual else _marca(curso, e) for e in grupo)
        print(f"  {topico:<24} {grupo[0].numero:3} a {grupo[-1].numero:<3}  {marcas}")
    print()


def lista(curso):
    for topico, grupo in curso.por_topico:
        print(negrito(topico))
        for e in grupo:
            print(f"  {_marca(curso, e)} {e.numero:3}  {e.titulo}")
    print(f"\nFeitos: {curso.total_feitos}/{len(curso.exercicios)}")


def _marca(curso, exercicio):
    return verde("✓") if curso.feito(exercicio) else apagado("·")


def fim():
    print(verde(negrito("Você terminou todos os exercícios. Parabéns!")))


def caminho(arquivo):
    """Relativo à pasta atual, se estiver dentro dela."""
    atual = Path.cwd()
    return str(arquivo.relative_to(atual) if arquivo.is_relative_to(atual) else arquivo)
