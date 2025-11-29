<%--
    Sistema de Agendamento de Serviços Autônomos
    Matéria: Análise e implementação de software
    Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
    Data: 25/11/2025
    Arquivo: Ajuda
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Ajuda - Agenda Autônomo</title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
        <style>
            .faq-item {
                background: var(--light-gray);
                padding: 20px;
                border-radius: 8px;
                margin-bottom: 15px;
            }
            
            .faq-item h4 {
                color: var(--primary-color);
                margin-bottom: 10px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <header>
                <h1>❓ Central de Ajuda</h1>
            </header>
            
            <div class="card card-wide">
                <h2>Como podemos ajudar?</h2>
                
                <h3>📚 Perguntas Frequentes</h3>
                
                <div class="faq-item">
                    <h4>Como faço para me cadastrar?</h4>
                    <p>Clique em "Cadastre-se aqui" na página de login, preencha seus dados e escolha se você é um Cliente (quer contratar serviços) ou Autônomo (quer oferecer serviços).</p>
                </div>
                
                <div class="faq-item">
                    <h4>Sou autônomo, como cadastro meus serviços?</h4>
                    <p>Após fazer login, acesse seu painel e clique em "Cadastrar Serviço". Preencha o título, descrição e preço do seu serviço.</p>
                </div>
                
                <div class="faq-item">
                    <h4>Como faço para agendar um serviço?</h4>
                    <p>Como cliente, acesse "Buscar Serviços Disponíveis", escolha o serviço desejado, clique em "Agendar" e selecione a data e hora preferidas.</p>
                </div>
                
                <div class="faq-item">
                    <h4>O que significa cada status de agendamento?</h4>
                    <p>
                        <strong>⏳ Pendente:</strong> Aguardando confirmação do autônomo<br>
                        <strong>✓ Confirmado:</strong> Agendamento confirmado pelo autônomo<br>
                        <strong>✗ Cancelado:</strong> Agendamento foi cancelado
                    </p>
                </div>
                
                <div class="faq-item">
                    <h4>Posso cancelar um agendamento?</h4>
                    <p>Sim! Clientes podem cancelar seus agendamentos a qualquer momento. Autônomos também podem cancelar se necessário.</p>
                </div>
                
                <div class="faq-item">
                    <h4>Como o autônomo confirma um agendamento?</h4>
                    <p>O autônomo deve acessar "Ver Agendamentos" no seu painel e clicar em "Confirmar" no agendamento desejado.</p>
                </div>
                
                <div class="faq-item">
                    <h4>Esqueci minha senha, o que faço?</h4>
                    <p>Atualmente, entre em contato com o administrador do sistema para resetar sua senha.</p>
                </div>
                
                <div class="faq-item">
                    <h4>Posso editar meus serviços cadastrados?</h4>
                    <p>A funcionalidade de edição está em desenvolvimento. Por enquanto, você pode cadastrar novos serviços.</p>
                </div>
                
                <h3 style="margin-top: 40px;">👥 Tipos de Usuário</h3>
                
                <div class="dashboard-cards">
                    <div class="dashboard-card">
                        <h3>👨‍💼</h3>
                        <h4>Administrador</h4>
                        <p>Acesso total ao sistema para gerenciamento e manutenção.</p>
                    </div>
                    
                    <div class="dashboard-card">
                        <h3>💼</h3>
                        <h4>Autônomo</h4>
                        <p>Profissionais que oferecem serviços e gerenciam agendamentos.</p>
                    </div>
                    
                    <div class="dashboard-card">
                        <h3>🛍️</h3>
                        <h4>Cliente</h4>
                        <p>Pessoas que buscam e contratam serviços de autônomos.</p>
                    </div>
                </div>
                
                <h3 style="margin-top: 40px;">📞 Suporte</h3>
                <div class="alert alert-info">
                    <p><strong>Precisa de mais ajuda?</strong></p>
                    <p>Entre em contato com o administrador do sistema através do email: <strong>suporte@agendaautonomo.com</strong></p>
                </div>
                
                <div class="footer-links">
                    <a href="home.jsp">← Voltar para Início</a> | 
                    <a href="login.jsp">Fazer Login</a>
                </div>
            </div>
        </div>
    </body>
</html>

