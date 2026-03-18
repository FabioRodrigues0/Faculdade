# Script gradle-init-projeto.sh

## 📋 Descrição

Script bash para criar automaticamente projetos Java com Gradle, configurados com as melhores práticas e ferramentas modernas.

## 🎯 Características

- ✅ **Java 25** - Última versão LTS
- ✅ **Estrutura Flat** - Sem subprojetos (mais simples)
- ✅ **Sem Packages** - Classes direto em `src/main/java/`
- ✅ **Classe Principal**: `App.java` (compatível NetBeans)
- ✅ **JUnit 6** - Opcional via flag `--junit`
- ✅ **JavaFX 25** - Opcional e modular
- ✅ **Checkstyle** - Sun/Oracle conventions
- ✅ **Spotless** - Formatação automática
- ✅ **Template .md** - Documentação Obsidian automática

## 📦 Pré-requisitos

```bash
# Instalar Gradle (se ainda não estiver instalado)
sudo pacman -S gradle

# Verificar instalação
gradle --version
```

## 🚀 Uso Básico

### Sintaxe
```bash
./gradle-init-projeto.sh <nome_projeto> <titulo> [FLAGS]
```

### Exemplos

```bash
# Projeto simples
./gradle-init-projeto.sh ex_03 "Exercício 3 - Threads"

# Com JUnit
./gradle-init-projeto.sh ex_04 "Exercício 4 - Testes" --junit

# Com JavaFX
./gradle-init-projeto.sh ex_05 "GUI Simples" --javafx

# JavaFX + Web
./gradle-init-projeto.sh ex_06 "WebView" --javafx --javafx-web

# JavaFX completo
./gradle-init-projeto.sh ex_07 "Multimedia" --javafx-full

# Tudo incluído
./gradle-init-projeto.sh ex_08 "Completo" --junit --javafx-full

# Sem .md (para outras disciplinas)
./gradle-init-projeto.sh projeto_fis "Física - Lab" --no-md
```

## 🏷️ Flags Disponíveis

| Flag | Descrição |
|------|-----------|
| `--junit` | Adicionar JUnit 6.0.3 |
| `--javafx` | Adicionar JavaFX base (controls + fxml) |
| `--javafx-web` | Adicionar JavaFX Web (requer `--javafx`) |
| `--javafx-media` | Adicionar JavaFX Media (requer `--javafx`) |
| `--javafx-full` | Adicionar todos módulos JavaFX |
| `--no-md` | Não criar ficheiro `.md` |
| `--help` | Mostrar ajuda |

## 📁 Estrutura Gerada

```
ex_03/
├── gradle/wrapper/         # Gradle Wrapper
├── gradlew                 # Script Unix
├── gradlew.bat            # Script Windows
├── settings.gradle        # Configuração do projeto
├── build.gradle           # Build script customizado
├── .gitignore             # Ignores para Git
├── ex_03.md               # Documentação Obsidian
├── config/
│   ├── checkstyle/
│   │   └── sun_checks.xml # Regras Checkstyle
│   └── formatter/
│       └── eclipse-formatter.xml # Formatação
└── src/
    ├── main/
    │   ├── java/
    │   │   └── App.java   # Classe principal
    │   └── resources/
    └── test/              # Só se --junit
        ├── java/
        └── resources/
```

## 🐚 Integração com Fish

### Adicionar ao ~/.config/fish/config.fish

```fish
# Alias simples
alias npg='~/caminho/completo/gradle-init-projeto.sh'

# Função com nome mais amigável
function novo-projeto-pc
    set nome $argv[1]
    set titulo $argv[2..]
    ~/caminho/completo/gradle-init-projeto.sh $nome "$titulo"
end

# Função com defaults (JUnit + JavaFX)
function novo-pc-full
    set nome $argv[1]
    set titulo $argv[2..]
    ~/caminho/completo/gradle-init-projeto.sh $nome "$titulo" --junit --javafx
end
```

### Uso após configurar alias

```fish
# Usando alias
npg ex_09 "Exercício 9" --junit

# Usando função
novo-projeto-pc ex_10 "Exercício 10 - Sockets"

# Função full
novo-pc-full ex_11 "Exercício 11 - GUI com Testes"
```

## 💡 Comandos Gradle Úteis

Após criar o projeto:

```bash
# Entrar no projeto
cd ex_03

# Compilar
./gradlew build

# Executar
./gradlew run

# Testes (se --junit)
./gradlew test

# Formatar código
./gradlew spotlessApply

# Verificar estilo
./gradlew checkstyleMain

# Limpar build
./gradlew clean

# Listar tasks disponíveis
./gradlew tasks
```

## 📚 Versões das Dependências

| Dependência | Versão | Atualização |
|-------------|--------|-------------|
| JUnit | 6.0.3 | Março 2026 |
| JavaFX | 25.0.2 | Janeiro 2026 |
| Checkstyle | 13.3.0 | Fevereiro 2026 |
| Spotless | 8.3.0 | Março 2026 |
| Java | 25 | Janeiro 2026 |

## 🔧 Configurações Aplicadas

### Checkstyle (Sun/Oracle Conventions)
- Verificação de estilo compatível com NetBeans
- Linha máxima: 100 caracteres
- Indentação: 4 espaços
- Naming conventions Java standard
- Configuração em: `config/checkstyle/sun_checks.xml`

### Spotless (Formatação Automática)
- Formata código automaticamente ao compilar
- Estilo Eclipse baseado em Sun/Oracle
- Ordena imports
- Remove imports não usados
- Limpa espaços em branco
- Configuração em: `config/formatter/eclipse-formatter.xml`

### Build Gradle
- **Plugins**: application, checkstyle, spotless
- **Repositório**: Maven Central
- **Java Toolchain**: Java 25
- **Classe Main**: `App`
- **Encoding**: UTF-8 (implícito)

## ⚠️ Notas Importantes

### Classe Principal
- O script mantém `App.java` (não renomeia para `Main.java`)
- Isto é **compatível com NetBeans** e padrão Gradle
- Se trabalhares em grupo, todos terão a mesma estrutura

### Testes
- Se usar `--junit`, o diretório `src/test/java/` fica **vazio**
- Não cria template de teste (para evitar poluição)
- Configuração JUnit está pronta para usar

### JavaFX Modular
- `--javafx` adiciona apenas controls + fxml (base)
- `--javafx-web` adiciona WebView (navegador embebido)
- `--javafx-media` adiciona suporte multimedia
- `--javafx-full` adiciona todos os módulos

### Formatação Automática
- Código é **formatado automaticamente** ao compilar
- Para desativar, remover linha `dependsOn 'spotlessApply'` do `build.gradle`
- Para formatar manualmente: `./gradlew spotlessApply`

## 🐛 Troubleshooting

### Erro: "Gradle não está instalado"
```bash
sudo pacman -S gradle
```

### Erro: "Diretório já existe"
```bash
# Apagar diretório existente ou usar nome diferente
rm -rf nome_projeto
```

### Erro ao compilar JavaFX
```bash
# Verificar se tens Java 25
java -version

# Reinstalar Gradle
sudo pacman -S gradle --force
```

### Build falha após criação
```bash
cd projeto
./gradlew clean build --stacktrace
# Ver erro detalhado e corrigir
```

## 📖 Documentação Adicional

- [Gradle Docs](https://docs.gradle.org/)
- [JavaFX Docs](https://openjfx.io/)
- [JUnit 5 Docs](https://junit.org/junit5/docs/current/user-guide/)
- [Checkstyle](https://checkstyle.org/)
- [Spotless](https://github.com/diffplug/spotless)

## 🎓 Dicas

1. **Sempre usar Gradle Wrapper** (`./gradlew`) em vez de `gradle` global
2. **Formatar antes de commit**: `./gradlew spotlessApply`
3. **Verificar estilo**: `./gradlew checkstyleMain` antes de submeter
4. **Testes**: Criar testes em `src/test/java/` se usaste `--junit`
5. **IDE**: Abrir pasta raiz do projeto no Zed (onde está `build.gradle`)

---

**Script criado em**: 10 de Março de 2026  
**Versão**: 1.0  
**Compatibilidade**: Linux (Arch), Fish shell, Zed editor
