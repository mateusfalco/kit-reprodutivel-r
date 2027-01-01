# Template de projeto reprodutível em R

Da planilha bagunçada ao relatório, com um comando. Os dados de exemplo são **simulados**.

Prefere Python? Veja o [kit em Python](https://github.com/mateusfalco/kit-reprodutivel-python).

## Obter uma cópia

Clique em **Use this template > Create a new repository**, no alto desta página, para criar a sua cópia no GitHub. Sem conta? Use **Code > Download ZIP**.

## Antes de começar

1. Instale o [R](https://cran.r-project.org/) e o [Quarto](https://quarto.org/docs/get-started/). O [RStudio](https://posit.co/download/rstudio-desktop/) é opcional.
2. Instale os pacotes, uma única vez:

```r
install.packages(c("ggplot2", "dplyr", "readr", "stringr", "knitr", "rmarkdown"))
```

## Gerar o relatório

Na pasta do projeto:

```bash
quarto render
```

Abra o `relatorio.html` no navegador.

## O que tem aqui

```text
dados/brutos/     arquivo original, nunca editado à mão
dados/limpos/     gerado pelo código; não vai para o Git
R/limpar.R        leitura, limpeza e validação
relatorio.qmd     texto, tabela e gráficos
```

## Trocar pelos seus dados

1. Coloque seu arquivo em `dados/brutos`. Se tiver dados pessoais, **não o envie ao GitHub**: acrescente-o ao `.gitignore`.
2. Ajuste os nomes das colunas e as regras em `R/limpar.R`.
3. Atualize as validações. Elas são a parte que mais evita erro.
4. Edite o `relatorio.qmd` e rode `quarto render`.

## Guardar o histórico com Git

Instale o [Git](https://git-scm.com/downloads). Se você baixou o ZIP, crie o histórico na pasta do projeto (quem usou **Use this template** e clonou a cópia já o tem):

```bash
git init
```

A cada etapa que funcionar, registre um ponto de retorno:

```bash
git add .
```

```bash
git commit -m "Limpa datas e unidades"
```

Escreva na mensagem o que mudou. É ela que substitui o `_v3_final_agora_vai`. Antes do primeiro `git add`, confira se não há dados pessoais na pasta.

## Travar o ambiente

Para congelar as versões dos pacotes, rode `renv::init()` no R e versione o `renv.lock` criado. Depois, quem clonar o projeto roda `renv::restore()`.

---

Material gratuito da [GENOBit Academy](https://genobit.net/academy/) · academy@genobit.net

Código sob a [licença MIT](LICENSE): use, adapte e compartilhe, mantendo o crédito.
