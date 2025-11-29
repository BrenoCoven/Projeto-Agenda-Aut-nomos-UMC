<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Editar Agendamento (Admin)
--%>
<%@page import="dao.AgendamentoDAO"%>
<%@page import="model.Agendamento"%>
<%@page import="model.Usuario"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario admin = (Usuario) session.getAttribute("usuarioLogado");
    if (admin == null || !admin.isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    Agendamento agendamento = null;
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int agendamentoId = Integer.parseInt(idParam);
            AgendamentoDAO dao = new AgendamentoDAO();
            agendamento = dao.buscarPorId(agendamentoId);
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/AdminServlet?action=agendamentos");
            return;
        }
    }
    
    if (agendamento == null) {
        response.sendRedirect(request.getContextPath() + "/AdminServlet?action=agendamentos");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Agendamento</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>✏️ Editar Agendamento</h1>
            </header>
            
            <div class="card">
                <h2>Atualizar Status</h2>
                
                <div class="alert alert-info">
                    <p><strong>ID:</strong> #<%= agendamento.getId() %></p>
                    <p><strong>Cliente:</strong> <%= agendamento.getCliente().getNome() %></p>
                    <p><strong>Serviço:</strong> <%= agendamento.getServico().getTitulo() %></p>
                    <p><strong>Data/Hora:</strong> 
                        <% 
                            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm");
                            String dataHoraFormatada = agendamento.getDataHora().format(formatter);
                        %>
                        <%= dataHoraFormatada %>
                    </p>
                </div>
                
                <form action="<%= request.getContextPath() %>/AdminServlet" method="POST" accept-charset="UTF-8">
                    <input type="hidden" name="action" value="salvar_agendamento">
                    <input type="hidden" name="id" value="<%= agendamento.getId() %>">
                    
                    <div class="form-group">
                        <label for="status">Status:</label>
                        <select id="status" name="status" required>
                            <option value="PENDENTE" <%= "PENDENTE".equals(agendamento.getStatus()) ? "selected" : "" %>>Pendente</option>
                            <option value="CONFIRMADO" <%= "CONFIRMADO".equals(agendamento.getStatus()) ? "selected" : "" %>>Confirmado</option>
                            <option value="CANCELADO" <%= "CANCELADO".equals(agendamento.getStatus()) ? "selected" : "" %>>Cancelado</option>
                        </select>
                    </div>
                    
                    <div style="display: flex; gap: 10px;">
                        <input type="submit" value="💾 Salvar" class="btn btn-primary">
                        <a href="<%= request.getContextPath() %>/AdminServlet?action=agendamentos" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">← Dashboard</a> | 
                    <a href="<%= request.getContextPath() %>/LogoutServlet">🚪 Sair</a>
                </div>
            </div>
        </div>
    </body>
</html>

