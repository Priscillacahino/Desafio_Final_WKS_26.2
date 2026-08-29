# Desafio Final WKS 26.2 - ClínicaCare

## Sobre o projeto

Este projeto foi desenvolvido como desafio final do Workshop de Dados 2026.2. A proposta foi simular a organização dos dados de uma clínica de saúde, passando por modelagem de banco de dados, SQL, análise com Python, Machine Learning e visualização no Power BI.

No módulo de Machine Learning escolhi o **Tema 2: Análise de Risco de Inadimplência**. A ideia foi observar o histórico de pagamentos e usar informações como dias de atraso, quantidade de atrasos e tipo de plano para classificar o risco em **Baixo, Médio ou Alto**.

> Observação: todos os dados deste repositório são fictícios e foram criados apenas para fins acadêmicos.

## Estrutura

```text
Desafio_Final_WKS_26.2/
├── 1_Modelagem/
│   ├── Modelo_Conceitual_ER.png
│   └── Modelo_Logico.txt
├── 2_SQL/
│   ├── clinica_care.sql
│   └── Analise_Consultas.docx
├── 3_Python/
│   ├── analise_clinica.ipynb
│   └── dados_limpos.csv
├── 4_Power_BI/
│   ├── dados.csv
│   ├── Insights_Dashboard.docx
│   └── PASSO_A_PASSO_POWER_BI.txt
└── README.md
```

## 1. Modelagem de dados

O banco foi dividido em oito entidades principais: pacientes, médicos, especialidades, vínculo entre médico e especialidade, consultas, prontuários, prescrições e pagamentos. O relacionamento N:N entre médicos e especialidades foi resolvido com uma tabela associativa.

## 2. SQL

O script `clinica_care.sql` cria o banco MySQL, define chaves primárias e estrangeiras, insere dados fictícios, realiza três atualizações e traz consultas com funções de agregação e diferentes tipos de JOIN. Também foi incluída uma consulta específica para apoiar a análise de inadimplência.

## 3. Python e Machine Learning

A análise usa `pandas`, `numpy`, `matplotlib` e `scikit-learn`. O notebook verifica dados nulos e duplicados, trata valores extremos, cria os gráficos solicitados e calcula média e desvio padrão dos atrasos. Para a classificação foi usada uma Árvore de Decisão com três classes de risco.

Escolhi esse modelo por ser simples de explicar em um projeto acadêmico. Como a base é pequena e simulada, o resultado serve como demonstração do processo de Machine Learning e não deve ser interpretado como um modelo pronto para uso real.

## 4. Power BI

A pasta contém o arquivo `dados.csv`, já preparado para importação no Power BI, além de um passo a passo com os visuais sugeridos. O arquivo `.pbix` precisa ser criado no Power BI Desktop e salvo nessa mesma pasta.

## Principais aprendizados

O projeto me ajudou a enxergar melhor como as etapas de dados se conectam. A modelagem organiza a informação, o SQL permite consultar e relacionar os registros, o Python ajuda na análise e no modelo preditivo, e o Power BI transforma os resultados em uma visão mais fácil de acompanhar.

## Tecnologias

- MySQL
- SQL
- Python
- pandas
- NumPy
- Matplotlib
- scikit-learn
- Power BI
- Git e GitHub
