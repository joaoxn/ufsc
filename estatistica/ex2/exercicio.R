library(dplyr)
library(ggplot2)

base <- read.csv2("dados_salarios.csv")

# QUESTÃO 1

set.seed(02051975)
base1 <- base[sample(nrow(base), 200), , drop = FALSE]

# QUESTÃO 2

salario_vec <- as.numeric(base1$salario_USD)

data.frame(
  Media = mean(salario_vec, na.rm = TRUE),
  Mediana = median(salario_vec, na.rm = TRUE),
  P5 = as.numeric(quantile(salario_vec, 0.05, na.rm = TRUE)),
  P25 = as.numeric(quantile(salario_vec, 0.25, na.rm = TRUE)),
  P75 = as.numeric(quantile(salario_vec, 0.75, na.rm = TRUE)),
  P95 = as.numeric(quantile(salario_vec, 0.95, na.rm = TRUE)),
  Min = min(salario_vec, na.rm = TRUE),
  Max = max(salario_vec, na.rm = TRUE)
)

# QUESTÃO 3

base1 %>%
  group_by(ano) %>%
  summarise(
    Media = mean(as.numeric(salario_USD), na.rm = TRUE),
    Mediana = median(as.numeric(salario_USD), na.rm = TRUE),
    Qtd = n()
  )

# QUESTÃO 4

base1 <- base1 %>%
  mutate(experiencia_grupo = ifelse(experiencia %in% c("SE", "EX"), "SE/EX", experiencia))

base1 %>%
  group_by(experiencia_grupo) %>%
  summarise(
    Media = mean(as.numeric(salario_USD), na.rm = TRUE),
    Mediana = median(as.numeric(salario_USD), na.rm = TRUE),
    Qtd = n()
  )

# QUESTÃO 5

stats_exp <- base1 %>%
  group_by(experiencia_grupo) %>%
  summarise(
    Media = mean(as.numeric(salario_USD), na.rm = TRUE),
    Mediana = median(as.numeric(salario_USD), na.rm = TRUE)
  )

ggplot(base1, aes(x = as.numeric(salario_USD), fill = experiencia_grupo)) +
  geom_density(alpha = 0.4) +
  geom_vline(data = stats_exp, aes(xintercept = Media, color = "Média"), linetype = "dashed", linewidth = 0.9) +
  geom_vline(data = stats_exp, aes(xintercept = Mediana, color = "Mediana"), linetype = "solid", linewidth = 0.9) +
  facet_wrap(~ experiencia_grupo, scales = "free_y") +
  scale_color_manual(name = "Medidas", values = c("Média" = "red", "Mediana" = "blue")) +
  theme_minimal() +
  labs(x = "Salário em USD", y = "Densidade")
