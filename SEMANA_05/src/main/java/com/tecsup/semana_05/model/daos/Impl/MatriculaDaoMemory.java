package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.MatriculaDao;
import com.tecsup.semana_05.model.entities.Matricula;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class MatriculaDaoMemory implements MatriculaDao {
    private List<Matricula> matriculas = new ArrayList<>();

    public MatriculaDaoMemory() {
        matriculas.add(new Matricula("M001", "A001", "P2025-1", LocalDate.now(), "activo"));
        matriculas.add(new Matricula("M002", "A002", "P2025-1", LocalDate.now(), "activo"));
        matriculas.add(new Matricula("M003", "A001", "P2024-2", LocalDate.of(2024, 8, 1), "finalizado"));
    }

    @Override
    public void create(Matricula matricula) {
        matriculas.add(matricula);
    }

    @Override
    public Matricula find(String id) {
        return matriculas.stream()
                .filter(m -> m.getIdMatricula().equals(id))
                .findFirst()
                .orElse(null);
    }

    @Override
    public List<Matricula> findAll() {
        return new ArrayList<>(matriculas);
    }

    @Override
    public void update(Matricula matricula) {
        Matricula existing = find(matricula.getIdMatricula());
        if (existing != null) {
            existing.setIdAlumno(matricula.getIdAlumno());
            existing.setIdPeriodo(matricula.getIdPeriodo());
            existing.setFechaMatricula(matricula.getFechaMatricula());
            existing.setEstado(matricula.getEstado());
        }
    }

    @Override
    public void delete(String id) {
        matriculas.removeIf(m -> m.getIdMatricula().equals(id));
    }

    @Override
    public List<Matricula> findByAlumno(String idAlumno) {
        return matriculas.stream()
                .filter(m -> m.getIdAlumno().equals(idAlumno))
                .collect(Collectors.toList());
    }

    @Override
    public List<Matricula> findByPeriodo(String idPeriodo) {
        return matriculas.stream()
                .filter(m -> m.getIdPeriodo().equals(idPeriodo))
                .collect(Collectors.toList());
    }

    @Override
    public List<Matricula> findByEstado(String estado) {
        return matriculas.stream()
                .filter(m -> m.getEstado().equals(estado))
                .collect(Collectors.toList());
    }
}
