/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: CadastroUsuarioServlet
 */
package controller;

import dao.UsuarioDAO;
import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;
import java.util.Base64;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import model.Usuario;

@WebServlet(name = "CadastroUsuarioServlet", urlPatterns = {"/CadastroUsuarioServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1MB
    maxFileSize = 15 * 1024 * 1024,      // 15MB
    maxRequestSize = 20 * 1024 * 1024   // 20MB
)
public class CadastroUsuarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            // 1. Obter parâmetros do formulário
            String nome = request.getParameter("nome");
            String email = request.getParameter("email");
            String senha = request.getParameter("senha");
            String tipo = request.getParameter("tipo"); // Será 'AUTONOMO' ou 'CLIENTE'
            String endereco = request.getParameter("endereco");
            
            // 2. Processar upload da foto
            String fotoBase64 = null;
            Part fotoPart = request.getPart("foto");
            
            if (fotoPart != null && fotoPart.getSize() > 0) {
                // Validar tamanho máximo (15MB)
                long tamanhoMaximo = 15 * 1024 * 1024; // 15MB
                if (fotoPart.getSize() > tamanhoMaximo) {
                    request.setAttribute("erro", "A imagem é muito grande! Tamanho máximo: 15MB. Por favor, use uma imagem menor.");
                    request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                    return;
                }
                
                // Validar tipo de arquivo
                String contentType = fotoPart.getContentType();
                if (contentType != null && contentType.startsWith("image/")) {
                    // Ler o arquivo e converter para base64
                    InputStream fileInputStream = fotoPart.getInputStream();
                    byte[] fileBytes = new byte[(int) fotoPart.getSize()];
                    fileInputStream.read(fileBytes);
                    fileInputStream.close();
                    
                    // Converter para base64
                    fotoBase64 = "data:" + contentType + ";base64," + 
                                Base64.getEncoder().encodeToString(fileBytes);
                } else {
                    request.setAttribute("erro", "Por favor, selecione uma imagem válida (JPG, PNG, GIF).");
                    request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                    return;
                }
            } else {
                // Se não houver foto, usar foto padrão baseada no gênero
                String contextPath = request.getContextPath();
                String fotoPadrao = determinarFotoPadrao(nome, contextPath);
                // Salva o caminho da foto padrão (será usado pelo sistema para buscar a imagem)
                fotoBase64 = fotoPadrao;
            }

            // 3. Validações
            if (nome == null || nome.trim().isEmpty()) {
                request.setAttribute("erro", "Nome é obrigatório.");
                request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                return;
            }
            
            if (email == null || email.trim().isEmpty()) {
                request.setAttribute("erro", "Email é obrigatório.");
                request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                return;
            }
            
            if (senha == null || senha.trim().isEmpty() || senha.length() < 6) {
                request.setAttribute("erro", "Senha deve ter no mínimo 6 caracteres.");
                request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                return;
            }
            
            if (tipo == null || tipo.trim().isEmpty()) {
                request.setAttribute("erro", "Tipo de usuário é obrigatório.");
                request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                return;
            }
            
            // 4. Verificar se email já existe
            UsuarioDAO usuarioDAO = new UsuarioDAO();
            if (usuarioDAO.emailExiste(email)) {
                request.setAttribute("erro", "Este email já está cadastrado. Use outro email ou faça login.");
                request.getRequestDispatcher("cadastro.jsp").forward(request, response);
                return;
            }
            
            // 5. Criar objeto Usuario
            Usuario novoUsuario = new Usuario(nome.trim(), email.trim().toLowerCase(), senha, tipo);
            novoUsuario.setEndereco(endereco != null ? endereco.trim() : null);
            novoUsuario.setFotoUrl(fotoBase64);
            
            // 6. Salvar no banco
            usuarioDAO.cadastrar(novoUsuario);
            
            // 7. Sucesso: Redirecionar para login
            request.setAttribute("sucesso", "Cadastro realizado com sucesso! Faça login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            // Verificar se é erro de email duplicado
            String errorMessage = e.getMessage();
            if (errorMessage != null && errorMessage.contains("Duplicate entry") && errorMessage.contains("email")) {
                request.setAttribute("erro", "Este email já está cadastrado. Use outro email ou faça login.");
            } else {
                request.setAttribute("erro", "Erro ao cadastrar. Tente novamente mais tarde.");
            }
            request.getRequestDispatcher("cadastro.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao processar foto. Tente novamente.");
            request.getRequestDispatcher("cadastro.jsp").forward(request, response);
        }
    }
    
    /**
     * Determina a foto padrão baseado no nome do usuário
     * Retorna o caminho da foto padrão (homem ou mulher)
     */
    private String determinarFotoPadrao(String nome, String contextPath) {
        if (nome == null || nome.trim().isEmpty()) {
            return contextPath + "/img/foto homem.jpg";
        }
        
        String nomeLower = nome.toLowerCase().trim();
        String primeiroNome = nomeLower.split(" ")[0];
        
        // Lista de nomes femininos comuns
        String[] nomesFemininos = {
            "ana", "maria", "juliana", "fernanda", "patricia", "camila", 
            "mariana", "beatriz", "carla", "daniela", "eliane", "fabiana",
            "gabriela", "helena", "isabela", "jessica", "karina", "larissa",
            "luciana", "natalia", "olivia", "paula", "raquel", "sandra",
            "tatiana", "vanessa", "wanda", "yara", "zuleika", "debora",
            "adriana", "aline", "amanda", "andrea", "bianca", "bruna",
            "carolina", "claudia", "cristina", "diana", "elisa", "flavia",
            "gisele", "ingrid", "leticia", "lilian", "lucia",
            "marcela", "monica", "nathalia", "priscila", "renata", "silvia",
            "tamara", "viviane", "yasmin"
        };
        
        // Lista de nomes masculinos comuns
        String[] nomesMasculinos = {
            "carlos", "joao", "jose", "paulo", "pedro", "marcos", "luis",
            "antonio", "francisco", "roberto", "ricardo", "fernando", "rafael",
            "bruno", "daniel", "felipe", "gustavo", "henrique", "igor", "leonardo",
            "lucas", "marcelo", "mario", "miguel", "nelson", "otavio", "rodrigo",
            "sergio", "thiago", "vinicius", "wagner", "wesley", "yuri", "ze",
            "adriano", "alexandre", "andre", "arthur", "augusto", "bernardo",
            "caio", "cesar", "diego", "eduardo", "fabio", "fabricio", "gabriel",
            "guilherme", "heitor", "hugo", "ivan", "julio", "kaique", "leandro",
            "mauricio", "murilo", "nicolas", "osvaldo", "patrick", "renato",
            "samuel", "tomas", "ulisses", "valter", "victor", "washington"
        };
        
        // Primeiro verifica se é nome masculino conhecido
        for (String nomeMasc : nomesMasculinos) {
            if (primeiroNome.startsWith(nomeMasc) || primeiroNome.equals(nomeMasc)) {
                return contextPath + "/img/foto homem.jpg";
            }
        }
        
        // Depois verifica se é nome feminino conhecido
        for (String nomeFem : nomesFemininos) {
            if (primeiroNome.startsWith(nomeFem) || primeiroNome.equals(nomeFem)) {
                return contextPath + "/img/foto mulher.jpg";
            }
        }
        
        // Se não for reconhecido, assume masculino (padrão mais comum)
        return contextPath + "/img/foto homem.jpg";
    }
}