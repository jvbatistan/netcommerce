package modelo.administrador;

import controle.conexao.ConexaoBD;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import modelo.administrador.Administrador;

public class AdministradorDAO {

    public boolean cadastrar(Administrador admin) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                    "INSERT INTO administrador "
                    + "(id, login, email, senha, nome) "
                    + "VALUES (DEFAULT, ?, ?, ?, ?) "
            );

            preparedStatement.setString(1, admin.getLogin());
            preparedStatement.setString(2, admin.getEmail());
            preparedStatement.setString(3, gerarHash(admin.getSenha()));
            preparedStatement.setString(4, admin.getNome());

            resultado = (preparedStatement.executeUpdate() > 0);

            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return resultado;
    }

    public Administrador listar(String login, String senha) {
        Administrador admin = null;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM administrador WHERE login = ? AND senha = ? "
            );
            preparedStatement.setString(1, login);
            preparedStatement.setString(2, gerarHash(senha));
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                admin = new Administrador();
                admin.setId(resultSet.getInt("id"));
                admin.setLogin(resultSet.getString("login"));
                admin.setEmail(resultSet.getString("email"));
                admin.setSenha(resultSet.getString("senha"));
                admin.setNome(resultSet.getString("nome"));
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return admin;
    }

    public List<Administrador> listar() {
        List<Administrador> admins = null;

        try {
            admins = new ArrayList<Administrador>();
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareCall(
                "SELECT * FROM administrador "
            );

            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Administrador admin = new Administrador();

                admin.setId(resultSet.getInt("id"));
                admin.setLogin(resultSet.getString("login"));
                admin.setEmail(resultSet.getString("email"));
                admin.setSenha(resultSet.getString("senha"));
                admin.setNome(resultSet.getString("nome"));

                admins.add(admin);
            }

            resultSet.close();
            preparedStatement.close();
            ConexaoBD.encerrarConexao(conn);
        } catch (Exception ex) {
            System.err.println(ex);
        }

        return admins;
    }

    public boolean atualizar(Administrador admin) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();
            
            PreparedStatement preparedStatement = conn.prepareStatement(
                "UPDATE administrador SET "
                + "email = ?, nome = ? "
                + "WHERE id = ? "
            );
            preparedStatement.setString(1, admin.getEmail());
            preparedStatement.setString(2, admin.getNome());
            preparedStatement.setInt(3, admin.getId());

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
                "DELETE FROM administrador WHERE id = ? "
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
                    "SELECT login FROM administrador WHERE login = ? "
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

    public boolean autenticacaoAdministrador(String login, String senha) {
        boolean resultado = false;

        try {
            Connection conn = ConexaoBD.iniciarConexao();

            PreparedStatement preparedStatement = conn.prepareStatement(
                    "SELECT login, senha FROM administrador WHERE login = ? AND senha = ? "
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
