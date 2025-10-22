package com.tecsup.semana_05.model.daos.Impl;

import com.tecsup.semana_05.model.daos.CursoDao;
import com.tecsup.semana_05.model.entities.Curso;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class CursoDaoMemory implements CursoDao {
    private static List<Curso> cursos = new ArrayList<>();
    
    static {
        // Datos de prueba en memoria
        cursos.add(new Curso("C01", "Matemáticas", 4));
        cursos.add(new Curso("C02", "Física", 3));
        cursos.add(new Curso("C03", "Química", 3));
        cursos.add(new Curso("C04", "Programación", 5));
        cursos.add(new Curso("C05", "Base de Datos", 4));
    }

    @Override
    public void create(Curso curso) {
        cursos.add(curso);
    }

    @Override
    public Curso find(String id) {
        return cursos.stream()
                .filter(curso -> curso.getCodigo().equals(id))
                .findFirst()
                .orElse(null);
    }

    @Override
    public List<Curso> findAll() {
        return new ArrayList<>(cursos);
    }

    @Override
    public void update(Curso curso) {
        for (int i = 0; i < cursos.size(); i++) {
            if (cursos.get(i).getCodigo().equals(curso.getCodigo())) {
                cursos.set(i, curso);
                break;
            }
        }
    }

    @Override
    public void delete(String id) {
        cursos.removeIf(curso -> curso.getCodigo().equals(id));
    }

    @Override
    public List<Curso> findByRangeCreditos(int min, int max) {
        return cursos.stream()
                .filter(curso -> curso.getCreditos() >= min && curso.getCreditos() <= max)
                .collect(Collectors.toList());
    }

    @Override
    public List<Curso> findByNombre(String nombre) {
        return cursos.stream()
                .filter(curso -> curso.getNombre().toLowerCase().contains(nombre.toLowerCase()))
                .collect(Collectors.toList());
    }
}
