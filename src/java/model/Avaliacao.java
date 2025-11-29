/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 26/11/2025
 * Arquivo: Avaliacao (Model)
 */
package model;

import java.sql.Timestamp;

public class Avaliacao {
    private int id;
    private int agendamentoId;
    private int clienteId;
    private int servicoId;
    private int nota; // 1 a 5 estrelas
    private String comentario;
    private Timestamp dataAvaliacao;
    
    // Objetos de relacionamento
    private Usuario cliente;
    private Servico servico;
    private Agendamento agendamento;
    
    // Construtor vazio
    public Avaliacao() {
    }
    
    // Construtor com campos principais
    public Avaliacao(int agendamentoId, int clienteId, int servicoId, int nota) {
        this.agendamentoId = agendamentoId;
        this.clienteId = clienteId;
        this.servicoId = servicoId;
        this.nota = nota;
    }
    
    // Getters e Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getAgendamentoId() {
        return agendamentoId;
    }
    
    public void setAgendamentoId(int agendamentoId) {
        this.agendamentoId = agendamentoId;
    }
    
    public int getClienteId() {
        return clienteId;
    }
    
    public void setClienteId(int clienteId) {
        this.clienteId = clienteId;
    }
    
    public int getServicoId() {
        return servicoId;
    }
    
    public void setServicoId(int servicoId) {
        this.servicoId = servicoId;
    }
    
    public int getNota() {
        return nota;
    }
    
    public void setNota(int nota) {
        this.nota = nota;
    }
    
    public String getComentario() {
        return comentario;
    }
    
    public void setComentario(String comentario) {
        this.comentario = comentario;
    }
    
    public Timestamp getDataAvaliacao() {
        return dataAvaliacao;
    }
    
    public void setDataAvaliacao(Timestamp dataAvaliacao) {
        this.dataAvaliacao = dataAvaliacao;
    }
    
    public Usuario getCliente() {
        return cliente;
    }
    
    public void setCliente(Usuario cliente) {
        this.cliente = cliente;
    }
    
    public Servico getServico() {
        return servico;
    }
    
    public void setServico(Servico servico) {
        this.servico = servico;
    }
    
    public Agendamento getAgendamento() {
        return agendamento;
    }
    
    public void setAgendamento(Agendamento agendamento) {
        this.agendamento = agendamento;
    }
}

