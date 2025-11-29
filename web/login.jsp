<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Login
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
        <meta http-equiv="Pragma" content="no-cache">
        <meta http-equiv="Expires" content="0">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="author" content="Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino">
        <title>Login - Agenda Autônomo</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>🗓️ Agenda Autônomo</h1>
            </header>
            
            <div class="card">
                <h2>Entrar no Sistema</h2>
                
                <%-- Exibir mensagem de erro ou sucesso --%>
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                <% if (request.getAttribute("sucesso") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("sucesso") %>
                    </div>
                <% } %>
                
                <form action="<%= request.getContextPath() %>/LoginServlet" method="POST" accept-charset="UTF-8">
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" required placeholder="seu@email.com">
                    </div>
                    
                    <div class="form-group">
                        <label for="senha">Senha:</label>
                        <input type="password" id="senha" name="senha" required placeholder="Digite sua senha">
                    </div>
                    
                    <input type="submit" value="Entrar" class="btn btn-primary btn-block">
                </form>
                
                <div class="footer-links">
                    <p>Não tem conta? <a href="cadastro.jsp">Cadastre-se aqui</a></p>
                    <p><a href="home.jsp">← Voltar para Início</a> | <a href="ajuda.jsp">❓ Ajuda</a></p>
                </div>
            </div>
        </div>
        
        <script>
            // Previne cache e uso do botão voltar após logout
            if (window.history && window.history.pushState) {
                window.history.pushState(null, null, window.location.href);
                window.onpopstate = function() {
                    window.history.pushState(null, null, window.location.href);
                };
            }
            
            // Limpa qualquer sessão em cache
            if (typeof(Storage) !== "undefined") {
                sessionStorage.clear();
                localStorage.removeItem('usuarioLogado');
            }
        </script>
    </body>
</html>