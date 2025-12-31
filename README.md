# Batalha Naval em Assembly (x86 – DOS)

Projeto final da disciplina Organização de Sistemas de Computação, desenvolvido no 2º período do curso de Engenharia de Computação da PUC-Campinas.

## Descrição

Este projeto consiste na implementação de um jogo de Batalha Naval utilizando Assembly x86, voltado para execução em ambiente DOS.
O objetivo principal é aplicar, de forma prática, os conceitos estudados na disciplina, como organização de memória, uso de registradores, interrupções de software e controle de fluxo em baixo nível.

O jogo é totalmente executado em modo texto, com interação via teclado e posicionamento aleatório das embarcações no tabuleiro.

## Funcionalidades

- Tabuleiro 20x20 em modo texto
- Posicionamento aleatório das embarcações
- Inserção de coordenadas de disparo pelo usuário
- Contabilização de disparos realizados
- Contabilização de acertos (baixas)
- Telas de formulário e de informações do disparo
- Encerramento automático ao destruir todas as embarcações

## Tecnologias Utilizadas

- Assembly x86 (16 bits)
- Turbo Assembler (TASM)
- Ambiente DOS / DOSBox

## Como Executar

1. Compile o código utilizando o Turbo Assembler:

```bash
tasm battleship.asm
tlink battleship.obj
```

2. Execute o programa em um ambiente DOS ou no DOSBox:

```bash
battleship.exe
```

## Contexto Acadêmico

Este projeto foi desenvolvido como trabalho final da disciplina Organização de Sistemas de Computação, com o objetivo de consolidar o aprendizado sobre programação em baixo nível e funcionamento interno dos sistemas computacionais.

## Autor

Carlos Eduardo Almeida do Nascimento  
Engenharia de Computação — PUC-Campinas  
2º Período — 2º semestre de 2024
