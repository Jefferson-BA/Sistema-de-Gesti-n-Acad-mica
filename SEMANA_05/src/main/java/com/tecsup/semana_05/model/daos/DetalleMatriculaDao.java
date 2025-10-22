package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.DetalleMatricula;
import java.util.List;

public interface DetalleMatriculaDao extends EntidadDao<DetalleMatricula, String> {
    public List<DetalleMatricula> findByMatricula(String idMatricula);
    public List<DetalleMatricula> findByCurso(String idCurso);
    public List<DetalleMatricula> findByEstado(String estado);
}
