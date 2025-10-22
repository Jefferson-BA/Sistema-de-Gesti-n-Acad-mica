package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.AdministradorDao;
import com.tecsup.semana_05.model.entities.Administrador;
import com.tecsup.semana_05.util.DBConn;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdministradorDaoPreparedStatement implements AdministradorDao {
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override
    public Administrador validar(String user, String password) {
        Administrador administrador = null;
        
        try (Connection con = DBConn.getConnection();
             PreparedStatement pst = con.prepareStatement(
                 "SELECT chrAdmCodigo, chrAdmLogin, chrAdmPassword, vchAdmNombres, vchAdmApellidos " +
                 "FROM administrador WHERE chrAdmLogin = ? AND chrAdmPassword = ?")) {
            
            pst.setString(1, user);
            pst.setString(2, password);
            rs = pst.executeQuery();
            
            if (rs.next()) {
                administrador = new Administrador();
                administrador.setCodigo(rs.getString("chrAdmCodigo"));
                administrador.setLogin(rs.getString("chrAdmLogin"));
                administrador.setPassword(rs.getString("chrAdmPassword"));
                administrador.setNombres(rs.getString("vchAdmNombres"));
                administrador.setApellidos(rs.getString("vchAdmApellidos"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("Error en la validación: " + e.getMessage());
        }
        
        return administrador;
    }
}
