package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.AdministradorDao;
import com.tecsup.semana_05.model.daos.CursoDao;
import com.tecsup.semana_05.util.Tipo;

public class DaoFactory {

    public static AdministradorDao getAdministradorDao(Tipo tipo) {
        switch (tipo){
            case MEM:
                return new AdministradorDaoMemory();
            case PST:
                return new AdministradorDaoPreparedStatement();
            case CST:
                return new AdministradorDaoCallableStatement();
            default:
                return null;
        }
    }

    public static CursoDao getCursoDao(Tipo tipo) {
        switch (tipo){
            case MEM:
                return new CursoDaoMemory();
            case PST:
                return new CursoDaoPreparedStatement();
            case CST:
                return new CursoDaoCallableStatement();
            default:
                return null;
        }
    }
}
