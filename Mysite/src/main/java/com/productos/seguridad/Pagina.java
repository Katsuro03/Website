package com.productos.seguridad;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import com.productos.datos.Conexion;

public class Pagina {

    private int id;
    private String nombre;
    private String path;
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getPath() { return path; }
    public void setPath(String path) { this.path = path; }
    
    public String mostrarMenu(Integer nperfil) {
        StringBuilder menu = new StringBuilder();
        String titulo;

        switch (nperfil) {
            case 1: titulo = "Administrador"; break;
            case 2: titulo = "Cliente"; break;
            case 3: titulo = "Vendedor"; break;
            default: titulo = "General"; break;
        }

        menu.append("<div class='dropdown'>")
            .append("<button class='btn btn-secondary dropdown-toggle' type='button' data-bs-toggle='dropdown' aria-expanded='false'>")
            .append("Menú ").append(titulo)
            .append("</button>")
            .append("<ul class='dropdown-menu'>");

        String sql = "SELECT pag.descripcion_pag, pag.path_pag " +
                     "FROM tb_pagina pag " +
                     "INNER JOIN tb_perfilpagina pper ON pag.id_pag = pper.id_pag " +
                     "WHERE pper.id_per = " + nperfil +
                     " ORDER BY pag.id_pag;";

        Conexion con = new Conexion();
        ResultSet rs = null;

        try {
            rs = con.Consulta(sql);
            boolean tienePaginas = false;

            while (rs.next()) {
                tienePaginas = true;
                String nombrePagina = rs.getString("descripcion_pag");
                String pathPagina = rs.getString("path_pag");

                menu.append("<li><a class='dropdown-item' href='")
                    .append(pathPagina)
                    .append("'>")
                    .append(nombrePagina)
                    .append("</a></li>");
            }

            if (!tienePaginas) {
                menu.append("<li><span class='dropdown-item text-muted'>No hay páginas asignadas</span></li>");
            }

            menu.append("</ul></div>");
            if (rs != null) rs.close();
        } catch (SQLException e) {
            menu.append("<p class='text-danger'>Error al generar menú: ")
                .append(e.getMessage()).append("</p>");
        }

        return menu.toString();
    }
}
