<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Gerenciar Usuários (Admin)
--%>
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
    
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    String mensagemSucesso = (String) request.getAttribute("sucesso");
    String mensagemErro = (String) request.getAttribute("erro");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gerenciar Usuários - Admin</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>👥 Gerenciar Usuários</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Visualize, edite e exclua usuários do sistema</span>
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
                    <h2>Lista de Usuários</h2>
                    
                    <% if (usuarios != null && !usuarios.isEmpty()) { %>
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nome</th>
                                        <th>Email</th>
                                        <th>Tipo</th>
                                        <th>Endereço</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Usuario u : usuarios) { %>
                                        <tr>
                                            <td><%= u.getId() %></td>
                                            <td><%= u.getNome() %></td>
                                            <td><%= u.getEmail() %></td>
                                            <td>
                                                <% if (u.isAdm()) { %>
                                                    <span class="badge badge-danger">Admin</span>
                                                <% } else if (u.isAutonomo()) { %>
                                                    <span class="badge badge-primary">Autônomo</span>
                                                <% } else { %>
                                                    <span class="badge badge-success">Cliente</span>
                                                <% } %>
                                            </td>
                                            <td><%= u.getEndereco() != null ? u.getEndereco() : "-" %></td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="<%= request.getContextPath() %>/AdminServlet?action=editarUsuario&id=<%= u.getId() %>" class="btn btn-sm btn-primary">✏️ Editar</a>
                                                    <% if (!u.isAdm()) { %>
                                                        <a href="<%= request.getContextPath() %>/AdminServlet?action=excluirUsuario&id=<%= u.getId() %>" 
                                                           onclick="return confirm('Tem certeza que deseja excluir este usuário?')" 
                                                           class="btn btn-sm btn-danger">🗑️ Excluir</a>
                                                    <% } %>
                                                </div>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="empty-state">
                            <p>📭 Nenhum usuário cadastrado.</p>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>
