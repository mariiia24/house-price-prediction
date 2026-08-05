# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================
# Instalando e carregando os pacotes necessários:

if(!require(pacman)) install.packages("pacman")
library(pacman)

pacman::p_load(tidyvese,
               readr,
               lmtest,
               sandwich,
               car)

# Importando os dados:
 dados <- read.csv("data/processed/ames_housing_processed.csv")

 # O primeiro passo será começar com um modelo linear simples usando apenas as variaveis
 # que apresentaram mais importância:
 
 modelo1 <- lm(sale_price ~ overall_qual + gr_liv_area + garage_area +
                 total_bsmt_sf, data = dados)
 summary(modelo1)

 # Verificando os pressupostos do modelo:
 
 shapiro.test(modelo1$residuals)
 qqnorm(modelo1$residuals)
 qqline(modelo1$residuals, col = "red", lwd = 2)
bptest(modelo1) # verificando se há homogeneidade de variâncias

coeftest(modelo1,vcov = vcovHC(modelo1, type = "HC3"))# EP robustos
 vif(modelo1)# verificando multicolinearidade (valore próximos de 1)
 

 
 
 