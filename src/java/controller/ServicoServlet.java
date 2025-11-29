/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: ServicoServlet
 */
package controller;

import dao.ServicoDAO;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Servico;
import model.Usuario;

@WebServlet(name = "ServicoServlet", urlPatterns = {"/autonomo/ServicoServlet", "/ServicoClienteServlet"})
public class ServicoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isAutonomo()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        
        if ("atualizar_horario".equals(action)) {
            atualizarHorarioServico(request, response, usuarioLogado);
        } else if ("editar".equals(action) || "atualizar".equals(action)) {
            editarServico(request, response, usuarioLogado);
        } else {
            cadastrarServico(request, response, usuarioLogado);
        }
    }
    
    private void cadastrarServico(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws ServletException, IOException {
        
        String titulo = request.getParameter("titulo");
        String descricao = request.getParameter("descricao");
        String precoStr = request.getParameter("preco");
        String categoria = request.getParameter("categoria");
        String horarioInicioStr = request.getParameter("horario_inicio");
        String horarioFimStr = request.getParameter("horario_fim");
        String duracaoMinutosStr = request.getParameter("duracao_minutos");
        
        // Validações
        if (categoria == null || categoria.isEmpty()) {
            request.setAttribute("erro", "A categoria é obrigatória.");
            request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
            return;
        }
        
        BigDecimal preco = null;
        try {
            preco = new BigDecimal(precoStr.replace(',', '.')); 
        } catch (NumberFormatException e) {
            request.setAttribute("erro", "O preço inserido não é um valor numérico válido.");
            request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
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
                    request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
                    return;
                }
                
                if (horarioFim.isBefore(horarioInicio) || horarioFim.equals(horarioInicio)) {
                    request.setAttribute("erro", "O horário de fim deve ser posterior ao horário de início.");
                    request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
                    return;
                }
                
                // Validar máximo de 12 horas
                long diferencaMinutos = java.time.Duration.between(horarioInicio, horarioFim).toMinutes();
                long diferencaHoras = diferencaMinutos / 60;
                if (diferencaHoras > 12) {
                    request.setAttribute("erro", "O período de funcionamento não pode ultrapassar 12 horas.");
                    request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
                    return;
                }
            } catch (Exception e) {
                request.setAttribute("erro", "Horários inválidos. Use o formato HH:mm (ex: 08:00).");
                request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
                return;
            }
        
        int duracaoMinutos = 0;
        try {
            duracaoMinutos = Integer.parseInt(duracaoMinutosStr);
            if (duracaoMinutos < 15) {
                request.setAttribute("erro", "A duração mínima é de 15 minutos.");
                request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("erro", "A duração deve ser um número válido (em minutos).");
            request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
            return;
        }

        Servico novoServico = new Servico();
        novoServico.setTitulo(titulo);
        novoServico.setDescricao(descricao);
        novoServico.setPreco(preco);
        novoServico.setCategoria(categoria);
        novoServico.setHorarioInicio(horarioInicio);
        novoServico.setHorarioFim(horarioFim);
        novoServico.setDuracaoMinutos(duracaoMinutos);
        novoServico.setAutonomoId(usuarioLogado.getId()); 
        
        ServicoDAO servicoDAO = new ServicoDAO();
        try {
            servicoDAO.cadastrar(novoServico);
            request.setAttribute("sucesso", "Serviço cadastrado com sucesso!");
            listarServicos(request, response, usuarioLogado);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao salvar o serviço no banco de dados.");
            request.getRequestDispatcher("cadastrar_servico.jsp").forward(request, response);
        }
    }
    
    private void editarServico(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws ServletException, IOException {
        
        try {
            int servicoId = Integer.parseInt(request.getParameter("id"));
            String titulo = request.getParameter("titulo");
            String descricao = request.getParameter("descricao");
            String categoria = request.getParameter("categoria");
            String horarioInicioStr = request.getParameter("horario_inicio");
            String horarioFimStr = request.getParameter("horario_fim");
            String duracaoMinutosStr = request.getParameter("duracao_minutos");
            
            BigDecimal preco = new BigDecimal(request.getParameter("preco").replace(',', '.'));
            
            LocalTime horarioInicio = LocalTime.parse(horarioInicioStr);
            LocalTime horarioFim = LocalTime.parse(horarioFimStr);
            
            // Validar horário mínimo (06:00)
            LocalTime horarioMinimo = LocalTime.of(6, 0);
            if (horarioInicio.isBefore(horarioMinimo)) {
                request.setAttribute("erro", "O horário de início deve ser a partir das 06:00.");
                request.getRequestDispatcher("editar_servico.jsp").forward(request, response);
                return;
            }
            
            if (horarioFim.isBefore(horarioInicio) || horarioFim.equals(horarioInicio)) {
                request.setAttribute("erro", "O horário de fim deve ser posterior ao horário de início.");
                request.getRequestDispatcher("editar_servico.jsp").forward(request, response);
                return;
            }
            
            // Validar máximo de 12 horas
            long diferencaMinutos = java.time.Duration.between(horarioInicio, horarioFim).toMinutes();
            long diferencaHoras = diferencaMinutos / 60;
            if (diferencaHoras > 12) {
                request.setAttribute("erro", "O período de funcionamento não pode ultrapassar 12 horas.");
                request.getRequestDispatcher("editar_servico.jsp").forward(request, response);
                return;
            }
            
            int duracaoMinutos = Integer.parseInt(duracaoMinutosStr);
            if (duracaoMinutos < 15) {
                request.setAttribute("erro", "A duração mínima é de 15 minutos.");
                request.getRequestDispatcher("editar_servico.jsp").forward(request, response);
                return;
            }
            
            ServicoDAO dao = new ServicoDAO();
            Servico servico = dao.buscarPorId(servicoId);
            
            if (servico != null && servico.getAutonomoId() == usuarioLogado.getId()) {
                servico.setTitulo(titulo);
                servico.setDescricao(descricao);
                servico.setPreco(preco);
                servico.setCategoria(categoria);
                servico.setHorarioInicio(horarioInicio);
                servico.setHorarioFim(horarioFim);
                servico.setDuracaoMinutos(duracaoMinutos);
                
                dao.atualizar(servico);
                request.setAttribute("sucesso", "Serviço atualizado com sucesso!");
            } else {
                request.setAttribute("erro", "Você não tem permissão para editar este serviço.");
            }
            
            listarServicos(request, response, usuarioLogado);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao atualizar o serviço: " + e.getMessage());
            try {
                listarServicos(request, response, usuarioLogado);
            } catch (SQLException ex) {
                response.sendRedirect("dashboard.jsp");
            }
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Usuario usuarioLogado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("excluir".equals(action) && usuarioLogado.isAutonomo()) {
                excluirServico(request, response, usuarioLogado);
            } else if (usuarioLogado.isAutonomo()) {
                listarServicos(request, response, usuarioLogado);
            } else if (usuarioLogado.isCliente()) {
                listarTodosServicos(request, response);
            } else {
                response.sendRedirect("dashboard.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro interno ao acessar o banco de dados.");
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        }
    }
    
    private void excluirServico(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        try {
            int servicoId = Integer.parseInt(request.getParameter("id"));
            ServicoDAO dao = new ServicoDAO();
            Servico servico = dao.buscarPorId(servicoId);
            
            if (servico != null && servico.getAutonomoId() == usuarioLogado.getId()) {
                dao.excluir(servicoId);
                request.setAttribute("sucesso", "Serviço excluído com sucesso!");
            } else {
                request.setAttribute("erro", "Você não tem permissão para excluir este serviço.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao excluir o serviço.");
        }
        
        listarServicos(request, response, usuarioLogado);
    }
    
    private void atualizarHorarioServico(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws ServletException, IOException {
        
        try {
            int servicoId = Integer.parseInt(request.getParameter("id"));
            String horarioInicioStr = request.getParameter("horario_inicio");
            String horarioFimStr = request.getParameter("horario_fim");
            String duracaoMinutosStr = request.getParameter("duracao_minutos");
            
            LocalTime horarioInicio = null;
            LocalTime horarioFim = null;
            try {
                horarioInicio = LocalTime.parse(horarioInicioStr);
                horarioFim = LocalTime.parse(horarioFimStr);
                
                // Validar horário mínimo (06:00)
                LocalTime horarioMinimo = LocalTime.of(6, 0);
                if (horarioInicio.isBefore(horarioMinimo)) {
                    response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("O horário de início deve ser a partir das 06:00.", "UTF-8"));
                    return;
                }
                
                if (horarioFim.isBefore(horarioInicio) || horarioFim.equals(horarioInicio)) {
                    response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("O horário de fim deve ser posterior ao horário de início.", "UTF-8"));
                    return;
                }
                
                // Validar máximo de 12 horas
                long diferencaMinutos = java.time.Duration.between(horarioInicio, horarioFim).toMinutes();
                long diferencaHoras = diferencaMinutos / 60;
                if (diferencaHoras > 12) {
                    response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("O período de funcionamento não pode ultrapassar 12 horas.", "UTF-8"));
                    return;
                }
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("Horários inválidos. Use o formato HH:mm (ex: 08:00).", "UTF-8"));
                return;
            }
            
            int duracaoMinutos = 0;
            try {
                duracaoMinutos = Integer.parseInt(duracaoMinutosStr);
                if (duracaoMinutos < 15) {
                    response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("A duração mínima é de 15 minutos.", "UTF-8"));
                    return;
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("A duração deve ser um número válido (em minutos).", "UTF-8"));
                return;
            }
            
            ServicoDAO dao = new ServicoDAO();
            Servico servico = dao.buscarPorId(servicoId);
            
            if (servico != null && servico.getAutonomoId() == usuarioLogado.getId()) {
                servico.setHorarioInicio(horarioInicio);
                servico.setHorarioFim(horarioFim);
                servico.setDuracaoMinutos(duracaoMinutos);
                
                dao.atualizar(servico);
                // Redireciona com mensagem de sucesso
                response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&sucesso=" + java.net.URLEncoder.encode("Horário de funcionamento atualizado com sucesso! Os clientes agora só poderão agendar dentro deste horário.", "UTF-8"));
            } else {
                response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId + "&erro=" + java.net.URLEncoder.encode("Você não tem permissão para editar este serviço.", "UTF-8"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro ao atualizar horário: " + e.getMessage());
            try {
                int servicoId = Integer.parseInt(request.getParameter("id"));
                response.sendRedirect(request.getContextPath() + "/autonomo/editar_horario_servico.jsp?id=" + servicoId);
            } catch (Exception ex) {
                response.sendRedirect("dashboard.jsp");
            }
        }
    }
    
    /**
     * Busca os serviços do Autônomo logado e encaminha para a JSP de listagem (Autônomo).
     */
    private void listarServicos(HttpServletRequest request, HttpServletResponse response, Usuario usuarioLogado)
            throws SQLException, ServletException, IOException {
        
        ServicoDAO dao = new ServicoDAO();
        List<Servico> servicos = dao.listarPorAutonomo(usuarioLogado.getId());
        
        request.setAttribute("servicos", servicos);
        
        request.getRequestDispatcher("listar_servicos.jsp").forward(request, response);
    }
    
    // NOVO MÉTODO: Lista todos os serviços com filtros opcionais
    private void listarTodosServicos(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        ServicoDAO dao = new ServicoDAO();
        
        // Obter parâmetros de busca
        String categoria = request.getParameter("categoria");
        String busca = request.getParameter("busca");
        
        // Normalizar categoria: se for "Todas as Categorias" ou vazio, trata como null
        if (categoria != null && (categoria.isEmpty() || categoria.equals("Todas as Categorias"))) {
            categoria = null;
        }
        
        // Normalizar busca: se vazio, trata como null
        if (busca != null && busca.trim().isEmpty()) {
            busca = null;
        }
        
        // Buscar serviços com filtros (sempre usa buscarServicos que trata null corretamente)
        List<Servico> servicosDisponiveis = dao.buscarServicos(categoria, busca);
        
        // Coloca na requisição
        request.setAttribute("servicosDisponiveis", servicosDisponiveis);
        request.setAttribute("categoriaSelecionada", categoria != null ? categoria : "");
        request.setAttribute("termoBusca", busca != null ? busca : "");
        
        // Encaminha para a JSP do Cliente
        request.getRequestDispatcher("/cliente/servicos_disponiveis.jsp").forward(request, response);
    }
}