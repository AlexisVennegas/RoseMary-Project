package model;

import jakarta.persistence.ManyToOne;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
// tipo estándar en Java para columnas SQL de tipo DECIMAL(10,2) (evita errores de redondeo).
import java.math.BigDecimal;

@Entity
@Table(name = "flor")
public class Flor {
    @Id
    @Column(name = "id")
    private int id;

    // Columna "nombre" (VARCHAR(100) NOT NULL).
    @Column(name = "nombre")
    private String nombre;

    // Columna "descripcion" (VARCHAR(500), nullable en SQL).
    @Column(name = "descripcion")
    private String descripcion;

    // Columna "precio" (DECIMAL(10,2) NOT NULL). Usa BigDecimal para importes exactos.
    @Column(name = "precio")
    private BigDecimal precio;

    // Columna "stock" (INT NOT NULL DEFAULT 0).
    @Column(name = "stock")
    private int stock;

    // Columna "imagen" (VARCHAR(255), ruta o nombre de archivo de imagen).
    @Column(name = "imagen")
    private String imagen;

    // Relación N:1: muchas flores pueden pertenecer a una misma Categoria.
    // @JoinColumn indica que la clave foránea en "flor" es "id_categoria".
    @ManyToOne
    @JoinColumn(name = "id_categoria")
    private Categoria categoria;

    // CONSTRUCTOR CON PARAMETROS
    public Flor(int id, String nombre, String descripcion, BigDecimal precio, int stock, String imagen, Categoria categoria) {
        this.id = id;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.precio = precio;
        this.stock = stock;
        this.imagen = imagen;
        this.categoria = categoria;
    }

    // CONSTRUCTOR SIN PARAMETROS (obligatorio para que Hibernate instancie la entidad)
    public Flor() {
    }

    // GETTERS Y SETTERS

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public BigDecimal getPrecio() {
        return precio;
    }

    public void setPrecio(BigDecimal precio) {
        this.precio = precio;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public String getImagen() {
        return imagen;
    }

    public void setImagen(String imagen) {
        this.imagen = imagen;
    }

    public Categoria getCategoria() {
        return categoria;
    }

    public void setCategoria(Categoria categoria) {
        this.categoria = categoria;
    }

    // Representación en texto para depuración; imprimimos solo el id de categoría para evitar bucles.
    @Override
    public String toString() {
        return "Flor{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", descripcion='" + descripcion + '\'' +
                ", precio=" + precio +
                ", stock=" + stock +
                ", imagen='" + imagen + '\'' +
                ", categoriaId=" + (categoria != null ? categoria.getId() : null) +
                '}';
    }
}