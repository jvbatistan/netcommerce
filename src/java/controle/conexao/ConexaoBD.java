package controle.conexao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexaoBD {
    private static final String JDBC_DRIVER = "org.postgresql.Driver";
    private static final String JDBC_URL = "jdbc:postgresql://localhost:5432/netcommerceDB";
    private static final String JDBC_USUARIO = "postgres";
    private static final String JDBC_SENHA = "d4t4b4S3";
    
    public static final Connection iniciarConexao() throws ClassNotFoundException, SQLException {
        Class.forName(JDBC_DRIVER);
        Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USUARIO, JDBC_SENHA);
        
        return conn;
    }
    
    public static final void encerrarConexao(Connection conn) throws SQLException {
        conn.close();
    }
}
