# Limpeza dos dados: lê o arquivo bruto, padroniza e devolve uma tabela confiável.
# Regra de ouro: nunca edite dados/brutos à mão. Toda correção mora aqui.

library(dplyr)
library(readr)
library(stringr)

ler_brutos <- function(caminho) {
  # Tudo entra como texto: quem decide o tipo de cada coluna é você, não o leitor
  read_delim(caminho, delim = ";", col_types = cols(.default = col_character()),
             na = c("", "NA", "-"), trim_ws = TRUE)
}

converter_data <- function(x) {
  # Aceita 31/01/2026 e 2026-01-31
  br <- str_detect(x, "^\\d{2}/\\d{2}/\\d{4}$")
  as.Date(ifelse(br, str_replace(x, "(\\d{2})/(\\d{2})/(\\d{4})", "\\3-\\2-\\1"), x))
}

limpar <- function(brutos) {
  brutos |>
    rename(id = `ID Paciente`, data = `Data do Atendimento`, unidade = Unidade,
           idade = Idade, sexo = Sexo, glicemia = `Glicemia (mg/dL)`) |>
    distinct() |>
    mutate(
      data = converter_data(data),
      unidade = str_to_title(str_squish(unidade)),
      idade = as.integer(str_extract(idade, "\\d+")),
      sexo = str_to_upper(str_sub(sexo, 1, 1)),
      glicemia = as.numeric(str_replace(glicemia, ",", ".")),
      # 999 é código de "não medido", não um valor real
      glicemia = if_else(glicemia == 999, NA_real_, glicemia)
    ) |>
    arrange(id)
}

validar <- function(dados) {
  # Se algo fugir do esperado, o relatório para aqui em vez de mentir em silêncio
  stopifnot(
    "há pacientes repetidos" = !anyDuplicated(dados$id),
    "há datas inválidas" = !anyNA(dados$data),
    "há unidades desconhecidas" = all(dados$unidade %in% c("Centro", "Leste", "Norte", "Sul")),
    "há sexo fora de F/M" = all(dados$sexo %in% c("F", "M")),
    "há idade fora de 0 a 120" = all(between(dados$idade, 0, 120), na.rm = TRUE),
    "há glicemia fora de 20 a 600" = all(between(dados$glicemia, 20, 600), na.rm = TRUE)
  )
  invisible(dados)
}
