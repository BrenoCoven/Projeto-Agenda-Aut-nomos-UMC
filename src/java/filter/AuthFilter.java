/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 26/11/2025
 * Arquivo: AuthFilter - Filtro de Autenticação
 */
package filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Usuario;

/**
 * Filtro de autenticação que protege todas as páginas e servlets,
 * exceto as páginas públicas (login, cadastro, home, ajuda, index)
 * e arquivos estáticos (CSS, JS, imagens)
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {

    // Páginas e recursos públicos que não precisam de autenticação
    private static final String[] PUBLIC_PATHS = {
        "/login.jsp",
        "/cadastro.jsp",
        "/home.jsp",
        "/index.jsp",
        "/ajuda.jsp",
        "/LoginServlet",
        "/CadastroUsuarioServlet",
        "/LogoutServlet",
        "/css/",
        "/img/",
        "/js/",
        "/META-INF/",
        "/WEB-INF/"
    };

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Inicialização (não precisa fazer nada)
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // Remove o contextPath da URI para comparação
        String path = requestURI.substring(contextPath.length());
        
        // Verifica se é um recurso público
        if (isPublicPath(path)) {
            // Permite acesso sem autenticação
            chain.doFilter(request, response);
            return;
        }
        
        // Para todos os outros recursos, verifica autenticação
        HttpSession session = httpRequest.getSession(false);
        Usuario usuarioLogado = null;
        
        // Verifica se a sessão existe e se tem usuário logado
        if (session != null) {
            try {
                usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
            } catch (IllegalStateException e) {
                // Sessão foi invalidada, trata como não autenticado
                usuarioLogado = null;
            }
        }
        
        // Se não estiver autenticado, redireciona para login
        if (usuarioLogado == null) {
            // Previne cache do navegador
            httpResponse.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            httpResponse.setHeader("Pragma", "no-cache");
            httpResponse.setHeader("Expires", "0");
            httpResponse.setStatus(HttpServletResponse.SC_FOUND); // 302
            httpResponse.sendRedirect(contextPath + "/login.jsp");
            return;
        }
        
        // Usuário autenticado - adiciona headers para prevenir cache
        httpResponse.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        httpResponse.setHeader("Pragma", "no-cache");
        httpResponse.setHeader("Expires", "0");
        
        // Permite acesso
        chain.doFilter(request, response);
    }
    
    /**
     * Verifica se o caminho é público (não precisa de autenticação)
     */
    private boolean isPublicPath(String path) {
        // Página raiz ou vazia
        if (path == null || path.equals("") || path.equals("/")) {
            return true;
        }
        
        // Verifica se começa com algum caminho público
        for (String publicPath : PUBLIC_PATHS) {
            if (path.startsWith(publicPath)) {
                return true;
            }
        }
        
        // Arquivos estáticos (extensões comuns)
        if (path.endsWith(".css") || 
            path.endsWith(".js") || 
            path.endsWith(".jpg") || 
            path.endsWith(".jpeg") || 
            path.endsWith(".png") || 
            path.endsWith(".gif") || 
            path.endsWith(".ico") ||
            path.endsWith(".svg") ||
            path.endsWith(".woff") ||
            path.endsWith(".woff2") ||
            path.endsWith(".ttf") ||
            path.endsWith(".eot")) {
            return true;
        }
        
        return false;
    }

    @Override
    public void destroy() {
        // Limpeza (não precisa fazer nada)
    }
}

