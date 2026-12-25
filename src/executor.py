"""Compila e roda os exercícios em uma pasta temporária."""

import os
import re
import selectors
import subprocess
import tempfile
import time
from dataclasses import dataclass, field
from enum import Enum, auto
from pathlib import Path

LIMITE_COMPILADOR = 60  # segundos
LIMITE_PROGRAMA = 5
LIMITE_SAIDA = 50_000  # bytes

# O -debug liga todas as conferências em tempo de execução: índices, números, arquivos e parâmetros.
OPCOES = ["-x", "-debug", "-Wall", "-Wextra", "-fdiagnostics-plain-output"]
# Um aviso do cobc quase sempre é um erro de verdade, então aqui ele reprova. Ficam de fora os que
# pedem END-DISPLAY e afins, e os que reclamam do que pode acontecer, e não do que vai acontecer.
AVISOS_IGNORADOS = {
    "additional", "archaic", "call-params", "dialect", "implicit-define", "linkage", "obsolete",
    "possible-overlap", "possible-truncate", "prototypes", "strict-typing", "terminator", "unreachable",
}  # fmt: skip

DIAGNOSTICO = re.compile(r"^(.+?):(\d+): (error|warning|note): (.*?)(?: \[-W(?:error=)?([a-z0-9-]+)\])?$")
COMANDO_DESCONHECIDO = re.compile(r"^unknown statement '(.*)'$")
QUEDA = re.compile(r"^libcob: (?:(.*?):(\d+): )?(error|warning): (.*)$")
# Em um dos dois, a mensagem do cobc fala da coluna, e a tela aponta para ela.
COLUNAS = {"invalid indicator": 7, "source text after program-text area": 73}


class Situacao(Enum):
    PASSOU = auto()
    NAO_COMPILA = auto()
    CAIU = auto()  # a biblioteca do GnuCOBOL derrubou o programa
    CODIGO_DE_ERRO = auto()  # terminou com um RETURN-CODE diferente de 0
    SAIDA_DIFERENTE = auto()
    AVISO = auto()  # rodou até o fim, com a saída certa, mas deixou algo por fazer
    NAO_TERMINA = auto()


@dataclass
class Erro:
    """Um problema em um ponto do exercício. A linha é 0 quando não é de nenhuma específica."""

    mensagem: str
    linha: int = 0
    coluna: int = 0
    trecho: str = ""


@dataclass
class Resultado:
    situacao: Situacao
    saida: str = ""
    esperada: str = ""
    erros: list = field(default_factory=list)
    codigo: int = 0

    @property
    def passou(self):
        return self.situacao is Situacao.PASSOU

    @property
    def erro(self):
        """O primeiro. Os seguintes, em geral, são consequência dele."""
        return self.erros[0] if self.erros else None


def avaliar(exercicio, fonte):
    """A fonte é o arquivo do aluno, o original ou a solução do exercício."""
    with tempfile.TemporaryDirectory(prefix="coblings-") as pasta:
        programa = Path(pasta, "programa")
        feito = subprocess.run(
            ["cobc", *OPCOES, f"-I{exercicio.raiz / 'copybooks'}", "-o", programa, fonte],
            capture_output=True, text=True, errors="replace", cwd=pasta, env=_ambiente(), timeout=LIMITE_COMPILADOR,
        )  # fmt: skip
        erros = _ler_erros(feito.stderr, fonte)
        if feito.returncode != 0 or erros:
            return Resultado(Situacao.NAO_COMPILA, erros=erros or [Erro(feito.stderr.strip())])

        # Os arquivos do exercício ficam em uma pasta só dele, que some no fim.
        trabalho = Path(pasta, "trabalho")
        trabalho.mkdir()
        for nome, conteudo in exercicio.arquivos.items():
            Path(trabalho, nome).write_text(conteudo, encoding="utf-8")
        saida, avisos, codigo = _rodar(programa, exercicio.entrada, trabalho)

    saida, quedas, abertos = _ler_quedas(saida, avisos, fonte)
    saida = _normalizar(saida)
    if codigo is None:
        return Resultado(Situacao.NAO_TERMINA, saida)
    if quedas or codigo < 0:
        return Resultado(Situacao.CAIU, saida, erros=quedas or [Erro(f"o programa foi encerrado pelo sinal {-codigo}")])
    if codigo != 0:
        return Resultado(Situacao.CODIGO_DE_ERRO, saida, codigo=codigo)
    esperada = _normalizar(exercicio.saida_esperada or "")
    if esperada != saida:
        return Resultado(Situacao.SAIDA_DIFERENTE, saida, esperada)
    if abertos:
        return Resultado(Situacao.AVISO, saida, erros=abertos)
    return Resultado(Situacao.PASSOU, saida)


def _ambiente():
    """Mensagens em inglês, para o explicador reconhecê-las, e sem as opções que o aluno use no COBOL dele."""
    limpo = {nome: valor for nome, valor in os.environ.items() if not nome.startswith("COB")}
    return {**limpo, "LC_ALL": "C.UTF-8", "LANGUAGE": ""}


def _ler_erros(texto, fonte):
    """Os erros do cobc e os avisos que reprovam, com a linha do exercício em que cada um está."""
    erros = []
    for linha in texto.splitlines():
        if not (m := DIAGNOSTICO.match(linha)):
            continue
        arquivo, numero, tipo, mensagem, aviso = m.groups()
        if tipo == "note":
            # Um comando escrito errado aparece só na nota; o erro fala do que vem depois dele.
            if (nota := COMANDO_DESCONHECIDO.match(mensagem)) and erros:
                erros[-1].mensagem = f"unknown statement '{nota[1]}'"
            continue
        if tipo == "warning" and aviso in AVISOS_IGNORADOS:
            continue
        if arquivo != str(fonte):  # dentro de um copybook
            erros.append(Erro(f"{Path(arquivo).name}, linha {numero}: {mensagem}"))
            continue
        coluna = next((coluna for trecho, coluna in COLUNAS.items() if trecho in mensagem), 0)
        erros.append(Erro(mensagem, int(numero), coluna, _trecho(fonte, int(numero))))

    # Aspas que não fecham dão dois erros, e o segundo, da linha de baixo, só confunde.
    if any(e.mensagem.startswith("invalid literal") for e in erros):
        erros = [e for e in erros if e.mensagem != "continuation character expected"]
    # O cobc confere por partes, então nem sempre fala primeiro da linha que vem antes. E o que passa
    # da coluna 72 é a causa do que mais estiver errado na mesma linha.
    return sorted(erros, key=lambda e: (e.linha or 1_000_000, e.coluna != 73))


def _trecho(fonte, numero):
    linhas = fonte.read_text(encoding="utf-8", errors="replace").splitlines()
    return linhas[numero - 1].expandtabs() if 1 <= numero <= len(linhas) else ""


def _rodar(programa, entrada, pasta):
    """Devolve a saída, os avisos e o código com que terminou, ou None no lugar dele se precisou ser encerrado."""
    processo = subprocess.Popen(
        [programa], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, cwd=pasta, env=_ambiente()
    )
    with processo, selectors.DefaultSelector() as canais:
        try:
            processo.stdin.write(entrada.encode())
            processo.stdin.close()
        except BrokenPipeError:
            pass  # terminou sem ler o que tinha para ler, e tudo bem

        lido = {processo.stdout: b"", processo.stderr: b""}
        for canal in lido:
            canais.register(canal, selectors.EVENT_READ)
        prazo = time.monotonic() + LIMITE_PROGRAMA
        codigo = None
        try:
            while canais.get_map() and sum(map(len, lido.values())) <= LIMITE_SAIDA:
                prontos = canais.select(max(0, prazo - time.monotonic()))
                if not prontos:
                    break
                for chave, _ in prontos:
                    if pedaco := os.read(chave.fd, 65536):
                        lido[chave.fileobj] += pedaco
                    else:
                        canais.unregister(chave.fileobj)
            if not canais.get_map():
                codigo = processo.wait(max(0.1, prazo - time.monotonic()))
        except subprocess.TimeoutExpired:
            pass
        finally:
            processo.kill()  # não faz nada se já terminou
    saida, avisos = (texto.decode(errors="replace") for texto in lido.values())
    return saida, avisos, codigo


def _ler_quedas(saida, avisos, fonte):
    """Separa o que a biblioteca do GnuCOBOL escreveu na saída de erros do que o programa escreveu lá."""
    antes, marca, resto = f"\n{avisos}".partition("\nlibcob: ")
    achados = {"error": [], "warning": []}
    for linha in f"libcob: {resto}".splitlines() if marca else []:
        if m := QUEDA.match(linha):
            _, numero, tipo, mensagem = m.groups()
            # "file does not exist (status = 35) for file VENDAS ('x' => x) on OPEN": o fim não ajuda.
            mensagem = re.sub(r"( for file \S+) \(.*?\)( on \w+)?$", r"\1", mensagem)
            numero = int(numero or 0)
            achados[tipo].append(Erro(mensagem, numero, 0, _trecho(fonte, numero)))
    return saida + antes[1:], achados["error"], achados["warning"]


def _normalizar(texto):
    """Ignora espaços no fim das linhas, que sobram em todo campo PIC X, e linhas em branco no fim."""
    return "\n".join(linha.rstrip(" \0") for linha in texto.split("\n")).rstrip()
