/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: ServicoDAO
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import model.Servico;
import model.Usuario;

public class ServicoDAO {

    public void cadastrar(Servico servico) throws SQLException {
        String sql = "INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, servico.getTitulo());
            stmt.setString(2, servico.getDescricao());
            stmt.setBigDecimal(3, servico.getPreco());
            stmt.setString(4, servico.getCategoria());
            stmt.setTime(5, Time.valueOf(servico.getHorarioInicio()));
            stmt.setTime(6, Time.valueOf(servico.getHorarioFim()));
            stmt.setInt(7, servico.getDuracaoMinutos());
            stmt.setInt(8, servico.getAutonomoId()); 
            
            stmt.executeUpdate();
        }
    }
    public List<Servico> listarPorAutonomo(int autonomoId) throws SQLException {
        List<Servico> listaServicos = new ArrayList<>();
        String sql = "SELECT id, titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id FROM Servico WHERE autonomo_id = ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, autonomoId); 
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Servico s = new Servico();
                    s.setId(rs.getInt("id"));
                    s.setTitulo(rs.getString("titulo"));
                    s.setDescricao(rs.getString("descricao"));
                    s.setPreco(rs.getBigDecimal("preco"));
                    s.setCategoria(rs.getString("categoria"));
                    Time horarioInicio = rs.getTime("horario_inicio");
                    if (horarioInicio != null) {
                        s.setHorarioInicio(horarioInicio.toLocalTime());
                    }
                    Time horarioFim = rs.getTime("horario_fim");
                    if (horarioFim != null) {
                        s.setHorarioFim(horarioFim.toLocalTime());
                    }
                    s.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                    s.setAutonomoId(rs.getInt("autonomo_id"));
                    
                    listaServicos.add(s);
                }
            }
        }
        return listaServicos;
    }
    public List<Servico> listarTodos() throws SQLException {
        List<Servico> listaServicos = new ArrayList<>();
        // JOIN entre Servico e Usuario (onde Usuario.id é igual a Servico.autonomo_id)
        String sql = "SELECT s.id, s.titulo, s.descricao, s.preco, s.categoria, s.horario_inicio, s.horario_fim, s.duracao_minutos, u.nome AS autonomo_nome, u.id AS autonomo_id, u.foto_base64 "
                   + "FROM Servico s JOIN Usuario u ON s.autonomo_id = u.id";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Servico s = new Servico();
                s.setId(rs.getInt("id"));
                s.setTitulo(rs.getString("titulo"));
                s.setDescricao(rs.getString("descricao"));
                s.setPreco(rs.getBigDecimal("preco"));
                s.setCategoria(rs.getString("categoria"));
                Time horarioInicio = rs.getTime("horario_inicio");
                if (horarioInicio != null) {
                    s.setHorarioInicio(horarioInicio.toLocalTime());
                }
                Time horarioFim = rs.getTime("horario_fim");
                if (horarioFim != null) {
                    s.setHorarioFim(horarioFim.toLocalTime());
                }
                s.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                s.setAutonomoId(rs.getInt("autonomo_id"));
                
                // Cria o objeto Autônomo (Usuario) com nome e foto
                Usuario autonomo = new Usuario();
                autonomo.setId(rs.getInt("autonomo_id"));
                autonomo.setNome(rs.getString("autonomo_nome"));
                autonomo.setFotoUrl(rs.getString("foto_base64"));
                s.setAutonomo(autonomo);
                
                listaServicos.add(s);
            }
        }
        return listaServicos;
    }
    public Servico buscarPorId(int id) throws SQLException {
        String sql = "SELECT id, titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id FROM Servico WHERE id = ?";
        Servico s = null;
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id); 
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    s = new Servico();
                    s.setId(rs.getInt("id"));
                    s.setTitulo(rs.getString("titulo"));
                    s.setDescricao(rs.getString("descricao"));
                    s.setPreco(rs.getBigDecimal("preco"));
                    s.setCategoria(rs.getString("categoria"));
                    Time horarioInicio = rs.getTime("horario_inicio");
                    if (horarioInicio != null) {
                        s.setHorarioInicio(horarioInicio.toLocalTime());
                    }
                    Time horarioFim = rs.getTime("horario_fim");
                    if (horarioFim != null) {
                        s.setHorarioFim(horarioFim.toLocalTime());
                    }
                    s.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                    s.setAutonomoId(rs.getInt("autonomo_id"));
                }
            }
        }
        return s;
    }
    
    public void atualizar(Servico servico) throws SQLException {
        String sql = "UPDATE Servico SET titulo = ?, descricao = ?, preco = ?, categoria = ?, horario_inicio = ?, horario_fim = ?, duracao_minutos = ? WHERE id = ?";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, servico.getTitulo());
            stmt.setString(2, servico.getDescricao());
            stmt.setBigDecimal(3, servico.getPreco());
            stmt.setString(4, servico.getCategoria());
            stmt.setTime(5, Time.valueOf(servico.getHorarioInicio()));
            stmt.setTime(6, Time.valueOf(servico.getHorarioFim()));
            stmt.setInt(7, servico.getDuracaoMinutos());
            stmt.setInt(8, servico.getId());
            
            stmt.executeUpdate();
        }
    }
    
    public void excluir(int id) throws SQLException {
        String sql = "DELETE FROM Servico WHERE id = ?";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }
    
    /**
     * Busca serviços com filtros opcionais (categoria e termo de busca)
     */
    public List<Servico> buscarServicos(String categoria, String termoBusca) throws SQLException {
        List<Servico> listaServicos = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT s.id, s.titulo, s.descricao, s.preco, s.categoria, s.horario_inicio, s.horario_fim, s.duracao_minutos, u.nome AS autonomo_nome, u.id AS autonomo_id, u.foto_base64 "
            + "FROM Servico s JOIN Usuario u ON s.autonomo_id = u.id WHERE 1=1"
        );
        
        List<String> params = new ArrayList<>();
        
        if (categoria != null && !categoria.isEmpty() && !categoria.equals("Todas as Categorias")) {
            // Agora busca pela coluna categoria diretamente
            sql.append(" AND s.categoria = ?");
            params.add(categoria);
        }
        
        if (termoBusca != null && !termoBusca.isEmpty()) {
            sql.append(" AND (s.titulo LIKE ? OR s.descricao LIKE ? OR u.nome LIKE ?)");
            String buscaLike = "%" + termoBusca + "%";
            params.add(buscaLike);
            params.add(buscaLike);
            params.add(buscaLike);
        }
        
        sql.append(" ORDER BY s.titulo ASC");
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            
            int paramIndex = 1;
            for (String param : params) {
                stmt.setString(paramIndex++, param);
            }
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Servico s = new Servico();
                    s.setId(rs.getInt("id"));
                    s.setTitulo(rs.getString("titulo"));
                    s.setDescricao(rs.getString("descricao"));
                    s.setPreco(rs.getBigDecimal("preco"));
                    s.setCategoria(rs.getString("categoria"));
                    Time horarioInicio = rs.getTime("horario_inicio");
                    if (horarioInicio != null) {
                        s.setHorarioInicio(horarioInicio.toLocalTime());
                    }
                    Time horarioFim = rs.getTime("horario_fim");
                    if (horarioFim != null) {
                        s.setHorarioFim(horarioFim.toLocalTime());
                    }
                    s.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                    s.setAutonomoId(rs.getInt("autonomo_id"));
                    
                    Usuario autonomo = new Usuario();
                    autonomo.setId(rs.getInt("autonomo_id"));
                    autonomo.setNome(rs.getString("autonomo_nome"));
                    autonomo.setFotoUrl(rs.getString("foto_base64"));
                    s.setAutonomo(autonomo);
                    
                    listaServicos.add(s);
                }
            }
        }
        return listaServicos;
    }
}
