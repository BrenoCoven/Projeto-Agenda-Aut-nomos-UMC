/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: Servico (Model)
 */
package model;

import java.math.BigDecimal;
import java.time.LocalTime;

public class Servico {
    private int id;
    private String titulo;
    private String descricao;
    private BigDecimal preco;
    private String categoria;
    private LocalTime horarioInicio;
    private LocalTime horarioFim;
    private int duracaoMinutos;
    private int autonomoId;
    private Usuario autonomo; // Para carregar o objeto Autônomo

    public Servico() {
    }
    
    // Getters e Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }

    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }

    public BigDecimal getPreco() { return preco; }
    public void setPreco(BigDecimal preco) { this.preco = preco; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public LocalTime getHorarioInicio() { return horarioInicio; }
    public void setHorarioInicio(LocalTime horarioInicio) { this.horarioInicio = horarioInicio; }

    public LocalTime getHorarioFim() { return horarioFim; }
    public void setHorarioFim(LocalTime horarioFim) { this.horarioFim = horarioFim; }

    public int getDuracaoMinutos() { return duracaoMinutos; }
    public void setDuracaoMinutos(int duracaoMinutos) { this.duracaoMinutos = duracaoMinutos; }

    public int getAutonomoId() { return autonomoId; }
    public void setAutonomoId(int autonomoId) { this.autonomoId = autonomoId; }

    public Usuario getAutonomo() { return autonomo; }
    public void setAutonomo(Usuario autonomo) { this.autonomo = autonomo; }
}