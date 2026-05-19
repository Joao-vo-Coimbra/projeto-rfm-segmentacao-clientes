# Segmentação de Clientes com Análise RFM

## Visão geral
Análise de comportamento de compra de uma loja atacadista britânica com mais de 800 mil transações,
utilizando a metodologia RFM (Recência, Frequência, Monetário) para segmentar 5.878 clientes
em grupos estratégicos e gerar insights acionáveis de retenção e reativação.

## Tecnologias utilizadas
- Python (Pandas, Matplotlib, Seaborn)
- MySQL 8.0 (Views, Window Functions)
- Power BI (dashboard interativo)
- Jupyter Notebook

## Dataset
- Fonte: [Online Retail II — UCI / Kaggle](https://www.kaggle.com/datasets/mashlyn/online-retail-ii-uci)
- Período: dezembro/2009 a dezembro/2011
- Transações brutas: 1.067.371
- Após limpeza: 805.549
- Clientes únicos: 5.878
- Países: 41
- Receita total: £ 17.743.429

## Etapas do projeto
1. Coleta e exploração dos dados (EDA)
2. Limpeza e tratamento (remoção de devoluções, nulos e preços zerados)
3. Modelagem no MySQL (views RFM com Window Functions)
4. Cálculo de scores e segmentação
5. Visualizações e insights
6. Dashboard no Power BI

## Resultados — Segmentos RFM

| Segmento | Clientes | Ticket médio | Recência média | Receita total |
|---|---|---|---|---|
| Campeão | 765 | £ 11.851 | 9 dias | £ 9.066.689 (51,1%) |
| Cliente fiel | 1.298 | £ 3.049 | 29 dias | £ 3.958.513 (22,3%) |
| Potencial | 755 | £ 2.747 | 108 dias | £ 2.074.042 (11,7%) |
| Em risco | 485 | £ 2.331 | 300 dias | £ 1.130.864 (6,4%) |
| Perdido valioso | 223 | £ 1.942 | 495 dias | £ 433.122 (2,4%) |
| Perdido | 2.270 | £ 463 | 354 dias | £ 1.052.140 (5,9%) |
| Novo cliente | 82 | £ 342 | 13 dias | £ 28.058 (0,2%) |

## Principais insights

**1. Campeões sustentam o negócio**
765 clientes (13% da base) geram 51,1% da receita total.
Ação: programa de fidelidade e atendimento prioritário para esse grupo.

**2. 485 clientes em risco valem £1,1 milhão**
Compraram bem no passado mas não aparecem há 300 dias em média.
Ação: campanha de reativação com desconto progressivo.

**3. Heatmap revela oportunidade oculta**
Clientes com R=2 e F=5 têm ticket médio de £9.783 — os que mais gastam estão sumindo.
Ação: contato proativo antes que migrem para "Perdido valioso".

## Visualizações
![Distribuição por segmento](docs/grafico_segmentos.png)
![Ticket médio por segmento](docs/grafico_ticket.png)
![Heatmap RFM](docs/grafico_heatmap.png)
![Receita por segmento](docs/grafico_receita.png)

## Estrutura do projeto
```
projeto-rfm/
├── data/
│   ├── online_retail_II.csv          # Dataset original
│   └── online_retail_limpo.csv       # Após tratamento
├── notebooks/
│   ├── 01_exploracao.ipynb           # EDA e limpeza
│   ├── 02_mysql_rfm.ipynb            # Importação para MySQL
│   └── 03_visualizacoes.ipynb        # Gráficos e análise
├── sql/
│   └── rfm_queries.sql               # Views e queries RFM
├── dashboard/                        # Arquivo Power BI
└── docs/
    └── README.md
```

## Autor
João Coimbra — www.linkedin.com/in/joão-vitor-oliva-coimbra-588783216 — vitor.oliva.coimbra@hotmail.com