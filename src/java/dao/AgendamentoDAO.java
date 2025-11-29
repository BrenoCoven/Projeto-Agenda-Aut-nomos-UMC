/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: AgendamentoDAO
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import model.Agendamento;
import model.Servico;
import model.Usuario;

public class AgendamentoDAO {

    /**
     * Salva um novo agendamento no banco de dados.
     */
    public void agendar(Agendamento agendamento) throws SQLException {
        // SQL para inserção. O status inicial será "PENDENTE"
        String sql = "INSERT INTO Agendamento (cliente_id, servico_id, data_hora, status) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            // 1. Preencher os IDs (Cliente e Serviço)
            stmt.setInt(1, agendamento.getClienteId());
            stmt.setInt(2, agendamento.getServicoId());
            
            // 2. Converter LocalDateTime para Timestamp para o MySQL
            Timestamp dataHoraSql = Timestamp.valueOf(agendamento.getDataHora());
            stmt.setTimestamp(3, dataHoraSql);
            
            // 3. Status inicial
            stmt.setString(4, "PENDENTE"); 
            
            // 4. Executar a inserção
            stmt.executeUpdate();
            
        } catch (SQLException e) {
            System.err.println("Erro ao agendar o serviço: " + e.getMessage());
            throw e; 
        }
    }
    /**
     * Cancela automaticamente agendamentos pendentes que já passaram da data/hora.
     * @return Número de agendamentos cancelados
     */
    public int cancelarPendentesExpirados() throws SQLException {
        String sql = "UPDATE Agendamento SET status = 'CANCELADO' " +
                     "WHERE status = 'PENDENTE' AND data_hora < NOW()";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            return stmt.executeUpdate();
        }
    }
    
    public void atualizarStatus(int agendamentoId, String novoStatus) throws SQLException {
        String sql = "UPDATE Agendamento SET status = ? WHERE id = ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, novoStatus);
            stmt.setInt(2, agendamentoId);
            
            stmt.executeUpdate();
        }
    }
    public List<Agendamento> listarPorCliente(int clienteId) throws SQLException {
        // Necessário para usar a lista. Certifique-se de que o import está no topo do arquivo: import java.util.ArrayList;
        List<Agendamento> listaAgendamentos = new ArrayList<>();
        
        // Faz JOIN para trazer o NOME do Autônomo (Prestador) e o NOME do Serviço
        String sql = "SELECT a.id, a.data_hora, a.status, "
                   + "s.titulo AS servico_titulo, u.nome AS autonomo_nome "
                   + "FROM Agendamento a "
                   + "JOIN Servico s ON a.servico_id = s.id "
                   + "JOIN Usuario u ON s.autonomo_id = u.id "
                   + "WHERE a.cliente_id = ? ORDER BY a.data_hora DESC";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, clienteId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Agendamento a = new Agendamento();
                    a.setId(rs.getInt("id"));
                    // Necessário para converter o tipo de dado SQL
                    a.setDataHora(rs.getTimestamp("data_hora").toLocalDateTime()); 
                    a.setStatus(rs.getString("status"));
                    
                    // Popula o objeto Servico e Usuario para exibição
                    Servico servico = new Servico();
                    servico.setTitulo(rs.getString("servico_titulo"));
                    
                    Usuario autonomo = new Usuario();
                    autonomo.setNome(rs.getString("autonomo_nome"));
                    
                    servico.setAutonomo(autonomo);
                    a.setServico(servico);
                    
                    listaAgendamentos.add(a);
                }
            }
        }
        return listaAgendamentos;
    }

    /**
     * Lista todos os agendamentos que um Autônomo deve atender.
     */
    public List<Agendamento> listarPorAutonomo(int autonomoId) throws SQLException {
        // Necessário para usar a lista. Certifique-se de que o import está no topo do arquivo: import java.util.ArrayList;
        List<Agendamento> listaAgendamentos = new ArrayList<>();
        
        // Faz JOIN para trazer o NOME do Cliente e o NOME do Serviço
        String sql = "SELECT a.id, a.data_hora, a.status, "
                   + "s.titulo AS servico_titulo, c.nome AS cliente_nome "
                   + "FROM Agendamento a "
                   + "JOIN Servico s ON a.servico_id = s.id "
                   + "JOIN Usuario c ON a.cliente_id = c.id " // Cliente (c)
                   + "WHERE s.autonomo_id = ? ORDER BY a.data_hora ASC"; // Filtra pelo ID do Autônomo do Serviço
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, autonomoId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Agendamento a = new Agendamento();
                    a.setId(rs.getInt("id"));
                    a.setDataHora(rs.getTimestamp("data_hora").toLocalDateTime());
                    a.setStatus(rs.getString("status"));
                    
                    // Popula o objeto Servico e Usuario para exibição
                    Servico servico = new Servico();
                    servico.setTitulo(rs.getString("servico_titulo"));
                    
                    Usuario cliente = new Usuario();
                    cliente.setNome(rs.getString("cliente_nome"));
                    
                    a.setServico(servico);
                    a.setCliente(cliente); // Define quem agendou
                    
                    listaAgendamentos.add(a);
                }
            }
        }
        return listaAgendamentos;
    }
    
    /**
     * Lista TODOS os agendamentos do sistema (para Admin).
     */
    public List<Agendamento> listarTodos() throws SQLException {
        List<Agendamento> listaAgendamentos = new ArrayList<>();
        
        String sql = "SELECT a.id, a.data_hora, a.status, "
                   + "c.nome AS cliente_nome, "
                   + "s.titulo AS servico_titulo, "
                   + "u.nome AS autonomo_nome "
                   + "FROM Agendamento a "
                   + "JOIN Usuario c ON a.cliente_id = c.id "
                   + "JOIN Servico s ON a.servico_id = s.id "
                   + "JOIN Usuario u ON s.autonomo_id = u.id "
                   + "ORDER BY a.data_hora DESC";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Agendamento a = new Agendamento();
                a.setId(rs.getInt("id"));
                a.setDataHora(rs.getTimestamp("data_hora").toLocalDateTime());
                a.setStatus(rs.getString("status"));
                
                // Cliente
                Usuario cliente = new Usuario();
                cliente.setNome(rs.getString("cliente_nome"));
                a.setCliente(cliente);
                
                // Serviço com Autônomo
                Servico servico = new Servico();
                servico.setTitulo(rs.getString("servico_titulo"));
                
                Usuario autonomo = new Usuario();
                autonomo.setNome(rs.getString("autonomo_nome"));
                servico.setAutonomo(autonomo);
                
                a.setServico(servico);
                listaAgendamentos.add(a);
            }
        }
        return listaAgendamentos;
    }
    
    public void excluir(int id) throws SQLException {
        String sql = "DELETE FROM Agendamento WHERE id = ?";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }
    
    public Agendamento buscarPorId(int id) throws SQLException {
        String sql = "SELECT a.id, a.cliente_id, a.servico_id, a.data_hora, a.status, "
                   + "c.nome AS cliente_nome, "
                   + "s.titulo AS servico_titulo, s.autonomo_id, "
                   + "u.nome AS autonomo_nome "
                   + "FROM Agendamento a "
                   + "JOIN Usuario c ON a.cliente_id = c.id "
                   + "JOIN Servico s ON a.servico_id = s.id "
                   + "JOIN Usuario u ON s.autonomo_id = u.id "
                   + "WHERE a.id = ?";
        
        Agendamento agendamento = null;
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                agendamento = new Agendamento();
                agendamento.setId(rs.getInt("id"));
                agendamento.setClienteId(rs.getInt("cliente_id"));
                agendamento.setServicoId(rs.getInt("servico_id"));
                agendamento.setDataHora(rs.getTimestamp("data_hora").toLocalDateTime());
                agendamento.setStatus(rs.getString("status"));
                
                Usuario cliente = new Usuario();
                cliente.setId(rs.getInt("cliente_id"));
                cliente.setNome(rs.getString("cliente_nome"));
                agendamento.setCliente(cliente);
                
                Servico servico = new Servico();
                servico.setId(rs.getInt("servico_id"));
                servico.setTitulo(rs.getString("servico_titulo"));
                servico.setAutonomoId(rs.getInt("autonomo_id"));
                
                Usuario autonomo = new Usuario();
                autonomo.setId(rs.getInt("autonomo_id"));
                autonomo.setNome(rs.getString("autonomo_nome"));
                servico.setAutonomo(autonomo);
                
                agendamento.setServico(servico);
            }
        }
        return agendamento;
    }
    
    /**
     * Verifica se há conflito de horário para um novo agendamento.
     * Um conflito ocorre quando:
     * - O mesmo autônomo tem outro agendamento CONFIRMADO ou PENDENTE no mesmo horário
     * - Os horários se sobrepõem considerando a duração do serviço
     * 
     * @param servicoId ID do serviço a ser agendado
     * @param dataHora Data e hora do agendamento
     * @param duracaoMinutos Duração do serviço em minutos
     * @return true se houver conflito, false caso contrário
     */
    public boolean verificarConflito(int servicoId, java.time.LocalDateTime dataHora, int duracaoMinutos) throws SQLException {
        // Calcula o horário de término do novo agendamento
        java.time.LocalDateTime dataHoraFim = dataHora.plusMinutes(duracaoMinutos);
        
        // Busca agendamentos do mesmo autônomo (não apenas do mesmo serviço) que se sobrepõem
        // Dois agendamentos se sobrepõem se:
        // - O novo começa antes do existente terminar E o novo termina depois do existente começar
        String sql = "SELECT COUNT(*) as total "
                   + "FROM Agendamento a "
                   + "JOIN Servico s1 ON a.servico_id = s1.id "
                   + "JOIN Servico s2 ON s2.id = ? "
                   + "WHERE s1.autonomo_id = s2.autonomo_id "
                   + "AND a.status IN ('PENDENTE', 'CONFIRMADO') "
                   + "AND a.data_hora < ? "
                   + "AND DATE_ADD(a.data_hora, INTERVAL s1.duracao_minutos MINUTE) > ?";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, servicoId);
            stmt.setTimestamp(2, java.sql.Timestamp.valueOf(dataHoraFim));
            stmt.setTimestamp(3, java.sql.Timestamp.valueOf(dataHora));
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    int total = rs.getInt("total");
                    return total > 0; // Se houver pelo menos 1 agendamento conflitante
                }
            }
        }
        return false;
    }
    
    /**
     * Busca os horários disponíveis para um serviço em uma data específica.
     * Retorna uma lista de horários (LocalTime) que estão disponíveis.
     * 
     * @param servicoId ID do serviço
     * @param data Data para verificar disponibilidade
     * @param horarioInicio Horário de início do funcionamento
     * @param horarioFim Horário de fim do funcionamento
     * @param duracaoMinutos Duração do serviço em minutos
     * @return Lista de horários disponíveis
     */
    public java.util.List<java.time.LocalTime> buscarHorariosDisponiveis(
            int servicoId, 
            java.time.LocalDate data,
            java.time.LocalTime horarioInicio,
            java.time.LocalTime horarioFim,
            int duracaoMinutos) throws SQLException {
        
        java.util.List<java.time.LocalTime> horariosDisponiveis = new java.util.ArrayList<>();
        
        // Busca todos os agendamentos do mesmo autônomo na data especificada
        String sql = "SELECT a.data_hora, s1.duracao_minutos "
                   + "FROM Agendamento a "
                   + "JOIN Servico s1 ON a.servico_id = s1.id "
                   + "JOIN Servico s2 ON s2.id = ? "
                   + "WHERE s1.autonomo_id = s2.autonomo_id "
                   + "AND DATE(a.data_hora) = ? "
                   + "AND a.status IN ('PENDENTE', 'CONFIRMADO') "
                   + "ORDER BY a.data_hora ASC";
        
        // Lista de intervalos ocupados (início e fim de cada agendamento)
        java.util.List<java.util.Map.Entry<java.time.LocalTime, java.time.LocalTime>> intervalosOcupados = new java.util.ArrayList<>();
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, servicoId);
            stmt.setDate(2, java.sql.Date.valueOf(data));
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    java.time.LocalDateTime dataHora = rs.getTimestamp("data_hora").toLocalDateTime();
                    int duracao = rs.getInt("duracao_minutos");
                    java.time.LocalTime inicio = dataHora.toLocalTime();
                    java.time.LocalTime fim = inicio.plusMinutes(duracao);
                    
                    // Armazena o intervalo ocupado
                    intervalosOcupados.add(new java.util.AbstractMap.SimpleEntry<>(inicio, fim));
                }
            }
        }
        
        // Verifica se a data selecionada é hoje
        java.time.LocalDate hoje = java.time.LocalDate.now();
        java.time.LocalTime horaAtualSistema = java.time.LocalTime.now();
        boolean ehHoje = data.equals(hoje);
        
        // Gera todos os horários possíveis dentro do horário de funcionamento (a cada 15 minutos)
        java.time.LocalTime horaAtual = horarioInicio;
        while (horaAtual.isBefore(horarioFim) || horaAtual.equals(horarioFim)) {
            // Verifica se o horário + duração não ultrapassa o horário de fim
            java.time.LocalTime horaFimServico = horaAtual.plusMinutes(duracaoMinutos);
            if (horaFimServico.isAfter(horarioFim)) {
                break; // Não há mais horários disponíveis
            }
            
            // Se for hoje, filtra horários que já passaram
            if (ehHoje && horaAtual.isBefore(horaAtualSistema)) {
                // Avança 15 minutos sem adicionar este horário
                horaAtual = horaAtual.plusMinutes(15);
                continue;
            }
            
            // Verifica se este horário não está ocupado (verifica sobreposição com intervalos)
            boolean ocupado = false;
            for (java.util.Map.Entry<java.time.LocalTime, java.time.LocalTime> intervalo : intervalosOcupados) {
                java.time.LocalTime inicioOcupado = intervalo.getKey();
                java.time.LocalTime fimOcupado = intervalo.getValue();
                
                // Verifica sobreposição: dois intervalos se sobrepõem se:
                // - O novo começa antes do ocupado terminar E o novo termina depois do ocupado começar
                if (horaAtual.isBefore(fimOcupado) && horaFimServico.isAfter(inicioOcupado)) {
                    ocupado = true;
                    break;
                }
            }
            
            if (!ocupado) {
                horariosDisponiveis.add(horaAtual);
            }
            
            // Avança 15 minutos
            horaAtual = horaAtual.plusMinutes(15);
        }
        
        return horariosDisponiveis;
    }
}