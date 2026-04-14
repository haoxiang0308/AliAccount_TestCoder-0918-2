# Função para gerar histograma e salvar em arquivo com nome aleatório
gerar_histograma <- function(dados = NULL, n = 1000, nome_arquivo = NULL, ...) {
  # Se nenhum dado for fornecido, gera dados aleatórios normais
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gera nome aleatório se não for fornecido
  if (is.null(nome_arquivo)) {
    nome_aleatorio <- paste0("histograma_", sample(letters, 6, replace = TRUE), collapse = "")
    nome_arquivo <- paste0(nome_aleatorio, ".png")
  }
  
  # Abre dispositivo PNG para salvar o histograma
  png(nome_arquivo, width = 800, height = 600)
  
  # Cria o histograma
  hist(dados,
       main = "Histograma",
       xlab = "Valores",
       col = "lightblue",
       border = "black",
       ...)
  
  # Fecha o dispositivo gráfico
  dev.off()
  
  # Retorna o nome do arquivo criado
  message("Histograma salvo como: ", nome_arquivo)
  return(nome_arquivo)
}

# Exemplo de uso:
# gerar_histograma()
# gerar_histograma(dados = rpois(500, lambda = 5))
# gerar_histograma(n = 500, col = "lightgreen")
