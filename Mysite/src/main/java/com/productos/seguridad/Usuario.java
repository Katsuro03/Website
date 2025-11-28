package com.productos.seguridad;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.productos.datos.Conexion;

public class Usuario {

    int id;
    int perfil;
    int estadoCivil;
    String cedula;
    String nombre;
    String correo;
    String clave;

    public Usuario() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getPerfil() { return perfil; }
    public void setPerfil(int perfil) { this.perfil = perfil; }

    public int getEstado() { return estadoCivil; }
    public void setEstado(int estadoCivil) { this.estadoCivil = estadoCivil; }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }

    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }

    public boolean verificarUsuario(String nnombre, String nclave) {
        boolean respuesta = false;
        String sql = "SELECT * FROM tb_usuario WHERE correo_us=? AND clave_us=?";
        Conexion con = new Conexion();
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            ps = con.getConexion().prepareStatement(sql);
            ps.setString(1, nnombre);
            ps.setString(2, nclave);
            rs = ps.executeQuery();

            if (rs.next()) {
                respuesta = true;
                this.id = rs.getInt("id_us");
                this.nombre = rs.getString("nombre_us");
                this.perfil = rs.getInt("id_per");
                this.correo = rs.getString("correo_us");

                registrarUltimoAcceso(this.id);
            }
        } catch (Exception ex) {
            System.out.println("Error en verificarUsuario: " + ex.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                con.getConexion().close();
            } catch (Exception ex) {
                System.out.println("Error cerrando conexión: " + ex.getMessage());
            }
        }
        return respuesta;
    }

    public String ingresarCliente() { 
        String result = ""; 
        Conexion con = new Conexion(); 
        PreparedStatement pr = null; 
        String sql = "INSERT INTO tb_usuario (id_per, id_est, nombre_us, cedula_us, correo_us, clave_us) VALUES(?,?,?,?,?,?)"; 
        try { 
            pr = con.getConexion().prepareStatement(sql); 
            pr.setInt(1, 2); 
            pr.setInt(2, this.getEstado());    
            pr.setString(3, this.getNombre()); 
            pr.setString(4, this.getCedula()); 
            pr.setString(5, this.getCorreo()); 
            pr.setString(6, this.getClave()); 
            result = (pr.executeUpdate() == 1) ? "Inserción correcta" : "Error en inserción"; 
        } catch(Exception ex) { 
            result = "Error: " + ex.getMessage(); 
        } finally { 
            try { 
                if (pr != null) pr.close(); 
                con.getConexion().close(); 
            } catch(Exception ex) { 
                System.out.print(ex.getMessage()); 
            } 
        } 
        return result; 
    }
    public String eliminarUsuario(String id) {
        String msg = "";
        String sql = "DELETE FROM tb_usuario WHERE id_us = ?";
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            int filas = ps.executeUpdate();
            msg = (filas > 0) ? "Usuario eliminado correctamente" : "No se encontró el usuario";
            ps.close();
        } catch (Exception ex) {
            msg = "Error al eliminar usuario: " + ex.getMessage();
        } finally {
            try { con.getConexion().close(); } catch(Exception e) {}
        }
        return msg;
    }

    public String actualizarUsuario() {
        String result = "";
        Conexion con = new Conexion();
        PreparedStatement pr = null;
        String sql = "UPDATE tb_usuario SET id_per=?, id_est=?, nombre_us=?, cedula_us=?, correo_us=?, clave_us=? WHERE id_us=?";

        try {
            pr = con.getConexion().prepareStatement(sql);
            pr.setInt(1, this.getPerfil());
            pr.setInt(2, this.getEstado());
            pr.setString(3, this.getNombre());
            pr.setString(4, this.getCedula());
            pr.setString(5, this.getCorreo());
            pr.setString(6, this.getClave());
            pr.setInt(7, this.getId());
            result = (pr.executeUpdate() == 1) ? "Usuario actualizado correctamente ✅" : "No se pudo actualizar el usuario ❌";
        } catch (Exception ex) {
            result = "Error al actualizar: " + ex.getMessage();
        } finally {
            try {
                if (pr != null) pr.close();
                con.getConexion().close();
            } catch (Exception ex) {
                System.out.println(ex.getMessage());
            }
        }
        return result;
    }
    public void registrarUltimoAcceso(int idUsuario) {
        Conexion con = new Conexion();
        PreparedStatement ps = null;
        String sql = "UPDATE tb_usuario SET ultimo_acceso = CURRENT_TIMESTAMP WHERE id_us = ?";
        try {
            ps = con.getConexion().prepareStatement(sql);
            ps.setInt(1, idUsuario);
            ps.executeUpdate();
        } catch (Exception e) {
            System.out.println("Error al registrar último acceso: " + e.getMessage());
        } finally {
            try {
                if (ps != null) ps.close();
                con.getConexion().close();
            } catch (Exception e) {
                System.out.println("Error cerrando conexión: " + e.getMessage());
            }
        }
    }

    public String reporteUsuarios() {
        StringBuilder tabla = new StringBuilder();
        Conexion con = new Conexion();
        ResultSet rs = null;

        String sql = "SELECT us.id_us, us.nombre_us, us.cedula_us, us.correo_us, " +
                     "per.descripcion_per AS perfil, est.descripcion_est AS estado, " +
                     "COALESCE(TO_CHAR(us.ultimo_acceso, 'DD/MM/YYYY HH24:MI:SS'), 'Nunca') AS ultimo_acceso " +
                     "FROM tb_usuario us " +
                     "JOIN tb_perfil per ON us.id_per = per.id_per " +
                     "JOIN tb_estadocivil est ON us.id_est = est.id_est " +
                     "ORDER BY us.ultimo_acceso DESC NULLS LAST";

        try {
            rs = con.Consulta(sql);
            tabla.append("<div class='container mt-4'>")
                 .append("<h3 class='text-center mb-4'>Reporte de Usuarios</h3>")
                 .append("<table class='table table-striped table-hover table-bordered shadow-sm'>")
                 .append("<thead class='table-dark text-center'><tr>")
                 .append("<th>ID</th><th>Nombre</th><th>Cedula</th><th>Correo</th>")
                 .append("<th>Perfil</th><th>Estado</th><th>Último Acceso</th><th>Acciones</th>")
                 .append("</tr></thead><tbody>");

            boolean hayDatos = false;
            while (rs.next()) {
                hayDatos = true;
                tabla.append("<tr>")
                     .append("<td>").append(rs.getInt("id_us")).append("</td>")
                     .append("<td>").append(rs.getString("nombre_us")).append("</td>")
                     .append("<td>").append(rs.getString("cedula_us")).append("</td>")
                     .append("<td>").append(rs.getString("correo_us")).append("</td>")
                     .append("<td>").append(rs.getString("perfil")).append("</td>")
                     .append("<td>").append(rs.getString("estado")).append("</td>")
                     .append("<td>").append(rs.getString("ultimo_acceso")).append("</td>")
                     .append("<td class='text-center'>")
                     .append("<a href='actualizarUsuario.jsp?id=").append(rs.getInt("id_us"))
                     .append("' class='btn btn-outline-warning btn-sm me-1' title='Editar'><i class='bi bi-pencil-square'></i></a>")
                     .append("<a href='eliminarUsuario.jsp?id=").append(rs.getInt("id_us"))
                     .append("' class='btn btn-outline-danger btn-sm' title='Eliminar'><i class='bi bi-trash'></i></a>")
                     .append("</td></tr>");
            }

            if (!hayDatos) {
                tabla.append("<tr><td colspan='8' class='text-center'>No hay usuarios registrados</td></tr>");
            }

            tabla.append("</tbody></table></div>");
        } catch (Exception e) {
            tabla.setLength(0);
            tabla.append("<div class='alert alert-danger'>Error al generar reporte: ").append(e.getMessage()).append("</div>");
        } finally {
            try {
                if (rs != null) rs.close();
                con.getConexion().close();
            } catch (Exception ex) {
                System.out.println("Error cerrando conexión: " + ex.getMessage());
            }
        }
        return tabla.toString();
    }
    public Usuario obtenerUsuarioPorId(int idUs) {
        Conexion con = new Conexion();
        Usuario u = null;
        String sql = "SELECT * FROM tb_usuario WHERE id_us = ?";
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setInt(1, idUs);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                u = new Usuario();
                u.setId(rs.getInt("id_us"));
                u.setPerfil(rs.getInt("id_per"));
                u.setEstado(rs.getInt("id_est"));
                u.setNombre(rs.getString("nombre_us"));
                u.setCedula(rs.getString("cedula_us"));
                u.setCorreo(rs.getString("correo_us"));
                u.setClave(rs.getString("clave_us"));
            }
            rs.close();
            ps.close();
        } catch (Exception ex) {
            System.out.println("Error al obtener usuario: " + ex.getMessage());
        } finally {
            try { con.getConexion().close(); } catch(Exception e){}
        }
        return u;
    }

}
