/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: LoginServlet
 */
package controller;

import dao.UsuarioDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Usuario;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            // 1. Obter os parâmetros do formulário
            String email = request.getParameter("email");
            String senha = request.getParameter("senha");
            
            System.out.println("=== LOGIN ATTEMPT ===");
            System.out.println("Email: " + email);
            System.out.println("Senha: " + (senha != null ? "***" : "null"));
            
            // 2. Validação básica
            if (email == null || email.trim().isEmpty() || senha == null || senha.trim().isEmpty()) {
                request.setAttribute("erro", "Email e senha são obrigatórios.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            
            // 3. Buscar o usuário no banco
            UsuarioDAO usuarioDAO = new UsuarioDAO();
            Usuario usuario = null;
            
            try {
                usuario = usuarioDAO.buscarPorEmailESenha(email, senha);
                System.out.println("Usuário encontrado: " + (usuario != null ? usuario.getNome() : "null"));
            } catch (Exception e) {
                System.err.println("ERRO ao buscar usuário: " + e.getMessage());
                e.printStackTrace();
                request.setAttribute("erro", "Erro ao conectar com o banco de dados: " + e.getMessage());
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            
            if (usuario != null) {
                // 4. Login bem-sucedido: Armazenar o usuário na sessão
                HttpSession session = request.getSession();
                // Invalida qualquer sessão anterior (segurança)
                session.invalidate();
                // Cria nova sessão
                session = request.getSession(true);
                session.setAttribute("usuarioLogado", usuario);
                
                // Previne cache do navegador
                response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                response.setHeader("Pragma", "no-cache");
                response.setHeader("Expires", "0");
                
                System.out.println("Login bem-sucedido! Tipo: " + usuario.getTipo());
                
                // 5. Redirecionar baseado no tipo de usuário usando caminho absoluto
                String contextPath = request.getContextPath();
                if (usuario.isAdm()) {
                    response.sendRedirect(contextPath + "/admin/dashboard.jsp"); 
                } else if (usuario.isAutonomo()) {
                    response.sendRedirect(contextPath + "/autonomo/dashboard.jsp"); 
                } else {
                    response.sendRedirect(contextPath + "/cliente/dashboard.jsp");
                }
            } else {
                // 6. Login falhou: Mensagem de erro e volta para a tela de login
                System.out.println("Login falhou - credenciais inválidas");
                request.setAttribute("erro", "Email ou senha inválidos.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            // 7. Qualquer outro erro
            System.err.println("ERRO GERAL no LoginServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("erro", "Erro interno: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
