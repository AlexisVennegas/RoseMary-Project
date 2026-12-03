package model;

import jakarta.persistence.Entity;
import jakarta.persistence.PrimaryKeyJoinColumn;
import jakarta.persistence.Table;

@Entity
@Table(name = "administrador")
@PrimaryKeyJoinColumn(name = "id_usuario")
public class Administrador extends Usuario {

    public Administrador() {
        super();
    }

    public Administrador(String nombre, String email, String passwordHash, String rol) {
        super(nombre, email, passwordHash, rol);
    }
}