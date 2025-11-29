<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Gerenciar Agendamentos (Admin)
--%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="model.Agendamento"%>
<%@page import="model.Usuario"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario admin = (Usuario) session.getAttribute("usuarioLogado");
    if (admin == null || !admin.isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", admin, PageContext.PAGE_SCOPE);
    
    List<Agendamento> agendamentos = (List<Agendamento>) request.getAttribute("agendamentos");
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gerenciar Agendamentos</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>📅 Gerenciar Agendamentos</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Visualize, edite e exclua agendamentos do sistema</span>
                    </div>
                </div>
                
                <% if (request.getAttribute("sucesso") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("sucesso") %>
                    </div>
                <% } %>
                
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <div class="card">
                    <h2>Lista de Agendamentos</h2>
                    
                    <% if (agendamentos != null && !agendamentos.isEmpty()) { %>
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Cliente</th>
                                        <th>Serviço</th>
                                        <th>Prestador</th>
                                        <th>Data/Hora</th>
                                        <th>Status</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Agendamento a : agendamentos) { %>
                                        <tr>
                                            <td><%= a.getId() %></td>
                                            <td><strong><%= a.getCliente().getNome() %></strong></td>
                                            <td><%= a.getServico().getTitulo() %></td>
                                            <td><%= a.getServico().getAutonomo().getNome() %></td>
                                            <td><%= a.getDataHora().format(formatter) %></td>
                                            <td>
                                                <% if ("PENDENTE".equals(a.getStatus())) { %>
                                                    <span class="badge badge-pendente">⏳ Pendente</span>
                                                <% } else if ("CONFIRMADO".equals(a.getStatus())) { %>
                                                    <span class="badge badge-confirmado">✓ Confirmado</span>
                                                <% } else if ("CANCELADO".equals(a.getStatus())) { %>
                                                    <span class="badge badge-cancelado">✗ Cancelado</span>
                                                <% } else { %>
                                                    <span class="badge"><%= a.getStatus() %></span>
                                                <% } %>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="<%= request.getContextPath() %>/AdminServlet?action=editar_agendamento&id=<%= a.getId() %>" 
                                                       class="btn btn-sm btn-primary">✏️ Editar</a>
                                                    <a href="<%= request.getContextPath() %>/AdminServlet?action=excluir_agendamento&id=<%= a.getId() %>" 
                                                       onclick="return confirm('Tem certeza que deseja excluir este agendamento?')" 
                                                       class="btn btn-sm btn-danger">🗑️ Excluir</a>
                                                </div>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="empty-state">
                            <p>📭 Nenhum agendamento registrado.</p>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>

