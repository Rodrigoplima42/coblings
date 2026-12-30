<p align="center">
  <img src="logo.svg" alt="coblings" width="440">
</p>

40 exercícios curtos para aprender COBOL, do primeiro DISPLAY ao relatório com
quebra de controle. Cada um é um programa quebrado ou incompleto: você conserta,
salva e vê o resultado na hora. É irmão do javalings, do cpplings, do sharplings,
do gopherlings, do snakelings, do crablings, do jslings, do typelings, do
querylings, do bashlings, do gitlings e do c_lings, mas menor: fica no que o COBOL
tem de diferente das outras linguagens, e é melhor para quem já sabe o que são um
laço e uma condição.

> [!IMPORTANT]
> - **Tudo aqui foi gerado por IA:** o código, os exercícios, as soluções, as
>   dicas, a teoria, a logo e este texto, com o Claude Code, da Anthropic. Pode
>   haver erros.
> - **Só funciona em Linux.**
> - **Inspirado no [rustlings](https://github.com/rust-lang/rustlings)**, os exercícios
>   de Rust que deram origem à ideia. Este projeto não é oficial nem tem ligação
>   com ele.

Precisa do GnuCOBOL 3.2 ou mais novo, que usa o GCC, e do Python 3.12 ou mais
novo, que faz o próprio coblings funcionar. Não há mais nada para instalar.

| Distribuição | Como instalar o GnuCOBOL |
|--------------|--------------------------|
| Fedora | `sudo dnf install gnucobol` |
| Debian 13, Ubuntu 26.04 ou mais novos | `sudo apt install gnucobol3` |

O pacote das versões anteriores do Debian e do Ubuntu é o 3.1, que não serve. O
`gnucobol4` também não: apesar do número, é uma prévia mais antiga do que o 3.2.

**Para ler ou imprimir:** a teoria deste curso também está em uma [apostila em PDF](https://github.com/Rodrigoplima42/buglings-curse/blob/main/pdf/apostila-cobol.pdf), com desenhos. A numeração é a mesma dos exercícios.

## Como usar

```sh
git clone https://github.com/Rodrigoplima42/coblings.git
cd coblings
./coblings
```

Deixe o programa aberto em um terminal e edite, no seu editor, o arquivo que
ele indicar dentro de `exercicios/`. A cada vez que você salva, ele compila e
roda de novo.

A pasta `exercicios/` é criada na primeira vez que você roda. Ela e o seu
progresso ficam só no seu computador: o git ignora os dois.

| Tecla | O que faz |
|-------|-----------|
| `d` | **Dica.** Explica em português o erro atual e mostra uma dica. Aperte de novo para a próxima, cada vez mais direta |
| `e` | **Teoria.** Explica o que está por trás do exercício, com outro exemplo e os enganos mais comuns. Aperte de novo para voltar |
| `n` | Vai para o próximo, depois que o exercício passa |
| `p` | Pula o exercício e deixa para depois |
| `l` | Mostra o progresso e permite ir para qualquer exercício |
| `r` | Recomeça o exercício do zero (pede confirmação) |
| `t` | Reseta tudo: devolve todos os exercícios ao original e zera o progresso (pede para digitar `sim`) |
| `s` | Sai. O progresso fica salvo |

Também há comandos avulsos, como `./coblings rodar 12`, `./coblings dica 12` e
`./coblings teoria 12`. Veja todos com `./coblings ajuda`.

## Cuidado com as colunas

Os exercícios usam o formato fixo, o de quase todo o COBOL que existe. Nele, a
posição na linha importa:

| Colunas | O que vai nelas |
|---------|-----------------|
| 1 a 6 | Numeração, que hoje fica em branco |
| 7 | Marcas, como o `*` dos comentários |
| 8 a 11 | Divisões, parágrafos e o nível 01 |
| 12 a 72 | Comandos e campos |
| 73 em diante | Nada: o COBOL ignora |

Se você abrir a pasta do coblings no VS Code, com `code .`, ele mostra linhas
verticais nas colunas 7, 11 e 72. Uma letra com acento conta como duas colunas.

## O que ele reprova além do normal

Em COBOL, muito engano passa em silêncio. O coblings é mais rigoroso do que o
`cobc` sozinho:

- **Avisos reprovam.** Um valor que não cabe no molde, uma condição que dá sempre
  o mesmo resultado ou uma linha que passa da coluna 72 contam como erro.
- **As conferências ficam ligadas**, com a opção `-debug`: posição fora da tabela,
  letra em campo de número e subprograma que recebe um dado menor do que espera
  derrubam o programa, com a linha do problema.
- **Arquivo sem `CLOSE` reprova**, mesmo com a saída certa.

Ele não pega tudo. Por exemplo, um `MOVE` de um dado para outro menor corta o valor
sem nenhum aviso, e uma conta que não cabe também, se não houver `ON SIZE ERROR`.

## Temas

| Exercícios | Tema |
|-----------|------|
| 1 a 4 | Divisões, colunas, `DISPLAY` e o ponto final |
| 5 a 11 | `PIC`, `MOVE`, grupos, nível 88 e dados editados |
| 12 a 16 | Contas, arredondamento, `ON SIZE ERROR` e `COMP-3` |
| 17 a 22 | `IF`, `EVALUATE`, parágrafos, `PERFORM` e `ACCEPT` |
| 23 a 27 | Tabelas: `OCCURS`, `REDEFINES`, `SEARCH` e `SEARCH ALL` |
| 28 a 30 | Textos: `STRING`, `UNSTRING` e `INSPECT` |
| 31 a 36 | Arquivos: leitura, gravação, `FILE STATUS`, indexado e `SORT` |
| 37 a 39 | Subprogramas com `CALL` e copybooks com `COPY` |
| 40 | Desafio final: relatório com quebra de controle |

Ficaram de fora o SQL embutido e o que é próprio do mainframe, como JCL e CICS,
porque pedem um banco de dados ou um mainframe para rodar.

## Como mexer no conteúdo

- `conteudo/originais`: os exercícios como o aluno os recebe. São copiados para
  `exercicios/`, e só o que ainda não existe lá é copiado.
- `conteudo/solucoes`: uma solução para cada exercício.
- `conteudo/dicas`: as dicas, da mais leve à mais direta, separadas por `~`.
- `conteudo/teoria`: a teoria de cada exercício. A primeira linha é o título, e as
  linhas recuadas com 4 espaços são código.
- `copybooks`: o que os exercícios incluem com `COPY`.
- `src/executor.py`: compila e roda o exercício, e lê os erros.
- `src/explicador.py`: a explicação de cada erro.
- `src/realce.py`: as cores dos exemplos de código da teoria.
- `.vscode/settings.json`: as linhas verticais das colunas no VS Code.
- `logo.svg` e `icone.svg`: a logo, com e sem o nome.

A ordem é a do nome dos arquivos. No cabeçalho de um exercício, o bloco
`*> Saída esperada:` é comparado com o que o programa imprime, o bloco
`*> Entrada do programa:` é o que ele recebe como se fosse digitado, e o bloco
`*> Arquivo nome.txt:` cria um arquivo com esse conteúdo antes de o programa rodar.

Depois de mudar algo, rode `./coblings validar`, ou `./coblings validar 12 13`
para conferir só alguns: ele confere se todo original falha, se toda solução
passa, se todo erro tem explicação e se nenhuma teoria está faltando.

## Licença

[MIT](LICENSE). Você pode usar, modificar e distribuir à vontade, mantendo o aviso
da licença. O projeto é entregue como está, sem nenhuma garantia, e o autor não
se responsabiliza por problemas causados pelo uso.
