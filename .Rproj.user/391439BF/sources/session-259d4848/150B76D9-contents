# ============================================================
# Projeto: Análise de Preço de Imóveis
# Autor: Maria de Fátima Magalhães de Souza Andrade
# ============================================================

# O objetivo desse script e realizar uma analise exploratoria de dados a partir 
# da variavel resposta "sale_price"

# A primeira pergunta de pesquisa é: Como é a distribuição do preço dos imóveis?  
dados <- read.csv("data/processed/ames_housing_processed.csv")

# Verificando o comportamento da variavel scale_price usando summary():

 summary(dados$sale_price)

# Histograma para sale_price
 
 
 grafico_histograma <- ggplot(dados, aes(x = sale_price)) +
   geom_histogram(
     bins = 50,
     fill = "#2C7FB8",
     color = "white"
   ) +
   scale_x_continuous(
     breaks = seq(0, 800000, by = 150000),
     labels = scales::label_dollar(
       prefix = "US$ ",
       big.mark = ","
     )
   ) +
   labs(
     title = "Comportamento do preço de venda dos imóveis",
     x = "Preço de venda (US$)",
     y = "Frequência"
   ) +
   theme_classic(base_size = 14)
 
 ggsave(
   filename = "figures/histograma_preco.png",
   plot = grafico_histograma,
   width = 8,
   height = 6,
   dpi = 300
 )
 
 # O comportamento das observações relacionadas ao preço de venda dos imóveis 
 # apresenta assimetria positiva à direta que se caracteriza pela concentração
 # de imóveis vendidos com preços mais baixos, e uma longa cauda, indicando um número 
 # menos frequente de venda de imóveis com preços elevados.  
 
# Verificando apenas as v.as numéricas
 
 dados_num <- dados |>
   select(where(is.numeric))

 # Listando a correlação de todas as variáveis numéricas com sale_price

 correlacoes <- cor(dados_num, use = "pairwise.complete.obs")
 
 cor_sale_price <- correlacoes[, "sale_price"] |>
   sort(decreasing = TRUE); cor_sale_price
 
# verificando as 10 mais correlaconadas
 cor_sale_price |> head(10)
 
 # Gráfico para verificar a correlação
 
 cor_tabela <- tibble(
   variavel = names(cor_sale_price),
   correlacao = as.numeric(cor_sale_price)
 ) |>
   filter(variavel != "sale_price") |>
   slice_max(correlacao, n = 10)
 
 grafico_correlacao <- ggplot(
   cor_tabela,
   aes(
     x = reorder(variavel, correlacao),
     y = correlacao
   )
 ) +
   geom_col(fill = "#2C7FB8") +
   coord_flip() +
   labs(
     title = "As 10 variáveis mais correlacionadas com o preço de venda",
     x = NULL,
     y = "Correlação de Pearson"
   ) +
   theme_classic(base_size = 14)
 
 ggsave(
   filename = "figures/correlacao_preco.png",
   plot = grafico_correlacao,
   width = 8,
   height = 6,
   dpi = 300
 )
 
 
 
 # Verificando a dispesão para gr_liv_area
 
 grafico_area <- ggplot(dados, aes(x = gr_liv_area, y = sale_price)) +
   geom_point(
     alpha = 0.6,
     color = "#2C7FB8"
   ) +
   geom_smooth(
     method = "lm",
     se = FALSE,
     color = "red"
   ) +
   scale_y_continuous(
     labels = scales::label_dollar(
       prefix = "US$ ",
       big.mark = ","
     )
   ) +
   labs(
     title = "Preço de venda × Área construída",
     x = "Área construída (ft²)",
     y = "Preço de venda (US$)"
   ) +
   theme_classic(base_size = 14)
 
 ggsave(
   filename = "figures/preco_vs_area_construida.png",
   plot = grafico_area,
   width = 8,
   height = 6,
   dpi = 300
 )
 
 
 
 # Para garage_area;
 
 grafico_garagem <- ggplot(dados, aes(x = garage_area, y = sale_price)) +
   geom_point(
     alpha = 0.6,
     color = "#2C7FB8"
   ) +
   geom_smooth(
     method = "lm",
     se = FALSE,
     color = "red"
   ) +
   scale_y_continuous(
     labels = scales::label_dollar(
       prefix = "US$ ",
       big.mark = ","
     )
   ) +
   labs(
     title = "Preço de venda × Área da garagem",
     x = "Área da garagem (ft²)",
     y = "Preço de venda (US$)"
   ) +
   theme_classic(base_size = 14)
 
 ggsave(
   filename = "figures/preco_vs_area_garagem.png",
   plot = grafico_garagem,
   width = 8,
   height = 6,
   dpi = 300
 )
 
 
 
 # Para total_bsmt_sf:
 
 grafico_porao <- ggplot(dados, aes(x = total_bsmt_sf, y = sale_price)) +
   geom_point(
     alpha = 0.6,
     color = "#2C7FB8"
   ) +
   geom_smooth(
     method = "lm",
     se = FALSE,
     color = "red"
   ) +
   scale_y_continuous(
     labels = scales::label_dollar(
       prefix = "US$ ",
       big.mark = ","
     )
   ) +
   labs(
     title = "Preço de venda × Área total do porão",
     x = "Área total do porão (ft²)",
     y = "Preço de venda (US$)"
   ) +
   theme_classic(base_size = 14)

  ggsave(
   filename = "figures/preco_vs_area_porao.png",
   plot = grafico_porao,
   width = 8,
   height = 6,
   dpi = 300
 )
 
 #==================================================================
 
 # Pergunta: Como o preço de venda varia entre os diferentes níveis de uma v.a 
 # categórica?
 
 # Verificando primeiro a v.a "overall_qual"-- qualidade do acabamento:
 
  grafico_qualidade <- ggplot(dados, aes(x = factor(overall_qual), y = sale_price)) +
    geom_boxplot(
      fill = "#2C7FB8"
    ) +
    scale_y_continuous(
      labels = scales::label_dollar(
        prefix = "US$ ",
        big.mark = ","
      )
    ) +
    labs(
      title = "Preço de venda segundo a qualidade geral do imóvel",
      x = "Qualidade geral do imóvel",
      y = "Preço de venda (US$)"
    ) +
    theme_classic(base_size = 14)
 
   ggsave(
    filename = "figures/preco_vs_qualidade_geral.png",
    plot = grafico_qualidade,
    width = 9,
    height = 6,
    dpi = 300
  )
 # Contário: percebe-se um aumeno do prço conforme aumenta a qualidade o imóvel
 
 
 # Verificando para "neighborhood" -- bairro: 
 
   grafico_bairros <- ggplot(
     dados,
     aes(
       x = reorder(neighborhood, sale_price, median),
       y = sale_price
     )
   ) +
     geom_boxplot(
       fill = "#2C7FB8"
     ) +
     coord_flip() +
     scale_y_continuous(
       labels = scales::label_dollar(
         prefix = "US$ ",
         big.mark = ","
       )
     ) +
     labs(
       title = "Preço de venda por bairro",
       x = "Bairro",
       y = "Preço de venda (US$)"
     ) +
     theme_classic(base_size = 14)
   
   ggsave(
     filename = "figures/preco_vs_bairro.png",
     plot = grafico_bairros,
     width = 10,
     height = 8,
     dpi = 300
   )
 