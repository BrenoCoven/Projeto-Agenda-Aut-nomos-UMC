<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Sidebar Administrador
--%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar se usuario já foi armazenado no pageContext (para evitar duplicação quando incluído)
    // Não declarar Usuario usuario aqui para evitar conflito com dashboard.jsp
    Object usuarioObj = pageContext.getAttribute("usuario", PageContext.PAGE_SCOPE);
    
    if (usuarioObj == null || !(usuarioObj instanceof Usuario)) {
        // Se não existir no pageContext, buscar da sessão e armazenar
        Usuario usuarioTemp = (Usuario) session.getAttribute("usuarioLogado");
        if (usuarioTemp != null) {
            pageContext.setAttribute("usuario", usuarioTemp, PageContext.PAGE_SCOPE);
            usuarioObj = usuarioTemp;
        }
    }
    
    // Verificar se tem usuário válido
    if (usuarioObj == null || !(usuarioObj instanceof Usuario) || !((Usuario)usuarioObj).isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    // Não declarar Usuario usuario aqui - usar diretamente do pageContext para evitar duplicação
    // O dashboard.jsp já declarou usuario, então vamos usar ele do pageContext
    
    // Detectar página atual pela URL
    String currentPage = "dashboard";
    String requestURI = request.getRequestURI();
    String queryString = request.getQueryString();
    
    if (requestURI != null) {
        // Verificar se é uma das páginas específicas primeiro
        if (requestURI.contains("/usuarios") || (queryString != null && queryString.contains("action=usuarios"))) {
            currentPage = "usuarios";
        } else if (requestURI.contains("/servicos") || (queryString != null && queryString.contains("action=servicos"))) {
            currentPage = "servicos";
        } else if (requestURI.contains("/agendamentos") || (queryString != null && queryString.contains("action=agendamentos"))) {
            currentPage = "agendamentos";
        } else if (requestURI.contains("/dashboard") || requestURI.endsWith("/admin/dashboard.jsp") || requestURI.endsWith("/admin/") || (!requestURI.contains("/usuarios") && !requestURI.contains("/servicos") && !requestURI.contains("/agendamentos") && requestURI.contains("/admin"))) {
            // Se está em /admin mas não é usuarios, servicos ou agendamentos, é dashboard
            currentPage = "dashboard";
        }
    }
    
    // Se o parâmetro page foi passado, usa ele (prioridade)
    if (request.getParameter("page") != null) {
        currentPage = request.getParameter("page");
    }
    
    // Determinar a foto do usuário - usar ícone de robô se não tiver foto customizada
    // Não declarar Usuario usuario - usar diretamente do pageContext
    String fotoUsuario = null;
    Usuario usuarioTemp = (Usuario) pageContext.getAttribute("usuario", PageContext.PAGE_SCOPE);
    String fotoUrl = usuarioTemp != null ? usuarioTemp.getFotoUrl() : null;
    
    // Se tiver foto customizada (base64), usar ela
    if (fotoUrl != null && !fotoUrl.trim().isEmpty() && fotoUrl.startsWith("data:image")) {
        fotoUsuario = fotoUrl;
    } else {
        // Caso contrário, usar ícone de robô padrão
        fotoUsuario = "🤖";
    }
%>
<div class="sidebar">
    <div class="sidebar-header" style="background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%);">
        <h2>🔧 Admin</h2>
    </div>
    
    <div class="sidebar-user">
        <% if (fotoUsuario != null && fotoUsuario.startsWith("data:image")) { %>
            <img src="<%= fotoUsuario %>" 
                 alt="<%= ((Usuario)pageContext.getAttribute("usuario", PageContext.PAGE_SCOPE)).getNome() %>" 
                 class="avatar-small" 
                 style="width: 50px; height: 50px; min-width: 50px; min-height: 50px; border-radius: 50%; object-fit: cover; border: 2px solid white; display: block; flex-shrink: 0;">
        <% } else { %>
            <div class="avatar-small" style="width: 50px; height: 50px; min-width: 50px; min-height: 50px; border-radius: 50%; background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%); display: flex; align-items: center; justify-content: center; font-size: 24px; border: 2px solid white; flex-shrink: 0;">
                🤖
            </div>
        <% } %>
        <div class="sidebar-user-info">
            <strong><%= ((Usuario)pageContext.getAttribute("usuario", PageContext.PAGE_SCOPE)).getNome() %></strong>
            <span>Administrador</span>
        </div>
    </div>
    
    <nav class="sidebar-menu">
        <a href="<%= request.getContextPath() %>/admin/dashboard.jsp" 
           class="sidebar-menu-item <%= "dashboard".equals(currentPage) ? "active" : "" %>">
            📊 Dashboard
        </a>
        <a href="<%= request.getContextPath() %>/AdminServlet?action=usuarios" 
           class="sidebar-menu-item <%= "usuarios".equals(currentPage) ? "active" : "" %>">
            👥 Usuários
        </a>
        <a href="<%= request.getContextPath() %>/AdminServlet?action=servicos" 
           class="sidebar-menu-item <%= "servicos".equals(currentPage) ? "active" : "" %>">
            💼 Serviços
        </a>
        <a href="<%= request.getContextPath() %>/AdminServlet?action=agendamentos" 
           class="sidebar-menu-item <%= "agendamentos".equals(currentPage) ? "active" : "" %>">
            📅 Agendamentos
        </a>
    </nav>
    
    <div class="sidebar-footer">
        <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-danger btn-block">🚪 Sair</a>
    </div>
</div>

