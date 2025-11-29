<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Editar Horário do Serviço (Autônomo)
--%>
<%@page import="dao.ServicoDAO"%>
<%@page import="model.Servico"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAutonomo()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    Servico servico = null;
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int servicoId = Integer.parseInt(idParam);
            ServicoDAO dao = new ServicoDAO();
            servico = dao.buscarPorId(servicoId);
            
            // Verificar se o serviço pertence ao autônomo logado
            if (servico == null || servico.getAutonomoId() != usuario.getId()) {
                response.sendRedirect(request.getContextPath() + "/autonomo/dashboard.jsp");
                return;
            }
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/autonomo/dashboard.jsp");
            return;
        }
    } else {
        response.sendRedirect(request.getContextPath() + "/autonomo/dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Horário de Funcionamento</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>🕐 Editar Horário de Funcionamento</h1>
            </header>
            
            <div class="card">
                <h2>Configurar Horário do Serviço</h2>
                <p><strong>Serviço:</strong> <%= servico.getTitulo() %></p>
                
                <% 
                    String erro = request.getParameter("erro");
                    if (erro != null && !erro.isEmpty()) {
                %>
                    <div class="alert alert-error">
                        <%= erro %>
                    </div>
                <% } %>
                
                <% 
                    String sucesso = request.getParameter("sucesso");
                    if (sucesso != null && !sucesso.isEmpty()) {
                %>
                    <div class="alert alert-success">
                        <%= sucesso %>
                    </div>
                <% } %>
                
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
                
                <div class="alert alert-info" style="margin-bottom: 20px;">
                    <p><strong>⚠️ Importante:</strong></p>
                    <ul style="margin: 10px 0; padding-left: 20px;">
                        <li>Os clientes só poderão agendar dentro do horário de funcionamento configurado</li>
                        <li>Horários disponíveis serão calculados automaticamente considerando este horário e os agendamentos existentes</li>
                        <li>Certifique-se de que o horário de fim seja posterior ao horário de início</li>
                    </ul>
                </div>
                
                <form action="<%= request.getContextPath() %>/autonomo/ServicoServlet" method="POST" accept-charset="UTF-8">
                    <input type="hidden" name="action" value="atualizar_horario">
                    <input type="hidden" name="id" value="<%= servico.getId() %>">
                    
                    <div class="form-group">
                        <label>Horário de Funcionamento: <span style="color: red;">*</span></label>
                        <div style="display: flex; gap: 10px; align-items: center;">
                            <div style="flex: 1;">
                                <label for="horario_inicio" style="font-size: 0.9em; display: block; margin-bottom: 5px;">Início:</label>
                                <input type="time" id="horario_inicio" name="horario_inicio" 
                                       value="<%= servico.getHorarioInicio() != null ? servico.getHorarioInicio().toString() : "06:00" %>" 
                                       min="06:00" required>
                            </div>
                            <div style="flex: 1;">
                                <label for="horario_fim" style="font-size: 0.9em; display: block; margin-bottom: 5px;">Fim:</label>
                                <input type="time" id="horario_fim" name="horario_fim" 
                                       value="<%= servico.getHorarioFim() != null ? servico.getHorarioFim().toString() : "18:00" %>" required>
                            </div>
                        </div>
                        <small style="color: #666; font-size: 0.85em; display: block; margin-top: 5px;">
                            ⚠️ O horário de início deve ser a partir das 06:00 e o período máximo de funcionamento é de 12 horas.
                        </small>
                    </div>
                    
                    <div class="form-group">
                        <label for="duracao_minutos">Duração do Serviço (minutos): <span style="color: red;">*</span></label>
                        <input type="number" id="duracao_minutos" name="duracao_minutos" 
                               value="<%= servico.getDuracaoMinutos() > 0 ? servico.getDuracaoMinutos() : 60 %>" 
                               min="15" step="15" required placeholder="Ex: 60 (1 hora)">
                        <small style="color: #666; font-size: 0.85em;">Tempo necessário para realizar este serviço (mínimo 15 minutos)</small>
                    </div>
                    
                    <div style="display: flex; gap: 10px;">
                        <input type="submit" value="💾 Salvar Horário" class="btn btn-primary">
                        <a href="<%= request.getContextPath() %>/autonomo/dashboard.jsp" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
                
                <script>
                    // Validação no submit
                    document.querySelector('form').addEventListener('submit', function(e) {
                        var horarioInicio = document.getElementById('horario_inicio').value;
                        var horarioFim = document.getElementById('horario_fim').value;
                        
                        // Validar horário mínimo (06:00)
                        if (horarioInicio < '06:00') {
                            e.preventDefault();
                            alert('⚠️ O horário de início deve ser a partir das 06:00!');
                            return false;
                        }
                        
                        if (horarioFim <= horarioInicio) {
                            e.preventDefault();
                            alert('⚠️ O horário de fim deve ser posterior ao horário de início!');
                            return false;
                        }
                        
                        // Validar máximo de 12 horas
                        var inicioParts = horarioInicio.split(':');
                        var fimParts = horarioFim.split(':');
                        var inicioMinutos = parseInt(inicioParts[0]) * 60 + parseInt(inicioParts[1]);
                        var fimMinutos = parseInt(fimParts[0]) * 60 + parseInt(fimParts[1]);
                        var diferencaMinutos = fimMinutos - inicioMinutos;
                        var diferencaHoras = diferencaMinutos / 60;
                        
                        if (diferencaHoras > 12) {
                            e.preventDefault();
                            alert('⚠️ O período de funcionamento não pode ultrapassar 12 horas!');
                            return false;
                        }
                        
                        var duracao = parseInt(document.getElementById('duracao_minutos').value);
                        if (duracao < 15) {
                            e.preventDefault();
                            alert('⚠️ A duração mínima é de 15 minutos!');
                            return false;
                        }
                    });
                </script>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/autonomo/dashboard.jsp">← Voltar ao Dashboard</a> | 
                    <a href="<%= request.getContextPath() %>/LogoutServlet">🚪 Sair</a>
                </div>
            </div>
        </div>
    </body>
</html>

