import fabiorodrigues.bricks.components.Column;
import fabiorodrigues.bricks.components.Text;
import fabiorodrigues.bricks.core.BricksApplication;
import fabiorodrigues.bricks.core.BricksScene;
import fabiorodrigues.bricks.core.Component;

public class ExercicioCinco extends BricksScene {
    private final BricksApplication app;

    ExercicioCinco(BricksApplication app) {
        super(app);
        this.app = app;
    }

    @Override
    public Component render() {
        return new Column()
            .children(new Text("Exercicio 5"));
    }
}
