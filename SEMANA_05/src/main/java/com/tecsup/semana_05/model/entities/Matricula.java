package com.tecsup.semana_05.model.entities;

import java.time.LocalDate;

public class Matricula {
    private String idMatricula;
    private String idAlumno;
    private String idPeriodo;
    private LocalDate fechaMatricula;
    private String estado;

    public Matricula() {
    }

    public Matricula(String idMatricula, String idAlumno, String idPeriodo, LocalDate fechaMatricula, String estado) {
        this.idMatricula = idMatricula;
        this.idAlumno = idAlumno;
        this.idPeriodo = idPeriodo;
        this.fechaMatricula = fechaMatricula;
        this.estado = estado;
    }

    public String getIdMatricula() {
        return idMatricula;
    }

    public void setIdMatricula(String idMatricula) {
        this.idMatricula = idMatricula;
    }

    public String getIdAlumno() {
        return idAlumno;
    }

    public void setIdAlumno(String idAlumno) {
        this.idAlumno = idAlumno;
    }

    public String getIdPeriodo() {
        return idPeriodo;
    }

    public void setIdPeriodo(String idPeriodo) {
        this.idPeriodo = idPeriodo;
    }

    public LocalDate getFechaMatricula() {
        return fechaMatricula;
    }

    public void setFechaMatricula(LocalDate fechaMatricula) {
        this.fechaMatricula = fechaMatricula;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    @Override
    public String toString() {
        return "Matricula{" +
                "idMatricula='" + idMatricula + '\'' +
                ", idAlumno='" + idAlumno + '\'' +
                ", idPeriodo='" + idPeriodo + '\'' +
                ", fechaMatricula=" + fechaMatricula +
                ", estado='" + estado + '\'' +
                '}';
    }
}
