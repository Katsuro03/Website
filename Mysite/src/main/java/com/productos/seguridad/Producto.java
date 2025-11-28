package com.productos.seguridad;

import com.productos.datos.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Producto {

    private int id;
    private String nombre;
    private double precio;
    private int stock;
    private String descripcion;
    private String imagen;
    private int estado;

    // Getters y setters
    // ----------------------------
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public double getPrecio() { return precio; }
    public void setPrecio(double precio) { this.precio = precio; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getImagen() { return imagen; }
    public void setImagen(String imagen) { this.imagen = imagen; }

    public int getEstado() { return estado; }
    public void setEstado(int estado) { this.estado = estado; }


    public String insertar() {
        Conexion con = new Conexion();
        String sql = "INSERT INTO tb_producto (nombre, precio, stock, descripcion, imagen, estado) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setDouble(2, precio);
            ps.setInt(3, stock);
            ps.setString(4, descripcion);
            ps.setString(5, imagen);
            ps.setInt(6, estado);
            ps.executeUpdate();
            return "Producto registrado correctamente";
        } catch (Exception e) {
            return "Error al registrar: " + e.getMessage();
        }
    }

    public ResultSet listar() {
        Conexion con = new Conexion();
        String sql = "SELECT * FROM tb_producto";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            return ps.executeQuery();
        } catch (Exception e) {
            return null;
        }
    }

    public Producto obtenerPorId(int id) {
        Conexion con = new Conexion();
        Producto p = null;
        String sql = "SELECT * FROM tb_producto WHERE id_prod = ?";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                p = new Producto();
                p.setId(rs.getInt("id_prod"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setImagen(rs.getString("imagen"));
                p.setEstado(rs.getInt("estado"));
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return p;
    }

    public String actualizar() {
        Conexion con = new Conexion();
        String sql = "UPDATE tb_producto SET nombre=?, precio=?, stock=?, descripcion=?, imagen=?, estado=? WHERE id_prod=?";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setDouble(2, precio);
            ps.setInt(3, stock);
            ps.setString(4, descripcion);
            ps.setString(5, imagen);
            ps.setInt(6, estado);
            ps.setInt(7, id);
            ps.executeUpdate();
            return "Producto actualizado";
        } catch (Exception e) {
            return "Error al actualizar: " + e.getMessage();
        }
    }

    public String eliminar(int id) {
        Conexion con = new Conexion();
        String sql = "DELETE FROM tb_producto WHERE id_prod=?";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            return "Producto eliminado";
        } catch (Exception e) {
            return "Error al eliminar: " + e.getMessage();
        }
    }
    public List<Producto> obtenerProductos() {
        List<Producto> lista = new ArrayList<>();

        try {
            String sql = "SELECT * FROM tb_producto WHERE estado = 1 ORDER BY id_prod";
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);

            while (rs.next()) {
                Producto p = new Producto();
                p.setId(rs.getInt("id_prod"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setImagen(rs.getString("imagen"));

                lista.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
}
