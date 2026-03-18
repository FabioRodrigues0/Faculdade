module com.mycompany.pautaalunos {
    requires javafx.controls;
    requires javafx.fxml;
    requires javafx.base;

    opens com.mycompany.pautaalunos to javafx.fxml;
    // estava a dar erro do javafx nao conseguir aceder aos controllers e models AI sugerir adicionar aqui
    opens com.mycompany.pautaalunos.Controllers to javafx.fxml;
    opens com.mycompany.pautaalunos.Models to javafx.base, javafx.fxml;
    exports com.mycompany.pautaalunos;
}
