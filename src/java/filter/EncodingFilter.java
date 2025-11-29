/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: EncodingFilter
 */
package filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;

/**
 * Filtro para garantir encoding UTF-8 em todas as requisições e respostas
 */
@WebFilter(filterName = "EncodingFilter", urlPatterns = {"/*"})
public class EncodingFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Inicialização (não precisa fazer nada)
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        // Define UTF-8 para requisição (formulários, parâmetros)
        request.setCharacterEncoding("UTF-8");
        
        // Define UTF-8 para resposta APENAS se não for arquivo estático
        response.setCharacterEncoding("UTF-8");
        
        // NÃO define Content-Type aqui - deixa o Tomcat definir automaticamente
        // para que arquivos .css, .js, .jpg, etc sejam servidos corretamente
        
        // Continua o processamento
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Limpeza (não precisa fazer nada)
    }
}

