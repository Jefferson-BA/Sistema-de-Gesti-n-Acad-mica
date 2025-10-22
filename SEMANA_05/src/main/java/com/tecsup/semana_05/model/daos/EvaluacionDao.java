package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.Evaluacion;
import java.util.List;

public interface EvaluacionDao extends EntidadDao<Evaluacion, String> {
    public List<Evaluacion> findByCurso(String idCurso);
}
