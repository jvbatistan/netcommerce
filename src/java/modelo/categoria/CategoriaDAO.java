package modelo.categoria;

import controle.conexao.ConexaoBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoriaDAO {
    public boolean cadastrar(Categoria categoria){
        boolean resultado = false;
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "INSERT INTO categoria (id, descricao) VALUES(DEFAULT, ?) "
            );
            
            preparedStatement.setString(1, categoria.getDescricao());
            
            resultado = (preparedStatement.executeUpdate() > 0);
            
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
            resultado = false;
        }
        
        return resultado;
        
    }
    
    public List<Categoria> listar(){
        List<Categoria> resultado = new ArrayList<Categoria>();
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM categoria"
            );
            ResultSet rs = preparedStatement.executeQuery();
            
            while(rs.next()){
               Categoria categoria = new Categoria();
             
               categoria.setId(rs.getInt("id"));
               categoria.setDescricao(rs.getString("descricao"));
               resultado.add(categoria); 
            }
            
            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
        }
        
        return resultado;
    }
    
    public Categoria listar(int id){
        Categoria categoria = null;
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM categoria WHERE id = ? "
            );
            
            preparedStatement.setInt(1, id);
            
            ResultSet rs = preparedStatement.executeQuery();
            
            while(rs.next()){
               categoria = new Categoria();
             
               categoria.setId(rs.getInt("id"));
               categoria.setDescricao(rs.getString("descricao"));
            }
            
            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
        }
        
        return categoria;
    }
    
    public Categoria listar(String descricao){
        Categoria categoria = null;
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM categoria WHERE descricao = ? "
            );
            
            preparedStatement.setString(1, descricao);
            
            ResultSet rs = preparedStatement.executeQuery();
            
            while(rs.next()){
               categoria = new Categoria();
             
               categoria.setId(rs.getInt("id"));
               categoria.setDescricao(rs.getString("descricao"));
            }
            
            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
        }
        
        return categoria;
    }
    
    public List<Categoria> listarCategoriasProduto(int idProduto) {
        List<Categoria> resultado = null;
        
        try{
            resultado = new ArrayList<Categoria>();
            
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM categoria "
                + "INNER JOIN produto_categoria ON produto_categoria.id_categoria = categoria.id "
                + "WHERE produto_categoria.id_produto = ? "
            );
            
            preparedStatement.setInt(1, idProduto);
            
            ResultSet rs = preparedStatement.executeQuery();
            
            while(rs.next()){
               Categoria categoria = new Categoria();
             
               categoria.setId(rs.getInt("id"));
               categoria.setDescricao(rs.getString("descricao"));
               
               resultado.add(categoria);
            }
            
            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
        }
        
        return resultado;
    }
    
    public boolean atualizar(int id, String descricao){
        boolean resultado = false;
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "UPDATE categoria SET descricao = ? WHERE id = ? "
            );
            
            preparedStatement.setString(1,descricao);
            preparedStatement.setInt(2, id);
            
            resultado = (preparedStatement.executeUpdate() == 1);
            
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
            resultado = false;
        }
        
        return resultado;
    }
    
    public boolean deletar(int id){
        boolean resultado = false;
        
        try{
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "DELETE FROM categoria WHERE id = ? "
            );
            
            preparedStatement.setInt(1, id);
            
            resultado = (preparedStatement.executeUpdate() > 0);
            
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch(Exception ex){
            System.out.println(ex);
            resultado = false;
        }
        
        return resultado;
    }
}
