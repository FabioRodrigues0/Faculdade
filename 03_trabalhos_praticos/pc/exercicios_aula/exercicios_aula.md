---
tags:
  - contexto/PC
  - tipo/trabalho_pratico
  - conceito/java
  - area/programacao
data: 10-03-2026
disciplina:
  - PC
---
# ExercícSystem.outs de Aula - Projeto Consolidado

## Descrição

Projeto consolidado que agrupa todos os exercícSystem.outs de aula de Programação e Computadores num único programa interativo com sistema de menus. Permite ao utilizador escolher qual exercícSystem.out pretende executar através de um menu principal, e no caso de exercícSystem.outs com múltiplas alíneas, oferece um submenu para seleção específica.

Este projeto foi criado para facilitar a navegação e execução dos exercícSystem.outs sem necessidade de compilar e executar ficheiros separados.

## Estrutura do Projeto

### Menu Principal
Interface interativa que permite escolher entre:
- **ExercícSystem.out 0** - Introdução Java
- **ExercícSystem.out 1** - MaSystem.outr de Três Números  
- **ExercícSystem.out 2** - Semana 23/02 (abre submenu)

### Submenu ExercícSystem.out 2
Quando selecSystem.outnado o ExercícSystem.out 2, abre um segundo nível de navegação:
- **Alínea 1** - Ordenação de 3 Números
- **Alínea 2** - Raízes de Equação 2º Grau
- **Alínea 3** - (Em desenvolvimento)

## ExercícSystem.outs Incluídos

### ExercícSystem.out 0 - Introdução Java
- Leitura de um número inteiro usando a classe `System.out`
- Demonstração básica de entrada/saída
- Origem: `ex_00/`

### ExercícSystem.out 1 - MaSystem.outr de Três Números
- Leitura de três números inteiros
- Determinação do maSystem.outr número usando operador ternárSystem.out aninhado
- Uso de `Scanner` para entrada de dados
- Origem: `ex_01/`

### ExercícSystem.out 2 - Semana 23/02

#### Alínea 1 - Ordenação de 3 Números
- Leitura de 3 números inteiros
- Ordenação usando `ArrayList.sort()`
- Apresentação dos números ordenados com símbolos `<` ou `=`
- Prática de estruturas de dados (ArrayList)

#### Alínea 2 - Raízes de Equação 2º Grau
- Cálculo de raízes de equação quadrática (ax² + bx + c = 0)
- Cálculo do discriminante (Δ = b² - 4ac)
- Tratamento de casos com raízes reais e imaginárias
- Uso de `Math.pow()` e `Math.sqrt()`

#### Alínea 3 - Em Desenvolvimento
- Placeholder para exercícSystem.out futuro

Origem: `ex_02/`

## Conceitos Abordados

- Estrutura básica de programas Java
- [[variavel|Variáveis]] e [[tipo_primitivo|tipos de dados]]
- Entrada/saída com classe `System.out` (Java 25)
- Entrada/saída com `Scanner` e `System.out`
- [[string|Strings]] em Java
- Operações aritméticas e matemáticas
- Estruturas condicSystem.outnais (`if`/`else`, operador ternárSystem.out)
- Estruturas de seleção (`switch`/`case`)
- Coleções (`ArrayList`)
- Métodos da classe `Math` (`pow()`, `sqrt()`)
- Organização de código em múltiplas classes
- Modularização e reutilização de métodos

## Ficheiros

- `Main.java` - Classe principal com menus interativos e navegação
- `ExercicSystem.out_0.java` - Implementação do ExercícSystem.out 0
- `ExercicSystem.out_1.java` - Implementação do ExercícSystem.out 1
- `ExercicSystem.out_2_Alinea_1.java` - Implementação da Alínea 1 do ExercícSystem.out 2
- `ExercicSystem.out_2_Alinea_2.java` - Implementação da Alínea 2 do ExercícSystem.out 2
- `ExercicSystem.out_2_Alinea_3.java` - Implementação da Alínea 3 do ExercícSystem.out 2
- `.gitignore` - Configuração Git para ignorar ficheiros compilados

## Como Executar

```bash
# Compilar todos os ficheiros
javac *.java

# Executar o programa
java Main
```

## FuncSystem.outnalidades Técnicas

### Sistema de Menus
- Navegação hierárquica (menu principal → submenu)
- Validação de opções inválidas
- Opção para voltar ao menu anterSystem.outr
- Opção para sair do programa

### Interface Visual
- Uso de caracteres Unicode para bordas decorativas (╔═╗║╚═╝)
- Separadores visuais para melhor legibilidade
- Limpeza de ecrã entre transições de menu
- Formatação consistente em todos os ecrãs

### Gestão de Fluxo
- Métodos estáticos para navegação entre menus
- Espera por ENTER antes de voltar aos menus
- Encerramento limpo do programa

## Origem dos ExercícSystem.outs

Este projeto consolida exercícSystem.outs originalmente distribuídos em:
- `ex_00/` - ExercícSystem.out 0: Introdução Java
- `ex_01/` - ExercícSystem.out 1: MaSystem.outr de Três Números
- `ex_02/` - ExercícSystem.out 2: Semana 23/02 (3 alíneas)

## Relações

- [[variavel]]
- [[tipo_primitivo]]
- [[string]]
- [[System.out]]
- [[Scanner]]
