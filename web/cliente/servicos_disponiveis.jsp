<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Serviços Disponíveis (Cliente)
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

    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isCliente()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    // Recupera a lista de serviços enviada pelo Servlet
    List<Servico> servicos = (List<Servico>) request.getAttribute("servicosDisponiveis");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Serviços Disponíveis</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>🔍 Buscar Serviços</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Encontre e agende serviços disponíveis</span>
                    </div>
                </div>
                
                <div class="card" style="margin-bottom: 20px;">
                    <h2>Pesquisar Serviços</h2>
                    <form class="search-form" method="GET" action="<%= request.getContextPath() %>/ServicoClienteServlet" style="display: flex; gap: 10px; flex-wrap: wrap; align-items: center;">
                        <div class="form-group" style="flex: 1; min-width: 200px;">
                            <select name="categoria" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px;">
                                <option value="">Todas as Categorias</option>
                                <option value="Beleza e Estética" <%= "Beleza e Estética".equals(request.getAttribute("categoriaSelecionada")) ? "selected" : "" %>>Beleza e Estética</option>
                                <option value="Reformas e Reparos" <%= "Reformas e Reparos".equals(request.getAttribute("categoriaSelecionada")) ? "selected" : "" %>>Reformas e Reparos</option>
                                <option value="Educação" <%= "Educação".equals(request.getAttribute("categoriaSelecionada")) ? "selected" : "" %>>Educação</option>
                                <option value="Tecnologia" <%= "Tecnologia".equals(request.getAttribute("categoriaSelecionada")) ? "selected" : "" %>>Tecnologia</option>
                                <option value="Saúde" <%= "Saúde".equals(request.getAttribute("categoriaSelecionada")) ? "selected" : "" %>>Saúde</option>
                            </select>
                        </div>
                        <div class="form-group" style="flex: 2; min-width: 200px;">
                            <input type="text" name="busca" placeholder="Buscar serviço..." style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px;" value="<%= request.getAttribute("termoBusca") != null ? request.getAttribute("termoBusca") : "" %>">
                        </div>
                        <button type="submit" class="btn btn-primary">🔍 Buscar</button>
                    </form>
                </div>
                
                <div class="card">
                    <h2>Serviços Disponíveis</h2>
                    
                    <% if (servicos == null || servicos.isEmpty()) { %>
                        <div class="empty-state">
                            <p>📭 Nenhum serviço encontrado. Tente ajustar os filtros de busca.</p>
                        </div>
                    <% } else { %>
                        <div class="service-grid">
                            <% for (Servico s : servicos) { %>
                                <div class="service-item">
                                    <div class="service-item-header">
                                        <h3 class="service-item-title"><%= s.getTitulo() %></h3>
                                    </div>
                                    <div class="service-item-category"><%= s.getCategoria() != null && !s.getCategoria().isEmpty() ? s.getCategoria() : "Outros" %></div>
                                    <p class="service-item-price">R$ <%= df.format(s.getPreco()) %></p>
                                    <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=solicitar&servicoId=<%= s.getId() %>" 
                                       class="btn btn-yellow btn-block">Verificar Disponibilidade</a>
                                </div>
                            <% } %>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </body>
</html>