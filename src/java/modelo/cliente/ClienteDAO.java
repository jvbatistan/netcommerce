package modelo.cliente;

import controle.conexao.ConexaoBD;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import modelo.administrador.Administrador;
import modelo.administrador.AdministradorDAO;

public class ClienteDAO {

    public boolean cadastrar(Cliente cliente) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                    "INSERT INTO cliente "
                    + "(id, login, email, senha, nome, endereco) "
                    + "VALUES (DEFAULT, ?, ?, ?, ?, ?) "
            );

            preparedStatement.setString(1, cliente.getLogin());
            preparedStatement.setString(2, cliente.getEmail());
            preparedStatement.setString(3, gerarHash(cliente.getSenha()));
            preparedStatement.setString(4, cliente.getNome());
            preparedStatement.setString(5, cliente.getEndereco());

            resultado = (preparedStatement.executeUpdate() > 0);

            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public Cliente listar(String login, String senha) {
        Cliente cliente = null;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM cliente WHERE login = ? AND senha = ? "
            );
            preparedStatement.setString(1, login);
            preparedStatement.setString(2, gerarHash(senha));
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                cliente = new Cliente();
                cliente.setId(resultSet.getInt("id"));
                cliente.setLogin(resultSet.getString("login"));
                cliente.setEmail(resultSet.getString("email"));
                cliente.setSenha(resultSet.getString("senha"));
                cliente.setNome(resultSet.getString("nome"));
                cliente.setEndereco(resultSet.getString("endereco"));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return cliente;
    }
    
    public Cliente listar(int id) {
        Cliente cliente = null;
        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM cliente WHERE id = ? "
            );
            preparedStatement.setInt(1, id);
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                cliente = new Cliente();
                
                cliente.setId(resultSet.getInt("id"));
                cliente.setLogin(resultSet.getString("login"));
                cliente.setEmail(resultSet.getString("email"));
                cliente.setSenha(resultSet.getString("senha"));
                cliente.setNome(resultSet.getString("nome"));
                cliente.setEndereco(resultSet.getString("endereco"));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return cliente;
    }

    public List<Cliente> listar() {
        List<Cliente> clientes = null;

        try {
            clientes = new ArrayList<Cliente>();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM cliente "
            );

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Cliente cliente = new Cliente();
                cliente.setId(resultSet.getInt("id"));
                cliente.setLogin(resultSet.getString("login"));
                cliente.setEmail(resultSet.getString("email"));
                cliente.setSenha(resultSet.getString("senha"));
                cliente.setNome(resultSet.getString("nome"));
                cliente.setEndereco(resultSet.getString("endereco"));

                clientes.add(cliente);
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return clientes;
    }

    public boolean atualizar(Cliente cliente) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                "UPDATE cliente SET "
                + "email = ?, nome = ?, endereco = ? "
                + "WHERE id = ? "
            );
            preparedStatement.setString(1, cliente.getEmail());
            preparedStatement.setString(2, cliente.getNome());
            preparedStatement.setString(3, cliente.getEndereco());
            preparedStatement.setInt(4, cliente.getId());

            resultado = (preparedStatement.executeUpdate() > 0);

            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public boolean deletar(int id) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                "DELETE FROM cliente WHERE id = ? "
            );

            preparedStatement.setInt(1, id);

            resultado = (preparedStatement.executeUpdate() > 0);

            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    private boolean loginValido(String login) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT login FROM cliente WHERE login = ? "
            );

            preparedStatement.setString(1, login);

            ResultSet resultSet = preparedStatement.executeQuery();
            resultSet.next();
            resultado = (resultSet.getString("login").equals(login));

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public boolean autenticacaoCliente(String login, String senha) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                    "SELECT login, senha FROM pessoa WHERE login = ? AND senha = ? "
            );

            preparedStatement.setString(1, login);
            preparedStatement.setString(2, String.valueOf(gerarHash(senha)));

            ResultSet resultSet = preparedStatement.executeQuery();

            String loginRetornado = "";
            String senhaRetornada = "";

            while (resultSet.next()) {
                loginRetornado = resultSet.getString("login");
                senhaRetornada = resultSet.getString("senha");
            }

            resultado = (loginRetornado.equals(login) && (senhaRetornada.equals(gerarHash(senha))));

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    private String gerarHash(String valor) {
        try {
            MessageDigest m = MessageDigest.getInstance("MD5");

            m.reset();

            m.update(valor.getBytes(), 0, valor.length());
            BigInteger senha1 = new BigInteger(1, m.digest());
            valor = String.format("%1$032X", senha1);

            return valor;
        } catch (NoSuchAlgorithmException ex) {
            System.err.print(ex);
            return null;
        }
    }
}
