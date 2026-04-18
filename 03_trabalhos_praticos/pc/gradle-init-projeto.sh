#!/bin/bash

################################################################################
# gradle-init-projeto.sh
#
# Script para criar projetos Java com Gradle de forma automatizada
# Configurado para trabalhos práticos com suporte a JUnit e JavaFX
#
# Uso: gradle-init-projeto.sh <nome_projeto> <titulo> [FLAGS]
#
# Flags:
#   --junit          Adicionar JUnit 6
#   --javafx         Adicionar JavaFX base (controls + fxml)
#   --javafx-web     Adicionar JavaFX Web (requer --javafx)
#   --javafx-media   Adicionar JavaFX Media (requer --javafx)
#   --javafx-full    Adicionar todos módulos JavaFX
#   --no-md          Não criar ficheiro .md
#   --help           Mostrar ajuda
#
# Autor: Script automatizado para PC 2025/26
# Data: Março 2026
################################################################################

set -e  # Sair em caso de erro

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Versões das dependências (últimas estáveis - Março 2026)
JUNIT_VERSION="6.0.3"
JAVAFX_VERSION="25.0.2"
CHECKSTYLE_VERSION="13.3.0"
SPOTLESS_VERSION="8.3.0"
JAVA_VERSION="25"
BRICKS_VERSION="latest.release"
SQLITE_VERSION="3.45.1.0"
BRICKS_JAVA_VERSION="21"
BRICKS_JAVAFX_VERSION="21.0.5"

# Variáveis globais
NOME_PROJETO=""
TITULO=""
FLAG_JUNIT=false
FLAG_JAVAFX=false
FLAG_JAVAFX_WEB=false
FLAG_JAVAFX_MEDIA=false
FLAG_JAVAFX_FULL=false
FLAG_NO_MD=false
FLAG_BRICKS=false

################################################################################
# Funções de utilidade
################################################################################

print_error() {
    echo -e "${RED}❌ ERRO: $1${NC}" >&2
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_info() {
    echo -e "${CYAN}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_header() {
    echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
}

show_help() {
    cat << EOF
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║       GRADLE INIT PROJETO - Criação Automática          ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝

USO:
    gradle-init-projeto.sh <nome_projeto> <titulo> [FLAGS]

PARÂMETROS:
    nome_projeto    Nome da pasta do projeto (ex: ex_03)
    titulo          Título para documentação (ex: "Exercício 3 - Threads")

FLAGS OPCIONAIS:
    --junit             Adicionar JUnit ${JUNIT_VERSION}
    --javafx            Adicionar JavaFX ${JAVAFX_VERSION} base (controls + fxml)
    --javafx-web        Adicionar JavaFX Web (requer --javafx)
    --javafx-media      Adicionar JavaFX Media (requer --javafx)
    --javafx-full       Adicionar todos módulos JavaFX
    --bricks            Usar Bricks (UI declarativa JavaFX + SQLite) — incompatível com --javafx
    --no-md             Não criar ficheiro .md
    --help              Mostrar esta ajuda

EXEMPLOS:
    # Projeto simples
    gradle-init-projeto.sh ex_03 "Exercício 3 - Threads"

    # Com JUnit
    gradle-init-projeto.sh ex_04 "Exercício 4 - Testes" --junit

    # Com JavaFX
    gradle-init-projeto.sh ex_05 "GUI Simples" --javafx

    # JavaFX + Web
    gradle-init-projeto.sh ex_06 "WebView" --javafx --javafx-web

    # Tudo incluído
    gradle-init-projeto.sh ex_07 "Completo" --junit --javafx-full

    # Projeto Bricks básico
    gradle-init-projeto.sh proj_01 "Projeto 1 - Calculadora" --bricks

    # Bricks com testes
    gradle-init-projeto.sh proj_02 "Projeto 2 - CRUD" --bricks --junit

    # Sem .md (outras disciplinas)
    gradle-init-projeto.sh projeto_fis "Física" --no-md

CONFIGURAÇÕES:
    • Java ${JAVA_VERSION}
    • Estrutura flat (sem subprojetos)
    • Sem packages (classes em src/main/java/)
    • Classe principal: App.java
    • Checkstyle ${CHECKSTYLE_VERSION} (Sun/Oracle conventions)
    • Spotless ${SPOTLESS_VERSION} (formatação automática)

EOF
}

################################################################################
# Parsing de argumentos
################################################################################

parse_arguments() {
    # Verificar --help primeiro
    if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
        show_help
        exit 0
    fi

    if [ $# -lt 1 ]; then
        print_error "Número insuficiente de argumentos"
        echo ""
        show_help
        exit 1
    fi

    NOME_PROJETO="$1"
    shift 1

    # Título é opcional — se o próximo argumento for uma flag, usar o nome como título
    if [ $# -gt 0 ] && [[ "$1" != --* ]]; then
        TITULO="$1"
        shift 1
    else
        TITULO="$NOME_PROJETO"
    fi

    # Parse flags
    while [ $# -gt 0 ]; do
        case "$1" in
            --junit)
                FLAG_JUNIT=true
                ;;
            --javafx)
                FLAG_JAVAFX=true
                ;;
            --javafx-web)
                FLAG_JAVAFX_WEB=true
                ;;
            --javafx-media)
                FLAG_JAVAFX_MEDIA=true
                ;;
            --javafx-full)
                FLAG_JAVAFX_FULL=true
                FLAG_JAVAFX=true  # Implica --javafx
                ;;
            --bricks)
                FLAG_BRICKS=true
                ;;
            --no-md)
                FLAG_NO_MD=true
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            *)
                print_error "Flag desconhecida: $1"
                echo ""
                show_help
                exit 1
                ;;
        esac
        shift
    done
}

################################################################################
# Validações
################################################################################

validate_environment() {
    # Verificar se gradle está instalado (sistema ou mise shims)
    if ! command -v gradle &> /dev/null; then
        # Tentar activar mise shims manualmente (bash não herda a activação do fish)
        if [ -d "$HOME/.local/share/mise/shims" ] && [ -x "$HOME/.local/share/mise/shims/gradle" ]; then
            export PATH="$HOME/.local/share/mise/shims:$PATH"
        elif command -v mise &> /dev/null && mise which gradle &> /dev/null 2>&1; then
            export PATH="$(dirname "$(mise which gradle)"):$PATH"
        else
            print_error "Gradle não está instalado!"
            echo ""
            echo "Instalar com:"
            echo "  sudo pacman -S gradle"
            echo "  mise use -g gradle@latest"
            exit 1
        fi
    fi

    # Verificar se diretório já existe
    if [ -d "$NOME_PROJETO" ]; then
        print_error "Diretório '$NOME_PROJETO' já existe!"
        exit 1
    fi

    # Validar flags JavaFX
    if [ "$FLAG_JAVAFX_WEB" = true ] || [ "$FLAG_JAVAFX_MEDIA" = true ]; then
        if [ "$FLAG_JAVAFX" = false ] && [ "$FLAG_JAVAFX_FULL" = false ]; then
            print_error "--javafx-web e --javafx-media requerem --javafx ou --javafx-full"
            exit 1
        fi
    fi

    # Validar incompatibilidade --bricks com --javafx
    if [ "$FLAG_BRICKS" = true ]; then
        if [ "$FLAG_JAVAFX" = true ] || [ "$FLAG_JAVAFX_WEB" = true ] || [ "$FLAG_JAVAFX_MEDIA" = true ] || [ "$FLAG_JAVAFX_FULL" = true ]; then
            print_error "A flag --bricks é incompatível com --javafx"
            exit 1
        fi
    fi
}

################################################################################
# Criação do projeto
################################################################################

create_project_structure() {
    print_header "Criando Estrutura do Projeto"
    
    print_info "Criando diretório: $NOME_PROJETO"
    mkdir -p "$NOME_PROJETO"
    cd "$NOME_PROJETO"

    # Criar estrutura de diretórios manualmente (mais rápido e previsível)
    print_info "Criando estrutura de diretórios..."
    mkdir -p src/main/java
    mkdir -p src/main/resources
    
    if [ "$FLAG_JUNIT" = true ]; then
        mkdir -p src/test/java
        mkdir -p src/test/resources
    fi

    # Criar settings.gradle
    cat > settings.gradle << EOF
rootProject.name = '${NOME_PROJETO}'
EOF

    # Criar App.java - diferente para JavaFX vs Bricks vs Console
    print_info "Criando App.java..."

    if [ "$FLAG_BRICKS" = true ]; then
        # App.java para Bricks (UI declarativa com estado reativo)
        cat > src/main/java/App.java << 'EOF'
import fabiorodrigues.bricks.components.*;
import fabiorodrigues.bricks.core.*;
import fabiorodrigues.bricks.data.DB;
import fabiorodrigues.bricks.style.BricksTheme;
import fabiorodrigues.bricks.style.Modifier;
import javafx.geometry.Pos;
import java.util.List;

/**
 * Aplicação Bricks — UI declarativa com estado reativo.
 * Base de dados SQLite criada automaticamente em ./data/database.db
 */
public class App extends BricksApplication {

    // ── Estado ────────────────────────────────────────────────────────────────

    private final State<String> titulo = state("Olá, Bricks!");

    {
        setTitle("App");
        // setTheme(BricksTheme.dark()); // descomenta para dark mode
    }

    // ── Effects ───────────────────────────────────────────────────────────────

    // Cria o schema da base de dados no arranque (sem dependências = corre uma vez)
    private final Effect initDB = effect(() -> DatabaseSchema.create());

    // ── root() ────────────────────────────────────────────────────────────────

    @Override
    public Component root() {
        return new Column()
            .padding(20)
            .gap(12)
            .modifier(new Modifier().fillMaxWidth())
            .children(
                new Text(titulo.get())
                    .modifier(new Modifier().fontSize(24).bold()),
                new Button("Clica-me!")
                    .onClick(() -> titulo.set("Botão clicado!"))
            );
    }

    public static void main(String[] args) {
        launch(args);
    }
}
EOF
        print_info "App.java criado com exemplo Bricks (UI declarativa)"

        # DatabaseSchema.java para Bricks
        cat > src/main/java/DatabaseSchema.java << 'EOF'
import fabiorodrigues.bricks.data.DB;

/**
 * Define o schema da base de dados.
 * Chamado automaticamente no arranque via Effect em App.java.
 * Adiciona aqui as definições das tabelas com DB.query().createTableIfNotExists().
 */
public class DatabaseSchema {

    private DatabaseSchema() {}

    public static void create() {
        // Exemplo — descomenta e adapta:
        // DB.query()
        //     .createTableIfNotExists("exemplo")
        //     .column("id", "INTEGER PRIMARY KEY AUTOINCREMENT")
        //     .column("nome", "TEXT NOT NULL")
        //     .execute();
    }
}
EOF
        print_info "DatabaseSchema.java criado"

    elif [ "$FLAG_JAVAFX" = true ] || [ "$FLAG_JAVAFX_FULL" = true ]; then
        # App.java para JavaFX (UI por código, sem FXML)
        cat > src/main/java/App.java << 'EOF'
import javafx.application.Application;
import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.Scene;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.layout.VBox;
import javafx.stage.Stage;

/**
 * Aplicação JavaFX com UI criada por código.
 */
public class App extends Application {

    @Override
    public void start(Stage primaryStage) {
        // Criar componentes
        Label label = new Label("Hello, JavaFX!");
        label.setStyle("-fx-font-size: 24px; -fx-font-weight: bold;");

        Button button = new Button("Clica-me!");
        button.setOnAction(e -> label.setText("Botão clicado!"));

        // Layout
        VBox root = new VBox(20);
        root.setAlignment(Pos.CENTER);
        root.setPadding(new Insets(40));
        root.getChildren().addAll(label, button);

        // Cena e janela
        Scene scene = new Scene(root, 400, 300);
        primaryStage.setTitle("JavaFX App");
        primaryStage.setScene(scene);
        primaryStage.show();
    }

    /**
     * Ponto de entrada da aplicação.
     *
     * @param args argumentos da linha de comandos
     */
    public static void main(String[] args) {
        launch(args);
    }
}
EOF
        print_info "App.java criado com exemplo JavaFX (UI por código)"
    else
        # App.java para console
        cat > src/main/java/App.java << 'EOF'
/**
 * Classe principal da aplicação.
 */
public class App {

    /**
     * Ponto de entrada da aplicação.
     *
     * @param args argumentos da linha de comandos
     */
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
EOF
    fi

    # Criar gradle wrapper
    print_info "Gerando Gradle Wrapper..."
    gradle wrapper --gradle-version 9.4 > /dev/null 2>&1 || {
        print_warning "Falha ao gerar wrapper, usando gradle do sistema"
    }

    print_success "Estrutura base criada"
}

################################################################################
# Configuração do build.gradle
################################################################################

configure_build_gradle() {
    print_header "Configurando build.gradle"

    # Build.gradle para Bricks (estrutura diferente — sem Spotless, com JitPack e plugin JavaFX)
    if [ "$FLAG_BRICKS" = true ]; then
        cat > build.gradle << EOF
plugins {
    id 'application'
    id 'checkstyle'
    id 'org.openjfx.javafxplugin' version '0.1.0'
}

repositories {
    mavenCentral()
    maven { url 'https://jitpack.io' }
}

dependencies {
    // Bricks — UI library (inclui JavaFX internamente)
    implementation 'com.github.fabiorodrigues0:bricks:${BRICKS_VERSION}'

    // SQLite — base de dados local
    implementation 'org.xerial:sqlite-jdbc:${SQLITE_VERSION}'

    // MySQL e PostgreSQL — opcionais (compileOnly, não forçam dependência)
    compileOnly 'com.mysql:mysql-connector-j:8.3.0'
    compileOnly 'org.postgresql:postgresql:42.7.3'
EOF

        if [ "$FLAG_JUNIT" = true ]; then
            cat >> build.gradle << EOF

    // JUnit 6
    testImplementation 'org.junit.jupiter:junit-jupiter:${JUNIT_VERSION}'
    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'
EOF
            print_info "JUnit ${JUNIT_VERSION} adicionado"
        fi

        cat >> build.gradle << EOF
}

javafx {
    version = '${BRICKS_JAVAFX_VERSION}'
    modules = ['javafx.controls', 'javafx.graphics']
}

application {
    mainClass = 'App'
}

java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(${BRICKS_JAVA_VERSION})
    }
}

EOF

        if [ "$FLAG_JUNIT" = true ]; then
            cat >> build.gradle << 'EOF'
tasks.named('test') {
    useJUnitPlatform()
}

EOF
        fi

        cat >> build.gradle << 'EOF'
// Checkstyle - Sun/Oracle conventions (compatível NetBeans)
checkstyle {
    toolVersion = '13.3.0'
    configFile = file("${rootDir}/config/checkstyle/sun_checks.xml")
    ignoreFailures = false
    maxWarnings = 0
}
EOF

        print_success "build.gradle configurado (Bricks)"
        return
    fi

    # Criar build.gradle customizado (JavaFX / console)
    cat > build.gradle << 'EOF'
plugins {
    id 'application'
    id 'checkstyle'
    id 'com.diffplug.spotless' version '8.3.0'
}

repositories {
    mavenCentral()
}

dependencies {
EOF

    # Adicionar JUnit se flag ativa
    if [ "$FLAG_JUNIT" = true ]; then
        cat >> build.gradle << EOF
    // JUnit 6
    testImplementation 'org.junit.jupiter:junit-jupiter:${JUNIT_VERSION}'
    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'
EOF
        print_info "JUnit ${JUNIT_VERSION} adicionado"
    fi

    # Adicionar JavaFX se flags ativas
    if [ "$FLAG_JAVAFX" = true ] || [ "$FLAG_JAVAFX_FULL" = true ]; then
        cat >> build.gradle << EOF

    // JavaFX
    implementation 'org.openjfx:javafx-controls:${JAVAFX_VERSION}'
    implementation 'org.openjfx:javafx-fxml:${JAVAFX_VERSION}'
EOF
        
        if [ "$FLAG_JAVAFX_FULL" = true ]; then
            cat >> build.gradle << EOF
    implementation 'org.openjfx:javafx-graphics:${JAVAFX_VERSION}'
    implementation 'org.openjfx:javafx-web:${JAVAFX_VERSION}'
    implementation 'org.openjfx:javafx-media:${JAVAFX_VERSION}'
EOF
            print_info "JavaFX ${JAVAFX_VERSION} FULL adicionado"
        else
            if [ "$FLAG_JAVAFX_WEB" = true ]; then
                cat >> build.gradle << EOF
    implementation 'org.openjfx:javafx-web:${JAVAFX_VERSION}'
EOF
                print_info "JavaFX Web adicionado"
            fi
            
            if [ "$FLAG_JAVAFX_MEDIA" = true ]; then
                cat >> build.gradle << EOF
    implementation 'org.openjfx:javafx-media:${JAVAFX_VERSION}'
EOF
                print_info "JavaFX Media adicionado"
            fi
            
            print_info "JavaFX ${JAVAFX_VERSION} base adicionado"
        fi
    fi

    # Continuar build.gradle
    cat >> build.gradle << EOF
}

application {
    mainClass = 'App'
}

java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(${JAVA_VERSION})
    }
}

EOF

    # Adicionar config JUnit se flag ativa
    if [ "$FLAG_JUNIT" = true ]; then
        cat >> build.gradle << 'EOF'
tasks.named('test') {
    useJUnitPlatform()
}

EOF
    fi

    # Adicionar Checkstyle e Spotless
    cat >> build.gradle << 'EOF'
// Checkstyle - Sun/Oracle conventions (compatível NetBeans)
checkstyle {
    toolVersion = '13.3.0'
    configFile = file("${rootDir}/config/checkstyle/sun_checks.xml")
    ignoreFailures = false
    maxWarnings = 0
}

// Spotless - Formatação automática
spotless {
    java {
        target 'src/**/*.java'
        
        // Ordenar e limpar imports
        importOrder()
        removeUnusedImports()
        
        // Formatter Eclipse com Sun/Oracle style
        eclipse().configFile('config/formatter/eclipse-formatter.xml')
        
        // Limpeza
        trimTrailingWhitespace()
        endWithNewline()
    }
}

// Formatar antes de compilar
tasks.named('compileJava') {
    dependsOn 'spotlessApply'
}
EOF

    print_success "build.gradle configurado"
}

################################################################################
# Criar ficheiros de configuração
################################################################################

create_config_files() {
    print_header "Criando Ficheiros de Configuração"

    # Criar diretórios
    mkdir -p config/checkstyle
    mkdir -p config/formatter

    # Criar sun_checks.xml (versão simplificada e moderna)
    cat > config/checkstyle/sun_checks.xml << 'EOF'
<?xml version="1.0"?>
<!DOCTYPE module PUBLIC
    "-//Checkstyle//DTD Checkstyle Configuration 1.3//EN"
    "https://checkstyle.org/dtds/configuration_1_3.dtd">

<!--
    Checkstyle configuration based on Sun Code Conventions
    Adapted for modern Java development (2026)
-->

<module name="Checker">
    <property name="severity" value="warning"/>
    <property name="fileExtensions" value="java"/>

    <!-- Verificações de tamanho -->
    <module name="FileLength">
        <property name="max" value="2000"/>
    </module>

    <module name="LineLength">
        <property name="max" value="100"/>
        <property name="ignorePattern" value="^package.*|^import.*"/>
    </module>

    <!-- TreeWalker -->
    <module name="TreeWalker">
        <!-- Naming Conventions -->
        <module name="ConstantName"/>
        <module name="LocalFinalVariableName"/>
        <module name="LocalVariableName"/>
        <module name="MemberName"/>
        <module name="MethodName"/>
        <module name="PackageName"/>
        <module name="ParameterName"/>
        <module name="StaticVariableName"/>
        <module name="TypeName"/>

        <!-- Imports -->
        <module name="AvoidStarImport"/>
        <module name="IllegalImport"/>
        <module name="RedundantImport"/>
        <module name="UnusedImports"/>

        <!-- Tamanhos -->
        <module name="MethodLength">
            <property name="max" value="150"/>
        </module>
        <module name="ParameterNumber">
            <property name="max" value="7"/>
        </module>

        <!-- Espaços em branco -->
        <module name="EmptyForIteratorPad"/>
        <module name="GenericWhitespace"/>
        <module name="MethodParamPad"/>
        <module name="NoWhitespaceAfter"/>
        <module name="NoWhitespaceBefore"/>
        <module name="OperatorWrap"/>
        <module name="ParenPad"/>
        <module name="TypecastParenPad"/>
        <module name="WhitespaceAfter"/>
        <module name="WhitespaceAround"/>

        <!-- Modificadores -->
        <module name="ModifierOrder"/>
        <module name="RedundantModifier"/>

        <!-- Blocos -->
        <module name="AvoidNestedBlocks"/>
        <module name="EmptyBlock"/>
        <module name="LeftCurly"/>
        <module name="NeedBraces"/>
        <module name="RightCurly"/>

        <!-- Problemas comuns -->
        <module name="EmptyStatement"/>
        <module name="EqualsHashCode"/>
        <module name="IllegalInstantiation"/>
        <module name="InnerAssignment"/>
        <module name="MissingSwitchDefault"/>
        <module name="SimplifyBooleanExpression"/>
        <module name="SimplifyBooleanReturn"/>

        <!-- Complexidade -->
        <module name="CyclomaticComplexity">
            <property name="max" value="10"/>
        </module>

        <!-- Práticas de código -->
        <module name="ArrayTypeStyle"/>
        <module name="UpperEll"/>
    </module>
</module>
EOF

    print_success "sun_checks.xml criado"

    # Criar eclipse-formatter.xml (Sun/Oracle style)
    cat > config/formatter/eclipse-formatter.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<profiles version="13">
<profile kind="CodeFormatterProfile" name="Sun/Oracle Style" version="13">
<setting id="org.eclipse.jdt.core.formatter.indent_switchstatements_compare_to_cases" value="true"/>
<setting id="org.eclipse.jdt.core.formatter.indent_switchstatements_compare_to_switch" value="true"/>
<setting id="org.eclipse.jdt.core.formatter.tabulation.char" value="space"/>
<setting id="org.eclipse.jdt.core.formatter.tabulation.size" value="4"/>
<setting id="org.eclipse.jdt.core.formatter.lineSplit" value="100"/>
<setting id="org.eclipse.jdt.core.formatter.brace_position_for_type_declaration" value="end_of_line"/>
<setting id="org.eclipse.jdt.core.formatter.brace_position_for_method_declaration" value="end_of_line"/>
<setting id="org.eclipse.jdt.core.formatter.brace_position_for_constructor_declaration" value="end_of_line"/>
<setting id="org.eclipse.jdt.core.formatter.brace_position_for_block" value="end_of_line"/>
<setting id="org.eclipse.jdt.core.formatter.brace_position_for_switch" value="end_of_line"/>
<setting id="org.eclipse.jdt.core.formatter.insert_space_after_comma_in_method_invocation_arguments" value="insert"/>
<setting id="org.eclipse.jdt.core.formatter.insert_space_before_opening_paren_in_method_declaration" value="do not insert"/>
<setting id="org.eclipse.jdt.core.formatter.insert_space_before_opening_paren_in_method_invocation" value="do not insert"/>
<setting id="org.eclipse.jdt.core.formatter.alignment_for_arguments_in_method_invocation" value="16"/>
<setting id="org.eclipse.jdt.core.formatter.alignment_for_parameters_in_method_declaration" value="16"/>
</profile>
</profiles>
EOF

    print_success "eclipse-formatter.xml criado"
}

################################################################################
# Criar ficheiro .md
################################################################################

create_markdown_file() {
    if [ "$FLAG_NO_MD" = true ]; then
        print_info "Ficheiro .md não criado (flag --no-md)"
        return
    fi

    print_header "Criando Documentação (.md)"

    local DATA_ATUAL=$(date +%d-%m-%Y)
    local MD_FILE="${NOME_PROJETO}.md"

    cat > "$MD_FILE" << EOF
---
tags:
  - contexto/PC
  - tipo/trabalho_pratico
  - conceito/java
  - area/programacao
data: ${DATA_ATUAL}
disciplina:
  - PC
---
# ${TITULO}

## Descrição

${TITULO}

## Conceitos abordados

- [[variavel|Variáveis]] e [[tipo_primitivo|tipos de dados]]
- 

## Estrutura do Projeto

- \`src/main/java/App.java\` - Classe principal
EOF

    if [ "$FLAG_JUNIT" = true ]; then
        cat >> "$MD_FILE" << EOF
- \`src/test/java/\` - Testes unitários (JUnit ${JUNIT_VERSION})
EOF
    fi

    cat >> "$MD_FILE" << EOF
- \`build.gradle\` - Configuração Gradle
- \`config/checkstyle/sun_checks.xml\` - Regras Checkstyle (Sun/Oracle)
- \`config/formatter/eclipse-formatter.xml\` - Formatação automática

## Como executar

\`\`\`bash
# Compilar
./gradlew build

# Executar
./gradlew run
EOF

    if [ "$FLAG_JUNIT" = true ]; then
        cat >> "$MD_FILE" << EOF

# Testes
./gradlew test
EOF
    fi

    cat >> "$MD_FILE" << EOF

# Formatar código automaticamente
./gradlew spotlessApply

# Verificar estilo (Checkstyle)
./gradlew checkstyleMain

# Limpar build
./gradlew clean
\`\`\`

## Dependências

EOF

    if [ "$FLAG_BRICKS" = true ]; then
        cat >> "$MD_FILE" << EOF
- **Java ${BRICKS_JAVA_VERSION}** - Versão do JDK
EOF
    else
        cat >> "$MD_FILE" << EOF
- **Java ${JAVA_VERSION}** - Versão do JDK
EOF
    fi

    if [ "$FLAG_JUNIT" = true ]; then
        cat >> "$MD_FILE" << EOF
- **JUnit ${JUNIT_VERSION}** - Framework de testes unitários
EOF
    fi

    if [ "$FLAG_BRICKS" = true ]; then
        cat >> "$MD_FILE" << EOF
- **Bricks ${BRICKS_VERSION}** - UI declarativa JavaFX (inclui JavaFX ${BRICKS_JAVAFX_VERSION})
  - Base de dados SQLite em \`./data/database.db\` (criada automaticamente)
  - Schema: \`DatabaseSchema.java\`
- **SQLite JDBC ${SQLITE_VERSION}** - Driver SQLite
EOF
    fi

    if [ "$FLAG_JAVAFX" = true ] || [ "$FLAG_JAVAFX_FULL" = true ]; then
        cat >> "$MD_FILE" << EOF
- **JavaFX ${JAVAFX_VERSION}** - Interface gráfica
  - javafx-controls (base)
  - javafx-fxml (FXML)
EOF
        
        if [ "$FLAG_JAVAFX_FULL" = true ]; then
            cat >> "$MD_FILE" << EOF
  - javafx-graphics (gráficos)
  - javafx-web (WebView)
  - javafx-media (áudio/vídeo)
EOF
        else
            if [ "$FLAG_JAVAFX_WEB" = true ]; then
                cat >> "$MD_FILE" << EOF
  - javafx-web (WebView)
EOF
            fi
            
            if [ "$FLAG_JAVAFX_MEDIA" = true ]; then
                cat >> "$MD_FILE" << EOF
  - javafx-media (áudio/vídeo)
EOF
            fi
        fi
    fi

    cat >> "$MD_FILE" << EOF
- **Checkstyle ${CHECKSTYLE_VERSION}** - Verificação de estilo (Sun/Oracle conventions)
EOF

    if [ "$FLAG_BRICKS" = false ]; then
        cat >> "$MD_FILE" << EOF
- **Spotless ${SPOTLESS_VERSION}** - Formatação automática de código
EOF
    fi

    cat >> "$MD_FILE" << EOF

## Relações

- [[variavel]]
- [[tipo_primitivo]]
EOF

    print_success "${MD_FILE} criado"
}

################################################################################
# Ajustar .gitignore
################################################################################

adjust_gitignore() {
    print_header "Ajustando .gitignore"

    # Adicionar entradas específicas se não existirem
    local ENTRIES=(
        ".gradle/"
        "build/"
        ".idea/"
        ".vscode/"
        "*.class"
        "*.log"
        ".zed/"
    )

    for entry in "${ENTRIES[@]}"; do
        if ! grep -q "^${entry}$" .gitignore 2>/dev/null; then
            echo "$entry" >> .gitignore
        fi
    done

    # Adicionar data/ para Bricks (SQLite não deve ser versionado)
    if [ "$FLAG_BRICKS" = true ]; then
        if ! grep -q "^data/$" .gitignore 2>/dev/null; then
            echo "data/" >> .gitignore
        fi
        print_info "data/ adicionado ao .gitignore (SQLite)"
    fi

    print_success ".gitignore ajustado"
}

################################################################################
# Limpar testes se JUnit não for usado
################################################################################

cleanup_tests() {
    if [ "$FLAG_JUNIT" = false ]; then
        print_info "Removendo testes (JUnit não configurado)"
        rm -rf src/test
    else
        # Remover teste template gerado pelo gradle init
        rm -f src/test/java/AppTest.java 2>/dev/null || true
        print_info "Diretório de testes preparado (vazio)"
    fi
}

################################################################################
# Validação e build
################################################################################

validate_build() {
    print_header "Validando Projeto"

    print_info "Executando build inicial..."
    if ./gradlew build --quiet; then
        print_success "Build executado com sucesso"

        if [ "$FLAG_BRICKS" = false ]; then
            print_info "Aplicando formatação automática..."
            ./gradlew spotlessApply --quiet
            print_success "Código formatado"
        fi
    else
        print_warning "Build falhou - projeto criado mas pode ter erros"
        print_info "Execute './gradlew build' manualmente para ver os erros"
    fi
}

################################################################################
# Mensagem de sucesso
################################################################################

show_success_message() {
    local CURRENT_PATH=$(pwd)
    
    echo ""
    print_header "PROJETO CRIADO COM SUCESSO!"
    echo ""
    
    echo -e "${GREEN}📁 Projeto:${NC} ${NOME_PROJETO}"
    echo -e "${GREEN}📍 Localização:${NC} ${CURRENT_PATH}"
    
    if [ "$FLAG_NO_MD" = false ]; then
        echo -e "${GREEN}📄 Documentação:${NC} ${NOME_PROJETO}.md"
    fi
    
    echo ""
    echo -e "${CYAN}🔧 Configurações:${NC}"
    if [ "$FLAG_BRICKS" = true ]; then
        echo "   • Java ${BRICKS_JAVA_VERSION}"
    else
        echo "   • Java ${JAVA_VERSION}"
    fi
    echo "   • Estrutura: Flat (sem subprojetos)"
    echo "   • Packages: Não"
    echo "   • Classe principal: App.java"

    if [ "$FLAG_JUNIT" = true ]; then
        echo -e "   ${GREEN}✓${NC} JUnit ${JUNIT_VERSION}"
    fi

    if [ "$FLAG_BRICKS" = true ]; then
        echo -e "   ${GREEN}✓${NC} Bricks (UI declarativa + SQLite)"
        echo "     • Base de dados: ./data/database.db (criada automaticamente)"
        echo "     • Schema: DatabaseSchema.java"
        echo "     • Docs: https://github.com/fabiorodrigues0/bricks"
    fi

    if [ "$FLAG_JAVAFX" = true ] || [ "$FLAG_JAVAFX_FULL" = true ]; then
        local JAVAFX_MODULES="controls, fxml"
        if [ "$FLAG_JAVAFX_FULL" = true ]; then
            JAVAFX_MODULES="${JAVAFX_MODULES}, graphics, web, media"
        else
            if [ "$FLAG_JAVAFX_WEB" = true ]; then
                JAVAFX_MODULES="${JAVAFX_MODULES}, web"
            fi
            if [ "$FLAG_JAVAFX_MEDIA" = true ]; then
                JAVAFX_MODULES="${JAVAFX_MODULES}, media"
            fi
        fi
        echo -e "   ${GREEN}✓${NC} JavaFX ${JAVAFX_VERSION} (${JAVAFX_MODULES})"
    fi

    echo -e "   ${GREEN}✓${NC} Checkstyle ${CHECKSTYLE_VERSION} (Sun/Oracle)"
    if [ "$FLAG_BRICKS" = false ]; then
        echo -e "   ${GREEN}✓${NC} Spotless ${SPOTLESS_VERSION} (formatação automática)"
    fi
    
    echo ""
    echo -e "${YELLOW}📝 Próximos passos:${NC}"
    echo ""
    echo "   1. cd ${NOME_PROJETO}"
    echo "   2. zed .               # Abrir no Zed"
    echo "   3. ./gradlew run       # Executar"
    echo ""
    echo -e "${BLUE}💡 Comandos úteis:${NC}"
    echo ""
    echo "   ./gradlew build            # Compilar projeto"
    
    if [ "$FLAG_JUNIT" = true ]; then
        echo "   ./gradlew test             # Executar testes"
    fi
    
    echo "   ./gradlew spotlessApply    # Formatar código"
    echo "   ./gradlew checkstyleMain   # Verificar estilo"
    echo "   ./gradlew clean            # Limpar build"
    echo ""
    echo -e "${CYAN}🎓 Dica:${NC} Código é formatado automaticamente ao compilar!"
    echo ""
}

################################################################################
# MAIN
################################################################################

main() {
    # Parse argumentos
    parse_arguments "$@"
    
    # Validações
    validate_environment
    
    # Criar projeto
    create_project_structure
    
    # Configurar build.gradle
    configure_build_gradle
    
    # Criar ficheiros de configuração
    create_config_files
    
    # Criar ficheiro .md
    create_markdown_file
    
    # Ajustar .gitignore
    adjust_gitignore
    
    # Limpar testes se necessário
    cleanup_tests
    
    # Validar e build
    validate_build
    
    # Mensagem de sucesso
    show_success_message
}

# Executar
main "$@"
