package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.AdministradorDao;
import com.tecsup.semana_05.model.entities.Administrador;
import java.util.ArrayList;
import java.util.List;

public class AdministradorDaoMemory implements AdministradorDao {
    private static List<Administrador> administradores = new ArrayList<>();
    
    static {
        // Datos de prueba en memoria
        Administrador admin1 = new Administrador();
        admin1.setCodigo("ADM01");
        admin1.setLogin("admin");
        admin1.setPassword("admin");
        admin1.setNombres("Juan");
        admin1.setApellidos("Pérez");
        administradores.add(admin1);
        
        Administrador admin2 = new Administrador();
        admin2.setCodigo("ADM02");
        admin2.setLogin("user");
        admin2.setPassword("user");
        admin2.setNombres("María");
        admin2.setApellidos("García");
        administradores.add(admin2);
    }

    @Override
    public Administrador validar(String user, String password) {
        for (Administrador admin : administradores) {
            if (admin.getLogin().equals(user) && admin.getPassword().equals(password)) {
                return admin;
            }
        }
        return null;
    }
}
