<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Index (Redirecionamento)
--%>
<%
    // Verifica se usuário está logado
    Object usuarioLogado = session.getAttribute("usuarioLogado");
    if (usuarioLogado != null) {
        // Se estiver logado, redireciona para o dashboard apropriado
        model.Usuario usuario = (model.Usuario) usuarioLogado;
        if (usuario.isAdm()) {
            response.sendRedirect("admin/dashboard.jsp");
        } else if (usuario.isAutonomo()) {
            response.sendRedirect("autonomo/dashboard.jsp");
        } else if (usuario.isCliente()) {
            response.sendRedirect("cliente/dashboard.jsp");
        } else {
            response.sendRedirect("login.jsp");
        }
    } else {
        // Se não estiver logado, redireciona para login
        response.sendRedirect("login.jsp");
    }
%>

