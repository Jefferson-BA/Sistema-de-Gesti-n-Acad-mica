package com.tecsup.semana_05.model.entities;

import java.time.LocalDate;

public class Nota {
    private String idNota;
    private String idDetalle;
    private String idEvaluacion;
    private double nota;
    private LocalDate fechaRegistro;
    private String observaciones;

    public Nota() {
    }

    public Nota(String idNota, String idDetalle, String idEvaluacion, double nota, LocalDate fechaRegistro, String observaciones) {
        this.idNota = idNota;
        this.idDetalle = idDetalle;
        this.idEvaluacion = idEvaluacion;
        this.nota = nota;
        this.fechaRegistro = fechaRegistro;
        this.observaciones = observaciones;
    }

    public String getIdNota() {
        return idNota;
    }

    public void setIdNota(String idNota) {
        this.idNota = idNota;
    }

    public String getIdDetalle() {
        return idDetalle;
    }

    public void setIdDetalle(String idDetalle) {
        this.idDetalle = idDetalle;
    }

    public String getIdEvaluacion() {
        return idEvaluacion;
    }

    public void setIdEvaluacion(String idEvaluacion) {
        this.idEvaluacion = idEvaluacion;
    }

    public double getNota() {
        return nota;
    }

    public void setNota(double nota) {
        this.nota = nota;
    }

    public LocalDate getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDate fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    @Override
    public String toString() {
        return "Nota{" +
                "idNota='" + idNota + '\'' +
                ", idDetalle='" + idDetalle + '\'' +
                ", idEvaluacion='" + idEvaluacion + '\'' +
                ", nota=" + nota +
                ", fechaRegistro=" + fechaRegistro +
                ", observaciones='" + observaciones + '\'' +
                '}';
    }
}
