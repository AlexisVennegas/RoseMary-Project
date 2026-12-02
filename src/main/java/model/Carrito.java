package model;


import jakarta.persistence.*;

@Entity
@Table(name="carrito")
public class Carrito {

    @Id
    @Column(name="id_carrito")
    private int id_carrito;


    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_usuario", nullable = false)
    private Cliente cliente;

    public Carrito(int id_carrito, int id_usuario) {
        this.id_carrito = id_carrito;
    }

    public Carrito(){};

    public int getId_carrito() {
        return id_carrito;
    }

    public void setId_carrito(int id_carrito) {
        this.id_carrito = id_carrito;
    }

    @Override
    public String toString() {
        return "Carrito{" +
                "id_carrito=" + id_carrito +
                ", cliente=" + cliente +
                '}';
    }
}
