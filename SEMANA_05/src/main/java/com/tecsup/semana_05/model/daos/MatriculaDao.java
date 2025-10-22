package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.Matricula;
import java.util.List;

public interface MatriculaDao extends EntidadDao<Matricula, String> {
    public List<Matricula> findByAlumno(String idAlumno);
    public List<Matricula> findByPeriodo(String idPeriodo);
    public List<Matricula> findByEstado(String estado);
}
