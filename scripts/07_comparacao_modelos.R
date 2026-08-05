# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================
# Instalando e carregando os pacotes necessários:

if(!require(pacman)) install.packages("pacman")
library(pacman)

pacman::p_load(tidyverse,
               readr,
               rsample,
               yardstick,
               glmnet,
               tidymodels,
               randomForest,
               xgboost,
               caret,
               lmtest,
               sandwich)

#===========================================================
# Carregando os dados

dados <- read_csv("data/processed/ames_housing_processed.csv")

#===========================================================
# Divisão em treino e teste

set.seed(12234)

divisao <- initial_split(dados, prop = 0.80)

treino <- training(divisao)
teste  <- testing(divisao)

# Seleção das variáveis preditoras (somente as mais importantes)
variaveis <- c(
  "overall_qual",
  "gr_liv_area",
  "garage_area",
  "garage_cars",
  "total_bsmt_sf",
  "year_built",
  "full_bath",
  "first_flr_sf",
  "tot_rms_abv_grd",
  "mas_vnr_area"
)


# Construção da matriz de preditores
formula_modelo <- as.formula(paste("sale_price ~",paste(variaveis, 
                                                       collapse = " + ")))

X <- model.matrix(formula_modelo,data = dados)[, -1]
y <- dados$sale_price

# Índices de treino e teste
indice_treino <- divisao$in_id
indice_teste <- setdiff(seq_len(nrow(dados)), indice_treino)

# Matrizes para treino e teste
x_treino <- X[indice_treino, ]
x_teste  <- X[indice_teste, ]

# Vetores resposta
y_treino <- y[indice_treino]
y_teste  <- y[indice_teste]

# criando modelos de treino e teste para LM
treino_modelo <- treino[, c("sale_price", variaveis)]
teste_modelo  <- teste[, c("sale_price", variaveis)]
#==========================================================

# Regressão Linear Múltipla

# Validação cruzada
controle <- trainControl(method = "cv",number = 10)

# Modelo
modelo_lm <- train(sale_price ~ .,data = treino_modelo,method = "lm",
                   trControl = controle)
summary(modelo_lm$finalModel)

# Previsões
pred_lm <- predict(modelo_lm,newdata = teste_modelo)

#tabela para armazenar as previsões
resultado_lm <- tibble(observado = teste_modelo$sale_price,previsto = pred_lm)

# Métricas
rmse_lm <- rmse(resultado_lm,truth = observado,estimate = previsto)$.estimate
mae_lm <- mae(resultado_lm,truth = observado,estimate = previsto)$.estimate
rsq_lm <- rsq(resultado_lm,truth = observado,estimate = previsto)$.estimate
#===========================================================
# Ajustando os modelos

# Ridge:

ridge_cv <- cv.glmnet(x_treino, y_treino, alpha = 0, family = "gaussian")
# A validação cruzada foi usada para escolher automaticamente o melhor valor de 
# lambda, para controlar a intensidade da penlização


# Agora, ajustando o modelo final
modelo_ridge <- glmnet(x_treino, y_treino, alpha =  0, lambda = ridge_cv$lambda.min)

# Fazendo previsões
pred_ridge <- predict(modelo_ridge, newx = x_teste)

# Colocando as previsões em uma tabela
resultado_ridge <- tibble(observado = y_teste, previsao = as.numeric(pred_ridge))
head(resultado_ridge)


# Calculando as métricas
rmse_ridge <- rmse(resultado_ridge, truth = observado, estimate = previsao)$.estimate
mae_ridge <-mae(resultado_ridge, truth = observado, estimate = previsao)$.estimate
rsq_ridge <-rsq(resultado_ridge, truth = observado, estimate = previsao)$.estimate

#================================================================

# Modelo LASSO

lasso_cv <- cv.glmnet(x_treino,y_treino,alpha = 1,family = "gaussian")
# A difernça mais notável entre os modelos Ridge e Lasso é o alpa =0 e alpha=1,
# respectivamente

# Modelo final
modelo_lasso <- glmnet( x_treino,y_treino,alpha = 1,lambda = lasso_cv$lambda.min)

# Previsões
pred_lasso <-  predict(modelo_lasso, newx = x_teste)

# tabela de previsões
resultado_lasso <- tibble(observado = y_teste,previsao = as.numeric(pred_lasso))
head(resultado_lasso)

# Métricas
rmse_lasso <- rmse(resultado_lasso,truth = observado,estimate = previsao)$.estimate
mae_lasso <- mae(resultado_lasso,truth = observado,estimate = previsao)$.estimate
rsq_lasso <- rsq(resultado_lasso,truth = observado,estimate = previsao)$.estimate

#================================================================

#Random Forest

modelo_rf <- randomForest(sale_price ~ .,data = treino_modelo,ntree = 500,
                          importance = TRUE,seed = 2432)
print(modelo_rf)# para verificar a % de explicabilidade do modelo

# Previsão
pred_rf <- predict(modelo_rf, newdata = teste_modelo)

# Avaliação do modelo
resultado_rf <- tibble(observado = y_teste, previsao = pred_rf)
head(resultado_rf)

# Métricas
rmse_rf <- rmse(resultado_rf, truth = observado, estimate = previsao)$.estimate
mae_rf <-mae(resultado_rf, truth = observado, estimate = previsao)$.estimate
rsq_rf <-rsq(resultado_rf, truth = observado, estimate = previsao)$.estimate
#=================================================================

# Modelo XGBoost

modelo_xgb <- xgboost(
  data = x_treino,
  label = y_treino,
  objective = "reg:squarederror",
  nrounds = 300,
  eta = 0.05,
  max_depth = 6,
  subsample = 0.8,
  colsample_bytree = 0.8,
  verbose = 0
)

# Previsões
pred_xgb <- predict(modelo_xgb,newdata = x_teste)

# Avaliação
resultado_xgb <- tibble(observado = y_teste,previsto = pred_xgb)
print(resultado_xgb)
# Métricas
rmse_xgb <- rmse(resultado_xgb,truth = observado,estimate = previsto)$.estimate
mae_xgb <- mae(resultado_xgb,truth = observado,estimate = previsto)$.estimate
rsq_xgb <- rsq(resultado_xgb,truth = observado,estimate = previsto)$.estimate

#==============================================================
# Criando uma tabela para comparar os modelos

comparacao <- tibble(Modelo = c(
    "Regressão Linear",
    "Ridge",
    "LASSO",
    "Random Forest",
    "XGBoost"
  ),
  RMSE = c(
    rmse_lm,
    rmse_ridge,
    rmse_lasso,
    rmse_rf,
    rmse_xgb
  ),
  MAE = c(
    mae_lm,
    mae_ridge,
    mae_lasso,
    mae_rf,
    mae_xgb
  ),
  R2 = c(
    rsq_lm,
    rsq_ridge,
    rsq_lasso,
    rsq_rf,
    rsq_xgb
  )
);comparacao

# Comentário: A Regressão teve o pior desempenho (já esperado); Ridge e Lasso
# apresentaram desempenho praticamente idênticos ao da Regressão Linear, a 
# regularização não trouxe ganhos expressivos; o modelo Random Forest reduziu
# o erro de previsão em aproximadamente 86% e o XGBoost apresentou o melhor 
# desempenho em todas as métricas.

#Comentário 2: Como foram selecionadas as variáveis mais importantes, é 
# estatísticamente plausível que o Lasso e o Ridge tenham oferecido pouco ganho
# uma vez que existem poucas variáveis e baixa multicolinearidade, como o LM
# já trabalha em condições favoráveis ambos os modelos oferecem ppouco ganho
# uma vez que seu principal beneficio é trabalhar com muitos preditores e forte
# correlaão entre eles.

#=============================================================

# Verificando  quais variáveis são mais importantes com o XGBoost
xgb.plot.importance(xgb.importance(model = modelo_xgb))

#Agora usamos a LM para verificar o quanto essas variáveis (as 5 mais importantes)
#influenciam o preço dos imóveis

# Aqui será usada a base inteira, e não apenas a de treino

modelo_lm_2 <- lm(sale_price ~ overall_qual + gr_liv_area +garage_area + 
                    total_bsmt_sf+year_built,data = dados)

summary(modelo_lm_2)

# Obtendo o intervalo de confiança 
confint(modelo_lm_2)

# Corrigindo EP -- HC3 (já foi verificado anteriormente que há homocedasticidade)
options(scipen = 999)# Para desativar a notação científica
coeftest(modelo_lm_2,vcov = vcovHC(modelo_lm_2, type = "HC3"))

# E finalmente, chegamos a respota da pergunta inicial: Quais características
# mais influenciam o preço dos imóveis?

# Interpretação dos coeficientes da regressão linear:
#
# - Qualidade geral do imóvel (overall_qual): é a característica que mais
#   influenciou o preço de venda. Em relação à categoria de referência,
#   imóveis classificados como Very Excellent apresentaram, em média,
#   US$ 160.110,00 a mais no preço de venda, enquanto imóveis classificados
#   como Excellent apresentaram US$ 129.050,00 a mais. Por outro lado, imóveis
#   classificados como Very Poor apresentam, em média, US$ 47.407,00 a menos.
#
# - Área habitável (gr_liv_area): cada aumento de 1 "pé²" na área habitável se
#   associa a um aumento médio de US$ 51,13 no preço do imóvel,o equivale a 
#   aproximadamente US$ 5.113,00 para cada 100 pés² adicionais.
#   
#
# - Área da garagem (garage_area): cada 1 "pé²" adicional na garagem está
#   associado a um aumento médio de US$ 37,78 no preço de venda.
#
# - Ano de construção (year_built): para cada ano mais recente de construção,
#   o preço médio do imóvel aumenta em aproximadamente US$ 413,03.
#
# - Área do porão (total_bsmt_sf): cada 1 "pé²" adicional de área do porão está
#   associado a um aumento médio de US$ 21,93 no preço do imóvel.