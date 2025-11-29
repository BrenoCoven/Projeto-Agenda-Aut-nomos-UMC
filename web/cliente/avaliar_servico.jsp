<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 26/11/2025
    Arquivo: Avaliar Serviço (Cliente)
--%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="model.Agendamento"%>
<%@page import="model.Avaliacao"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null || !usuario.isCliente()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    // Armazenar no pageContext para o sidebar poder acessar
    pageContext.setAttribute("usuario", usuario, PageContext.PAGE_SCOPE);
    
    Agendamento agendamento = (Agendamento) request.getAttribute("agendamento");
    Avaliacao avaliacaoExistente = (Avaliacao) request.getAttribute("avaliacaoExistente");
    String mensagemErro = (String) request.getAttribute("erro");
    
    if (agendamento == null) {
        response.sendRedirect(request.getContextPath() + "/AgendamentoServlet?action=meus_agendamentos");
        return;
    }
    
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy 'às' HH:mm");
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Avaliar Serviço</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
        <style>
            .rating-container {
                display: flex;
                flex-direction: column;
                align-items: center;
                gap: 15px;
                margin: 20px 0;
            }
            
            .stars-container {
                display: flex;
                gap: 5px;
                font-size: 2.5rem;
                cursor: pointer;
            }
            
            .star {
                color: #ddd;
                transition: all 0.2s;
                user-select: none;
            }
            
            .star:hover,
            .star.active {
                color: #ffc107;
                transform: scale(1.1);
            }
            
            .star.selected {
                color: #ffc107;
            }
            
            .rating-text {
                font-size: 1.1rem;
                color: var(--gray);
                font-weight: 500;
            }
            
            .comentario-box {
                width: 100%;
                min-height: 120px;
                padding: 12px;
                border: 2px solid #e5e7eb;
                border-radius: 8px;
                font-family: inherit;
                font-size: 1rem;
                resize: vertical;
            }
            
            .comentario-box:focus {
                outline: none;
                border-color: var(--primary-color);
            }
        </style>
    </head>
    <body>
        <div class="dashboard-layout">
            <%@include file="sidebar.jsp" %>
            
            <div class="main-content">
                <div class="main-header">
                    <h1>⭐ Avaliar Serviço</h1>
                    <div class="main-header-actions">
                        <span style="color: var(--gray);">Avalie o serviço prestado</span>
                    </div>
                </div>
                
                <% if (mensagemErro != null) { %>
                    <div class="alert alert-error">
                        <%= mensagemErro %>
                    </div>
                <% } %>
                
                <% if (avaliacaoExistente != null) { %>
                    <div class="alert alert-success">
                        ✅ Você já avaliou este serviço com <%= avaliacaoExistente.getNota() %> estrela<%= avaliacaoExistente.getNota() > 1 ? "s" : "" %>.
                    </div>
                <% } %>
                
                <div class="card">
                    <h2>Informações do Agendamento</h2>
                    <div style="margin-bottom: 20px;">
                        <p><strong>Serviço:</strong> <%= agendamento.getServico().getTitulo() %></p>
                        <p><strong>Prestador:</strong> <%= agendamento.getServico().getAutonomo().getNome() %></p>
                        <p><strong>Data/Hora:</strong> <%= agendamento.getDataHora().format(formatter) %></p>
                    </div>
                    
                    <% if (avaliacaoExistente == null) { %>
                        <form action="<%= request.getContextPath() %>/AgendamentoServlet" method="POST" accept-charset="UTF-8">
                            <input type="hidden" name="action" value="salvar_avaliacao">
                            <input type="hidden" name="agendamentoId" value="<%= agendamento.getId() %>">
                            
                            <div class="rating-container">
                                <label class="rating-text">Como você avalia este serviço?</label>
                                <div class="stars-container" id="starsContainer">
                                    <span class="star" data-rating="1" onclick="selectRating(1)">★</span>
                                    <span class="star" data-rating="2" onclick="selectRating(2)">★</span>
                                    <span class="star" data-rating="3" onclick="selectRating(3)">★</span>
                                    <span class="star" data-rating="4" onclick="selectRating(4)">★</span>
                                    <span class="star" data-rating="5" onclick="selectRating(5)">★</span>
                                </div>
                                <input type="hidden" name="nota" id="notaInput" required>
                                <p id="ratingText" class="rating-text" style="min-height: 24px;"></p>
                            </div>
                            
                            <div class="form-group">
                                <label for="comentario">Comentário (opcional):</label>
                                <textarea id="comentario" name="comentario" class="comentario-box" 
                                          placeholder="Deixe um comentário sobre o serviço prestado..." 
                                          maxlength="500"></textarea>
                                <small style="color: var(--gray);">Máximo de 500 caracteres</small>
                            </div>
                            
                            <div style="display: flex; gap: 10px; margin-top: 20px;">
                                <input type="submit" value="💾 Enviar Avaliação" class="btn btn-primary" id="submitBtn" disabled>
                                <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=meus_agendamentos" class="btn btn-secondary">Cancelar</a>
                            </div>
                        </form>
                    <% } else { %>
                        <div style="text-align: center; padding: 20px;">
                            <div class="stars-container" style="justify-content: center; cursor: default;">
                                <% for (int i = 1; i <= 5; i++) { %>
                                    <span class="star <%= i <= avaliacaoExistente.getNota() ? "selected" : "" %>" style="cursor: default;">★</span>
                                <% } %>
                            </div>
                            <% if (avaliacaoExistente.getComentario() != null && !avaliacaoExistente.getComentario().trim().isEmpty()) { %>
                                <div style="margin-top: 20px; padding: 15px; background: var(--light-gray); border-radius: 8px; text-align: left;">
                                    <strong>Seu comentário:</strong>
                                    <p style="margin-top: 10px;"><%= avaliacaoExistente.getComentario() %></p>
                                </div>
                            <% } %>
                            <div style="margin-top: 20px;">
                                <a href="<%= request.getContextPath() %>/AgendamentoServlet?action=meus_agendamentos" class="btn btn-primary">← Voltar para Meus Agendamentos</a>
                            </div>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
        
        <script>
            let selectedRating = 0;
            
            const ratingTexts = {
                1: "Péssimo",
                2: "Ruim",
                3: "Regular",
                4: "Bom",
                5: "Excelente"
            };
            
            function selectRating(rating) {
                selectedRating = rating;
                document.getElementById('notaInput').value = rating;
                document.getElementById('submitBtn').disabled = false;
                
                // Atualizar visual das estrelas
                const stars = document.querySelectorAll('.star');
                stars.forEach((star, index) => {
                    if (index < rating) {
                        star.classList.add('selected');
                        star.classList.remove('active');
                    } else {
                        star.classList.remove('selected', 'active');
                    }
                });
                
                // Atualizar texto
                document.getElementById('ratingText').textContent = ratingTexts[rating];
            }
            
            // Efeito hover nas estrelas
            document.querySelectorAll('.star').forEach((star, index) => {
                star.addEventListener('mouseenter', function() {
                    const rating = index + 1;
                    const stars = document.querySelectorAll('.star');
                    stars.forEach((s, i) => {
                        if (i < rating) {
                            s.classList.add('active');
                        } else {
                            s.classList.remove('active');
                        }
                    });
                });
                
                star.addEventListener('mouseleave', function() {
                    const stars = document.querySelectorAll('.star');
                    stars.forEach(s => {
                        if (!s.classList.contains('selected')) {
                            s.classList.remove('active');
                        }
                    });
                });
            });
        </script>
    </body>
</html>

