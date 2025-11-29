/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: AgendamentoServlet
 */
package controller;

import dao.AgendamentoDAO;
import dao.ServicoDAO; // Precisamos do ServicoDAO para buscar detalhes do Serviço
import dao.UsuarioDAO; // Opcional, para buscar dados do Autônomo se necessário
import dao.AvaliacaoDAO;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Agendamento;
import model.Servico;
import model.Usuario;
import model.Avaliacao;

@WebServlet(name = "AgendamentoServlet", urlPatterns = {"/AgendamentoServlet"})
public class AgendamentoServlet extends HttpServlet {

    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        if (usuarioLogado == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "meus_agendamentos"; // Ação padrão
        }
        
        try {
            if (action.equals("solicitar")) {
                prepararSolicitacao(request, response);
            
            } else if (action.equals("meus_agendamentos")) {
                listarAgendamentos(request, response, usuarioLogado);
            
            } else if (action.equals("confirmar") || action.equals("cancelar")) {
                controleStatus(request, response, usuarioLogado, action);
            
            } else if (action.equals("excluir")) {
                excluirAgendamento(request, response, usuarioLogado);
            
            } else if (action.equals("avaliar")) {
                prepararAvaliacao(request, response, usuarioLogado);
            
            } else {
                response.sendRedirect("dashboard.jsp"); 
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro interno ao processar a requisição.");
            response.sendRedirect(usuarioLogado.isCliente() ? "cliente/dashboard.jsp" : "autonomo/dashboard.jsp");
        }
    }
    private void listarAgendamentos(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        AgendamentoDAO dao = new AgendamentoDAO();
        
        // Cancela automaticamente agendamentos pendentes que já passaram
        int cancelados = dao.cancelarPendentesExpirados();
        if (cancelados > 0) {
            // Log silencioso - não precisa mostrar mensagem ao usuário
            System.out.println("Cancelados automaticamente " + cancelados + " agendamento(s) pendente(s) expirado(s).");
        }
        
        List<Agendamento> agendamentos = null;
        String destinoJSP = "";

        if (usuarioLogado.isCliente()) {
            agendamentos = dao.listarPorCliente(usuarioLogado.getId());
            destinoJSP = "cliente/meus_agendamentos.jsp";
        } else if (usuarioLogado.isAutonomo()) {
            agendamentos = dao.listarPorAutonomo(usuarioLogado.getId());
            destinoJSP = "autonomo/agendamentos_pendentes.jsp";
        } else {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }

        request.setAttribute("agendamentos", agendamentos);
        request.getRequestDispatcher(destinoJSP).forward(request, response);
    }

    /**
     * NOVO MÉTODO: Controla as ações de CONFIRMAR (Autônomo) ou CANCELAR (Cliente/Autônomo).
     */
    private void controleStatus(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado, String action)
            throws SQLException, ServletException, IOException {
        
        // Verifica se o parâmetro 'id' foi fornecido
        if (request.getParameter("id") == null || request.getParameter("id").isEmpty()) {
            request.setAttribute("erro", "ID do agendamento não fornecido.");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }

        int agendamentoId = Integer.parseInt(request.getParameter("id"));
        AgendamentoDAO dao = new AgendamentoDAO();
        String novoStatus = "";
        String msgSucesso = "";

        // Lógica de status
        if (action.equals("cancelar")) {
            novoStatus = "CANCELADO";
            msgSucesso = "Agendamento cancelado com sucesso.";
        } 
        else if (action.equals("confirmar") && usuarioLogado.isAutonomo()) {
            novoStatus = "CONFIRMADO";
            msgSucesso = "Agendamento confirmado com sucesso!";
        } else {
            // Tentativa inválida (ex: Cliente tentando confirmar)
            request.setAttribute("erro", "Ação inválida ou permissão negada.");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }

        // Executa a atualização no banco de dados
        try {
            dao.atualizarStatus(agendamentoId, novoStatus);
            request.setAttribute("sucesso", msgSucesso);
        } catch (SQLException e) {
            request.setAttribute("erro", "Erro ao atualizar o status do agendamento: " + e.getMessage());
        }

        // Redireciona de volta para a lista de agendamentos
        listarAgendamentos(request, response, usuarioLogado);
    }

    private void prepararSolicitacao(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        int servicoId = Integer.parseInt(request.getParameter("servicoId"));
        ServicoDAO servicoDAO = new ServicoDAO();
        
        // 1. Busca o serviço
        Servico servico = servicoDAO.buscarPorId(servicoId); 
        
        // 2. Busca o nome do Autônomo (precisamos do Autonomo no Servico)
        UsuarioDAO usuarioDAO = new UsuarioDAO(); 
        Usuario autonomo = usuarioDAO.buscarPorId(servico.getAutonomoId());
        servico.setAutonomo(autonomo);
        
        // 3. Se uma data foi fornecida, busca os horários disponíveis
        String dataParam = request.getParameter("data");
        if (dataParam != null && !dataParam.isEmpty()) {
            try {
                java.time.LocalDate data = java.time.LocalDate.parse(dataParam);
                AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
                java.util.List<java.time.LocalTime> horariosDisponiveis = agendamentoDAO.buscarHorariosDisponiveis(
                    servicoId, 
                    data,
                    servico.getHorarioInicio(),
                    servico.getHorarioFim(),
                    servico.getDuracaoMinutos()
                );
                request.setAttribute("horariosDisponiveis", horariosDisponiveis);
                request.setAttribute("dataSelecionada", dataParam);
            } catch (Exception e) {
                // Ignora erro de data inválida
            }
        }
        
        // 4. Encaminha para o formulário
        request.setAttribute("servico", servico);
        request.getRequestDispatcher("cliente/solicitar_agendamento.jsp").forward(request, response);
    }
    
    // **********************************************
    // LÓGICA DE SALVAR O AGENDAMENTO (POST)
    // **********************************************

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        if (usuarioLogado == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("alterar_status".equals(action)) {
                alterarStatus(request, response, usuarioLogado);
                return;
            } else if ("salvar_avaliacao".equals(action)) {
                salvarAvaliacao(request, response, usuarioLogado);
                return;
            } else if (!"agendar".equals(action)) {
                response.sendRedirect("dashboard.jsp");
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // --- 1. Obter e Converter Parâmetros ---
        int servicoId = Integer.parseInt(request.getParameter("servicoId"));
        String dataStr = request.getParameter("data");
        String horaStr = request.getParameter("hora");
        
        LocalDateTime dataHora = null;
        try {
            // Concatena a data e hora e usa o formatador
            String dataHoraCompleta = dataStr + " " + horaStr;
            dataHora = LocalDateTime.parse(dataHoraCompleta, FORMATTER);
            
            // Validação: evitar agendamentos em datas passadas (permite hoje e futuro)
            LocalDate dataSelecionada = LocalDate.parse(dataStr);
            LocalDate hoje = LocalDate.now();
            // Permite hoje (isEqual) e futuro (isAfter), apenas bloqueia passado (isBefore)
            if (dataSelecionada.isBefore(hoje)) {
                request.setAttribute("erro", "⚠️ Não é possível agendar em uma data passada! Escolha hoje ou uma data futura.");
                prepararSolicitacao(request, response); // Volta para o formulário
                return;
            }
            
        } catch (Exception e) {
            request.setAttribute("erro", "Formato de data e hora inválido.");
            try {
                prepararSolicitacao(request, response);
            } catch (SQLException ex) {
                System.getLogger(AgendamentoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            }
            return;
        }
        
        // --- 2. Buscar informações do serviço (incluindo duração) ---
        ServicoDAO servicoDAO = new ServicoDAO();
        Servico servico = null;
        try {
            servico = servicoDAO.buscarPorId(servicoId);
            if (servico == null) {
                request.setAttribute("erro", "Serviço não encontrado.");
                prepararSolicitacao(request, response);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao buscar informações do serviço.");
            try {
                prepararSolicitacao(request, response);
            } catch (SQLException ex) {
                System.getLogger(AgendamentoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            }
            return;
        }
        
        // --- 3. Validar horário de funcionamento do autônomo ---
        java.time.LocalTime horaAgendamento = dataHora.toLocalTime();
        if (servico.getHorarioInicio() != null && servico.getHorarioFim() != null) {
            if (horaAgendamento.isBefore(servico.getHorarioInicio()) || 
                horaAgendamento.isAfter(servico.getHorarioFim()) ||
                dataHora.toLocalTime().plusMinutes(servico.getDuracaoMinutos()).isAfter(servico.getHorarioFim())) {
                request.setAttribute("erro", "⚠️ O horário selecionado está fora do horário de funcionamento do autônomo (" 
                    + servico.getHorarioInicio() + " às " + servico.getHorarioFim() + ").");
                try {
                    prepararSolicitacao(request, response);
                } catch (SQLException ex) {
                    System.getLogger(AgendamentoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
                }
                return;
            }
        }
        
        // --- 4. Verificar conflito de horários ---
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        try {
            boolean temConflito = agendamentoDAO.verificarConflito(servicoId, dataHora, servico.getDuracaoMinutos());
            if (temConflito) {
                request.setAttribute("erro", "⚠️ Este horário já está ocupado! Por favor, escolha outro horário.");
                prepararSolicitacao(request, response);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao verificar disponibilidade do horário.");
            try {
                prepararSolicitacao(request, response);
            } catch (SQLException ex) {
                System.getLogger(AgendamentoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            }
            return;
        }
        
        // --- 5. Criar Objeto Agendamento ---
        Agendamento novoAgendamento = new Agendamento();
        novoAgendamento.setClienteId(usuarioLogado.getId());
        novoAgendamento.setServicoId(servicoId);
        novoAgendamento.setDataHora(dataHora);
        
        // --- 6. Salvar o agendamento ---
        try {
            agendamentoDAO.agendar(novoAgendamento);
            
            // Sucesso: Redireciona para o dashboard com mensagem
            request.setAttribute("sucesso", "Agendamento realizado com sucesso! Aguarde a confirmação.");
            request.getRequestDispatcher("/cliente/dashboard.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao salvar o agendamento no banco de dados.");
            try {
                // Falha: Volta para o formulário
                prepararSolicitacao(request, response);
            } catch (SQLException ex) {
                System.getLogger(AgendamentoServlet.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            }
        }
    }
    
    private void alterarStatus(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        try {
            int agendamentoId = Integer.parseInt(request.getParameter("id"));
            String novoStatus = request.getParameter("status");
            
            if (novoStatus != null && !novoStatus.isEmpty()) {
                AgendamentoDAO dao = new AgendamentoDAO();
                dao.atualizarStatus(agendamentoId, novoStatus);
                request.setAttribute("sucesso", "Status atualizado com sucesso!");
            }
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao atualizar status: " + e.getMessage());
        }
        
        listarAgendamentos(request, response, usuarioLogado);
    }
    
    private void excluirAgendamento(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        try {
            int agendamentoId = Integer.parseInt(request.getParameter("id"));
            AgendamentoDAO dao = new AgendamentoDAO();
            dao.excluir(agendamentoId);
            request.setAttribute("sucesso", "Agendamento excluído com sucesso!");
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao excluir agendamento: " + e.getMessage());
        }
        
        listarAgendamentos(request, response, usuarioLogado);
    }
    
    /**
     * Prepara a página de avaliação
     */
    private void prepararAvaliacao(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        if (!usuarioLogado.isCliente()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        int agendamentoId = Integer.parseInt(request.getParameter("id"));
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        Agendamento agendamento = agendamentoDAO.buscarPorId(agendamentoId);
        
        if (agendamento == null || agendamento.getClienteId() != usuarioLogado.getId()) {
            request.setAttribute("erro", "Agendamento não encontrado ou você não tem permissão para avaliar.");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }
        
        // Verificar se o serviço já terminou
        if (!"CONFIRMADO".equals(agendamento.getStatus())) {
            request.setAttribute("erro", "Apenas agendamentos confirmados podem ser avaliados.");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }
        
        // Buscar duração do serviço
        ServicoDAO servicoDAO = new ServicoDAO();
        Servico servico = servicoDAO.buscarPorId(agendamento.getServicoId());
        if (servico == null) {
            request.setAttribute("erro", "Serviço não encontrado.");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }
        
        // Verificar se o serviço já terminou (dataHora + duração)
        java.time.LocalDateTime fimServico = agendamento.getDataHora().plusMinutes(servico.getDuracaoMinutos());
        java.time.LocalDateTime agora = java.time.LocalDateTime.now();
        
        // Permite avaliar se agora >= fim do serviço (isAfter ou isEqual)
        if (agora.isBefore(fimServico)) {
            request.setAttribute("erro", "Você só pode avaliar o serviço após o término do atendimento (termina em " + fimServico.format(DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm")) + ").");
            listarAgendamentos(request, response, usuarioLogado);
            return;
        }
        
        // Verificar se já existe avaliação
        AvaliacaoDAO avaliacaoDAO = new AvaliacaoDAO();
        Avaliacao avaliacaoExistente = avaliacaoDAO.buscarPorAgendamento(agendamentoId);
        
        request.setAttribute("agendamento", agendamento);
        request.setAttribute("avaliacaoExistente", avaliacaoExistente);
        request.getRequestDispatcher("cliente/avaliar_servico.jsp").forward(request, response);
    }
    
    /**
     * Salva uma avaliação
     */
    private void salvarAvaliacao(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        if (!usuarioLogado.isCliente()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            int agendamentoId = Integer.parseInt(request.getParameter("agendamentoId"));
            int nota = Integer.parseInt(request.getParameter("nota"));
            String comentario = request.getParameter("comentario");
            
            // Validar nota
            if (nota < 1 || nota > 5) {
                request.setAttribute("erro", "A nota deve ser entre 1 e 5 estrelas.");
                prepararAvaliacao(request, response, usuarioLogado);
                return;
            }
            
            // Verificar se já existe avaliação
            AvaliacaoDAO avaliacaoDAO = new AvaliacaoDAO();
            if (avaliacaoDAO.existeAvaliacao(agendamentoId)) {
                request.setAttribute("erro", "Este agendamento já foi avaliado.");
                prepararAvaliacao(request, response, usuarioLogado);
                return;
            }
            
            // Buscar agendamento para obter servico_id
            AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
            Agendamento agendamento = agendamentoDAO.buscarPorId(agendamentoId);
            
            if (agendamento == null || agendamento.getClienteId() != usuarioLogado.getId()) {
                request.setAttribute("erro", "Agendamento não encontrado ou você não tem permissão para avaliar.");
                listarAgendamentos(request, response, usuarioLogado);
                return;
            }
            
            // Verificar se o serviço já terminou
            if (!"CONFIRMADO".equals(agendamento.getStatus())) {
                request.setAttribute("erro", "Apenas agendamentos confirmados podem ser avaliados.");
                listarAgendamentos(request, response, usuarioLogado);
                return;
            }
            
            // Buscar duração do serviço e verificar se já terminou
            ServicoDAO servicoDAO = new ServicoDAO();
            Servico servico = servicoDAO.buscarPorId(agendamento.getServicoId());
            if (servico == null) {
                request.setAttribute("erro", "Serviço não encontrado.");
                listarAgendamentos(request, response, usuarioLogado);
                return;
            }
            
            // Verificar se o serviço já terminou (dataHora + duração)
            java.time.LocalDateTime fimServico = agendamento.getDataHora().plusMinutes(servico.getDuracaoMinutos());
            java.time.LocalDateTime agora = java.time.LocalDateTime.now();
            
            // Permite avaliar se agora >= fim do serviço (isAfter ou isEqual)
            if (agora.isBefore(fimServico)) {
                request.setAttribute("erro", "Você só pode avaliar o serviço após o término do atendimento (termina em " + fimServico.format(DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm")) + ").");
                listarAgendamentos(request, response, usuarioLogado);
                return;
            }
            
            // Criar e salvar avaliação
            Avaliacao avaliacao = new Avaliacao();
            avaliacao.setAgendamentoId(agendamentoId);
            avaliacao.setClienteId(usuarioLogado.getId());
            avaliacao.setServicoId(agendamento.getServicoId());
            avaliacao.setNota(nota);
            avaliacao.setComentario(comentario != null ? comentario.trim() : null);
            
            avaliacaoDAO.salvar(avaliacao);
            request.setAttribute("sucesso", "Avaliação enviada com sucesso! Obrigado pelo feedback.");
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao salvar avaliação: " + e.getMessage());
        }
        
        listarAgendamentos(request, response, usuarioLogado);
    }
}
