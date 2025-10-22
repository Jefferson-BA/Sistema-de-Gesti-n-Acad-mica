package com.tecsup.semana_05.model.daos;

import com.tecsup.semana_05.model.entities.Nota;
import java.util.List;

public interface NotaDao extends EntidadDao<Nota, String> {
    public List<Nota> findByDetalle(String idDetalle);
    public List<Nota> findByEvaluacion(String idEvaluacion);
    public double calcularPromedio(String idDetalle);
}
