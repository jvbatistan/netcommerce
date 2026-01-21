package modelo.produtoCategoria;

import controle.conexao.ConexaoBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import modelo.categoria.Categoria;
import modelo.produto.Produto;

public class ProdutoCategoriaDAO {
    public boolean cadastrar(Produto produto, Categoria categoria) {
        boolean resultado = false;
        
        try {
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "INSERT INTO produto_categoria "
                + "(id_produto, id_categoria) "
                + "VALUES (?, ?) "
            );
            preparedStatement.setInt(1, produto.getId());
            preparedStatement.setInt(2, categoria.getId());
            
            resultado = (preparedStatement.executeUpdate() > 0);
            
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        }
        catch (Exception ex) {
            System.err.println(ex);
        }
        
        return resultado;
    }
    
    public boolean deletar(int idProduto) {
        boolean resultado = false;
        
        try {
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "DELETE FROM produto_categoria "
                + "WHERE id_produto = ? "
            );
            preparedStatement.setInt(1, idProduto);
            
            resultado = (preparedStatement.executeUpdate() > 0);
            
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        }
        catch (Exception ex) {
            System.err.println(ex);
        }
        
        return resultado;
    }
}
