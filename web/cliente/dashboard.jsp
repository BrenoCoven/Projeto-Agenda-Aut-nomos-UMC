<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Dashboard Cliente
--%>
<%@page import="model.Usuario"%>
<%@page import="model.Agendamento"%>
<%@page import="dao.AgendamentoDAO"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isCliente()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    // Buscar estatísticas
    int totalAgendamentos = 0;
    int agendamentosPendentes = 0;
    
    try {
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        java.util.List<model.Agendamento> agendamentos = agendamentoDAO.listarPorCliente(usuario.getId());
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
        <title>Dashboard - Cliente</title>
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
                
                <% if (request.getAttribute("sucesso") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("sucesso") %>
                    </div>
                <% } %>
                
                <!-- Cards de Estatísticas -->
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon primary">
                                📅
                            </div>
                        </div>
                        <p class="stat-card-value"><%= totalAgendamentos %></p>
                        <p class="stat-card-label">Meus Agendamentos</p>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-card-header">
                            <div class="stat-card-icon warning">
                                ⏳
                            </div>
                        </div>
                        <p class="stat-card-value"><%= agendamentosPendentes %></p>
                        <p class="stat-card-label">Pendentes</p>
                    </div>
                </div>
                
                <!-- Atalhos Rápidos -->
                <div class="quick-actions">
                    <h3>⚡ Ações Rápidas</h3>
                    <div class="quick-actions-grid">
                        <a href="<%= request.getContextPath() %>/ServicoClienteServlet" class="quick-action-btn">
                            <span>🔍</span>
                            <span>Buscar Serviços</span>
                        </a>
                        <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=meus_agendamentos" class="quick-action-btn">
                            <span>📅</span>
                            <span>Meus Agendamentos</span>
                        </a>
                    </div>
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
