#=========================================================
# Instalando e carregando os pacotes necessários:

if(!require(pacman)) install.packages("pacman")
library(pacman)

pacman::p_load(tidyverse,
               readr,
               rsample,
               yardstick)

#========================================================
# Importando o conjunto de dados

dados <- read.csv("data/processed/ames_housing_processed.csv")
# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================
#1. Dividindo o conjunto de dados em treino e teste

set.seed(132323)# colocando uma semente

divisao <- initial_split(dados, prop = 0.80)

treino <- training(divisao)
teste <- testing(divisao)

# 2. Austando um modelo apenas para treino

modelo_treino <- lm(sale_price ~ overall_qual + gr_liv_area +garage_area +
    total_bsmt_sf,data = treino)

# fazendo previsões com o modelo:
predicoes <- predict(modelo_treino, newdata = teste)

# Criando uma tabela para verificar os resultados
resultado <- tibble(observado = teste$sale_price, previsto = predicoes)
head(resultado)

# Calculando as métricas
rmse(resultado, truth = observado, estimate = previsto)
mae(resultado, truth = observado, estimate = previsto)
rsq(resultado, truth = observado, estimate = previsto)

# Gráfico dos valores observados X previstos
grafico_observado_previsto <- ggplot(
  resultado,
  aes(
    x = observado,
    y = previsto
  )
) +
  geom_point(
    alpha = 0.5,
    color = "#2C7FB8"
  ) +
  geom_abline(
    slope = 1,
    intercept = 0,
    color = "red",
    linewidth = 1
  ) +
  scale_x_continuous(
    labels = scales::label_dollar(
      prefix = "US$ ",
      big.mark = ","
    )
  ) +
  scale_y_continuous(
    labels = scales::label_dollar(
      prefix = "US$ ",
      big.mark = ","
    )
  ) +
  labs(
    title = "Valores observados versus previstos",
    x = "Preço observado (US$)",
    y = "Preço previsto (US$)"
  ) +
  theme_classic(base_size = 14)

ggsave(
  filename = "figures/observado_vs_previsto.png",
  plot = grafico_observado_previsto,
  width = 8,
  height = 6,
  dpi = 300
)
