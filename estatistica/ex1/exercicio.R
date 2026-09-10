# Amostra
base = read.csv2("salarios.csv")
set.seed(09082007) # COLOQUE O SEU DIA MÊS E ANO DE NASCIMENTO NA SET.SEED
base1 = base[sample(nrow(base), 300),]


# 3.
# Cálculo da tabela de frequências relativas (%)
freq_rel <- prop.table(table(base1$tamanho_empresa)) * 100

# Construção do gráfico de barras
bp <- barplot(freq_rel,
              main = "Distribuição Proporcional por Tamanho de Empresa",
              xlab = "Tamanho da Empresa",
              ylab = "Porcentagem (%)",
              ylim = c(0, max(freq_rel) * 1.15),
              col = "steelblue",
              border = "black")

# Adição dos valores percentuais acima de cada barra
text(x = bp, y = freq_rel, labels = paste0(round(freq_rel, 1), "%"), pos = 3)


# 4.
# Tabela de frequências relativas condicionais (porcentagem dentro de cada tamanho de empresa)
tabela_prop <- prop.table(table(base1$trabalho_remoto, base1$tamanho_empresa), margin = 2) * 100

# Gráfico de barras agrupadas em R Base
bp <- barplot(tabela_prop,
              beside = TRUE,
              main = "Relação entre Tamanho da Empresa e Trabalho Remoto",
              xlab = "Tamanho da Empresa",
              ylab = "Porcentagem (%)",
              col = c("#E69F00", "#56B4E9"),
              ylim = c(0, 100),
              legend.text = c("Não", "Sim"),
              args.legend = list(title = "Trabalho Remoto", x = "topright"))

# Rótulos percentuais sobre as barras
text(x = bp, y = tabela_prop + 4, labels = paste0(round(tabela_prop, 1), "%"), cex = 0.8)


# 5.
# Estimativa de Densidade Kernel
densidade <- density(base1$salario)

# Gráfico de Densidade em R Base
plot(densidade,
     main = "Curva de Densidade do Salário",
     xlab = "Salário (R$)",
     ylab = "Densidade",
     col = "darkblue",
     lwd = 2,
     panel.first = grid())

# Preenchimento sob a curva
polygon(densidade, col = rgb(0, 0, 1, 0.25), border = NA)


# 6.
# Densidades de probabilidade para cada grupo
dens_sim <- density(base1$salario[base1$trabalho_remoto == "Sim"])
dens_nao <- density(base1$salario[base1$trabalho_remoto == "Nao"])

# Definição dos limites dos eixos
xlim_val <- range(c(dens_sim$x, dens_nao$x))
ylim_val <- c(0, max(c(dens_sim$y, dens_nao$y)))

# Construção do gráfico em R Base
plot(dens_sim,
     xlim = xlim_val,
     ylim = ylim_val,
     main = "Densidade do Salário por Modalidade de Trabalho",
     xlab = "Salário (R$)",
     ylab = "Densidade",
     col = "#0072B2",
     lwd = 2,
     panel.first = grid())

lines(dens_nao, col = "#D55E00", lwd = 2)

legend("topright",
       legend = c("Remoto (Sim)", "Presencial (Não)"),
       col = c("#0072B2", "#D55E00"),
       lwd = 2,
       bty = "n")


# 7.
# Definição de cores por modalidade
cores <- ifelse(base1$trabalho_remoto == "Sim", "#0072B2", "#D55E00")

# Gráfico de dispersão em R Base
plot(base1$tempo_experiencia, base1$salario,
     col = cores,
     pch = 16,
     main = "Relação entre Tempo de Experiência e Salário",
     xlab = "Tempo de Experiência (anos)",
     ylab = "Salário (R$)",
     panel.first = grid())

# Adição da legenda
legend("topleft",
       legend = c("Remoto (Sim)", "Presencial (Não)"),
       col = c("#0072B2", "#D55E00"),
       pch = 16,
       bty = "n")

# Adição de retas de tendência para cada grupo
abline(lm(salario ~ tempo_experiencia, data = subset(base1, trabalho_remoto == "Sim")), col = "#0072B2", lwd = 2)
abline(lm(salario ~ tempo_experiencia, data = subset(base1, trabalho_remoto == "Nao")), col = "#D55E00", lwd = 2)
