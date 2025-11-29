/**
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Classe de Conexão com Banco de Dados MySQL para XAMPP
 * 
 * @author Breno de Oliveira Nogueira
 * @author Gutierrez Cotrufo Correira de Oliveira
 * @author Renato Matheus Felismino
 * @version 2.0
 * @since 25/11/2025
 */
package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Classe para gerenciar conexão com banco de dados MySQL no XAMPP
 */
public class Conexao {
    
    // Configurações do banco de dados para XAMPP
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL = "jdbc:mysql://localhost:3306/agenda_autonomo_db?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=UTF-8";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // XAMPP padrão: senha vazia

    /**
     * Obtém uma conexão com o banco de dados
     * @return Connection objeto de conexão
     */
    public static Connection getConnection() {
        Connection conn = null;
        try {
            // 1. Carregar o driver JDBC
            Class.forName(DRIVER);
            
            // 2. Criar a conexão
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            
            // 3. Configurar charset UTF-8 para suporte correto a acentuação
            if (conn != null) {
                Statement stmt = conn.createStatement();
                stmt.execute("SET NAMES 'utf8mb4'");
                stmt.execute("SET CHARACTER SET utf8mb4");
                stmt.close();
                
                System.out.println("✓ Conexão com banco de dados estabelecida com sucesso!");
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("✗ ERRO: Driver JDBC do MySQL não encontrado!");
            System.err.println("Verifique se o arquivo mysql-connector-java.jar está em WEB-INF/lib/");
            System.err.println("Detalhes: " + e.getMessage());
            e.printStackTrace();
            
        } catch (SQLException e) {
            System.err.println("✗ ERRO: Não foi possível conectar ao banco de dados!");
            System.err.println("Verifique se:");
            System.err.println("  1. O XAMPP está rodando (MySQL deve estar verde)");
            System.err.println("  2. O banco 'agenda_autonomo_db' foi criado no phpMyAdmin");
            System.err.println("  3. A porta 3306 está livre");
            System.err.println("  4. A senha está correta (XAMPP padrão: senha vazia)");
            System.err.println("Detalhes: " + e.getMessage());
            e.printStackTrace();
        }
        
        return conn;
    }
    
    /**
     * Fecha a conexão com o banco de dados
     * @param conn Conexão a ser fechada
     */
    public static void fecharConexao(Connection conn) {
        try {
            if (conn != null && !conn.isClosed()) {
                conn.close();
                System.out.println("✓ Conexão com banco de dados fechada.");
            }
        } catch (SQLException e) {
            System.err.println("✗ Erro ao fechar conexão: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    /**
     * Testa a conexão com o banco de dados
     * @return true se conseguiu conectar, false caso contrário
     */
    public static boolean testarConexao() {
        Connection conn = null;
        try {
            conn = getConnection();
            if (conn != null) {
                System.out.println("========================================");
                System.out.println("TESTE DE CONEXÃO: SUCESSO! ✓");
                System.out.println("Banco: agenda_autonomo_db");
                System.out.println("Host: localhost:3306");
                System.out.println("========================================");
                return true;
            }
        } catch (Exception e) {
            System.err.println("========================================");
            System.err.println("TESTE DE CONEXÃO: FALHOU! ✗");
            System.err.println("Erro: " + e.getMessage());
            System.err.println("========================================");
        } finally {
            fecharConexao(conn);
        }
        return false;
    }
}