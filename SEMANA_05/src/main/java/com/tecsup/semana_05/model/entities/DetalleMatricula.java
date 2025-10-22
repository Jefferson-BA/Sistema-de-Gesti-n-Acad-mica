package com.tecsup.semana_05.model.entities;

import java.time.LocalDate;

public class DetalleMatricula {
    private String idDetalle;
    private String idMatricula;
    private String idCurso;
    private String estado;
    private LocalDate fechaRegistro;

    public DetalleMatricula() {
    }

    public DetalleMatricula(String idDetalle, String idMatricula, String idCurso, String estado, LocalDate fechaRegistro) {
        this.idDetalle = idDetalle;
        this.idMatricula = idMatricula;
        this.idCurso = idCurso;
        this.estado = estado;
        this.fechaRegistro = fechaRegistro;
    }

    public String getIdDetalle() {
        return idDetalle;
    }

    public void setIdDetalle(String idDetalle) {
        this.idDetalle = idDetalle;
    }

    public String getIdMatricula() {
        return idMatricula;
    }

    public void setIdMatricula(String idMatricula) {
        this.idMatricula = idMatricula;
    }

    public String getIdCurso() {
        return idCurso;
    }

    public void setIdCurso(String idCurso) {
        this.idCurso = idCurso;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDate getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDate fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    @Override
    public String toString() {
        return "DetalleMatricula{" +
                "idDetalle='" + idDetalle + '\'' +
                ", idMatricula='" + idMatricula + '\'' +
                ", idCurso='" + idCurso + '\'' +
                ", estado='" + estado + '\'' +
                ", fechaRegistro=" + fechaRegistro +
                '}';
    }
}
