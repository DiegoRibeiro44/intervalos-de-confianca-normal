# Intervalos de Confiança (Normal)

Projeto em **R** com cálculo e simulação de intervalos de confiança para a média de uma distribuição normal com variância conhecida.

## Problema resolvido

Transformar anotações de aula em um fluxo reprodutível que calcula intervalos em diferentes níveis de confiança e visualiza a cobertura por meio de simulação.

## O que o script entrega

- intervalos teóricos para os níveis 95%, 85% e 70% (`x̄ = 170`, `n = 100`, `σ = 15`);
- simulação de 100 amostras da `N(100, 144)` com intervalos de 95%;
- gráfico destacando quais intervalos contêm a média verdadeira.

## Stack

- R (>= 4.0) — apenas **R base**. Usa `set.seed(123)` para reprodutibilidade.

## Estrutura

```text
intervalos-de-confianca-normal/
├── README.md
├── packages.R
├── outputs/
└── src/
    └── intervalos_confianca_normal.R
```

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/intervalos_confianca_normal.R
```

Não é necessário instalar pacotes (R base).

## Resultado esperado

Arquivos gerados em `outputs/`:

- `confidence_levels.csv` — intervalos teóricos por nível;
- `confidence_intervals_simulation.csv` — resultado da simulação;
- `confidence_intervals_plot.png` — visualização da cobertura.

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
