<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Agendamentos Pendentes (Autônomo)
--%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="model.Agendamento"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAutonomo()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    List<Agendamento> agendamentos = (List<Agendamento>) request.getAttribute("agendamentos");
    String mensagemSucesso = (String) request.getAttribute("sucesso");
    String mensagemErro = (String) request.getAttribute("erro");
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Agendamentos Recebidos</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>📅 Agendamentos Recebidos</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Visualize e gerencie os agendamentos dos seus serviços</span>
                    </div>
                </div>
                
                <% if (mensagemSucesso != null) { %>
                    <div class="alert alert-success">
                        <%= mensagemSucesso %>
                    </div>
                <% } %>
                
                <% if (mensagemErro != null) { %>
                    <div class="alert alert-error">
                        <%= mensagemErro %>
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
                                                    <form action="<%= request.getContextPath() %>/AgendamentoServlet" method="POST" accept-charset="UTF-8" style="display: inline-block;">
                                                        <input type="hidden" name="action" value="alterar_status">
                                                        <input type="hidden" name="id" value="<%= a.getId() %>">
                                                        <select name="status" onchange="this.form.submit()" class="btn btn-sm">
                                                            <option value="">Alterar Status</option>
                                                            <option value="PENDENTE" <%= "PENDENTE".equals(a.getStatus()) ? "selected" : "" %>>⏳ Pendente</option>
                                                            <option value="CONFIRMADO" <%= "CONFIRMADO".equals(a.getStatus()) ? "selected" : "" %>>✓ Confirmado</option>
                                                            <option value="CANCELADO" <%= "CANCELADO".equals(a.getStatus()) ? "selected" : "" %>>✗ Cancelado</option>
                                                        </select>
                                                    </form>
                                                    <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=excluir&id=<%= a.getId() %>" 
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
                            <p>📭 Nenhum agendamento recebido ainda.</p>
                            <p>Aguarde clientes solicitarem seus serviços!</p>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>

