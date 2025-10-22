package com.tecsup.semana_05.model.entities;

import java.time.LocalDateTime;

public class Asistencia {
    private String idAsistencia;
    private String idSesion;
    private String idDetalle;
    private String estado;
    private LocalDateTime fechaRegistro;
    private String observaciones;

    public Asistencia() {
    }

    public Asistencia(String idAsistencia, String idSesion, String idDetalle, String estado, LocalDateTime fechaRegistro, String observaciones) {
        this.idAsistencia = idAsistencia;
        this.idSesion = idSesion;
        this.idDetalle = idDetalle;
        this.estado = estado;
        this.fechaRegistro = fechaRegistro;
        this.observaciones = observaciones;
    }

    public String getIdAsistencia() {
        return idAsistencia;
    }

    public void setIdAsistencia(String idAsistencia) {
        this.idAsistencia = idAsistencia;
    }

    public String getIdSesion() {
        return idSesion;
    }

    public void setIdSesion(String idSesion) {
        this.idSesion = idSesion;
    }

    public String getIdDetalle() {
        return idDetalle;
    }

    public void setIdDetalle(String idDetalle) {
        this.idDetalle = idDetalle;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDateTime fechaRegistro) {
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
        return "Asistencia{" +
                "idAsistencia='" + idAsistencia + '\'' +
                ", idSesion='" + idSesion + '\'' +
                ", idDetalle='" + idDetalle + '\'' +
                ", estado='" + estado + '\'' +
                ", fechaRegistro=" + fechaRegistro +
                ", observaciones='" + observaciones + '\'' +
                '}';
    }
}
