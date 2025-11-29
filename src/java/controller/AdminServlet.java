/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: AdminServlet
 */
package controller;

import dao.AgendamentoDAO;
import dao.ServicoDAO;
import dao.UsuarioDAO;
import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;
import java.time.LocalTime;
import java.util.Base64;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import model.Agendamento;
import model.Servico;
import model.Usuario;

@WebServlet(name = "AdminServlet", urlPatterns = {"/AdminServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1MB
    maxFileSize = 15 * 1024 * 1024,      // 15MB
    maxRequestSize = 20 * 1024 * 1024   // 20MB
)
public class AdminServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isAdm()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        
        try {
            if ("salvar_usuario".equals(action)) {
                salvarUsuario(request, response);
            } else if ("salvar_servico".equals(action)) {
                salvarServico(request, response);
            } else if ("salvar_agendamento".equals(action)) {
                salvarAgendamento(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao processar requisição: " + e.getMessage());
            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isAdm()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            return;
        }
        
        try {
            switch (action) {
                case "usuarios":
                    listarUsuarios(request, response);
                    break;
                case "servicos":
                    listarServicos(request, response);
                    break;
                case "agendamentos":
                    listarAgendamentos(request, response);
                    break;
                case "editar_usuario":
                case "editarUsuario":
                    request.getRequestDispatcher("/admin/editar_usuario.jsp").forward(request, response);
                    break;
                case "excluir_usuario":
                case "excluirUsuario":
                    excluirUsuario(request, response);
                    break;
                case "editar_servico":
                    request.getRequestDispatcher("/admin/editar_servico.jsp").forward(request, response);
                    break;
                case "excluir_servico":
                    excluirServico(request, response);
                    break;
                case "editar_agendamento":
                    request.getRequestDispatcher("/admin/editar_agendamento.jsp").forward(request, response);
                    break;
                case "excluir_agendamento":
                    excluirAgendamento(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao processar requisição: " + e.getMessage());
            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        }
    }
    
    private void listarUsuarios(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        UsuarioDAO dao = new UsuarioDAO();
        List<Usuario> usuarios = dao.listarTodos();
        
        request.setAttribute("usuarios", usuarios);
        request.getRequestDispatcher("/admin/usuarios.jsp").forward(request, response);
    }
    
    private void listarServicos(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        ServicoDAO dao = new ServicoDAO();
        List<Servico> servicos = dao.listarTodos();
        
        request.setAttribute("servicos", servicos);
        request.getRequestDispatcher("/admin/servicos.jsp").forward(request, response);
    }
    
    private void listarAgendamentos(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        AgendamentoDAO dao = new AgendamentoDAO();
        
        // Cancela automaticamente agendamentos pendentes que já passaram
        int cancelados = dao.cancelarPendentesExpirados();
        if (cancelados > 0) {
            // Log silencioso - não precisa mostrar mensagem ao usuário
            System.out.println("Cancelados automaticamente " + cancelados + " agendamento(s) pendente(s) expirado(s).");
        }
        
        List<Agendamento> agendamentos = dao.listarTodos();
        
        request.setAttribute("agendamentos", agendamentos);
        request.getRequestDispatcher("/admin/agendamentos.jsp").forward(request, response);
    }
    
    private void excluirServico(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int servicoId = Integer.parseInt(request.getParameter("id"));
            ServicoDAO dao = new ServicoDAO();
            dao.excluir(servicoId);
            request.setAttribute("sucesso", "Serviço excluído com sucesso!");
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao excluir serviço: " + e.getMessage());
        }
        
        listarServicos(request, response);
    }
    
    private void excluirUsuario(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int usuarioId = Integer.parseInt(request.getParameter("id"));
            UsuarioDAO dao = new UsuarioDAO();
            dao.excluir(usuarioId);
            request.setAttribute("sucesso", "Usuário excluído com sucesso!");
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao excluir usuário: " + e.getMessage());
        }
        
        listarUsuarios(request, response);
    }
    
    private void salvarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nome = request.getParameter("nome");
            String email = request.getParameter("email");
            String tipo = request.getParameter("tipo");
            String endereco = request.getParameter("endereco");
            String senhaNova = request.getParameter("senha");
            
            UsuarioDAO dao = new UsuarioDAO();
            Usuario usuario = dao.buscarPorId(id);
            
            if (usuario != null) {
                usuario.setNome(nome);
                usuario.setEmail(email);
                // Não permite alterar o tipo se for admin
                if (!usuario.isAdm()) {
                    usuario.setTipo(tipo);
                } else {
                    // Mantém o tipo como ADM
                    usuario.setTipo("ADM");
                }
                usuario.setEndereco(endereco);
                
                // Só atualiza a senha se uma nova foi fornecida
                if (senhaNova != null && !senhaNova.trim().isEmpty()) {
                    usuario.setSenha(senhaNova);
                }
                // Caso contrário, mantém a senha atual (já está no objeto)
                
                // Processar upload da foto (se fornecida)
                boolean fotoAtualizada = false;
                try {
                    Part fotoPart = request.getPart("foto");
                    if (fotoPart != null && fotoPart.getSize() > 0) {
                        // Validar tamanho máximo (15MB)
                        long tamanhoMaximo = 15 * 1024 * 1024; // 15MB
                        if (fotoPart.getSize() > tamanhoMaximo) {
                            request.setAttribute("erro", "A imagem é muito grande! Tamanho máximo: 15MB. Por favor, use uma imagem menor.");
                            listarUsuarios(request, response);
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
                            String fotoBase64 = "data:" + contentType + ";base64," + 
                                        Base64.getEncoder().encodeToString(fileBytes);
                            
                            // Validar tamanho do base64 (não deve exceder 1MB)
                            if (fotoBase64.length() > 1024 * 1024) {
                                request.setAttribute("erro", "A imagem convertida é muito grande! Por favor, use uma imagem menor ou comprima antes de enviar.");
                                listarUsuarios(request, response);
                                return;
                            }
                            
                            usuario.setFotoUrl(fotoBase64);
                            fotoAtualizada = true;
                        } else {
                            request.setAttribute("erro", "Por favor, selecione uma imagem válida (JPG, PNG, GIF).");
                            listarUsuarios(request, response);
                            return;
                        }
                    }
                } catch (IllegalStateException e) {
                    // Se não houver campo "foto" no formulário, ignora (não é obrigatório)
                    // Isso pode acontecer se o formulário não tiver enctype="multipart/form-data"
                } catch (Exception e) {
                    // Se houver erro no upload, continua sem atualizar a foto
                    System.err.println("Erro ao processar foto: " + e.getMessage());
                }
                
                // Se não houver foto nova, não atualizar a foto (manter a atual no banco)
                // Definir como null para o DAO não atualizar a foto
                if (!fotoAtualizada) {
                    // Não alterar a foto - definir como null para o DAO não atualizar
                    usuario.setFotoUrl(null);
                }
                
                dao.atualizar(usuario);
                request.setAttribute("sucesso", "Usuário atualizado com sucesso!");
            } else {
                request.setAttribute("erro", "Usuário não encontrado!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao atualizar usuário: " + e.getMessage());
        }
        
        listarUsuarios(request, response);
    }
    
    private void salvarServico(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String titulo = request.getParameter("titulo");
            String descricao = request.getParameter("descricao");
            String categoria = request.getParameter("categoria");
            String horarioInicioStr = request.getParameter("horario_inicio");
            String horarioFimStr = request.getParameter("horario_fim");
            String duracaoMinutosStr = request.getParameter("duracao_minutos");
            java.math.BigDecimal preco = new java.math.BigDecimal(request.getParameter("preco").replace(',', '.'));
            
            // Validações
            if (categoria == null || categoria.isEmpty()) {
                request.setAttribute("erro", "A categoria é obrigatória.");
                listarServicos(request, response);
                return;
            }
            
            LocalTime horarioInicio = null;
            LocalTime horarioFim = null;
            try {
                horarioInicio = LocalTime.parse(horarioInicioStr);
                horarioFim = LocalTime.parse(horarioFimStr);
                
                // Validar horário mínimo (06:00)
                LocalTime horarioMinimo = LocalTime.of(6, 0);
                if (horarioInicio.isBefore(horarioMinimo)) {
                    request.setAttribute("erro", "O horário de início deve ser a partir das 06:00.");
                    listarServicos(request, response);
                    return;
                }
                
                if (horarioFim.isBefore(horarioInicio) || horarioFim.equals(horarioInicio)) {
                    request.setAttribute("erro", "O horário de fim deve ser posterior ao horário de início.");
                    listarServicos(request, response);
                    return;
                }
                
                // Validar máximo de 12 horas
                long diferencaMinutos = java.time.Duration.between(horarioInicio, horarioFim).toMinutes();
                long diferencaHoras = diferencaMinutos / 60;
                if (diferencaHoras > 12) {
                    request.setAttribute("erro", "O período de funcionamento não pode ultrapassar 12 horas.");
                    listarServicos(request, response);
                    return;
                }
            } catch (Exception e) {
                request.setAttribute("erro", "Horários inválidos. Use o formato HH:mm (ex: 08:00).");
                listarServicos(request, response);
                return;
            }
            
            int duracaoMinutos = 0;
            try {
                duracaoMinutos = Integer.parseInt(duracaoMinutosStr);
                if (duracaoMinutos < 15) {
                    request.setAttribute("erro", "A duração mínima é de 15 minutos.");
                    listarServicos(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                request.setAttribute("erro", "A duração deve ser um número válido (em minutos).");
                listarServicos(request, response);
                return;
            }
            
            ServicoDAO dao = new ServicoDAO();
            Servico servico = dao.buscarPorId(id);
            servico.setTitulo(titulo);
            servico.setDescricao(descricao);
            servico.setPreco(preco);
            servico.setCategoria(categoria);
            servico.setHorarioInicio(horarioInicio);
            servico.setHorarioFim(horarioFim);
            servico.setDuracaoMinutos(duracaoMinutos);
            
            dao.atualizar(servico);
            request.setAttribute("sucesso", "Serviço atualizado com sucesso!");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao atualizar serviço: " + e.getMessage());
        }
        
        listarServicos(request, response);
    }
    
    private void salvarAgendamento(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            
            AgendamentoDAO dao = new AgendamentoDAO();
            dao.atualizarStatus(id, status);
            request.setAttribute("sucesso", "Agendamento atualizado com sucesso!");
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao atualizar agendamento: " + e.getMessage());
        }
        
        listarAgendamentos(request, response);
    }
    
    private void excluirAgendamento(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        
        try {
            int agendamentoId = Integer.parseInt(request.getParameter("id"));
            AgendamentoDAO dao = new AgendamentoDAO();
            dao.excluir(agendamentoId);
            request.setAttribute("sucesso", "Agendamento excluído com sucesso!");
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao excluir agendamento: " + e.getMessage());
        }
        
        listarAgendamentos(request, response);
    }
}

