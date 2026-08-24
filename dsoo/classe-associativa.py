"""
Orientação de TCC

Professor <--(0..1)------------------------(*)--> Aluno
Professor <-(1)--(*)-> Orientacao <-(0..1)--(1)-> Aluno
"""

class Aluno:
    def __init__(self, orientacao=None) -> None:
        self.__orientacao = orientacao

    @property
    def orientacao(self):
        return self.__orientacao

    @orientacao.setter
    def orientacao(self, orientacao):
        pass # TODO


class Professor:
    def __init__(self, orientacoes=None) -> None:
        self.__orientacoes = orientacoes

    @property
    def orientacoes(self):
        return self.__orientacoes

    def add_orientacao(self, orientacao):
        pass # TODO

    def del_orientacao(self, orientacao):
        pass # TODO


class Orientacao:
    pass # TODO
