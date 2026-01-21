package controle.cliente;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.cliente.ClienteModelo;

public class CadastrarClienteServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ENTRADA
        String login = request.getParameter("loginCadastro");
        String email = request.getParameter("emailCadastro");
        String senha = request.getParameter("senhaCadastro");
        String nome = request.getParameter("nomeCadastro");
        String endereco = request.getParameter("enderecoCadastro");
        // PROCESSAMENTO
        ClienteModelo clienteModelo = new ClienteModelo();
        boolean sucesso = clienteModelo.cadastrar(login, email, senha, nome, endereco);
        // SAIDA
        if (sucesso) {
            request.setAttribute("mensagem", "Cliente cadastrado com sucesso");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
        else {
            request.setAttribute("mensagem", "Não foi possível cadastrar este cliente");
            request.getRequestDispatcher("/jsps/cadastro.jsp").forward(request, response);
        }
    }
}
