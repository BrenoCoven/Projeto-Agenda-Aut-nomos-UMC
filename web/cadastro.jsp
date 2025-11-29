<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Cadastro de Usuário
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="author" content="Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino">
        <title>Cadastro - Agenda Autônomo</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
        <script>
            function previewPhoto(input) {
                if (input.files && input.files[0]) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const preview = document.getElementById('photoPreview');
                        preview.src = e.target.result;
                        preview.style.display = 'block';
                    };
                    reader.readAsDataURL(input.files[0]);
                }
            }
        </script>
    </head>
    <body>
        <div class="container">
            <header>
                <h1>🗓️ Agenda Autônomo</h1>
            </header>
            
            <div class="card">
                <h2>Cadastro de Novo Usuário</h2>
                
                <%-- Exibir mensagem de erro --%>
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <form action="<%= request.getContextPath() %>/CadastroUsuarioServlet" method="POST" accept-charset="UTF-8" enctype="multipart/form-data">
                    <div class="form-group">
                        <label for="nome">Nome Completo:</label>
                        <input type="text" id="nome" name="nome" required placeholder="Digite seu nome completo">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" required placeholder="seu@email.com">
                    </div>
                    
                    <div class="form-group">
                        <label for="senha">Senha:</label>
                        <input type="password" id="senha" name="senha" required placeholder="Digite uma senha segura">
                    </div>
                    
                    <div class="form-group">
                        <label for="tipo">Eu sou:</label>
                        <select id="tipo" name="tipo" required>
                            <option value="">Selecione uma opção</option>
                            <option value="CLIENTE">Cliente - Quero contratar serviços</option>
                            <option value="AUTONOMO">Autônomo - Quero oferecer serviços</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="endereco">Endereço (opcional):</label>
                        <input type="text" id="endereco" name="endereco" placeholder="Rua, número, bairro, cidade">
                    </div>
                    
                    <div class="form-group photo-upload-container">
                        <label for="foto">Foto de Perfil <span style="color: var(--danger-color);">*</span>:</label>
                        <div class="file-input-wrapper">
                            <input type="file" id="foto" name="foto" accept="image/*" required onchange="previewPhoto(this)">
                            <label for="foto" class="file-input-label">📷 Escolher Foto</label>
                        </div>
                        <img id="photoPreview" class="photo-preview" style="display: none;" alt="Preview da foto">
                        <p style="font-size: 0.85rem; color: var(--gray); margin-top: 10px;">
                            Formatos aceitos: JPG, PNG, GIF. Tamanho máximo: 15MB
                        </p>
                    </div>
                    
                    <input type="submit" value="Cadastrar" class="btn btn-primary btn-block">
                </form>
                
                <div class="footer-links">
                    <p>Já tem conta? <a href="login.jsp">Fazer Login</a></p>
                    <p><a href="home.jsp">← Voltar para Início</a> | <a href="ajuda.jsp">❓ Ajuda</a></p>
                </div>
            </div>
        </div>
    </body>
</html>