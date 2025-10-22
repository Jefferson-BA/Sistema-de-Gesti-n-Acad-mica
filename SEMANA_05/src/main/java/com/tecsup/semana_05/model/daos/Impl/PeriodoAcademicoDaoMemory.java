package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.PeriodoAcademicoDao;
import com.tecsup.semana_05.model.entities.PeriodoAcademico;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class PeriodoAcademicoDaoMemory implements PeriodoAcademicoDao {
    private List<PeriodoAcademico> periodos = new ArrayList<>();

    public PeriodoAcademicoDaoMemory() {
        periodos.add(new PeriodoAcademico("P2025-1", "2025-I", LocalDate.of(2025, 3, 1), LocalDate.of(2025, 7, 31), "activo"));
        periodos.add(new PeriodoAcademico("P2024-2", "2024-II", LocalDate.of(2024, 8, 1), LocalDate.of(2024, 12, 31), "finalizado"));
        periodos.add(new PeriodoAcademico("P2025-2", "2025-II", LocalDate.of(2025, 8, 1), LocalDate.of(2025, 12, 31), "planificado"));
    }

    @Override
    public void create(PeriodoAcademico periodo) {
        periodos.add(periodo);
    }

    @Override
    public PeriodoAcademico find(String id) {
        return periodos.stream()
                .filter(p -> p.getIdPeriodo().equals(id))
                .findFirst()
                .orElse(null);
    }

    @Override
    public List<PeriodoAcademico> findAll() {
        return new ArrayList<>(periodos);
    }

    @Override
    public void update(PeriodoAcademico periodo) {
        PeriodoAcademico existing = find(periodo.getIdPeriodo());
        if (existing != null) {
            existing.setNombrePeriodo(periodo.getNombrePeriodo());
            existing.setFechaInicio(periodo.getFechaInicio());
            existing.setFechaFin(periodo.getFechaFin());
            existing.setEstado(periodo.getEstado());
        }
    }

    @Override
    public void delete(String id) {
        periodos.removeIf(p -> p.getIdPeriodo().equals(id));
    }

    @Override
    public List<PeriodoAcademico> findByEstado(String estado) {
        return periodos.stream()
                .filter(p -> p.getEstado().equals(estado))
                .collect(Collectors.toList());
    }

    @Override
    public PeriodoAcademico findActivo() {
        return periodos.stream()
                .filter(p -> "activo".equals(p.getEstado()))
                .findFirst()
                .orElse(null);
    }
}
