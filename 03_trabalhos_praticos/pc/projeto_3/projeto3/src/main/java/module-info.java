module com.mycompany.projeto3 {
    requires javafx.controls;
    requires javafx.fxml;
    requires javafx.web;

    opens com.mycompany.projeto3 to javafx.fxml;
    exports com.mycompany.projeto3;
}
