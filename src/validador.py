"""Para quem mexe no conteúdo: confere se todo original falha, toda solução passa e há dicas e teoria."""

import os
from concurrent.futures import ThreadPoolExecutor

from executor import Situacao, avaliar
from explicador import explicar

MINIMO_DICAS = 2


def validar(exercicios):
    with ThreadPoolExecutor(os.cpu_count()) as trabalhadores:
        problemas = [
            f"✗ {exercicio.nome}: {problema}"
            for exercicio, achados in zip(exercicios, trabalhadores.map(conferir, exercicios))
            for problema in achados
        ]
    print(*problemas, f"{len(exercicios)} exercícios conferidos, {len(problemas)} problema(s).", sep="\n")
    return not problemas


def conferir(exercicio):
    problemas = []
    original = avaliar(exercicio, exercicio.original)
    if original.passou:
        problemas.append("o original já passa sem o aluno fazer nada")
    if original.erro and not explicar(original):
        problemas.append("falta explicar: " + resumir(original))
    if original.erro and not original.erro.linha:
        problemas.append("o erro não aponta uma linha: " + resumir(original))

    solucao = avaliar(exercicio, exercicio.solucao)
    if not solucao.passou:
        problemas.append("a solução não passa: " + resumir(solucao))
    if len(exercicio.dicas) < MINIMO_DICAS:
        problemas.append(f"tem menos de {MINIMO_DICAS} dicas")
    if not exercicio.teoria:
        problemas.append("falta a teoria")
    return problemas


def resumir(r):
    """Em uma linha só, o motivo de o exercício não ter passado."""
    if r.erro:
        return f"linha {r.erro.linha}: {r.erro.mensagem}"
    if r.situacao is Situacao.NAO_TERMINA:
        return "não termina"
    return f"código {r.codigo}, saída: " + r.saida.replace("\n", " ")
