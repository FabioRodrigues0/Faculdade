# 🚀 Instalação Rápida - gradle-init-projeto.sh

## 📦 Pré-requisitos

```bash
# 1. Instalar Gradle
sudo pacman -S gradle

# 2. Verificar instalação
gradle --version
java -version  # Deve ser Java 25
```

## ⚙️ Configuração Fish

### Opção A: Copiar tudo (Recomendado)

```bash
# 1. Abrir fish config
nano ~/.config/fish/config.fish

# 2. Adicionar no final do ficheiro:
#    - Copiar TODO o conteúdo de fish_config_exemplo.fish
#    - Ajustar a linha com o caminho do script:

set -g GRADLE_INIT_SCRIPT "$HOME/Documents/Faculdade/trabalhos_praticos/pc/gradle-init-projeto.sh"

# 3. Recarregar configuração
source ~/.config/fish/config.fish
```

### Opção B: Mínima (Apenas alias)

```bash
# Adicionar ao ~/.config/fish/config.fish
alias npg='~/Documents/Faculdade/trabalhos_praticos/pc/gradle-init-projeto.sh'

# Recarregar
source ~/.config/fish/config.fish
```

### Opção C: Mover script para PATH (Avançado)

```bash
# 1. Mover script para local global
mkdir -p ~/.local/bin
cp gradle-init-projeto.sh ~/.local/bin/
chmod +x ~/.local/bin/gradle-init-projeto.sh

# 2. Adicionar ao Fish config
alias npg='~/.local/bin/gradle-init-projeto.sh'

# 3. Recarregar
source ~/.config/fish/config.fish
```

## ✅ Testar Instalação

```bash
# Testar help
npg --help

# Criar projeto de teste
npg test_projeto "Projeto de Teste" --junit

# Entrar e testar
cd test_projeto
./gradlew run

# Limpar teste
cd ..
rm -rf test_projeto
```

## 🎯 Uso Diário

```bash
# Projeto simples
npg ex_03 "Exercício 3 - Threads"

# Com JUnit
npg ex_04 "Exercício 4 - Testes" --junit

# Com JavaFX
npg ex_05 "Exercício 5 - GUI" --javafx

# Completo
npg ex_06 "Exercício 6" --junit --javafx-full
```

## 📚 Comandos Úteis (após criar projeto)

```bash
cd ex_03

# Compilar e executar
./gradlew run

# Apenas compilar
./gradlew build

# Formatar código
./gradlew spotlessApply

# Verificar estilo
./gradlew checkstyleMain

# Testes (se --junit)
./gradlew test

# Limpar
./gradlew clean
```

## 🔧 Troubleshooting Rápido

### "Gradle não instalado"
```bash
sudo pacman -S gradle
```

### "Comando não encontrado: npg"
```bash
# Verificar se adicionaste ao config.fish
cat ~/.config/fish/config.fish | grep npg

# Recarregar config
source ~/.config/fish/config.fish
```

### "Build falha"
```bash
cd projeto
./gradlew clean build --stacktrace
# Ler erro e corrigir
```

## 📖 Documentação Completa

- `GRADLE_SCRIPT_README.md` - Documentação detalhada
- `fish_config_exemplo.fish` - Todas as funções disponíveis
- `gradle-init-projeto.sh --help` - Ajuda do script

## 🎓 Próximos Passos

1. ✅ Instalar Gradle
2. ✅ Configurar Fish (copiar fish_config_exemplo.fish)
3. ✅ Testar criação de projeto
4. 📚 Ler GRADLE_SCRIPT_README.md para features avançadas
5. 🚀 Começar a usar nos exercícios de PC!

---

**Dica**: Se trabalhares em grupo, partilha o script `gradle-init-projeto.sh` com os colegas para todos terem a mesma estrutura de projeto!
