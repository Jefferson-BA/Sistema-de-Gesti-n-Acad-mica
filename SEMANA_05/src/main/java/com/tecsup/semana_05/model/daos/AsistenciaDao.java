package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.Asistencia;
import java.util.List;

public interface AsistenciaDao extends EntidadDao<Asistencia, String> {
    public List<Asistencia> findBySesion(String idSesion);
    public List<Asistencia> findByDetalle(String idDetalle);
    public List<Asistencia> findByEstado(String estado);
    public int contarFaltas(String idDetalle);
    public int contarAsistencias(String idDetalle);
}
