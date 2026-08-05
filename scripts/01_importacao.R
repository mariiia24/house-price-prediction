# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================

# Pacotes
# 1. Instalando e carregando os pacotes necessários
if(!require(pacman)) install.packages("pacman")
library(pacman)

pacman::p_load(tidyverse, #visualizacao e manipulacao de dados
               janitor, #padroniza o nome da variaveis
               AmesHousing) #disponibiliza a base de dados



# 2. Obter a base de dados -- make_ames() gera a base como um df
dados_raw <- make_ames()

# 3. Salvar uma cópia dos dados brutos
write_csv(dados_raw, "data/raw/ames_housing.csv")

# 4. Padronizar os nomes das variáveis -- clean_names(dados) padroniza nomes
dados <- dados_raw |>clean_names()

# 5. Salva os dados processados
write_csv(dados, "data/processed/ames_housing_processed.csv")
