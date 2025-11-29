/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: Usuario (Model)
 */
package model;

import java.sql.Timestamp;

public class Usuario {
    private int id;
    private String nome;
    private String email;
    private String senha;
    private String tipo; // ADM, AUTONOMO, CLIENTE
    private String endereco;
    private String fotoUrl;
    private Timestamp dataCadastro;

    // Construtor vazio (obrigatório para alguns frameworks)
    public Usuario() {
    }
    
    // Construtor com campos obrigatórios
    public Usuario(String nome, String email, String senha, String tipo) {
        this.nome = nome;
        this.email = email;
        this.senha = senha;
        this.tipo = tipo;
    }

    // Getters e Setters (Clique com o botão direito -> Insert Code -> Getter and Setter)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getSenha() { return senha; }
    public void setSenha(String senha) { this.senha = senha; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public String getEndereco() { return endereco; }
    public void setEndereco(String endereco) { this.endereco = endereco; }

    public String getFotoUrl() { return fotoUrl; }
    public void setFotoUrl(String fotoUrl) { this.fotoUrl = fotoUrl; }
    
    public Timestamp getDataCadastro() { return dataCadastro; }
    public void setDataCadastro(Timestamp dataCadastro) { this.dataCadastro = dataCadastro; }
    
    // Método auxiliar
    public boolean isAdm() {
        return "ADM".equals(this.tipo);
    }
    public boolean isAutonomo() {
        return "AUTONOMO".equals(this.tipo);
    }
    public boolean isCliente() {
        return "CLIENTE".equals(this.tipo);
    }
}