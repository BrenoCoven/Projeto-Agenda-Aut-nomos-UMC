<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Listar Serviços (Autônomo)
--%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.util.Locale"%>
<%@page import="model.Servico"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    DecimalFormatSymbols symbols = new DecimalFormatSymbols(new Locale("pt", "BR"));
    symbols.setGroupingSeparator('.');
    symbols.setDecimalSeparator(',');
    DecimalFormat df = new DecimalFormat("#,##0.00", symbols); 

    // Controle de Acesso
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAutonomo()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    List<Servico> servicos = (List<Servico>) request.getAttribute("servicos");
    String mensagemSucesso = (String) request.getAttribute("sucesso");
    String mensagemErro = (String) request.getAttribute("erro");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Meus Serviços</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>📋 Meus Serviços</h1>
                    <div class="main-header-actions">
                        <a href="<%= request.getContextPath() %>/autonomo/cadastrar_servico.jsp" class="btn btn-success">➕ Novo Serviço</a>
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
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="<%= request.getContextPath() %>/autonomo/editar_servico.jsp?id=<%= s.getId() %>" class="btn btn-sm btn-primary">✏️ Editar</a>
                                                    <a href="<%= request.getContextPath() %>/autonomo/ServicoServlet?action=excluir&id=<%= s.getId() %>" 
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
                            <p>📭 Você ainda não tem nenhum serviço cadastrado.</p>
                            <a href="<%= request.getContextPath() %>/autonomo/cadastrar_servico.jsp" class="btn btn-primary">Cadastrar Primeiro Serviço</a>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>