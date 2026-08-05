# Predição do Preço de Venda de Imóveis 

## Objetivo

O preço de venda de um imóvel pode ser influenciado por diversas características estruturais e construtivas, como a qualidade do acabamento, a área habitável, o ano de construção, entre outros. Estimar esse preço pode ser interessante para compradores, vendedores, investidores e empresas do setor imobiliário.

O objetivo deste projeto foi desenvolver e comparar diferentes modelos estatísticos e de aprendizado de máquina para prever o preço de venda de imóveis, além de identificar quais características exercem maior influência sobre esse preço.

## Base de dados

Foi utilizada a base **Ames Housing Dataset**, composta por aproximadamente 2930 imóveis residenciais localizados na cidade de Ames, Iowa (EUA).

A variável resposta foi:

-   **sale_price**: preço de venda do imóvel (US\$).

Depois da análise exploratória, foram selecionadas as seguintes variáveis preditoras:

-   `overall_qual`

-   `gr_liv_area`

-   `garage_area`

-   `garage_cars`

-   `total_bsmt_sf`

-   `year_built`

-   `full_bath`

-   `first_flr_sf`

-   `tot_rms_abv_grd`

-   `mas_vnr_area`

## Metodologia

A análise foi desenvolvida em cinco etapas.

### 1. Análise exploratória

Foi realizada uma análise exploratória para compreender o comportamento das variáveis, identificar possíveis valores extremos, para isso foram elaborados gráficos para
melhorar a intepretação das estatísticas descritivas.

### 2. Seleção das variáveis

Foram consideradas para a anélise somente as variáveis mais relevantes para explicar o preço de venda. Elas foram selecionadas com base na análise exploratória e nas correlações observadas com a variável resposta.

### 3. Divisão da base

A base foi dividida aleatoriamente em:

-   80% para treinamento;

-   20% para teste.

### 4. Modelagem

Foram ajustados os modelos:

-   Regressão Linear Múltipla

-   Regressão Ridge

-   Regressão LASSO

-   Random Forest

-   XGBoost

Para os modelos penalizados (Ridge e LASSO), o parâmetro de penalização foi selecionado por validação cruzada.

A regressão linear foi utilizada com erros-padrão robustos (HC3), devido à presença de heterocedasticidade nos resíduos.

### 5. Avaliação dos modelos

Os modelos foram comparados utilizando três métricas:

-   RMSE (Erro quadrático médio)

-   MAE (Erro absoluto médio)

-   Coeficiente de determinação (R²)

## Resultados

| Modelo           | RMSE       | MAE        | R²        |
|------------------|------------|------------|-----------|
| Regressão Linear | 38.031     | 20.764     | 0,770     |
| Ridge            | 37.464     | 20.955     | 0,772     |
| LASSO            | 37.949     | 20.717     | 0,771     |
| Random Forest    | 28.859     | 18.978     | 0,861     |
| **XGBoost**      | **27.763** | **18.374** | **0,872** |

O modelo **XGBoost** apresentou o melhor desempenho preditivo, obtendo os menores erros de previsão (RMSE e MAE) e o maior coeficiente de determinação (R² = 0,872). Mostrando que o modelo foi capaz de explicar aproximadamente 87,2% da variabilidade observada no preço de venda dos imóveis.

## Principais fatores que influenciam o preço

A interpretação dos coeficientes da regressão linear mostrou que as características de maior influência sobre o preço dos imóveis foram:

-   **Qualidade geral do imóvel (`overall_qual`)**, principal fator associado à valorização dos imóveis;

-   **Área habitável (`gr_liv_area`)**, com aumento médio de aproximadamente **US\$ 51,13** para cada pé² adicional;

-   **Área da garagem (`garage_area`)**, com aumento médio de **US\$ 37,78** por pé² adicional;

-   **Ano de construção (`year_built`)**, associado a um aumento médio de **US\$ 413,03** por ano mais recente;

-   **Área do porão (`total_bsmt_sf`)**, com aumento médio de **US\$ 21,93** por pé² adicional.

Todos esses efeitos foram estatisticamente significativos.

## Tecnologias utilizadas

-   R

-   tidyverse

-   caret

-   glmnet

-   randomForest

-   xgboost

-   yardstick

-   rsample

-   sandwich

-   lmtest

-   ggplot2

## Conclusão

Os resultados demonstram que modelos baseados em árvores apresentaram desempenho superior aos modelos lineares para a predição do preço de venda dos imóveis.

Embora a regressão linear permita interpretar diretamente o efeito de cada característica sobre o preço, o modelo XGBoost apresentou a maior capacidade preditiva, sendo a alternativa mais adequada para estimar o valor de venda dos imóveis nesta base de dados.
