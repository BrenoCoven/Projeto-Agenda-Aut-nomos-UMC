<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.util.Locale"%>
<%@page import="model.Servico"%>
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
    
    // Pega o objeto Servico que o Servlet colocou na requisição
    Servico servico = (Servico) request.getAttribute("servico");
    
    // Se o objeto não veio do Servlet (erro de navegação), redireciona
    if (servico == null) {
        response.sendRedirect(request.getContextPath() + "/autonomo/ServicoServlet?action=listar");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Alterar Serviço</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>✏️ Alterar Serviço</h1>
            </header>
            
            <div class="card">
                <h2><%= servico.getTitulo() %></h2>
                <p>Atualize as informações do seu serviço abaixo.</p>
 
                <%-- Exibir mensagem de erro --%>
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <form action="<%= request.getContextPath() %>/autonomo/ServicoServlet" method="POST" accept-charset="UTF-8">
                    <input type="hidden" name="id" value="<%= servico.getId() %>">
                    <input type="hidden" name="action" value="alterar">
                    
                    <div class="form-group">
                        <label for="titulo">Título do Serviço:</label>
                        <input type="text" id="titulo" name="titulo" 
                               value="<%= servico.getTitulo() %>" required maxlength="100">
                    </div>
                    
                    <div class="form-group">
                        <label for="descricao">Descrição:</label>
                        <textarea id="descricao" name="descricao"><%= servico.getDescricao() != null ? servico.getDescricao() : "" %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="preco">Preço (R$):</label>
                        <input type="number" id="preco" name="preco" step="0.01" min="0" required
                               value="<%= df.format(servico.getPreco()).replace(',', '.') %>">
                    </div>
                    
                    <input type="submit" value="Salvar Alterações" class="btn btn-primary btn-block">
                </form>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/autonomo/ServicoServlet">← Voltar</a> | 
                    <a href="<%= request.getContextPath() %>/LogoutServlet">🚪 Sair</a>
                </div>
            </div>
        </div>
    </body>
</html>