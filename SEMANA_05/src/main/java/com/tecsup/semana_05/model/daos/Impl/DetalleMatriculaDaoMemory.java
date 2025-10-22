package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.DetalleMatriculaDao;
import com.tecsup.semana_05.model.entities.DetalleMatricula;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class DetalleMatriculaDaoMemory implements DetalleMatriculaDao {
    private List<DetalleMatricula> detalles = new ArrayList<>();

    public DetalleMatriculaDaoMemory() {
        detalles.add(new DetalleMatricula("DM001", "M001", "C001", "matriculado", LocalDate.now()));
        detalles.add(new DetalleMatricula("DM002", "M001", "C002", "matriculado", LocalDate.now()));
        detalles.add(new DetalleMatricula("DM003", "M002", "C001", "matriculado", LocalDate.now()));
        detalles.add(new DetalleMatricula("DM004", "M003", "C001", "retirado", LocalDate.of(2024, 8, 1)));
    }

    @Override
    public void create(DetalleMatricula detalle) {
        detalles.add(detalle);
    }

    @Override
    public DetalleMatricula find(String id) {
        return detalles.stream()
                .filter(d -> d.getIdDetalle().equals(id))
                .findFirst()
                .orElse(null);
    }

    @Override
    public List<DetalleMatricula> findAll() {
        return new ArrayList<>(detalles);
    }

    @Override
    public void update(DetalleMatricula detalle) {
        DetalleMatricula existing = find(detalle.getIdDetalle());
        if (existing != null) {
            existing.setIdMatricula(detalle.getIdMatricula());
            existing.setIdCurso(detalle.getIdCurso());
            existing.setEstado(detalle.getEstado());
            existing.setFechaRegistro(detalle.getFechaRegistro());
        }
    }

    @Override
    public void delete(String id) {
        detalles.removeIf(d -> d.getIdDetalle().equals(id));
    }

    @Override
    public List<DetalleMatricula> findByMatricula(String idMatricula) {
        return detalles.stream()
                .filter(d -> d.getIdMatricula().equals(idMatricula))
                .collect(Collectors.toList());
    }

    @Override
    public List<DetalleMatricula> findByCurso(String idCurso) {
        return detalles.stream()
                .filter(d -> d.getIdCurso().equals(idCurso))
                .collect(Collectors.toList());
    }

    @Override
    public List<DetalleMatricula> findByEstado(String estado) {
        return detalles.stream()
                .filter(d -> d.getEstado().equals(estado))
                .collect(Collectors.toList());
    }
}
