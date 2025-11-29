<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Dashboard Autônomo
--%>
<%@page import="model.Usuario"%>
<%@page import="model.Agendamento"%>
<%@page import="dao.ServicoDAO"%>
<%@page import="dao.AgendamentoDAO"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAutonomo()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    // Buscar estatísticas
    int totalServicos = 0;
    int totalAgendamentos = 0;
    int agendamentosPendentes = 0;
    
    try {
        ServicoDAO servicoDAO = new ServicoDAO();
        totalServicos = servicoDAO.listarPorAutonomo(usuario.getId()).size();
        
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        java.util.List<model.Agendamento> agendamentos = agendamentoDAO.listarPorAutonomo(usuario.getId());
        totalAgendamentos = agendamentos.size();
        agendamentosPendentes = 0;
        for (model.Agendamento a : agendamentos) {
            if ("PENDENTE".equals(a.getStatus())) {
                agendamentosPendentes++;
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
        <title>Dashboard - Autônomo</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>Dashboard</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Bem-vindo, <strong><%= usuario.getNome() %></strong>!</span>
                    </div>
                </div>
                
                <!-- Cards de Estatísticas -->
                <div class="stats-grid">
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
                            <div class="stat-card-icon primary">
                                📅
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalAgendamentos %></p>
                        <p class="stat-card-label">Total de Agendamentos</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon warning">
                                ⏳
                            </div>
                        </div>
                        <p class="stat-card-value"><%= agendamentosPendentes %></p>
                        <p class="stat-card-label">Agendamentos Pendentes</p>
                    </div>
                </div>
                
                <!-- Gerenciar Horários de Funcionamento -->
                <div class="card" style="margin-bottom: 20px;">
                    <h3>🕐 Gerenciar Horários de Funcionamento</h3>
                    <p style="color: #666; margin-bottom: 15px;">Configure os horários de funcionamento dos seus serviços. Os clientes só poderão agendar dentro desses horários.</p>
                    <%
                        try {
                            ServicoDAO servicoDAO = new ServicoDAO();
                            java.util.List<model.Servico> servicos = servicoDAO.listarPorAutonomo(usuario.getId());
                            if (servicos != null && !servicos.isEmpty()) {
                    %>
                        <div style="display: grid; gap: 15px;">
                            <% for (model.Servico s : servicos) { %>
                                <div style="border: 1px solid #e5e7eb; border-radius: 8px; padding: 15px; background: #f9fafb;">
                                    <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px;">
                                        <div style="flex: 1;">
                                            <h4 style="margin: 0 0 5px 0; color: var(--primary-color);"><%= s.getTitulo() %></h4>
                                            <p style="margin: 0; color: #666; font-size: 0.9em;">
                                                <% if (s.getHorarioInicio() != null && s.getHorarioFim() != null) { %>
                                                    <strong>Horário Atual:</strong> <%= s.getHorarioInicio() %> às <%= s.getHorarioFim() %>
                                                <% } else { %>
                                                    <span style="color: #dc3545;">⚠️ Horário não configurado</span>
                                                <% } %>
                                                <% if (s.getDuracaoMinutos() > 0) { %>
                                                    | <strong>Duração:</strong> <%= s.getDuracaoMinutos() %> min
                                                <% } %>
                                            </p>
                                        </div>
                                        <a href="<%= request.getContextPath() %>/autonomo/editar_horario_servico.jsp?id=<%= s.getId() %>" 
                                           class="btn btn-sm btn-primary">✏️ Editar Horário</a>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    <%
                            } else {
                    %>
                        <div class="empty-state" style="padding: 20px; text-align: center;">
                            <p>📭 Você ainda não tem serviços cadastrados.</p>
                            <a href="<%= request.getContextPath() %>/autonomo/cadastrar_servico.jsp" class="btn btn-primary">Cadastrar Primeiro Serviço</a>
                        </div>
                    <%
                            }
                        } catch (SQLException e) {
                            e.printStackTrace();
                        }
                    %>
                </div>
                
                <!-- Atalhos Rápidos -->
                <div class="quick-actions">
                    <h3>⚡ Ações Rápidas</h3>
                    <div class="quick-actions-grid">
                        <a href="<%= request.getContextPath() %>/autonomo/cadastrar_servico.jsp" class="quick-action-btn">
                            <span>➕</span>
                            <span>Cadastrar Novo Serviço</span>
                        </a>
                        <a href="<%= request.getContextPath() %>/autonomo/ServicoServlet?action=listar" class="quick-action-btn">
                            <span>📋</span>
                            <span>Meus Serviços</span>
                        </a>
                        <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=meus_agendamentos" class="quick-action-btn">
                            <span>📅</span>
                            <span>Ver Agendamentos</span>
                        </a>
                    </div>
                </div>
                
                <!-- Informações Úteis -->
                <div class="card">
                    <h3>📊 Informações Úteis</h3>
                    <p><strong>Total de Serviços:</strong> <%= totalServicos %> serviço<%= totalServicos != 1 ? "s" : "" %></p>
                    <p><strong>Agendamentos Pendentes:</strong> <%= agendamentosPendentes %> agendamento<%= agendamentosPendentes != 1 ? "s" : "" %> aguardando confirmação</p>
                    <p><strong>Total de Agendamentos:</strong> <%= totalAgendamentos %> agendamento<%= totalAgendamentos != 1 ? "s" : "" %> no total</p>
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