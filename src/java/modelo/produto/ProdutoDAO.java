package modelo.produto;

import controle.conexao.ConexaoBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import modelo.categoria.Categoria;
import modelo.categoria.CategoriaModelo;
import modelo.produtoCategoria.ProdutoCategoriaDAO;

public class ProdutoDAO {

    public boolean cadastrar(Produto produto) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                    "INSERT INTO produto "
                    + "(id, descricao, quantidade, preco, imagem) "
                    + "VALUES (DEFAULT, ?, ?, ?, ?) "
            );

            preparedStatement.setString(1, produto.getDescricao());
            preparedStatement.setInt(2, produto.getQuantidade());
            preparedStatement.setDouble(3, produto.getPreco());
            preparedStatement.setString(4, produto.getImagem());

            resultado = (preparedStatement.executeUpdate() > 0);

            Produto produtoRecuperado = listar(produto.getDescricao());

            ProdutoCategoriaDAO pcDAO = new ProdutoCategoriaDAO();

            for (Categoria c : produto.getCategorias()) {
                pcDAO.cadastrar(produtoRecuperado, c);
            }

            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public List<Produto> listarTodosProduto() {
        List<Produto> todosProdutos = null;

        try {
            todosProdutos = new ArrayList<Produto>();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM produto ORDER BY id ASC "
            );

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Produto produto = new Produto();

                produto.setId(resultSet.getInt("id"));
                produto.setDescricao(resultSet.getString("descricao"));
                produto.setQuantidade(resultSet.getInt("quantidade"));
                produto.setPreco(resultSet.getDouble("preco"));
                produto.setImagem(resultSet.getString("imagem"));

                todosProdutos.add(produto);
            }

            CategoriaModelo categoriaModelo = new CategoriaModelo();

            for (Produto p : todosProdutos) {
                p.setCategorias(categoriaModelo.listarCategoriasProduto(p.getId()));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return todosProdutos;
    }
    
    public List<Produto> listarTodosProduto(double preco) {
        List<Produto> todosProdutos = null;

        try {
            todosProdutos = new ArrayList<Produto>();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM produto WHERE preco <= ? AND quantidade > 0 ORDER BY preco ASC "
            );
            
            preparedStatement.setDouble(1, preco);
            
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Produto produto = new Produto();

                produto.setId(resultSet.getInt("id"));
                produto.setDescricao(resultSet.getString("descricao"));
                produto.setQuantidade(resultSet.getInt("quantidade"));
                produto.setPreco(resultSet.getDouble("preco"));
                produto.setImagem(resultSet.getString("imagem"));

                todosProdutos.add(produto);
            }

            CategoriaModelo categoriaModelo = new CategoriaModelo();

            for (Produto p : todosProdutos) {
                p.setCategorias(categoriaModelo.listarCategoriasProduto(p.getId()));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return todosProdutos;
    }

    public Produto listar(int id) {
        Produto produto = null;

        try {
            CategoriaModelo categoriaModelo = new CategoriaModelo();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                    "SELECT * FROM produto WHERE id = ? "
            );
            preparedStatement.setInt(1, id);

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                produto = new Produto();

                produto.setId(resultSet.getInt("id"));
                produto.setDescricao(resultSet.getString("descricao"));
                produto.setQuantidade(resultSet.getInt("quantidade"));
                produto.setPreco(resultSet.getDouble("preco"));
                produto.setImagem(resultSet.getString("imagem"));

                produto.setCategorias(categoriaModelo.listarCategoriasProduto(produto.getId()));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return produto;
    }

    public Produto listar(String descricao) {
        Produto produto = null;

        try {
            CategoriaModelo categoriaModelo = new CategoriaModelo();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                    "SELECT * FROM produto WHERE descricao = ? "
            );
            preparedStatement.setString(1, descricao);

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                produto = new Produto();

                produto.setId(resultSet.getInt("id"));
                produto.setDescricao(resultSet.getString("descricao"));
                produto.setQuantidade(resultSet.getInt("quantidade"));
                produto.setPreco(resultSet.getDouble("preco"));
                produto.setImagem(resultSet.getString("imagem"));

                produto.setCategorias(categoriaModelo.listarCategoriasProduto(produto.getId()));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return produto;
    }

    public List<Produto> listarProdutosCategoria(int idCategoria) {
        List<Produto> resultado = null;

        try {
            resultado = new ArrayList<Produto>();
            CategoriaModelo categoriaModelo = new CategoriaModelo();
            
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM produto "
                + "INNER JOIN produto_categoria ON produto_categoria.id_produto = produto.id "
                + "WHERE produto_categoria.id_categoria = ? "
            );

            preparedStatement.setInt(1, idCategoria);

            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                Produto produto = new Produto();

                produto.setId(rs.getInt("id"));
                produto.setDescricao(rs.getString("descricao"));
                produto.setQuantidade(rs.getInt("quantidade"));
                produto.setPreco(rs.getDouble("preco"));
                produto.setImagem(rs.getString("imagem"));
                
                produto.setCategorias(categoriaModelo.listarCategoriasProduto(produto.getId()));
                
                resultado.add(produto);
            }

            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.out.println(ex);
        }

        return resultado;
    }
    
    public List<Produto> listarProdutosFaltaEstoque() {
        List<Produto> resultado = null;

        try {
            resultado = new ArrayList<Produto>();
            
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM produto "
                + "WHERE quantidade = 0 ORDER BY descricao ASC"
            );

            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                Produto produto = new Produto();

                produto.setId(rs.getInt("id"));
                produto.setDescricao(rs.getString("descricao"));
                produto.setQuantidade(rs.getInt("quantidade"));
                produto.setPreco(rs.getDouble("preco"));
                produto.setImagem(rs.getString("imagem"));
                
                resultado.add(produto);
            }

            rs.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.out.println(ex);
        }

        return resultado;
    }

    public boolean alterar(Produto produto) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            ProdutoCategoriaDAO pcDAO = new ProdutoCategoriaDAO();
            if (pcDAO.deletar(produto.getId())) {
                PreparedStatement preparedStatement = conn.prepareStatement(
                        "UPDATE produto SET "
                        + "descricao = ?, quantidade = ?, preco = ?, imagem = ? "
                        + "WHERE id = ? "
                );
                preparedStatement.setString(1, produto.getDescricao());
                preparedStatement.setInt(2, produto.getQuantidade());
                preparedStatement.setDouble(3, produto.getPreco());
                preparedStatement.setString(4, produto.getImagem());
                preparedStatement.setInt(5, produto.getId());

                for (Categoria c : produto.getCategorias()) {
                    pcDAO.cadastrar(produto, c);
                }

                resultado = (preparedStatement.executeUpdate() > 0);

                preparedStatement.close();
            }
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public boolean deletar(int idProduto) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            ProdutoCategoriaDAO pcDAO = new ProdutoCategoriaDAO();

            if (pcDAO.deletar(idProduto)) {
                PreparedStatement preparedStatement = conn.prepareStatement(
                    "DELETE FROM produto WHERE id = ? "
                );

                preparedStatement.setInt(1, idProduto);

                resultado = (preparedStatement.executeUpdate() > 0);

                preparedStatement.close();
            }
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }
}
