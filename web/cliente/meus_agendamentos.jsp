<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Meus Agendamentos (Cliente)
--%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.Duration"%>
<%@page import="model.Agendamento"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuario"%>
<%@page import="dao.AvaliacaoDAO"%>
<%@page import="dao.ServicoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isCliente()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    List<Agendamento> agendamentos = (List<Agendamento>) request.getAttribute("agendamentos");
    String mensagemSucesso = (String) request.getAttribute("sucesso");
    String mensagemErro = (String) request.getAttribute("erro");
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Meus Agendamentos</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>📅 Meus Agendamentos</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Visualize e gerencie seus agendamentos</span>
                    </div>
                </div>
                
                <% if (mensagemSucesso != null) { %>
                    <div class="alert alert-success">
                        <%= mensagemSucesso %>
                    </div>
                <% } %>
                
                <% if (mensagemErro != null) { %>
                    <div class="alert alert-error">
                        <%= mensagemErro %>
                    </div>
                <% } %>
                
                <div class="card">
                    <h2>Lista de Agendamentos</h2>
                    
                    <% if (agendamentos != null && !agendamentos.isEmpty()) { %>
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Serviço</th>
                                        <th>Prestador</th>
                                        <th>Data/Hora</th>
                                        <th>Status</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% 
                                        LocalDateTime agora = LocalDateTime.now();
                                        AvaliacaoDAO avaliacaoDAO = new AvaliacaoDAO();
                                        ServicoDAO servicoDAO = new ServicoDAO();
                                    %>
                                    <% for (Agendamento a : agendamentos) { 
                                        LocalDateTime dataHoraAgendamento = a.getDataHora();
                                        // Buscar duração do serviço
                                        int duracaoMinutos = 60; // padrão
                                        try {
                                            model.Servico servico = servicoDAO.buscarPorId(a.getServicoId());
                                            if (servico != null) {
                                                duracaoMinutos = servico.getDuracaoMinutos();
                                            }
                                        } catch (Exception e) {}
                                        
                                        LocalDateTime fimServico = dataHoraAgendamento.plusMinutes(duracaoMinutos);
                                        boolean podeAvaliar = false;
                                        boolean jaAvaliado = false;
                                        
                                        // Pode avaliar se: status é CONFIRMADO e o serviço já terminou completamente
                                        if ("CONFIRMADO".equals(a.getStatus())) {
                                            // Só permite avaliar se o horário de término do serviço já passou
                                            if (agora.isAfter(fimServico) || agora.isEqual(fimServico)) {
                                                podeAvaliar = true;
                                                try {
                                                    jaAvaliado = avaliacaoDAO.existeAvaliacao(a.getId());
                                                } catch (Exception e) {}
                                            }
                                        }
                                        
                                        // Converter para timestamp para JavaScript
                                        long timestampFimServico = fimServico.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli();
                                    %>
                                        <tr id="agendamento-<%= a.getId() %>" 
                                            data-agendamento-id="<%= a.getId() %>"
                                            data-status="<%= a.getStatus() %>"
                                            data-fim-servico="<%= timestampFimServico %>"
                                            data-ja-avaliado="<%= jaAvaliado %>">
                                            <td><%= a.getId() %></td>
                                            <td><strong><%= a.getServico().getTitulo() %></strong></td>
                                            <td><%= a.getServico().getAutonomo().getNome() %></td>
                                            <td><%= a.getDataHora().format(formatter) %></td>
                                            <td>
                                                <% if ("PENDENTE".equals(a.getStatus())) { %>
                                                    <span class="badge badge-pendente">⏳ Pendente</span>
                                                <% } else if ("CONFIRMADO".equals(a.getStatus())) { %>
                                                    <span class="badge badge-confirmado">✓ Confirmado</span>
                                                <% } else if ("CANCELADO".equals(a.getStatus())) { %>
                                                    <span class="badge badge-cancelado">✗ Cancelado</span>
                                                <% } else { %>
                                                    <span class="badge"><%= a.getStatus() %></span>
                                                <% } %>
                                            </td>
                                            <td>
                                                <div class="action-buttons" id="acoes-<%= a.getId() %>">
                                                    <% if (podeAvaliar && !jaAvaliado) { %>
                                                        <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=avaliar&id=<%= a.getId() %>" 
                                                           class="btn btn-sm btn-primary btn-avaliar" 
                                                           id="btn-avaliar-<%= a.getId() %>"
                                                           style="display: inline-block;">
                                                            ⭐ Avaliar
                                                        </a>
                                                    <% } else if (jaAvaliado) { %>
                                                        <span class="badge badge-success badge-avaliado" 
                                                              id="badge-avaliado-<%= a.getId() %>"
                                                              style="font-size: 0.85em; display: inline-block;">✓ Avaliado</span>
                                                    <% } else if ("CONFIRMADO".equals(a.getStatus())) { %>
                                                        <!-- Botão será mostrado via JavaScript quando o serviço terminar -->
                                                        <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=avaliar&id=<%= a.getId() %>" 
                                                           class="btn btn-sm btn-primary btn-avaliar" 
                                                           id="btn-avaliar-<%= a.getId() %>"
                                                           style="display: none;">
                                                            ⭐ Avaliar
                                                        </a>
                                                    <% } %>
                                                    <% if ("PENDENTE".equals(a.getStatus()) || "CONFIRMADO".equals(a.getStatus())) { %>
                                                        <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=cancelar&id=<%= a.getId() %>" 
                                                           class="btn btn-sm btn-danger" 
                                                           onclick="return confirm('Deseja realmente cancelar este agendamento?');">
                                                            ✗ Cancelar
                                                        </a>
                                                    <% } %>
                                                </div>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="empty-state">
                            <p>📭 Você ainda não tem agendamentos.</p>
                            <a href="<%= request.getContextPath() %>/ServicoClienteServlet" class="btn btn-primary">Buscar Serviços</a>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
        
        <script>
            // Função para verificar e atualizar botões de avaliação em tempo real
            function verificarAvaliacoes() {
                var agora = new Date().getTime();
                var linhas = document.querySelectorAll('tr[data-agendamento-id]');
                
                linhas.forEach(function(linha) {
                    var status = linha.getAttribute('data-status');
                    var fimServico = parseInt(linha.getAttribute('data-fim-servico'));
                    var jaAvaliado = linha.getAttribute('data-ja-avaliado') === 'true';
                    var agendamentoId = linha.getAttribute('data-agendamento-id');
                    
                    // Só verifica se o status é CONFIRMADO e ainda não foi avaliado
                    if (status === 'CONFIRMADO' && !jaAvaliado) {
                        var btnAvaliar = document.getElementById('btn-avaliar-' + agendamentoId);
                        var badgeAvaliado = document.getElementById('badge-avaliado-' + agendamentoId);
                        
                        // Se o serviço já terminou (agora >= fim do serviço)
                        if (agora >= fimServico) {
                            // Mostra o botão de avaliar se ele existir
                            if (btnAvaliar) {
                                btnAvaliar.style.display = 'inline-block';
                            }
                        }
                    }
                });
            }
            
            // Executa a verificação imediatamente
            verificarAvaliacoes();
            
            // Atualiza a cada 30 segundos (30000ms)
            setInterval(verificarAvaliacoes, 30000);
            
            // Também atualiza quando a página ganha foco novamente
            window.addEventListener('focus', verificarAvaliacoes);
        </script>
    </body>
</html>

