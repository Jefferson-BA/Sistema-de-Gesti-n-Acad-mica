package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.SesionClase;
import java.util.List;

public interface SesionClaseDao extends EntidadDao<SesionClase, String> {
    public List<SesionClase> findByCurso(String idCurso);
    public List<SesionClase> findByPeriodo(String idPeriodo);
    public List<SesionClase> findByCursoAndPeriodo(String idCurso, String idPeriodo);
}
