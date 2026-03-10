# ════════════════════════════════════════════════════════════════════════════
# CONFIGURAÇÃO FISH - GRADLE INIT PROJETO
# ════════════════════════════════════════════════════════════════════════════
#
# Adicionar estas linhas ao ficheiro ~/.config/fish/config.fish
# para ter atalhos rápidos para criar projetos Gradle
#
# Uso após configurar:
#   npg ex_03 "Exercício 3 - Threads"
#   novo-pc ex_04 "Exercício 4" --junit
#   novo-pc-full ex_05 "Exercício 5 - GUI"
#
# ════════════════════════════════════════════════════════════════════════════

# ────────────────────────────────────────────────────────────────────────────
# CONFIGURAÇÃO - AJUSTAR CAMINHO DO SCRIPT
# ────────────────────────────────────────────────────────────────────────────

# IMPORTANTE: Substituir pelo caminho completo onde está o script
set -g GRADLE_INIT_SCRIPT "$HOME/Documents/Faculdade/trabalhos_praticos/pc/gradle-init-projeto.sh"

# Ou mover o script para um local mais global:
# set -g GRADLE_INIT_SCRIPT "$HOME/.local/bin/gradle-init-projeto.sh"

# ────────────────────────────────────────────────────────────────────────────
# ALIASES SIMPLES
# ────────────────────────────────────────────────────────────────────────────

# Alias curto (npg = Novo Projeto Gradle)
alias npg="$GRADLE_INIT_SCRIPT"

# Alias alternativo
alias gradle-init="$GRADLE_INIT_SCRIPT"

# ────────────────────────────────────────────────────────────────────────────
# FUNÇÕES CONVENIENTES
# ────────────────────────────────────────────────────────────────────────────

# Função para criar projeto PC básico
function novo-pc
    if test (count $argv) -lt 2
        echo "Uso: novo-pc <nome> <titulo> [flags]"
        echo "Exemplo: novo-pc ex_03 \"Exercício 3 - Threads\" --junit"
        return 1
    end
    
    set nome $argv[1]
    set titulo $argv[2..]
    
    eval $GRADLE_INIT_SCRIPT $nome \"$titulo\"
end

# Função para criar projeto com JUnit e JavaFX por padrão
function novo-pc-full
    if test (count $argv) -lt 2
        echo "Uso: novo-pc-full <nome> <titulo>"
        echo "Exemplo: novo-pc-full ex_03 \"Exercício 3 - GUI Completo\""
        echo ""
        echo "Inclui automaticamente: --junit --javafx"
        return 1
    end
    
    set nome $argv[1]
    set titulo $argv[2..]
    
    eval $GRADLE_INIT_SCRIPT $nome \"$titulo\" --junit --javafx
end

# Função para criar projeto apenas com JUnit
function novo-pc-junit
    if test (count $argv) -lt 2
        echo "Uso: novo-pc-junit <nome> <titulo>"
        echo "Exemplo: novo-pc-junit ex_03 \"Exercício 3 - Testes\""
        return 1
    end
    
    set nome $argv[1]
    set titulo $argv[2..]
    
    eval $GRADLE_INIT_SCRIPT $nome \"$titulo\" --junit
end

# Função para criar projeto apenas com JavaFX
function novo-pc-javafx
    if test (count $argv) -lt 2
        echo "Uso: novo-pc-javafx <nome> <titulo>"
        echo "Exemplo: novo-pc-javafx ex_03 \"Exercício 3 - GUI\""
        return 1
    end
    
    set nome $argv[1]
    set titulo $argv[2..]
    
    eval $GRADLE_INIT_SCRIPT $nome \"$titulo\" --javafx
end

# Função para criar projeto sem .md (outras disciplinas)
function novo-projeto-gradle
    if test (count $argv) -lt 2
        echo "Uso: novo-projeto-gradle <nome> <titulo> [flags]"
        echo "Exemplo: novo-projeto-gradle projeto_fis \"Física - Lab\" --no-md"
        return 1
    end
    
    set nome $argv[1]
    set titulo $argv[2..]
    
    eval $GRADLE_INIT_SCRIPT $nome \"$titulo\" --no-md
end

# ────────────────────────────────────────────────────────────────────────────
# FUNÇÕES DE AJUDA
# ────────────────────────────────────────────────────────────────────────────

# Mostrar ajuda do script
function gradle-help
    eval $GRADLE_INIT_SCRIPT --help
end

# Listar funções disponíveis
function gradle-funcoes
    echo "════════════════════════════════════════════════════════════"
    echo "  FUNÇÕES GRADLE DISPONÍVEIS"
    echo "════════════════════════════════════════════════════════════"
    echo ""
    echo "ALIASES:"
    echo "  npg <nome> <titulo> [flags]           - Criar projeto (curto)"
    echo "  gradle-init <nome> <titulo> [flags]   - Criar projeto (longo)"
    echo ""
    echo "FUNÇÕES:"
    echo "  novo-pc <nome> <titulo>               - Projeto PC básico"
    echo "  novo-pc-junit <nome> <titulo>         - Projeto com JUnit"
    echo "  novo-pc-javafx <nome> <titulo>        - Projeto com JavaFX"
    echo "  novo-pc-full <nome> <titulo>          - Projeto completo (JUnit + JavaFX)"
    echo "  novo-projeto-gradle <nome> <titulo>   - Projeto sem .md"
    echo ""
    echo "AJUDA:"
    echo "  gradle-help                           - Mostrar ajuda detalhada"
    echo "  gradle-funcoes                        - Mostrar esta lista"
    echo ""
    echo "FLAGS DISPONÍVEIS:"
    echo "  --junit          JUnit 6.0.3"
    echo "  --javafx         JavaFX 25.0.2 base"
    echo "  --javafx-web     JavaFX Web"
    echo "  --javafx-media   JavaFX Media"
    echo "  --javafx-full    JavaFX completo"
    echo "  --no-md          Não criar .md"
    echo ""
    echo "EXEMPLOS:"
    echo "  npg ex_03 \"Exercício 3 - Threads\""
    echo "  novo-pc ex_04 \"Exercício 4\" --junit"
    echo "  novo-pc-full ex_05 \"Exercício 5 - GUI\""
    echo ""
end

# ────────────────────────────────────────────────────────────────────────────
# COMPLETIONS (OPCIONAL - AVANÇADO)
# ────────────────────────────────────────────────────────────────────────────

# Autocompletar flags do gradle-init-projeto.sh
complete -c npg -l junit -d "Adicionar JUnit 6.0.3"
complete -c npg -l javafx -d "Adicionar JavaFX base"
complete -c npg -l javafx-web -d "Adicionar JavaFX Web"
complete -c npg -l javafx-media -d "Adicionar JavaFX Media"
complete -c npg -l javafx-full -d "Adicionar JavaFX completo"
complete -c npg -l no-md -d "Não criar ficheiro .md"
complete -c npg -l help -d "Mostrar ajuda"

# ════════════════════════════════════════════════════════════════════════════
# FIM DA CONFIGURAÇÃO
# ════════════════════════════════════════════════════════════════════════════

# NOTA: Após adicionar ao config.fish, executar:
#   source ~/.config/fish/config.fish
# 
# Ou abrir novo terminal para carregar configurações
