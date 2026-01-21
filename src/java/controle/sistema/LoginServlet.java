package controle.sistema;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.administrador.Administrador;
import modelo.administrador.AdministradorModelo;
import modelo.cliente.Cliente;
import modelo.cliente.ClienteModelo;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ENTRADA
        String login = request.getParameter("loginCadastradoAcesso");
        String senha = request.getParameter("senhaCadastradoAcesso");
        // PROCESSAMENTO
        ClienteModelo clienteModel = new ClienteModelo();
        Cliente cliente = clienteModel.recuperarDadosCliente(login, senha);
        
        AdministradorModelo adminModel = new AdministradorModelo();
        Administrador admin = adminModel.recuperarDadosAdmin(login, senha);
        // SAÍDA
        if (cliente != null) {
            // acertou o login e a senha
            HttpSession session = request.getSession();
            session.setAttribute("cliente", cliente);
            request.getRequestDispatcher("ListarComprasServlet").forward(request, response);
            
        }
        else if (admin != null) {
            // acertou o login e a senha
            HttpSession session = request.getSession();
            session.setAttribute("admin", admin);
            request.getRequestDispatcher("ListarComprasServlet").forward(request, response);
        }
        else {
            // errou o login ou senha
            request.setAttribute("mensagem", "Login e/ou senha incorreto(s)");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }
}
