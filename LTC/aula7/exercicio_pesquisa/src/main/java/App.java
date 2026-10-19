
import fabiorodrigues.bricks.components.AppLayout;
import fabiorodrigues.bricks.components.Sidebar;
import fabiorodrigues.bricks.components.SidebarItem;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.Component;
import fabiorodrigues.bricks.core.Effect;

/**
 * Ponto de entrada da aplicação Bricks. UI declarativa com estado reativo e
 * base de dados SQLite integrada.
 */
public class App extends BricksApplication {

    {
        setTitle("App");
        setInitialScene(new ExercicioUm(this));
        // setTheme(BricksTheme.dark()); // descomenta para dark mode
    }

    // ── Effects ───────────────────────────────────────────────────────────────
    // Cria o schema da base de dados no arranque
    private final Effect initDB = effect(
            () -> DatabaseSchema
                    .create()
    );

    // ── Layout ────────────────────────────────────────────────────────────────
    private final AppLayout layout = new AppLayout()
            .sidebar(
                    new Sidebar()
                            .item(new SidebarItem("Exercicio 1", () -> navigateTo(new ExercicioUm(this))))
                            .item(new SidebarItem("Exercicio 2", () -> navigateTo(new ExercicioDois(this))))
                            .item(new SidebarItem("Exercicio 4", () -> navigateTo(new ExercicioQuatro(this))))
                            .item(new SidebarItem("Exercicio 5", () -> navigateTo(new ExercicioCinco(this))))
                            .item(new SidebarItem("Exercicio 6", () -> navigateTo(new ExercicioSeis(this))))
                            .item(new SidebarItem("Exercicio 7", () -> navigateTo(new ExercicioSete(this))))
                            .item(new SidebarItem("Exercicio 8", () -> navigateTo(new ExercicioOito(this))))
            );

    // ── root() ────────────────────────────────────────────────────────────────
    @Override
    public Component root() {
        return layout
                .content(
                        currentScene() != null ? currentScene()
                                        .render() : new Text("A carregar...")
                );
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
