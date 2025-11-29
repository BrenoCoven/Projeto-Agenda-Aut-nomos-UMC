<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Editar Usuário (Admin)
--%>
<%@page import="dao.UsuarioDAO"%>
<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Usuario admin = (Usuario) session.getAttribute("usuarioLogado");
    if (admin == null || !admin.isAdm()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    Usuario usuario = null;
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            int usuarioId = Integer.parseInt(idParam);
            UsuarioDAO dao = new UsuarioDAO();
            usuario = dao.buscarPorId(usuarioId);
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/AdminServlet?action=usuarios");
            return;
        }
    }
    
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/AdminServlet?action=usuarios");
        return;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Usuário</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    </head>
    <body>
        <div class="container">
            <header>
                <h1>✏️ Editar Usuário</h1>
            </header>
            
            <div class="card">
                <h2>Atualizar Dados do Usuário</h2>
                
                <% if (request.getAttribute("erro") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("erro") %>
                    </div>
                <% } %>
                
                <form action="<%= request.getContextPath() %>/AdminServlet" method="POST" accept-charset="UTF-8" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="salvar_usuario">
                    <input type="hidden" name="id" value="<%= usuario.getId() %>">
                    
                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" id="nome" name="nome" value="<%= usuario.getNome() %>" required maxlength="100">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" value="<%= usuario.getEmail() %>" required maxlength="100">
                    </div>
                    
                    <div class="form-group">
                        <label for="tipo">Tipo:</label>
                        <% if (usuario.isAdm()) { %>
                            <input type="text" value="Admin" readonly style="background: #f3f4f6; cursor: not-allowed;">
                            <input type="hidden" name="tipo" value="ADM">
                            <small style="color: #666; display: block; margin-top: 5px;">⚠️ O tipo de administrador não pode ser alterado.</small>
                        <% } else { %>
                            <select id="tipo" name="tipo" required>
                                <option value="CLIENTE" <%= "CLIENTE".equals(usuario.getTipo()) ? "selected" : "" %>>Cliente</option>
                                <option value="AUTONOMO" <%= "AUTONOMO".equals(usuario.getTipo()) ? "selected" : "" %>>Autônomo</option>
                                <option value="ADM" <%= "ADM".equals(usuario.getTipo()) ? "selected" : "" %>>Admin</option>
                            </select>
                        <% } %>
                    </div>
                    
                    <div class="form-group">
                        <label for="endereco">Endereço:</label>
                        <input type="text" id="endereco" name="endereco" value="<%= usuario.getEndereco() != null ? usuario.getEndereco() : "" %>" maxlength="255">
                    </div>
                    
                    <div class="form-group">
                        <label for="senha">Nova Senha (deixe em branco para manter a atual):</label>
                        <input type="password" id="senha" name="senha" placeholder="Digite uma nova senha ou deixe em branco" maxlength="255">
                        <small>Deixe vazio se não quiser alterar a senha.</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="foto">Foto de Perfil (opcional):</label>
                        <div class="photo-upload-container">
                            <% 
                                String fotoAtual = usuario.getFotoUrl();
                                boolean temFotoCustomizada = fotoAtual != null && !fotoAtual.trim().isEmpty() && fotoAtual.startsWith("data:image");
                                boolean temFotoPadrao = fotoAtual != null && !fotoAtual.trim().isEmpty() && !fotoAtual.startsWith("data:image");
                                String fotoSrc = null;
                                if (temFotoCustomizada) {
                                    fotoSrc = fotoAtual;
                                } else if (temFotoPadrao) {
                                    fotoSrc = request.getContextPath() + fotoAtual;
                                }
                            %>
                            <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; margin-bottom: 20px; padding: 15px 10px; min-height: 200px; overflow: visible;">
                                <% if (fotoSrc != null) { %>
                                    <div style="margin-bottom: 12px;">
                                        <img src="<%= fotoSrc %>" 
                                             alt="Foto atual" 
                                             style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; border: 3px solid #ddd; box-shadow: 0 2px 8px rgba(0,0,0,0.1); display: block;">
                                    </div>
                                    <p style="font-size: 0.9em; color: #666; margin: 0; padding: 0; text-align: center; line-height: 1.4; white-space: nowrap; overflow: visible;">Foto atual</p>
                                <% } else { %>
                                    <div style="margin-bottom: 12px;">
                                        <div style="width: 150px; height: 150px; border-radius: 50%; background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%); display: flex; align-items: center; justify-content: center; font-size: 60px; border: 3px solid #ddd; box-shadow: 0 2px 8px rgba(0,0,0,0.1);">
                                            🤖
                                        </div>
                                    </div>
                                    <p style="font-size: 0.9em; color: #666; margin: 0; padding: 0; text-align: center; line-height: 1.4; white-space: nowrap; overflow: visible;">Ícone padrão</p>
                                <% } %>
                            </div>
                            <div class="file-input-wrapper">
                                <input type="file" id="foto" name="foto" accept="image/*" onchange="previewPhoto(this)">
                                <label for="foto" class="file-input-label">📷 Escolher Nova Foto</label>
                            </div>
                            <div id="photo-preview-new" style="display: none; margin-top: 15px; text-align: center;">
                                <img id="preview-img" src="" alt="Preview" style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; border: 3px solid #4CAF50; box-shadow: 0 2px 8px rgba(0,0,0,0.1); display: block; margin: 0 auto;">
                                <p style="font-size: 0.85em; color: #4CAF50; margin-top: 8px;">Nova foto selecionada</p>
                            </div>
                            <small style="color: #666; display: block; margin-top: 10px; text-align: center;">Deixe em branco para manter a foto atual. Formatos aceitos: JPG, PNG, GIF (máx. 15MB)</small>
                        </div>
                    </div>
                    
                    <div style="display: flex; gap: 10px;">
                        <input type="submit" value="💾 Salvar Alterações" class="btn btn-primary">
                        <a href="<%= request.getContextPath() %>/AdminServlet?action=usuarios" class="btn btn-secondary">Cancelar</a>
                    </div>
                </form>
                
                <script>
                    function previewPhoto(input) {
                        if (input.files && input.files[0]) {
                            var reader = new FileReader();
                            reader.onload = function(e) {
                                document.getElementById('preview-img').src = e.target.result;
                                document.getElementById('photo-preview-new').style.display = 'block';
                            };
                            reader.readAsDataURL(input.files[0]);
                        } else {
                            document.getElementById('photo-preview-new').style.display = 'none';
                        }
                    }
                </script>
                
                <div class="footer-links">
                    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">← Dashboard</a> | 
                    <a href="<%= request.getContextPath() %>/LogoutServlet">🚪 Sair</a>
                </div>
            </div>
        </div>
    </body>
</html>

