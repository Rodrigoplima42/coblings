"""O coblings mostra um exercício de COBOL por vez e o reavalia sempre que o arquivo é salvo."""

import signal
import sys
from pathlib import Path

import tela
from curso import Curso
from executor import avaliar
from interativo import Interativo
from terminal import Terminal
from validador import validar

AJUDA = """\
Uso: ./coblings [comando]

  (sem comando)       modo interativo: reavalia a cada vez que você salva o arquivo
  rodar [n]           avalia um exercício uma vez
  dica [n] [quantas]  mostra a primeira dica, ou as primeiras "quantas"
  teoria [n]          explica a teoria por trás do exercício
  lista               mostra todos os exercícios e o que já foi feito
  recomecar <n>       devolve o exercício ao estado original
  validar [n...]      confere o conteúdo do curso, todo ou só estes (para quem edita os exercícios)
  ajuda               mostra este texto

Sem o número, rodar, dica e teoria usam o primeiro exercício pendente."""


def main(argumentos):
    """Devolve se deu certo: em rodar, se o exercício passou; em validar, se não há problemas."""
    comando, *resto = argumentos or [""]
    if comando in ("ajuda", "-h", "--help"):
        print(AJUDA)
        return True

    curso = Curso(Path(__file__).resolve().parent.parent)
    curso.preparar_exercicios()

    match comando:
        case "":
            # Com tudo feito, abre no último: é pelo menu que se revê um exercício ou se reseta tudo.
            inicial = curso.primeiro_pendente() or curso.exercicios[-1]
            with Terminal() as terminal:
                Interativo(curso, terminal).rodar(inicial)
        case "rodar" | "dica" | "teoria":
            exercicio = escolher(curso, resto[0]) if resto else curso.primeiro_pendente()
            if exercicio is None:
                tela.fim()
                return True
            if comando == "teoria":
                tela.cabecalho(curso, exercicio)
                tela.teoria(exercicio)
                return True
            resultado = avaliar(exercicio, exercicio.arquivo)
            if comando == "dica":
                quantas = inteiro(resto[1], "não é uma quantidade de dicas") if len(resto) > 1 else 1
                tela.cabecalho(curso, exercicio)
                tela.dicas(exercicio, resultado, quantas)
                return True
            if resultado.passou:
                curso.marcar_feito(exercicio)
            tela.cabecalho(curso, exercicio)
            tela.resultado(resultado)
            if resultado.passou:
                tela.solucao(exercicio)
            return resultado.passou
        case "lista":
            tela.lista(curso)
        case "recomecar":
            if not resto:
                sys.exit("Diga qual exercício: ./coblings recomecar 12")
            exercicio = escolher(curso, resto[0])
            curso.recomecar(exercicio)
            print(f"Pronto: {tela.caminho(exercicio.arquivo)} voltou ao original.")
        case "validar":
            return validar([escolher(curso, pedido) for pedido in resto] or curso.exercicios)
        case _:
            sys.exit(f'Não conheço o comando "{comando}".\n\n{AJUDA}')
    return True


def escolher(curso, pedido):
    exercicio = curso.por_numero(inteiro(pedido, "não é o número de um exercício"))
    return exercicio or sys.exit(f"Não existe o exercício {pedido}.")


def inteiro(texto, problema):
    try:
        return int(texto)
    except ValueError:
        sys.exit(f'"{texto}" {problema}.')


if __name__ == "__main__":
    # Um kill vira uma saída comum, que devolve o terminal como estava e apaga os temporários.
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(143))
    signal.signal(signal.SIGHUP, lambda *_: sys.exit(129))
    try:
        sys.exit(not main(sys.argv[1:]))
    except KeyboardInterrupt:
        sys.exit(130)
