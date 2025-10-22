package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.PeriodoAcademico;
import java.util.List;

public interface PeriodoAcademicoDao extends EntidadDao<PeriodoAcademico, String> {
    public List<PeriodoAcademico> findByEstado(String estado);
    public PeriodoAcademico findActivo();
}
