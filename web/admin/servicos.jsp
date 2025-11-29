<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Gerenciar Serviços (Admin)
--%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.util.Locale"%>
<%@page import="model.Servico"%>
<%@page import="model.Usuario"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    DecimalFormatSymbols symbols = new DecimalFormatSymbols(new Locale("pt", "BR"));
    symbols.setGroupingSeparator('.');
    symbols.setDecimalSeparator(',');
    DecimalFormat df = new DecimalFormat("#,##0.00", symbols);
    Usuario admin = (Usuario) session.getAttribute("usuarioLogado");
    if (admin == null || !admin.isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", admin, PageContext.PAGE_SCOPE);
    
    List<Servico> servicos = (List<Servico>) request.getAttribute("servicos");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gerenciar Serviços</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>💼 Gerenciar Serviços</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Visualize, edite e exclua serviços do sistema</span>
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
                    <h2>Lista de Serviços</h2>
                    
                    <% if (servicos != null && !servicos.isEmpty()) { %>
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Título</th>
                                        <th>Descrição</th>
                                        <th>Preço</th>
                                        <th>Prestador</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Servico s : servicos) { %>
                                        <tr>
                                            <td><%= s.getId() %></td>
                                            <td><strong><%= s.getTitulo() %></strong></td>
                                            <td><%= s.getDescricao() != null ? s.getDescricao() : "Sem descrição" %></td>
                                            <td class="no-wrap">R$ <%= df.format(s.getPreco()) %></td>
                                            <td><%= s.getAutonomo() != null ? s.getAutonomo().getNome() : "N/A" %></td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="<%= request.getContextPath() %>/AdminServlet?action=editar_servico&id=<%= s.getId() %>" 
                                                       class="btn btn-sm btn-primary">✏️ Editar</a>
                                                    <a href="<%= request.getContextPath() %>/AdminServlet?action=excluir_servico&id=<%= s.getId() %>" 
                                                       onclick="return confirm('Tem certeza que deseja excluir este serviço?')" 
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
                            <p>📭 Nenhum serviço cadastrado.</p>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>

