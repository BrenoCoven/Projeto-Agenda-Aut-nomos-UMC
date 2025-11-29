<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Solicitar Agendamento (Cliente)
--%>
<%@page import="model.Servico"%>
<%@page import="model.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="java.time.LocalTime"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    // Garante que é Cliente e está logado
    if (usuario == null || !usuario.isCliente()) {
        response.sendRedirect("../login.jsp");
        return;
    }

    // O ServicoServlet deve ter buscado e colocado o Servico no request
    Servico servico = (Servico) request.getAttribute("servico");
    
    // Se o serviço não foi encontrado ou não foi passado
    if (servico == null) {
        response.sendRedirect(request.getContextPath() + "/ServicoClienteServlet");
        return;
    }
    
    // Horários disponíveis (se uma data foi selecionada)
    List<LocalTime> horariosDisponiveis = (List<LocalTime>) request.getAttribute("horariosDisponiveis");
    String dataSelecionada = (String) request.getAttribute("dataSelecionada");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Agendar: <%= servico.getTitulo() %></title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>📅 Solicitar Agendamento</h1>
            </header>
            
            <div class="card">
                <h2>Confirme seu Agendamento</h2>
                <p>Cliente: <strong><%= usuario.getNome() %></strong></p>
                
                <div class="alert alert-info">
                    <h3>📋 Detalhes do Serviço</h3>
                    <p><strong>Serviço:</strong> <%= servico.getTitulo() %></p>
                    <p><strong>Descrição:</strong> <%= servico.getDescricao() != null ? servico.getDescricao() : "Sem descrição" %></p>
                    <p><strong>Preço:</strong> <span class="no-wrap">R$ <%= String.format("%.2f", servico.getPreco()).replace('.', ',') %></span></p>
                    <p><strong>Prestador:</strong> <%= servico.getAutonomo().getNome() %></p>
                    <% if (servico.getHorarioInicio() != null && servico.getHorarioFim() != null) { %>
                        <p><strong>Horário de Funcionamento:</strong> <%= servico.getHorarioInicio() %> às <%= servico.getHorarioFim() %></p>
                    <% } %>
                    <% if (servico.getDuracaoMinutos() > 0) { %>
                        <p><strong>Duração do Serviço:</strong> <%= servico.getDuracaoMinutos() %> minutos (<%= servico.getDuracaoMinutos() / 60 %>h<%= servico.getDuracaoMinutos() % 60 > 0 ? " " + (servico.getDuracaoMinutos() % 60) + "min" : "" %>)</p>
                    <% } %>
                </div>

                <%-- Exibir mensagem de erro --%>
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <hr style="margin: 20px 0; border: none; border-top: 1px solid #e5e7eb;">
                
                <form action="<%= request.getContextPath() %>/AgendamentoServlet" method="POST" accept-charset="UTF-8">
                    <input type="hidden" name="servicoId" value="<%= servico.getId() %>">
                    <input type="hidden" name="action" value="agendar">

                    <div class="form-group">
                        <label for="data">Data Desejada:</label>
                        <input type="date" id="data" name="data" required value="<%= dataSelecionada != null ? dataSelecionada : "" %>">
                        <small>Escolha a data de hoje ou uma data futura.</small>
                    </div>
                    
                    <div class="form-group" id="horarios-container" style="display: none;">
                        <label>Horários Disponíveis:</label>
                        <div id="horarios-disponiveis" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(100px, 1fr)); gap: 10px; margin-top: 10px;">
                            <!-- Horários serão carregados aqui via JavaScript/AJAX -->
                        </div>
                        <input type="hidden" id="hora" name="hora" required>
                        <small id="horarios-mensagem" style="color: #666; margin-top: 10px; display: block;"></small>
                    </div>
                    
                    <input type="submit" value="✓ Confirmar Agendamento" class="btn btn-success btn-block">
                </form>
                
                <script>
                    var servicoId = <%= servico.getId() %>;
                    var horarioInicio = '<%= servico.getHorarioInicio() != null ? servico.getHorarioInicio().toString() : "00:00" %>';
                    var horarioFim = '<%= servico.getHorarioFim() != null ? servico.getHorarioFim().toString() : "23:59" %>';
                    var duracaoMinutos = <%= servico.getDuracaoMinutos() > 0 ? servico.getDuracaoMinutos() : 60 %>;
                    
                    // Define a data mínima como hoje
                    var hoje = new Date().toISOString().split('T')[0];
                    document.getElementById('data').setAttribute('min', hoje);
                    
                    // Horários disponíveis do servidor (se já foram carregados)
                    var horariosDisponiveis = [];
                    <% if (horariosDisponiveis != null && !horariosDisponiveis.isEmpty()) { %>
                        horariosDisponiveis = [
                            <% for (int i = 0; i < horariosDisponiveis.size(); i++) { %>
                                '<%= horariosDisponiveis.get(i).toString() %>'<%= i < horariosDisponiveis.size() - 1 ? "," : "" %>
                            <% } %>
                        ];
                    <% } %>
                    
                    // Função para carregar horários disponíveis
                    function carregarHorariosDisponiveis(data) {
                        if (!data) {
                            document.getElementById('horarios-container').style.display = 'none';
                            document.getElementById('hora').value = '';
                            return;
                        }
                        
                        // Se já temos horários carregados e a data é a mesma, apenas exibe
                        <% if (dataSelecionada != null && horariosDisponiveis != null) { %>
                            if (data === '<%= dataSelecionada %>') {
                                exibirHorarios(horariosDisponiveis);
                                return;
                            }
                        <% } %>
                        
                        // Faz requisição AJAX para buscar horários disponíveis
                        var xhr = new XMLHttpRequest();
                        xhr.open('GET', '<%= request.getContextPath() %>/AgendamentoServlet?action=solicitar&servicoId=' + servicoId + '&data=' + data, true);
                        xhr.onreadystatechange = function() {
                            if (xhr.readyState === 4 && xhr.status === 200) {
                                // A resposta será HTML, então precisamos extrair os horários de outra forma
                                // Por enquanto, vamos usar uma abordagem diferente: fazer a requisição e recarregar a página
                                window.location.href = '<%= request.getContextPath() %>/AgendamentoServlet?action=solicitar&servicoId=' + servicoId + '&data=' + data;
                            }
                        };
                        xhr.send();
                    }
                    
                    // Função para exibir horários disponíveis
                    function exibirHorarios(horarios) {
                        var container = document.getElementById('horarios-disponiveis');
                        var mensagem = document.getElementById('horarios-mensagem');
                        container.innerHTML = '';
                        
                        if (horarios.length === 0) {
                            mensagem.textContent = '⚠️ Não há horários disponíveis para esta data. Escolha outra data.';
                            mensagem.style.color = '#dc3545';
                            document.getElementById('horarios-container').style.display = 'block';
                            return;
                        }
                        
                        // Verifica se a data selecionada é hoje
                        var dataSelecionada = document.getElementById('data').value;
                        var hoje = new Date().toISOString().split('T')[0];
                        var ehHoje = dataSelecionada === hoje;
                        var horaAtual = new Date();
                        var horaAtualStr = horaAtual.getHours().toString().padStart(2, '0') + ':' + 
                                          horaAtual.getMinutes().toString().padStart(2, '0');
                        
                        // Filtra horários que já passaram se for hoje
                        var horariosFiltrados = horarios;
                        if (ehHoje) {
                            horariosFiltrados = horarios.filter(function(horario) {
                                return horario >= horaAtualStr;
                            });
                        }
                        
                        if (horariosFiltrados.length === 0) {
                            mensagem.textContent = '⚠️ Não há horários disponíveis para hoje. Escolha outra data.';
                            mensagem.style.color = '#dc3545';
                            document.getElementById('horarios-container').style.display = 'block';
                            return;
                        }
                        
                        mensagem.textContent = 'Selecione um horário disponível:';
                        mensagem.style.color = '#666';
                        
                        horariosFiltrados.forEach(function(horario) {
                            var button = document.createElement('button');
                            button.type = 'button';
                            button.className = 'btn btn-outline-primary';
                            button.style.cssText = 'padding: 10px; font-size: 0.9em; cursor: pointer;';
                            button.textContent = horario;
                            button.onclick = function() {
                                // Remove seleção anterior
                                document.querySelectorAll('#horarios-disponiveis button').forEach(function(btn) {
                                    btn.classList.remove('btn-primary');
                                    btn.classList.add('btn-outline-primary');
                                });
                                // Seleciona este horário
                                button.classList.remove('btn-outline-primary');
                                button.classList.add('btn-primary');
                                document.getElementById('hora').value = horario;
                            };
                            container.appendChild(button);
                        });
                        
                        document.getElementById('horarios-container').style.display = 'block';
                    }
                    
                    // Quando a data mudar, carrega os horários
                    document.getElementById('data').addEventListener('change', function() {
                        var data = this.value;
                        if (data) {
                            carregarHorariosDisponiveis(data);
                        } else {
                            document.getElementById('horarios-container').style.display = 'none';
                            document.getElementById('hora').value = '';
                        }
                    });
                    
                    // Se já temos horários disponíveis, exibe imediatamente
                    <% if (dataSelecionada != null && horariosDisponiveis != null) { %>
                        exibirHorarios(horariosDisponiveis);
                    <% } %>
                    
                    // Validação no submit
                    document.querySelector('form').addEventListener('submit', function(e) {
                        var dataInput = document.getElementById('data').value;
                        if (!dataInput) {
                            e.preventDefault();
                            alert('⚠️ Por favor, selecione uma data.');
                            return false;
                        }
                        
                        var dataSelecionada = new Date(dataInput + 'T00:00:00');
                        var dataHoje = new Date();
                        dataHoje.setHours(0, 0, 0, 0);
                        dataSelecionada.setHours(0, 0, 0, 0);
                        
                        // Permite hoje (>=) e futuro, apenas bloqueia passado (<)
                        if (dataSelecionada < dataHoje) {
                            e.preventDefault();
                            alert('⚠️ Não é possível agendar em uma data passada! Escolha hoje ou uma data futura.');
                            return false;
                        }
                        
                        // Validar se um horário foi selecionado
                        var horaSelecionada = document.getElementById('hora').value;
                        if (!horaSelecionada) {
                            e.preventDefault();
                            alert('⚠️ Por favor, selecione um horário disponível.');
                            return false;
                        }
                    });
                </script>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/ServicoClienteServlet">← Voltar para Serviços</a> | 
                    <a href="<%= request.getContextPath() %>/cliente/dashboard.jsp">Dashboard</a>
                </div>
            </div>
        </div>
    </body>
</html>