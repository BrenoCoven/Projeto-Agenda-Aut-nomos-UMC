/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 26/11/2025
 * Arquivo: AvaliacaoDAO
 */
package dao;

import model.Avaliacao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AvaliacaoDAO {
    
    /**
     * Salva uma nova avaliação
     */
    public void salvar(Avaliacao avaliacao) throws SQLException {
        String sql = "INSERT INTO Avaliacao (agendamento_id, cliente_id, servico_id, nota, comentario, data_avaliacao) VALUES (?, ?, ?, ?, ?, NOW())";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, avaliacao.getAgendamentoId());
            stmt.setInt(2, avaliacao.getClienteId());
            stmt.setInt(3, avaliacao.getServicoId());
            stmt.setInt(4, avaliacao.getNota());
            stmt.setString(5, avaliacao.getComentario());
            
            stmt.executeUpdate();
        }
    }
    
    /**
     * Verifica se já existe avaliação para um agendamento
     */
    public boolean existeAvaliacao(int agendamentoId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Avaliacao WHERE agendamento_id = ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, agendamentoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    /**
     * Busca avaliação por agendamento
     */
    public Avaliacao buscarPorAgendamento(int agendamentoId) throws SQLException {
        String sql = "SELECT id, agendamento_id, cliente_id, servico_id, nota, comentario, data_avaliacao FROM Avaliacao WHERE agendamento_id = ?";
        Avaliacao avaliacao = null;
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, agendamentoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    avaliacao = new Avaliacao();
                    avaliacao.setId(rs.getInt("id"));
                    avaliacao.setAgendamentoId(rs.getInt("agendamento_id"));
                    avaliacao.setClienteId(rs.getInt("cliente_id"));
                    avaliacao.setServicoId(rs.getInt("servico_id"));
                    avaliacao.setNota(rs.getInt("nota"));
                    avaliacao.setComentario(rs.getString("comentario"));
                    avaliacao.setDataAvaliacao(rs.getTimestamp("data_avaliacao"));
                }
            }
        }
        return avaliacao;
    }
    
    /**
     * Lista todas as avaliações de um serviço
     */
    public List<Avaliacao> listarPorServico(int servicoId) throws SQLException {
        List<Avaliacao> avaliacoes = new ArrayList<>();
        String sql = "SELECT id, agendamento_id, cliente_id, servico_id, nota, comentario, data_avaliacao FROM Avaliacao WHERE servico_id = ? ORDER BY data_avaliacao DESC";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, servicoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Avaliacao avaliacao = new Avaliacao();
                    avaliacao.setId(rs.getInt("id"));
                    avaliacao.setAgendamentoId(rs.getInt("agendamento_id"));
                    avaliacao.setClienteId(rs.getInt("cliente_id"));
                    avaliacao.setServicoId(rs.getInt("servico_id"));
                    avaliacao.setNota(rs.getInt("nota"));
                    avaliacao.setComentario(rs.getString("comentario"));
                    avaliacao.setDataAvaliacao(rs.getTimestamp("data_avaliacao"));
                    avaliacoes.add(avaliacao);
                }
            }
        }
        return avaliacoes;
    }
    
    /**
     * Calcula a média de avaliações de um serviço
     */
    public double calcularMediaAvaliacoes(int servicoId) throws SQLException {
        String sql = "SELECT AVG(nota) as media FROM Avaliacao WHERE servico_id = ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, servicoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    double media = rs.getDouble("media");
                    return rs.wasNull() ? 0.0 : media;
                }
            }
        }
        return 0.0;
    }
    
    /**
     * Conta o total de avaliações de um serviço
     */
    public int contarAvaliacoes(int servicoId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Avaliacao WHERE servico_id = ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, servicoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    /**
     * Lista todas as avaliações do sistema (para admin)
     */
    public List<Avaliacao> listarTodas() throws SQLException {
        List<Avaliacao> avaliacoes = new ArrayList<>();
        String sql = "SELECT id, agendamento_id, cliente_id, servico_id, nota, comentario, data_avaliacao " +
                     "FROM Avaliacao ORDER BY data_avaliacao DESC";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Avaliacao avaliacao = new Avaliacao();
                    avaliacao.setId(rs.getInt("id"));
                    avaliacao.setAgendamentoId(rs.getInt("agendamento_id"));
                    avaliacao.setClienteId(rs.getInt("cliente_id"));
                    avaliacao.setServicoId(rs.getInt("servico_id"));
                    avaliacao.setNota(rs.getInt("nota"));
                    avaliacao.setComentario(rs.getString("comentario"));
                    avaliacao.setDataAvaliacao(rs.getTimestamp("data_avaliacao"));
                    avaliacoes.add(avaliacao);
                }
            }
        }
        return avaliacoes;
    }
    
    /**
     * Calcula a média geral de todas as avaliações do sistema
     */
    public double calcularMediaGeral() throws SQLException {
        String sql = "SELECT AVG(nota) as media FROM Avaliacao";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    double media = rs.getDouble("media");
                    return rs.wasNull() ? 0.0 : media;
                }
            }
        }
        return 0.0;
    }
    
    /**
     * Conta o total de avaliações no sistema
     */
    public int contarTotalAvaliacoes() throws SQLException {
        String sql = "SELECT COUNT(*) FROM Avaliacao";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
}

