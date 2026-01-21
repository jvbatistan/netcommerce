package controle.cliente;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.cliente.ClienteModelo;

public class DeletarClienteServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        ClienteModelo clienteModelo = new ClienteModelo();
        
        boolean sucesso = clienteModelo.deletar(id);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Cliente deletado com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível deletar o cliente");
        }
        
        request.getRequestDispatcher("LogoutServlet").forward(request, response);
    }
}
