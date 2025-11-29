<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Editar Serviço (Autônomo)
--%>
<%@page import="dao.ServicoDAO"%>
<%@page import="model.Servico"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    // Controle de Acesso
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isAutonomo()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    // Buscar serviço para editar
    String idParam = request.getParameter("id");
    Servico servico = null;
    if (idParam != null) {
        try {
            int servicoId = Integer.parseInt(idParam);
            ServicoDAO dao = new ServicoDAO();
            servico = dao.buscarPorId(servicoId);
            
            // Verificar se o serviço pertence ao autônomo logado
            if (servico == null || servico.getAutonomoId() != usuario.getId()) {
                response.sendRedirect(request.getContextPath() + "/autonomo/ServicoServlet");
                return;
            }
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/autonomo/ServicoServlet");
            return;
        }
    } else {
        response.sendRedirect(request.getContextPath() + "/autonomo/ServicoServlet");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Serviço</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>✏️ Editar Serviço</h1>
            </header>
            
            <div class="card">
                <h2>Atualizar Informações</h2>
                
                <%-- Exibir mensagem de erro se houver --%>
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <form action="<%= request.getContextPath() %>/autonomo/ServicoServlet" method="POST" accept-charset="UTF-8">
                    <input type="hidden" name="action" value="editar">
                    <input type="hidden" name="id" value="<%= servico.getId() %>">
                    
                    <div class="form-group">
                        <label for="titulo">Título do Serviço:</label>
                        <input type="text" id="titulo" name="titulo" 
                               value="<%= servico.getTitulo() %>" 
                               required maxlength="100" placeholder="Ex: Instalação Elétrica Residencial">
                    </div>
                    
                    <div class="form-group">
                        <label for="categoria">Categoria: <span style="color: red;">*</span></label>
                        <select id="categoria" name="categoria" required>
                            <option value="">Selecione uma categoria</option>
                            <option value="Beleza e Estética" <%= "Beleza e Estética".equals(servico.getCategoria()) ? "selected" : "" %>>Beleza e Estética</option>
                            <option value="Reformas e Reparos" <%= "Reformas e Reparos".equals(servico.getCategoria()) ? "selected" : "" %>>Reformas e Reparos</option>
                            <option value="Educação" <%= "Educação".equals(servico.getCategoria()) ? "selected" : "" %>>Educação</option>
                            <option value="Tecnologia" <%= "Tecnologia".equals(servico.getCategoria()) ? "selected" : "" %>>Tecnologia</option>
                            <option value="Saúde" <%= "Saúde".equals(servico.getCategoria()) ? "selected" : "" %>>Saúde</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="descricao">Descrição:</label>
                        <textarea id="descricao" name="descricao" rows="5" 
                                  required placeholder="Descreva detalhadamente o serviço oferecido..."><%= servico.getDescricao() != null ? servico.getDescricao() : "" %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="preco">Preço (R$):</label>
                        <input type="number" id="preco" name="preco" 
                               value="<%= servico.getPreco() %>" 
                               step="0.01" min="0" required placeholder="0.00">
                        <small>Use ponto (.) para separar casas decimais. Ex: 150.00</small>
                    </div>
                    
                    <div class="form-group">
                        <label>Horário de Funcionamento: <span style="color: red;">*</span></label>
                        <div style="display: flex; gap: 10px; align-items: center;">
                            <div style="flex: 1;">
                                <label for="horario_inicio" style="font-size: 0.9em;">Início:</label>
                                <input type="time" id="horario_inicio" name="horario_inicio" 
                                       value="<%= servico.getHorarioInicio() != null ? servico.getHorarioInicio().toString() : "06:00" %>" 
                                       min="06:00" required>
                            </div>
                            <div style="flex: 1;">
                                <label for="horario_fim" style="font-size: 0.9em;">Fim:</label>
                                <input type="time" id="horario_fim" name="horario_fim" 
                                       value="<%= servico.getHorarioFim() != null ? servico.getHorarioFim().toString() : "18:00" %>" required>
                            </div>
                        </div>
                        <small style="color: #666; font-size: 0.85em;">⚠️ O horário de início deve ser a partir das 06:00 e o período máximo de funcionamento é de 12 horas.</small>
                    </div>
                    
                    <script>
                        // Validação de horário
                        document.getElementById('horario_inicio').addEventListener('change', function() {
                            var inicio = this.value;
                            var fim = document.getElementById('horario_fim').value;
                            
                            if (inicio < '06:00') {
                                alert('⚠️ O horário de início deve ser a partir das 06:00!');
                                this.value = '06:00';
                                return;
                            }
                            
                            if (fim && fim <= inicio) {
                                alert('⚠️ O horário de fim deve ser posterior ao horário de início!');
                            }
                            
                            // Validar máximo de 12 horas
                            if (fim) {
                                var inicioParts = inicio.split(':');
                                var fimParts = fim.split(':');
                                var inicioMinutos = parseInt(inicioParts[0]) * 60 + parseInt(inicioParts[1]);
                                var fimMinutos = parseInt(fimParts[0]) * 60 + parseInt(fimParts[1]);
                                var diferencaMinutos = fimMinutos - inicioMinutos;
                                var diferencaHoras = diferencaMinutos / 60;
                                
                                if (diferencaHoras > 12) {
                                    alert('⚠️ O período de funcionamento não pode ultrapassar 12 horas!');
                                }
                            }
                        });
                        
                        document.getElementById('horario_fim').addEventListener('change', function() {
                            var inicio = document.getElementById('horario_inicio').value;
                            var fim = this.value;
                            
                            if (fim <= inicio) {
                                alert('⚠️ O horário de fim deve ser posterior ao horário de início!');
                                return;
                            }
                            
                            // Validar máximo de 12 horas
                            var inicioParts = inicio.split(':');
                            var fimParts = fim.split(':');
                            var inicioMinutos = parseInt(inicioParts[0]) * 60 + parseInt(inicioParts[1]);
                            var fimMinutos = parseInt(fimParts[0]) * 60 + parseInt(fimParts[1]);
                            var diferencaMinutos = fimMinutos - inicioMinutos;
                            var diferencaHoras = diferencaMinutos / 60;
                            
                            if (diferencaHoras > 12) {
                                alert('⚠️ O período de funcionamento não pode ultrapassar 12 horas!');
                            }
                        });
                    </script>
                    
                    <div class="form-group">
                        <label for="duracao_minutos">Duração do Serviço (minutos): <span style="color: red;">*</span></label>
                        <input type="number" id="duracao_minutos" name="duracao_minutos" 
                               value="<%= servico.getDuracaoMinutos() %>" 
                               min="15" step="15" required placeholder="Ex: 60 (1 hora)">
                        <small style="color: #666; font-size: 0.85em;">Tempo necessário para realizar este serviço (mínimo 15 minutos)</small>
                    </div>
                    
                    <div style="display: flex; gap: 10px;">
                        <input type="submit" value="💾 Salvar Alterações" class="btn btn-primary">
                        <a href="<%= request.getContextPath() %>/autonomo/ServicoServlet" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/autonomo/dashboard.jsp">← Voltar</a> | 
                    <a href="<%= request.getContextPath() %>/LogoutServlet">🚪 Sair</a>
                </div>
            </div>
        </div>
    </body>
</html>

