package model;


import jakarta.persistence.DiscriminatorValue;
import jakarta.persistence.Entity;
import jakarta.persistence.PrimaryKeyJoinColumn;
import jakarta.persistence.Table;

@Entity
@Table(name = "cliente")
@PrimaryKeyJoinColumn(name = "id_usuario")
public class Cliente extends Usuario {

    public Cliente() {
        super();
    }

    public Cliente(String nombre, String email, String passwordHash, String rol) {
        super(nombre, email, passwordHash, rol);
    }
}