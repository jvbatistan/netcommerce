package modelo.compra;

import controle.conexao.ConexaoBD;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import modelo.carrinhocompra.CarrinhoCompraItem;
import modelo.compraProduto.CompraProduto;
import modelo.produto.Produto;

public class CompraDAO {
    public boolean cadastrar(List<CarrinhoCompraItem> carrinhoCompraItens, int idCliente) {
        boolean resultado = false;
        Connection conn = null;
        try {
            conn = ConexaoBD.iniciarConexao();
            conn.setAutoCommit(false);

            try (PreparedStatement preparedStatement = conn.prepareStatement(
                    "INSERT INTO compra "
                    + "(id, data, id_cliente) "
                    + "VALUES (DEFAULT, now(), ?) "
            )) {

                preparedStatement.setInt(1, idCliente);

                if (preparedStatement.executeUpdate() <= 0) {
                    throw new SQLException();
                }
            }

            int id = -1;
            try (
                Statement statementNovoId = conn.createStatement();
                ResultSet resultSetNovoId = statementNovoId.executeQuery("SELECT MAX(id) FROM compra")
            ) {
                while (resultSetNovoId.next()) {
                    id = resultSetNovoId.getInt("max");
                }
            }

            for (int i = 0; carrinhoCompraItens != null && i < carrinhoCompraItens.size(); i++) {
                CarrinhoCompraItem carrinhoCompraItem = carrinhoCompraItens.get(i);

                int quantidadeEmEstoque = -1;
                try (
                        PreparedStatement preparedStatementConsultarQuantidadeProduto = conn.prepareStatement(
                                "SELECT quantidade FROM produto WHERE id = ?"
                        )) {
                            preparedStatementConsultarQuantidadeProduto.setInt(1, carrinhoCompraItem.getProduto().getId());
                            try (ResultSet resultSetConsultarQuantidadeProduto = preparedStatementConsultarQuantidadeProduto.executeQuery()) {
                                while (resultSetConsultarQuantidadeProduto.next()) {
                                    quantidadeEmEstoque = resultSetConsultarQuantidadeProduto.getInt("quantidade");
                                }
                            }
                        }

                        if (quantidadeEmEstoque >= carrinhoCompraItem.getQuantidade()) {
                            try (
                                    PreparedStatement preparedStatementAtualizarQuantidadeProduto = conn.prepareStatement(
                                            "UPDATE produto SET quantidade = quantidade - ? WHERE id = ?"
                                    )) {
                                        preparedStatementAtualizarQuantidadeProduto.setInt(1, carrinhoCompraItem.getQuantidade());
                                        preparedStatementAtualizarQuantidadeProduto.setInt(2, carrinhoCompraItem.getProduto().getId());
                                        if (preparedStatementAtualizarQuantidadeProduto.executeUpdate() <= 0) {
                                            throw new SQLException();
                                        }
                                    }

                                    try (
                                            PreparedStatement preparedStatementInserirPedidoProduto = conn.prepareStatement(
                                                    "INSERT INTO compra_produto (id_compra, id_produto, quantidade_produtos) VALUES (?, ?, ?)"
                                            )) {
                                                preparedStatementInserirPedidoProduto.setInt(1, id);
                                                preparedStatementInserirPedidoProduto.setInt(2, carrinhoCompraItem.getProduto().getId());
                                                preparedStatementInserirPedidoProduto.setInt(3, carrinhoCompraItem.getQuantidade());
                                                if (preparedStatementInserirPedidoProduto.executeUpdate() <= 0) {
                                                    throw new SQLException();
                                                }
                                            }
                        } else {
                            throw new SQLException();
                        }
            }
            conn.commit();
            ConexaoBD.encerrarConexao(conn);
            resultado = true;
        } catch (ClassNotFoundException | SQLException ex) {
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.rollback();
                    conn.close();
                }
                System.err.println(ex);
            } catch (SQLException ex1) {
                System.err.println(ex1);
            }
        }

        return resultado;
    }

    public List<Compra> listar(int idCliente) {
        List<Compra> resultado = null;

        try {
            resultado = new ArrayList<Compra>();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT * FROM compra WHERE id_cliente = ? "
            );
            preparedStatement.setInt(1, idCliente);

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Compra compra = new Compra();
                compra.setId(resultSet.getInt("id"));
                compra.setData(new Date(resultSet.getTimestamp("data").getTime()));

                List<CompraProduto> comprasProdutos = new ArrayList<>();
                try (PreparedStatement preparedStatementPedidoProdutos = conn.prepareStatement(
                        "SELECT p.id, p.descricao, p.preco, cp.quantidade_produtos "
                        + "FROM compra_produto AS cp, produto AS p WHERE cp.id_compra = ? AND cp.id_produto = p.id"
                )) {
                    preparedStatementPedidoProdutos.setInt(1, compra.getId());
                    try (ResultSet resultSetPedidoProdutos = preparedStatementPedidoProdutos.executeQuery()) {
                        while (resultSetPedidoProdutos.next()) {
                            CompraProduto compraProduto = new CompraProduto();

                            Produto produto = new Produto();

                            produto.setId(resultSetPedidoProdutos.getInt("id"));
                            produto.setDescricao(resultSetPedidoProdutos.getString("descricao"));
                            produto.setPreco(resultSetPedidoProdutos.getDouble("preco"));

                            compraProduto.setIdProduto(produto.getId());
                            compraProduto.setQuantidade(resultSetPedidoProdutos.getInt("quantidade_produtos"));
                            compraProduto.setIdCompra(compra.getId());

                            comprasProdutos.add(compraProduto);
                        }
                    }
                }

                compra.setCompraProduto(comprasProdutos);
                resultado.add(compra);
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public List<Compra> listarTodasCompras() {
        List<Compra> resultado = null;

        try {
            resultado = new ArrayList<Compra>();
            
            Connection conn = ConexaoBD.iniciarConexao();
            
            Statement statement = conn.createStatement();
            ResultSet resultSet = statement.executeQuery("SELECT * FROM compra");
            
            while (resultSet.next()) {
                Compra compra = new Compra();
                
                compra.setId(resultSet.getInt("id"));
                compra.setData(new Date(resultSet.getTimestamp("data").getTime()));
                compra.setIdCliente(resultSet.getInt("id_cliente"));
//                List<CompraProduto> comprasProdutos = new ArrayList<>();
                
//                try (PreparedStatement preparedStatementPedidoProdutos = conn.prepareStatement(
//                        "SELECT p.id, p.descricao, p.preco, cp.quantidade_produtos "
//                        + "FROM compra_produto AS cp, produto AS p WHERE cp.id_compra = ? AND cp.id_produto = p.id"
//                )) {
//                    preparedStatementPedidoProdutos.setInt(1, compra.getId());
//                    try (ResultSet resultSetPedidoProdutos = preparedStatementPedidoProdutos.executeQuery()) {
//                        while (resultSetPedidoProdutos.next()) {
//                            CompraProduto compraProduto = new CompraProduto();
//
//                            Produto produto = new Produto();
//
//                            produto.setId(resultSetPedidoProdutos.getInt("id"));
//                            produto.setDescricao(resultSetPedidoProdutos.getString("descricao"));
//                            produto.setPreco(resultSetPedidoProdutos.getDouble("preco"));
//
//                            compraProduto.setIdProduto(produto.getId());
//                            compraProduto.setQuantidade(resultSetPedidoProdutos.getInt("quantidade_produtos"));
//                            compraProduto.setIdCompra(compra.getId());
//
//                            comprasProdutos.add(compraProduto);
//                        }
//                    }
//                    preparedStatementPedidoProdutos.close();
//                }
//                compra.setCompraProduto(comprasProdutos);
                resultado.add(compra);
            }
            resultSet.close();
            statement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public List<String> listarComprasCliente(Date inicio, Date fim) {
        List<String> resultado = null;
        Connection conn = null;
        
        try {
            resultado = new ArrayList<String>();
            
            conn = ConexaoBD.iniciarConexao();
            conn.setAutoCommit(false);
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT compra.id_cliente, COUNT(compra.id), cliente.nome "
                + "FROM compra "
                + "INNER JOIN cliente "
                + "ON data::date >= ? "
                + "AND data::date <= ? "
                + "AND cliente.id = compra.id_cliente "
                + "GROUP BY id_cliente, cliente.nome "
                + "ORDER BY count DESC"
            );
            
            preparedStatement.setDate(1, inicio);
            preparedStatement.setDate(2, fim);
            
            ResultSet resultSet = preparedStatement.executeQuery();
            
            while(resultSet.next()) {
                String compra = "";
                
                compra += resultSet.getInt("id_cliente") + ";";
                compra += resultSet.getInt("count") + ";";
                compra += resultSet.getString("nome");
                
                resultado.add(compra);
            }
            
            conn.commit();
            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        }
        catch (ClassNotFoundException | SQLException ex) {
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.rollback();
                    conn.close();
                }
                System.err.println(ex);
            }
            catch (SQLException ex1) {
                System.err.println(ex1);
            }
        }

        return resultado;
    }
    
    public List<String> listarValoresRecebidosPorDia(Date inicio, Date fim) {
        List<String> resultado = null;
        Connection conn = null;
        
        try {
            resultado = new ArrayList<String>();
            
            conn = ConexaoBD.iniciarConexao();
            conn.setAutoCommit(false);
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "SELECT SUM(produto.preco), compra.data::date "
                + "FROM produto "
                + "INNER JOIN compra_produto "
                + "ON produto.id = compra_produto.id_produto "
                + "INNER JOIN compra "
                + "ON compra_produto.id_compra = compra.id "
                + "AND compra.data::date >= ? "
                + "AND compra.data::date <= ? "
                + "GROUP BY compra.data::date "
                + "ORDER BY compra.data::date ASC"
            );
            
            preparedStatement.setDate(1, inicio);
            preparedStatement.setDate(2, fim);
            
            ResultSet resultSet = preparedStatement.executeQuery();
            
            while(resultSet.next()) {
                String valor = "";
                
                valor += resultSet.getDouble("sum") + ";";
                valor += resultSet.getDate("data") + ";";
                
                resultado.add(valor);
            }
            
            conn.commit();
            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        }
        catch (ClassNotFoundException | SQLException ex) {
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.rollback();
                    conn.close();
                }
                System.err.println(ex);
            }
            catch (SQLException ex1) {
                System.err.println(ex1);
            }
        }

        return resultado;
    }
    
    public boolean deletarCompra(int idCompra) {
        boolean resultado  = false;
        Connection conn = null;
        
        try {
            conn = ConexaoBD.iniciarConexao();
            conn.setAutoCommit(false);
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "DELETE FROM compra_produto WHERE id_compra = ? "
            );
            
            preparedStatement.setInt(1, idCompra);
            
            if (preparedStatement.executeUpdate() > 0) {
                preparedStatement = conn.prepareStatement(
                    "DELETE FROM compra WHERE id = ? "
                );
                
                preparedStatement.setInt(1, idCompra);
                
                if (preparedStatement.executeUpdate() > 0) {
                    conn.commit();
                    preparedStatement.close();
                    ConexaoBD.encerrarConexao(conn);
                    resultado = true;
                }
                else {
                    throw new SQLException();
                }
            }
            else {
                throw new SQLException();
            }
        }
        catch (ClassNotFoundException | SQLException ex) {
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.rollback();
                    conn.close();
                }
                System.err.println(ex);
            }
            catch (SQLException ex1) {
                System.err.println(ex1);
            }
        }
        
        return resultado;
    }
}
