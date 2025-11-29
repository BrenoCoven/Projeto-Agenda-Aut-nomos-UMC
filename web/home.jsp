<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Página Inicial
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="author" content="Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino">
        <title>Agenda Autônomo - Conectando Profissionais e Clientes</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
        <style>
            .hero {
                text-align: center;
                padding: 60px 20px;
            }
            
            .hero h1 {
                font-size: 3rem;
                margin-bottom: 20px;
            }
            
            .hero p {
                font-size: 1.25rem;
                color: var(--white);
                margin-bottom: 30px;
                text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.2);
            }
            
            .features {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
                margin: 40px 0;
            }
            
            .feature-card {
                background: var(--white);
                padding: 30px;
                border-radius: 12px;
                text-align: center;
                box-shadow: var(--shadow);
                transition: transform 0.3s ease;
            }
            
            .feature-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-lg);
            }
            
            .feature-card h3 {
                font-size: 3rem;
                margin-bottom: 15px;
            }
            
            .cta-buttons {
                display: flex;
                gap: 20px;
                justify-content: center;
                flex-wrap: wrap;
                margin-top: 30px;
            }
            
            .cta-buttons a {
                padding: 15px 40px;
                font-size: 1.125rem;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="hero">
                <h1>🗓️ Agenda Autônomo</h1>
                <p>A plataforma que conecta profissionais autônomos e clientes de forma simples e eficiente</p>
                
                <div class="cta-buttons">
                    <a href="login.jsp" class="btn btn-primary">Entrar</a>
                    <a href="cadastro.jsp" class="btn btn-success">Cadastrar Gratuitamente</a>
                </div>
            </div>
            
            <div class="features">
                <div class="feature-card">
                    <h3>💼</h3>
                    <h4>Para Autônomos</h4>
                    <p>Divulgue seus serviços e gerencie agendamentos de forma profissional</p>
                </div>
                
                <div class="feature-card">
                    <h3>🛍️</h3>
                    <h4>Para Clientes</h4>
                    <p>Encontre profissionais qualificados e agende serviços com praticidade</p>
                </div>
                
                <div class="feature-card">
                    <h3>📅</h3>
                    <h4>Agendamento Fácil</h4>
                    <p>Sistema intuitivo de agendamento com confirmação em tempo real</p>
                </div>
            </div>
            
            <div class="card">
                <h2 class="text-center">Como Funciona?</h2>
                
                <div class="dashboard-cards">
                    <div class="dashboard-card">
                        <h3>1️⃣</h3>
                        <h4>Cadastre-se</h4>
                        <p>Crie sua conta como Cliente ou Autônomo gratuitamente</p>
                    </div>
                    
                    <div class="dashboard-card">
                        <h3>2️⃣</h3>
                        <h4>Explore</h4>
                        <p>Autônomos: cadastre serviços<br>Clientes: busque profissionais</p>
                    </div>
                    
                    <div class="dashboard-card">
                        <h3>3️⃣</h3>
                        <h4>Agende</h4>
                        <p>Escolha data e hora e confirme o agendamento</p>
                    </div>
                </div>
                
                <div class="footer-links">
                    <p><strong>Já tem uma conta?</strong></p>
                    <a href="login.jsp" class="btn btn-primary">Fazer Login Agora</a>
                    <p style="margin-top: 20px;">
                        <a href="ajuda.jsp">❓ Precisa de Ajuda?</a>
                    </p>
                </div>
            </div>
        </div>
    </body>
</html>

