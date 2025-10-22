package com.tecsup.semana_05.model.entities;

import java.time.LocalDateTime;

public class SesionClase {
    private String idSesion;
    private String idCurso;
    private String idPeriodo;
    private LocalDateTime fecha;
    private String tema;
    private String descripcion;

    public SesionClase() {
    }

    public SesionClase(String idSesion, String idCurso, String idPeriodo, LocalDateTime fecha, String tema, String descripcion) {
        this.idSesion = idSesion;
        this.idCurso = idCurso;
        this.idPeriodo = idPeriodo;
        this.fecha = fecha;
        this.tema = tema;
        this.descripcion = descripcion;
    }

    public String getIdSesion() {
        return idSesion;
    }

    public void setIdSesion(String idSesion) {
        this.idSesion = idSesion;
    }

    public String getIdCurso() {
        return idCurso;
    }

    public void setIdCurso(String idCurso) {
        this.idCurso = idCurso;
    }

    public String getIdPeriodo() {
        return idPeriodo;
    }

    public void setIdPeriodo(String idPeriodo) {
        this.idPeriodo = idPeriodo;
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public void setFecha(LocalDateTime fecha) {
        this.fecha = fecha;
    }

    public String getTema() {
        return tema;
    }

    public void setTema(String tema) {
        this.tema = tema;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    @Override
    public String toString() {
        return "SesionClase{" +
                "idSesion='" + idSesion + '\'' +
                ", idCurso='" + idCurso + '\'' +
                ", idPeriodo='" + idPeriodo + '\'' +
                ", fecha=" + fecha +
                ", tema='" + tema + '\'' +
                ", descripcion='" + descripcion + '\'' +
                '}';
    }
}
