---
tags:
  - contexto/PC
  - tipo/trabalho_pratico
  - conceito/java
  - area/programacao
data: 07-04-2026
disciplina:
  - PC
---
# Projeto 5 - Tipo Abstrato de Dados: Potência

## Descrição

Desenvolver uma classe em Java que represente uma potência matemática, definida por uma base inteira e um expoente inteiro, aplicando os princípios de programação orientada a objetos e encapsulamento.

$$\text{potência} = \text{base}^{\text{expoente}}$$

## Objetivos Pedagógicos
- Aplicar conceitos de classes e objetos
- Implementar um Tipo Abstrato de Dados (TAD)
- Utilizar encapsulamento
- Praticar sobrecarga de métodos

## Requisitos da Classe `Potencia`

A classe deve ser concebida como um TAD, garantindo o correto encapsulamento da informação.

### 1. Atributos
Dois atributos privados:
- `base` (int)
- `expoente` (int)

### 2. Construtores
- Construtor por defeito (sem parâmetros)
- Construtor com parâmetros para inicializar a base e o expoente

### 3. Getters
- `getBase()`
- `getExpoente()`

### 4. Setters
- `setBase(int base)`
- `setExpoente(int expoente)`

### 5. Método de escrita
Escreve a potência no formato `base^expoente` (ex: `2^3`)

### 6. Sobrecarga do `toString()`
Devolve a potência em formato textual:
```
Base: 2, Expoente: 3
```

### 7. Multiplicação de potências
Método que multiplica duas potências com a mesma base:

$$a^m \times a^n = a^{m+n}$$

- Recebe outra `Potencia` como argumento
- Devolve uma nova instância de `Potencia`
- Se as bases forem diferentes, apresenta mensagem de erro

## Programa de Teste
Classe com `main` para:
- Criar vários objetos `Potencia`
- Testar todos os métodos implementados
- Demonstrar a multiplicação de potências

## Outros requisitos
- O código deve estar devidamente comentado
- Seguir boas práticas: encapsulamento, clareza na nomenclatura, organização do código
- Código original; se externo, deve estar claramente referenciado

## Conceitos

- [[variavel]]
- [[tipo_primitivo]]
- [[oop]]
- [[metodo]]
- [[tipos_de_metodos]]
- [[encapsulamento]]
- [[sobrecarga]]
- [[passagem_de_parametros]]


## Estrutura do Projeto

- `src/main/java/App.java` - Classe principal
- `build.gradle` - Configuração Gradle
- `config/checkstyle/sun_checks.xml` - Regras Checkstyle (Sun/Oracle)
- `config/formatter/eclipse-formatter.xml` - Formatação automática

## Como executar

```bash
# Compilar
./gradlew build

# Executar
./gradlew run

# Formatar código automaticamente
./gradlew spotlessApply

# Verificar estilo (Checkstyle)
./gradlew checkstyleMain

# Limpar build
./gradlew clean
```

## Dependências

- **Java 25** - Versão do JDK
- **JavaFX 25.0.2** - Interface gráfica
  - javafx-controls (base)
  - javafx-fxml (FXML)
  - javafx-web (WebView)
- **Checkstyle 13.3.0** - Verificação de estilo (Sun/Oracle conventions)
- **Spotless 8.3.0** - Formatação automática de código
