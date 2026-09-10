# LEITURA DA BASE
dados <- read.csv2("Questionario.csv")
names(dados)
str(dados)

# CALCULAR O PESO MEDIO
mean(dados$Peso)

# CALCULAR A ALTURA MEDIA
mean(dados$Altura)

# RECLASSIFICAR VARIAVEL
library(psych)
dados$Sexo[dados$Sexo==1] = "Fem"
dados$Sexo[dados$Sexo==2] = "Masc"

###################################################
# UTILIZE O "R WIZARD" PARA FAZER AS TAREFAS ABAIXO
###################################################

# RETIRAR LINHA E COLUNA DA BASE
# Crie um novo objeto com nome "dados1" retirando as linhas (5,8,15) e as 
# colunas Dinheiro e Cidade
dados1 <- dados[-c(5,8,15),-c(7,9)]


# CRIAR SUBCONJUNTO DE DADOS (FILTRO)
# Crie um novo objeto com nome "dados2" contendo 
# apenas alunos que responderam "Gosta_Est=Sim"


# CALCULAR O IMC
# Calcule o IMC e coloque o resultado dentro do objeto "dados"


# AGRUPAMENTO DE VARIAVEL QUANTITATIVA
library(psych)
dados$IMC_Cat[dados$IMC <20] = "Faixa1"
dados$IMC_Cat[dados$IMC >=20 & dados$IMC <25] = "Faixa2"
dados$IMC_Cat[dados$IMC >=25] = "Faixa3"


# FAÇA UM AGRUPAMENTO PARA A VARIÁVEL "Peso" E SALVE COM O NOME "Peso_CAT"
## Peso < 65 ; 65 <= Peso < 70 ; 70 <= Peso < 80 ; Peso >= 80


# SALVAR DATAFRAME EM ARQUIVO CSV
write.csv2(dados, "Questionario_modif.csv", row.names=FALSE)

# DESAFIO
# SUBSTITUIR A RESPOSTA "Neutro" DA VARIÁVEL SATISF_CURSO POR "NA"
