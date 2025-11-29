/*
 * Sistema de Agendamento de Serviços Autônomos
 * Matéria: Análise e implementação de software
 * Desenvolvedores: Breno de Oliveira Nogueira, Gutierrez Cotrufo Correira de Oliveira, Renato Matheus Felismino
 * Data: 25/11/2025
 * Arquivo: UsuarioDAO
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Usuario;

public class UsuarioDAO {

    public void cadastrar(Usuario usuario) throws SQLException {
        String sql = "INSERT INTO Usuario (nome, email, senha, tipo, endereco, foto_base64) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, usuario.getNome());
            stmt.setString(2, usuario.getEmail());
            stmt.setString(3, usuario.getSenha());
            stmt.setString(4, usuario.getTipo());
            stmt.setString(5, usuario.getEndereco());
            
            // Se fotoUrl começa com "data:image", é base64 (foto customizada)
            String fotoUrl = usuario.getFotoUrl();
            if (fotoUrl != null && fotoUrl.startsWith("data:image")) {
                stmt.setString(6, fotoUrl);
            } else {
                stmt.setString(6, null);
            }
            
            stmt.executeUpdate();
        }
    }
    
    public Usuario buscarPorEmailESenha(String email, String senha) throws SQLException {
        String sql = "SELECT id, nome, email, senha, tipo, endereco, foto_base64 FROM Usuario WHERE email = ? AND senha = ?";
        Usuario usuario = null;
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            stmt.setString(2, senha);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    usuario = new Usuario();
                    usuario.setId(rs.getInt("id"));
                    usuario.setNome(rs.getString("nome"));
                    usuario.setEmail(rs.getString("email"));
                    usuario.setSenha(rs.getString("senha"));
                    usuario.setTipo(rs.getString("tipo"));
                    usuario.setEndereco(rs.getString("endereco"));
                    usuario.setFotoUrl(rs.getString("foto_base64"));
                }
            }
        }
        return usuario;
    }
    public Usuario buscarPorId(int id) throws SQLException {
        String sql = "SELECT id, nome, email, senha, tipo, endereco, foto_base64 FROM Usuario WHERE id = ?";
        Usuario usuario = null;
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    usuario = new Usuario();
                    usuario.setId(rs.getInt("id"));
                    usuario.setNome(rs.getString("nome"));
                    usuario.setEmail(rs.getString("email"));
                    usuario.setSenha(rs.getString("senha"));
                    usuario.setTipo(rs.getString("tipo"));
                    usuario.setEndereco(rs.getString("endereco"));
                    usuario.setFotoUrl(rs.getString("foto_base64"));
                }
            }
        }
        return usuario;
    }
    
    public List<Usuario> listarTodos() throws SQLException {
        List<Usuario> usuarios = new ArrayList<>();
        String sql = "SELECT id, nome, email, tipo, endereco, foto_base64, data_cadastro FROM Usuario ORDER BY id DESC";
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setId(rs.getInt("id"));
                usuario.setNome(rs.getString("nome"));
                usuario.setEmail(rs.getString("email"));
                usuario.setTipo(rs.getString("tipo"));
                usuario.setEndereco(rs.getString("endereco"));
                usuario.setDataCadastro(rs.getTimestamp("data_cadastro"));
                usuario.setFotoUrl(rs.getString("foto_base64"));
                usuarios.add(usuario);
            }
        }
        return usuarios;
    }
    
    public void atualizar(Usuario usuario) throws SQLException {
        // Verificar se a foto foi alterada
        // Se fotoUrl for null, não atualizar a foto (manter a atual do banco)
        String fotoUrl = usuario.getFotoUrl();
        boolean atualizarFoto = (fotoUrl != null);
        
        if (atualizarFoto && fotoUrl.startsWith("data:image")) {
            // Nova foto em base64 - validar tamanho (máximo 20MB em base64 para evitar erro de packet)
            // Base64 aumenta o tamanho em ~33%, então 15MB vira ~20MB em base64
            if (fotoUrl.length() > 20 * 1024 * 1024) {
                throw new SQLException("Foto muito grande! Tamanho máximo: 15MB. Por favor, use uma imagem menor.");
            }
        }
        
        String sql;
        if (atualizarFoto) {
            sql = "UPDATE Usuario SET nome = ?, email = ?, tipo = ?, endereco = ?, senha = ?, foto_base64 = ? WHERE id = ?";
        } else {
            // Não atualizar foto - manter a atual do banco
            sql = "UPDATE Usuario SET nome = ?, email = ?, tipo = ?, endereco = ?, senha = ? WHERE id = ?";
        }
        
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, usuario.getNome());
            stmt.setString(2, usuario.getEmail());
            stmt.setString(3, usuario.getTipo());
            stmt.setString(4, usuario.getEndereco());
            stmt.setString(5, usuario.getSenha());
            
            if (atualizarFoto) {
                // Se fotoUrl começa com "data:image", é base64 (foto customizada)
                if (fotoUrl.startsWith("data:image")) {
                    stmt.setString(6, fotoUrl);
                } else {
                    stmt.setString(6, null);
                }
                stmt.setInt(7, usuario.getId());
            } else {
                // Não atualizar foto - manter a atual do banco
                stmt.setInt(6, usuario.getId());
            }
            
            stmt.executeUpdate();
        }
    }
    
    public void excluir(int id) throws SQLException {
        String sql = "DELETE FROM Usuario WHERE id = ?";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            stmt.executeUpdate();
        }
    }
    
    /**
     * Verifica se um email já existe no banco de dados
     * @param email Email a ser verificado
     * @return true se o email já existe, false caso contrário
     */
    public boolean emailExiste(String email) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Usuario WHERE email = ?";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
}