module com.mycompany.pautaalunos {
    requires javafx.controls;
    requires javafx.fxml;

    opens com.mycompany.pautaalunos to javafx.fxml;
    exports com.mycompany.pautaalunos;
}
