"""
EXERCÍCIO 1 - PROGRAMAÇÃO ORIENTADA A OBJETOS (PYTHON)

Tema: Estação Meteorológica

Implemente os métodos da classe ``Exercicio1`` conforme especificado.
Os métodos devem receber ``self`` como primeiro parâmetro e retornar os
valores solicitados; não use ``input()`` nem ``print()`` para resolver as
questões.

Questão 1 - Dias acima da média
Receba uma lista com as temperaturas registradas em uma semana, calcule a
média dos valores e retorne quantos dias tiveram temperatura acima dessa
média.

Questão 2 - Amplitude térmica
Receba uma lista de temperaturas e retorne a amplitude térmica, ou seja, a
diferença entre a maior e a menor temperatura registrada.

Questão 3 - Média geral de precipitação
Receba uma matriz em que cada linha representa uma região e cada coluna um
mês, com o volume de chuva (em mm) registrado. Retorne a média de
precipitação considerando todos os valores da matriz.

Questão 4 - Cidade mais quente
Receba um dicionário no formato:

{
    "Manaus": [32, 33, 31],
    "Curitiba": [18, 19, 20]
}

em que cada chave é uma cidade e o valor é uma lista com as temperaturas
registradas. Calcule a média de temperatura de cada cidade e retorne uma
tupla:

(nome_cidade, media)

com os dados da cidade de maior temperatura média.

Questão 5 - Classificação de temperaturas
Receba uma lista de temperaturas e classifique cada uma como "quente"
(maior ou igual a 25 graus) ou "fria" (menor que 15 graus); temperaturas
entre 15 (inclusive) e 25 (exclusive) não entram em nenhuma das duas
categorias. Retorne uma tupla contendo:

(quantidade_quentes, quantidade_frias, soma_quentes, soma_frias)
"""

import math

class Exercicio1:
    def dias_acima_media(self, temperaturas):
        avg = sum(temperaturas)/len(temperaturas)
        return [x for x in temperaturas if x > avg]

    def amplitude_termica(self, temperaturas):
        maior, menor = -math.inf, math.inf
        for x in temperaturas:
            if x > maior: maior = x
            if x < menor: menor = x
        return maior - menor

    def media_geral_precipitacao(self, matriz):
        total = 0
        samples = 0
        for regiao in matriz:
            total += sum(regiao)
            samples += len(regiao)
        return total/samples

    def cidade_mais_quente(self, cidades):
        maxv = ("", 0)
        for cidade, temperaturas in cidades:
            avg = sum(temperaturas)/len(temperaturas)
            if avg > maxv[1]:
                maxv = (cidade, avg)
        return maxv

    def classificar_temperaturas(self, temperaturas):
        quantidade_quentes, quantidade_frias, soma_quentes, soma_frias = 0,0,0,0
        for temp in temperaturas:
            if temp >= 25: 
                quantidade_quentes += 1
                soma_quentes += temp
            elif temp < 15: 
                quantidade_frias += 1
                soma_frias += temp
        return (quantidade_quentes, quantidade_frias, soma_quentes, soma_frias)
