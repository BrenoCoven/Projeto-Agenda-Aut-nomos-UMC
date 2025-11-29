<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Dashboard Administrador
--%>
<%@page import="model.Usuario"%>
<%@page import="model.Agendamento"%>
<%@page import="model.Avaliacao"%>
<%@page import="model.Servico"%>
<%@page import="dao.UsuarioDAO"%>
<%@page import="dao.ServicoDAO"%>
<%@page import="dao.AgendamentoDAO"%>
<%@page import="dao.AvaliacaoDAO"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    // Formatação de números
    DecimalFormatSymbols symbols = new DecimalFormatSymbols(new Locale("pt", "BR"));
    symbols.setGroupingSeparator('.');
    symbols.setDecimalSeparator(',');
    DecimalFormat df = new DecimalFormat("#,##0.00", symbols);
    DecimalFormat dfMedia = new DecimalFormat("#0.0", symbols);
    
    // Buscar estatísticas
    int totalUsuarios = 0;
    int totalServicos = 0;
    int totalAgendamentos = 0;
    int agendamentosPendentes = 0;
    int totalAvaliacoes = 0;
    double mediaGeralEstrelas = 0.0;
    List<Avaliacao> avaliacoesRecentes = new ArrayList<>();
    
    try {
        UsuarioDAO usuarioDAO = new UsuarioDAO();
        totalUsuarios = usuarioDAO.listarTodos().size();
        
        ServicoDAO servicoDAO = new ServicoDAO();
        totalServicos = servicoDAO.listarTodos().size();
        
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        java.util.List<model.Agendamento> agendamentos = agendamentoDAO.listarTodos();
        totalAgendamentos = agendamentos.size();
        agendamentosPendentes = 0;
        for (model.Agendamento a : agendamentos) {
            if ("PENDENTE".equals(a.getStatus())) {
                agendamentosPendentes++;
            }
        }
        
        // Buscar estatísticas de avaliações
        AvaliacaoDAO avaliacaoDAO = new AvaliacaoDAO();
        totalAvaliacoes = avaliacaoDAO.contarTotalAvaliacoes();
        mediaGeralEstrelas = avaliacaoDAO.calcularMediaGeral();
        
        // Buscar avaliações recentes (últimas 10)
        List<Avaliacao> todasAvaliacoes = avaliacaoDAO.listarTodas();
        if (todasAvaliacoes != null && !todasAvaliacoes.isEmpty()) {
            int limite = Math.min(10, todasAvaliacoes.size());
            avaliacoesRecentes = todasAvaliacoes.subList(0, limite);
        }
        
        // Popular dados dos serviços e clientes nas avaliações
        for (Avaliacao av : avaliacoesRecentes) {
            try {
                Servico servico = servicoDAO.buscarPorId(av.getServicoId());
                if (servico != null) {
                    av.setServico(servico);
                    // Buscar o autônomo do serviço
                    if (servico.getAutonomoId() > 0) {
                        Usuario autonomo = usuarioDAO.buscarPorId(servico.getAutonomoId());
                        if (autonomo != null) {
                            servico.setAutonomo(autonomo);
                        }
                    }
                }
                
                Usuario cliente = usuarioDAO.buscarPorId(av.getClienteId());
                if (cliente != null) {
                    av.setCliente(cliente);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
        <meta http-equiv="Pragma" content="no-cache">
        <meta http-equiv="Expires" content="0">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard - Administrador</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>Dashboard Administrativo</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Bem-vindo, <strong><%= usuario.getNome() %></strong>!</span>
                    </div>
                </div>
                
                <!-- Cards de Estatísticas -->
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon primary">
                                👥
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalUsuarios %></p>
                        <p class="stat-card-label">Total de Usuários</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon success">
                                💼
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalServicos %></p>
                        <p class="stat-card-label">Serviços Cadastrados</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon warning">
                                📅
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalAgendamentos %></p>
                        <p class="stat-card-label">Total de Agendamentos</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon danger">
                                ⏳
                            </div>
                        </div>
                        <p class="stat-card-value"><%= agendamentosPendentes %></p>
                        <p class="stat-card-label">Pendentes</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon warning" style="background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);">
                                ⭐
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalAvaliacoes %></p>
                        <p class="stat-card-label">Total de Avaliações</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon success">
                                ⭐
                            </div>
                        </div>
                        <p class="stat-card-value">
                            <% if (totalAvaliacoes > 0) { %>
                                <%= dfMedia.format(mediaGeralEstrelas) %>
                            <% } else { %>
                                0.0
                            <% } %>
                        </p>
                        <p class="stat-card-label">Média de Estrelas</p>
                    </div>
                </div>
                
                <!-- Atalhos Rápidos -->
                <div class="quick-actions">
                    <h3>⚡ Ações Rápidas</h3>
                    <div class="quick-actions-grid">
                        <a href="<%= request.getContextPath() %>/AdminServlet?action=usuarios" class="quick-action-btn">
                            <span>👥</span>
                            <span>Gerenciar Usuários</span>
                        </a>
                        <a href="<%= request.getContextPath() %>/AdminServlet?action=servicos" class="quick-action-btn">
                            <span>💼</span>
                            <span>Gerenciar Serviços</span>
                        </a>
                        <a href="<%= request.getContextPath() %>/AdminServlet?action=agendamentos" class="quick-action-btn">
                            <span>📅</span>
                            <span>Gerenciar Agendamentos</span>
                        </a>
                    </div>
                </div>
                
                <!-- Informações Úteis -->
                <div class="card">
                    <h3>📊 Resumo do Sistema</h3>
                    <p><strong>Total de Usuários:</strong> <%= totalUsuarios %> usuário<%= totalUsuarios != 1 ? "s" : "" %></p>
                    <p><strong>Total de Serviços:</strong> <%= totalServicos %> serviço<%= totalServicos != 1 ? "s" : "" %></p>
                    <p><strong>Total de Agendamentos:</strong> <%= totalAgendamentos %> agendamento<%= totalAgendamentos != 1 ? "s" : "" %></p>
                    <p><strong>Agendamentos Pendentes:</strong> <%= agendamentosPendentes %> aguardando confirmação</p>
                    <p><strong>Total de Avaliações:</strong> <%= totalAvaliacoes %> avaliação<%= totalAvaliacoes != 1 ? "ões" : "" %></p>
                    <p><strong>Média Geral de Estrelas:</strong> 
                        <% if (totalAvaliacoes > 0) { %>
                            <strong style="color: #f59e0b; font-size: 1.2em;">
                                ⭐ <%= dfMedia.format(mediaGeralEstrelas) %> / 5.0
                            </strong>
                        <% } else { %>
                            <span style="color: var(--gray);">Nenhuma avaliação ainda</span>
                        <% } %>
                    </p>
                </div>
                
                <!-- Avaliações Recentes -->
                <div class="card">
                    <h3>⭐ Avaliações Recentes</h3>
                    
                    <% if (avaliacoesRecentes != null && !avaliacoesRecentes.isEmpty()) { %>
                        <div style="margin-top: 20px;">
                            <% for (Avaliacao av : avaliacoesRecentes) { 
                                String nomeCliente = av.getCliente() != null ? av.getCliente().getNome() : "Cliente #" + av.getClienteId();
                                String tituloServico = av.getServico() != null ? av.getServico().getTitulo() : "Serviço #" + av.getServicoId();
                                String nomeAutonomo = "";
                                if (av.getServico() != null && av.getServico().getAutonomo() != null) {
                                    nomeAutonomo = av.getServico().getAutonomo().getNome();
                                }
                            %>
                                <div class="service-card" style="margin-bottom: 15px; padding: 20px;">
                                    <div style="display: flex; justify-content: space-between; align-items: start; margin-bottom: 10px;">
                                        <div style="flex: 1;">
                                            <h4 style="margin: 0 0 8px 0; color: var(--dark);">
                                                <%= tituloServico %>
                                            </h4>
                                            <p style="margin: 0; color: var(--gray); font-size: 0.9em;">
                                                <strong>Cliente:</strong> <%= nomeCliente %>
                                                <% if (nomeAutonomo != null && !nomeAutonomo.isEmpty()) { %>
                                                    | <strong>Prestador:</strong> <%= nomeAutonomo %>
                                                <% } %>
                                            </p>
                                        </div>
                                        <div style="text-align: right;">
                                            <div style="font-size: 1.5rem; margin-bottom: 5px;">
                                                <% for (int i = 1; i <= 5; i++) { 
                                                    String corEstrela = (i <= av.getNota()) ? "#fbbf24" : "#ddd";
                                                %>
                                                    <span style="color: <%= corEstrela %>;">★</span>
                                                <% } %>
                                            </div>
                                            <span style="color: var(--gray); font-size: 0.85em;">
                                                <%= av.getNota() %> estrela<%= av.getNota() > 1 ? "s" : "" %>
                                            </span>
                                        </div>
                                    </div>
                                    
                                    <% if (av.getComentario() != null && !av.getComentario().trim().isEmpty()) { %>
                                        <div style="background: var(--light-gray); padding: 12px; border-radius: 8px; margin-top: 10px; border-left: 3px solid #fbbf24;">
                                            <p style="margin: 0; color: var(--dark); font-style: italic;">
                                                "<%= av.getComentario() %>"
                                            </p>
                                        </div>
                                    <% } %>
                                    
                                    <div style="margin-top: 10px; font-size: 0.85em; color: var(--gray);">
                                        <% if (av.getDataAvaliacao() != null) { %>
                                            <%= new java.text.SimpleDateFormat("dd/MM/yyyy 'às' HH:mm").format(av.getDataAvaliacao()) %>
                                        <% } %>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    <% } else { %>
                        <div class="empty-state" style="padding: 40px; text-align: center;">
                            <p style="font-size: 3rem; margin-bottom: 10px;">⭐</p>
                            <p>Nenhuma avaliação registrada ainda.</p>
                            <p style="color: var(--gray); font-size: 0.9em; margin-top: 5px;">
                                As avaliações aparecerão aqui quando os clientes avaliarem os serviços.
                            </p>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
        
        <script>
            // Previne cache e uso do botão voltar após logout
            window.addEventListener('pageshow', function(event) {
                if (event.persisted) {
                    // Página foi carregada do cache (botão voltar)
                    window.location.reload();
                }
            });
        </script>
    </body>
</html>
