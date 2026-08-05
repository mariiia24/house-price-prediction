# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================

# O objetivo desse script é conhecer a estrutura dos dados

#-------------------------------------------------------------
# 1. Carregando pacotes
 require(tidyverse)

# 2. Importando os dados processados
dados <- read.csv("data/processed/ames_housing_processed.csv")

# 3. Inspecionando os dados

glimpse(dados) # visao geral da base de dados
dim(dados)     # numero de linhas e colunas
names(dados)   # lista todas as variaveis do banco
summary(dados) # mostra um resumo estatístico das v.as numericas
colSums(is.na(dados)) # mostra os valores ausentes que existem cada v.a

# 4. Criando uma tabela para "tipos de v.as" facilitar a visualizacao 
tipos <- tibble(
  variavel = names(dados),
  classe = sapply(dados,class)
);tipos

# quantas v.as existem de cada classe?

tipos |>
  count(classe)

# Ao inves de usar apenas o colSum(is.na()), pode-se criar uma tabela para verificar
# quais v.as precisarao de tratamento

ausentes <- tibble(
  variavel = names(dados),
  n_ausentes = colSums(is.na(dados))
) |>
  arrange(desc(n_ausentes)); ausentes

# Salvando as saidas para consultar os resultados sem execultar novamente o sccript
write_csv(tipos, "output/tipos_variaveis.csv")
write_csv(ausentes, "output/valores_ausentes.csv")
