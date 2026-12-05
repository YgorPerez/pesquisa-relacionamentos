---
ticket: 958
---

# Quem fala menos é chamado de novo: a fatia de fala e as perguntas no CANDOR

**Data:** 2026-12-04 · **Ticket:** [#958](https://github.com/YgorPerez/pesquisa-relacionamentos/issues/958)
**Status de verificação:** este relatório é uma **reanálise nossa** do CANDOR, listado no [catálogo de bases de conversa e encontros](2026-11-26-bases-de-conversa-e-encontros.md). Os autores não publicaram estas contas, e ninguém de fora as revisou. O CANDOR ainda não tem Ficha.

O CANDOR tem 1.656 conversas por vídeo, de uns 30 minutos, entre adultos desconhecidos dos EUA, gravadas em 2020 e publicadas pela BetterUp Labs. Depois de cada conversa, cada pessoa respondeu quanto gostou do outro e se queria conversar com ele de novo. A pergunta deste relatório: nas conversas em que uma mulher avaliou um homem, o que no jeito dele de conversar acompanha ela querer conversar de novo? Olhamos a fatia da fala que ficou com ele, o tamanho dos turnos, quantas perguntas ele fez e de que tipo, e como ela respondeu, turno a turno. Não é namoro. São desconhecidos pagos para conversar, sem interesse romântico declarado.

## Resposta curta

- **Quanto mais da fala ficou com o homem, menos a mulher quis conversar de novo, até uns 55%.** Quando ele disse até 35% das palavras da dupla, ela quis conversar de novo em 3,0 dos 7 dias seguintes, em média. Quando ele passou de 55%, em 2,4, e a partir daí a curva fica plana. É o mesmo sentido do Topical-Chat, com o degrau mais cedo. O efeito é pequeno, perto de 0,1 desvio-padrão.
- **O número de perguntas que ele fez não previu nada estável.** Uma associação que aparece nas 783 conversas some nas 300 em que as perguntas foram classificadas.
- **O tipo de pergunta foi no sentido do Huang 2017, sem passar do acaso.** Pergunta de acompanhamento andou junto com ela gostar um pouco mais, e pergunta de assunto novo com gostar um pouco menos, mas com 300 conversas os intervalos pegam o zero.
- **Turno a turno, a ordem é a do Huang.** Depois de uma pergunta que puxa um assunto vizinho, a resposta dela foi a mais longa (o dobro do tamanho típico dela na conversa). Depois de uma pergunta de cumprimento, a mais curta (metade) e a que mais devolveu pergunta. Turno curto dele trouxe resposta curta dela.

## Os dados

O [CANDOR](https://huggingface.co/datasets/betterup/candor-tabular) é da BetterUp Labs (BetterUp, Inc.) e acompanha Reece et al. 2023. O acesso é por pedido aprovado no Hugging Face, sob a CANDOR Corpus License 2.2, que só deixa publicar estatística agregada e achados (cláusula 3(b)(iii)). Por isso este relatório não traz nenhuma fala, tradução ou paráfrase de fala, nem detalhe de participante. Usamos a versão Tabular v1.1, com as transcrições NaturalTurn de Cooney & Reece 2025, que mantêm o turno de quem fala inteiro quando o outro só diz "aham" e põem essa fala do ouvinte numa linha à parte. Contamos só os turnos de quem estava com a palavra.

- **783 conversas** de mulher avaliando homem, com 465 homens diferentes e 107.717 turnos.
- **Quantos dias** (`next_seven_days`): em quantos dos 7 dias seguintes ela queria conversar com ele de novo. A resposta vem codificada de 1 a 11, e o 11 é "7 dias"; lemos os dias como o código menos 1.
- **Gostar** (`i_like_you`): de 1 a 7.
- A pergunta sobre trocar contato só teve resposta em 192 conversas e não separou nada. Ficou fora.

## Método

**Medidas do homem**, contadas por script: a fatia das palavras da dupla e a fatia do tempo de fala que ficaram com ele, o tamanho médio do turno dele, a razão entre o turno dele e o dela, e as perguntas por 10 minutos. As mesmas medidas foram contadas também só nos 3 primeiros minutos e só nos 10 primeiros turnos.

**Tipo de pergunta.** Usamos as categorias do [Huang 2017](2026-11-25-perguntas-de-continuidade-e-simpatia.md) (acompanhamento, troca parcial, assunto novo, espelho, introdutória) e acrescentamos duas: pergunta sobre o próprio estudo ou a chamada, e retórica ou relatada (a pergunta que não é feita à outra pessoa, como a que alguém conta que ouviu). Testamos três jeitos de classificar contra uma amostra de 100 perguntas rotulada à mão. Uma regra por palavras em comum acertou metade, e a similaridade de sentido com um modelo pequeno rodado na máquina acertou 58%. Ficou a classificação por um modelo de linguagem (Claude Sonnet), em 300 conversas sorteadas, com 6.121 perguntas. Contra os rótulos à mão, o modelo concordou em 75% nas sete categorias e em 80% quando elas se juntam em três (acompanhamento, troca e o resto). Conferimos à mão 25 das que ele chamou de retóricas: umas 20 estavam certas. O erro mais comum foi tratar como retórico um pedido de esclarecimento sobre o que ela acabara de dizer, que é acompanhamento.

**A conta.** Para cada medida, uma regressão do desfecho padronizado sobre a medida padronizada, com o log da duração da conversa e as idades dos dois na conta. Os efeitos vêm em desvios-padrão (DP). O intervalo de 95% sai de 1.000 reamostragens que sorteiam homens inteiros, porque o mesmo homem aparece em mais de uma conversa.

## Resultados

### A fatia de fala

| Fatia das palavras dele | Conversas | Dias (0 a 7) | Gostar (1 a 7) |
|---|---|---|---|
| até 35% | 116 | 3,02 | 6,03 |
| 35% a 45% | 126 | 2,89 | 6,11 |
| 45% a 55% | 179 | 2,58 | 5,99 |
| 55% a 65% | 177 | 2,37 | 5,77 |
| mais de 65% | 185 | 2,41 | 5,70 |

Na regressão, com as 783 conversas:

| Medida dele | Dias (DP) | Gostar (DP) |
|---|---|---|
| Fatia das palavras | −0,08 (−0,15 a −0,01) | −0,08 (−0,16 a −0,00) |
| Fatia do tempo de fala | −0,11 (−0,18 a −0,04) | −0,08 (−0,17 a −0,00) |
| Tamanho do turno | −0,02 (−0,09 a +0,06) | |

A queda acontece até uns 55% e depois para. O tamanho do turno dele, sozinho, não pesou. A razão entre o turno dele e o dela foi no mesmo sentido da fatia, sem passar do zero. Nos 10 primeiros turnos, a fatia não previu nada.

### Quantas perguntas e de que tipo

**Quantidade.** Por faixa de perguntas por 10 minutos, a média de dias ficou entre 2,50 e 2,65. Na regressão das 783 conversas apareceu +0,10 DP nos dias (+0,03 a +0,18), mas nas 300 conversas com perguntas classificadas a mesma conta deu −0,03 (−0,14 a +0,08). Não dá para dizer que perguntar mais ajudou.

**Tipo**, nas 300 conversas, por 10 minutos. Nenhum intervalo passa do zero, salvo onde se diz:

| Tipo de pergunta do homem | Média por 10 min | Dias (DP) | Gostar (DP) |
|---|---|---|---|
| Acompanhamento | 2,06 | −0,05 | +0,07 (−0,03 a +0,17) |
| Troca parcial (assunto vizinho) | 0,99 | −0,02 | +0,07 |
| Assunto novo | 0,26 | −0,06 | −0,12 (−0,28 a +0,05) |
| Introdutória (cumprimento) | 0,71 | −0,02 | −0,07 |
| Espelho ("e você?") | 0,18 | +0,01 | −0,01 |
| Sobre o estudo ou a chamada | 0,51 | +0,07 | +0,11 (+0,01 a +0,19) |
| Retórica ou relatada | 1,61 | −0,07 | −0,12 (−0,25 a +0,01) |
| Fração de acompanhamento | 60% | −0,03 | +0,01 |

No gostar, o sentido é o do Huang: acompanhamento para cima, assunto novo para baixo. Com 300 conversas, os intervalos pegam o zero. O +0,11 das perguntas sobre o estudo é um de 16 testes e não tem explicação à vista; lemos como acaso.

**O começo.** Pergunta introdutória nos 3 primeiros minutos andou junto com gostar mais pela regra de palavras, nas 783 conversas (+0,12 DP, de +0,06 a +0,19), mas não pela classificação do modelo, nas 300 (−0,01). Acompanhamento nos 3 primeiros minutos: +0,11 no gostar (+0,00 a +0,20; 300 conversas). Fatia e perguntas nos 10 primeiros turnos não previram nada.

### Turno a turno: como ela respondeu

São 20.412 pares (um turno dele e o turno seguinte dela) nas 300 conversas. O tamanho é o número de palavras do turno dela dividido pela mediana dos turnos dela naquela conversa. "Pergunta de volta" é o turno dela ter um ponto de interrogação na transcrição.

| Como o turno dele terminou | Pares | Tamanho do turno dela (mediana) | Pergunta de volta |
|---|---|---|---|
| Sem pergunta | 17.130 | ×1,00 | 27% |
| Acompanhamento | 1.079 | ×1,57 | 16% |
| Troca parcial | 511 | ×2,04 | 18% |
| Assunto novo | 137 | ×1,62 | 21% |
| Introdutória | 476 | ×0,53 | 41% |
| Espelho | 95 | ×1,00 | 21% |

Quando ele terminou sem pergunta, o tamanho do turno dele também contou: até 3 palavras, ×0,88; de 4 a 14, ×0,89; de 15 a 29, ×0,96; 30 ou mais, ×1,08. Uma troca de assunto, parcial ou nova, trouxe resposta 1,21 vez a de um acompanhamento (1,06 a 1,40).

## Comparação com o Topical-Chat e o Huang 2017

**A fatia.** No [Topical-Chat](2026-11-26-topical-chat-mensagem-e-fatia.md), conversa por texto, a nota que cada um deu à conversa caiu quando o outro escreveu mais de 55% das palavras, e caiu de vez acima de 65% (4,09 contra 4,62 abaixo de 35%). No CANDOR, conversa falada, a vontade dela de conversar de novo cai já entre 45% e 55% e para de cair depois de 55%. O sentido é o mesmo nas duas bases: quem fica com a parte pequena da conversa gosta menos dela. O [Huang 2017](2026-11-25-perguntas-de-continuidade-e-simpatia.md) mostra o outro lado: quem escreveu menos de 35% das palavras foi menos apreciado pelo parceiro. Somando as três, o lugar seguro é perto do meio.

**O tipo de pergunta.** No Huang, a pergunta de acompanhamento e a de troca parcial subiram a simpatia além do acaso. No CANDOR, o sentido é o mesmo no gostar, mas as 300 conversas classificadas não bastam para separar o efeito de zero. O CANDOR não contradiz o Huang; só não o confirma.

**A resposta turno a turno.** A ordem bate. Nas duas bases, a troca parcial puxou a resposta mais longa (Huang ×1,17, CANDOR ×2,04), a introdutória a mais curta (Huang ×0,52, CANDOR ×0,53) e a que mais devolveu pergunta, e o turno curto trouxe resposta curta. As diferenças de nível têm explicação no meio. Falando, uma resposta longa custa menos que escrevendo, e as perguntas alongam mais a resposta no CANDOR. A pergunta de volta aparece menos (no Huang, 34% depois de acompanhamento, 55% depois de assunto novo e 72% depois de introdutória), porque na fala a pergunta muitas vezes não ganha "?" na transcrição e ninguém é obrigado a responder por escrito.

## Limites

- **Não é namoro.** São desconhecidos pagos para conversar por vídeo, em inglês, sem interesse romântico declarado. O desfecho é a vontade de conversar de novo, não um encontro.
- **Os efeitos são pequenos**, perto de 0,1 DP, e são associações. Um homem que fala muito pode estar numa conversa em que ela já respondia curto por desinteresse.
- **Só homem avaliado por mulher.** Não olhamos a mulher avaliada pelo homem nem as duplas do mesmo sexo.
- **O tipo de pergunta saiu de um modelo**, que concordou com a classificação à mão em 75% das perguntas, e só em 300 conversas. A transcrição é automática, e a pergunta falada nem sempre leva ponto de interrogação.
- **Muitas contas sobre os mesmos dados**, nenhuma registrada antes. Um resultado isolado, como o das perguntas sobre o estudo, pode ser sorte.

## Referências

- Reece, A., et al. (2023). The CANDOR corpus: Insights from a large multimodal dataset of naturalistic conversation. *Science Advances*, 9(13), eadf3197. https://doi.org/10.1126/sciadv.adf3197
- Cooney, G., & Reece, A. (2025). NaturalTurn: A method to segment speech into psychologically meaningful conversational turns. *Scientific Reports*, 15, 39155. https://doi.org/10.1038/s41598-025-24381-1

## Relatórios que tocam o tema

- [Quando um fala demais, o outro gosta menos: notas do Topical-Chat](2026-11-26-topical-chat-mensagem-e-fatia.md): a fatia das palavras numa conversa por texto, com uma nota à conversa.
- [Que tipo de pergunta, quantas e que jeito de escrever andam junto com o outro gostar mais](2026-11-25-perguntas-de-continuidade-e-simpatia.md): a reanálise do Huang 2017, de onde vêm as categorias de pergunta e a conta turno a turno.
- [Bases de conversa e de encontros além do CANDOR](2026-11-26-bases-de-conversa-e-encontros.md): o catálogo, com o acesso e a licença de cada base.
