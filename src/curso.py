"""Os exercícios, na ordem do curso, e o progresso do aluno."""

from dataclasses import dataclass
from functools import cached_property
from itertools import groupby
from pathlib import Path

# O cabeçalho é feito de comentários, que no formato fixo do COBOL começam na coluna 7.
COMENTARIO = "      *> "


@dataclass(frozen=True)
class Exercicio:
    """O original, a solução, as dicas e a teoria ficam em conteudo/ e nunca mudam; o aluno edita a
    cópia que está em exercicios/."""

    raiz: Path
    topico: str  # 05_tabelas
    nome: str  # ex023_do_um

    @property
    def numero(self):
        return int(self.nome[2:5])

    @property
    def arquivo(self):
        return self.raiz / "exercicios" / self.topico / f"{self.nome}.cob"

    @property
    def original(self):
        return self.raiz / "conteudo" / "originais" / self.topico / f"{self.nome}.cob"

    @property
    def solucao(self):
        return self.raiz / "conteudo" / "solucoes" / self.topico / f"{self.nome}.cob"

    @cached_property
    def _linhas(self):
        return self.original.read_text(encoding="utf-8").splitlines()

    @property
    def titulo(self):
        """A primeira linha do arquivo é sempre "*> Exercício 23: Título"."""
        return self._linhas[0].partition(":")[2].strip()

    @cached_property
    def dicas(self):
        """Da mais leve para a mais direta. No arquivo, são separadas por uma linha com "~"."""
        arquivo = self.raiz / "conteudo" / "dicas" / self.topico / f"{self.nome}.txt"
        return arquivo.read_text(encoding="utf-8").strip().split("\n~\n")

    @cached_property
    def teoria(self):
        """O que está por trás do exercício. A primeira linha é o título. Vazio se não houver."""
        arquivo = self.raiz / "conteudo" / "teoria" / self.topico / f"{self.nome}.txt"
        return arquivo.read_text(encoding="utf-8").strip() if arquivo.exists() else ""

    @property
    def entrada(self):
        """O que o programa recebe como se fosse digitado."""
        return self._bloco("Entrada do programa:") or ""

    @property
    def arquivos(self):
        """Os arquivos que já existem quando o programa começa: {nome: conteúdo}."""
        inicio = COMENTARIO + "Arquivo "
        nomes = [linha[len(inicio) : -1] for linha in self._linhas if linha.startswith(inicio) and linha.endswith(":")]
        return {nome: self._bloco(f"Arquivo {nome}:") for nome in nomes}

    @property
    def saida_esperada(self):
        """Fica nos comentários do cabeçalho, para o aluno também poder ver. None se não houver."""
        return self._bloco("Saída esperada:")

    def _bloco(self, marca):
        if COMENTARIO + marca not in self._linhas:
            return None
        texto = ""
        for linha in self._linhas[self._linhas.index(COMENTARIO + marca) + 1 :]:
            if not linha.startswith(COMENTARIO + "  "):
                break
            texto += linha[len(COMENTARIO) + 2 :] + "\n"
        return texto

    def voltar_ao_original(self):
        self.arquivo.parent.mkdir(parents=True, exist_ok=True)
        self.arquivo.write_bytes(self.original.read_bytes())


class Curso:
    def __init__(self, raiz):
        originais = sorted((raiz / "conteudo" / "originais").glob("*/ex*.cob"))
        self.exercicios = [Exercicio(raiz, a.parent.name, a.stem) for a in originais]
        self._progresso = raiz / ".progresso"
        self._feitos = set()
        if self._progresso.exists():
            self._feitos.update(self._progresso.read_text(encoding="utf-8").split())

    @property
    def total_feitos(self):
        return sum(map(self.feito, self.exercicios))

    @property
    def por_topico(self):
        return [(topico, list(grupo)) for topico, grupo in groupby(self.exercicios, lambda e: e.topico)]

    def feito(self, exercicio):
        return exercicio.nome in self._feitos

    def por_numero(self, numero):
        return next((e for e in self.exercicios if e.numero == numero), None)

    def primeiro_pendente(self):
        return next((e for e in self.exercicios if not self.feito(e)), None)

    def proximo_pendente(self, atual):
        """O próximo depois do atual; se não houver, volta aos que foram pulados."""
        depois = (e for e in self.exercicios if e.numero > atual.numero and not self.feito(e))
        return next(depois, None) or self.primeiro_pendente()

    def preparar_exercicios(self):
        """Cria em exercicios/ as cópias que ainda não existem, sem tocar nas que o aluno já editou."""
        for exercicio in self.exercicios:
            if not exercicio.arquivo.exists():
                exercicio.voltar_ao_original()

    def marcar_feito(self, exercicio):
        if not self.feito(exercicio):
            self._feitos.add(exercicio.nome)
            self._salvar()

    def recomecar(self, exercicio):
        exercicio.voltar_ao_original()
        self._feitos.discard(exercicio.nome)
        self._salvar()

    def recomecar_tudo(self):
        for exercicio in self.exercicios:
            exercicio.voltar_ao_original()
        self._feitos.clear()
        self._salvar()

    def _salvar(self):
        self._progresso.write_text("".join(f"{n}\n" for n in sorted(self._feitos)), encoding="utf-8")
