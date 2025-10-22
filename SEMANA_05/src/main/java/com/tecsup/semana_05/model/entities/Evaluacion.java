package com.tecsup.semana_05.model.entities;

public class Evaluacion {
    private String idEvaluacion;
    private String idCurso;
    private String nombre;
    private double peso;
    private String descripcion;

    public Evaluacion() {
    }

    public Evaluacion(String idEvaluacion, String idCurso, String nombre, double peso, String descripcion) {
        this.idEvaluacion = idEvaluacion;
        this.idCurso = idCurso;
        this.nombre = nombre;
        this.peso = peso;
        this.descripcion = descripcion;
    }

    public String getIdEvaluacion() {
        return idEvaluacion;
    }

    public void setIdEvaluacion(String idEvaluacion) {
        this.idEvaluacion = idEvaluacion;
    }

    public String getIdCurso() {
        return idCurso;
    }

    public void setIdCurso(String idCurso) {
        this.idCurso = idCurso;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getPeso() {
        return peso;
    }

    public void setPeso(double peso) {
        this.peso = peso;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    @Override
    public String toString() {
        return "Evaluacion{" +
                "idEvaluacion='" + idEvaluacion + '\'' +
                ", idCurso='" + idCurso + '\'' +
                ", nombre='" + nombre + '\'' +
                ", peso=" + peso +
                ", descripcion='" + descripcion + '\'' +
                '}';
    }
}
