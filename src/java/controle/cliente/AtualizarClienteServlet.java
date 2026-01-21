package controle.cliente;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.cliente.ClienteModelo;

public class AtualizarClienteServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        ClienteModelo clienteModelo = new ClienteModelo();
        
        int id = Integer.parseInt(request.getParameter("idAtualizar"));
        String login = request.getParameter("loginAtualizar");
        String email = request.getParameter("emailAtualizar");
        String nome = request.getParameter("nomeAtualizar");
        String endereco = request.getParameter("enderecoAtualizar");
        
        boolean sucesso = false;

        if (id > 0 && !login.isEmpty() && !email.isEmpty() && !nome.isEmpty() && !endereco.isEmpty()) {
            sucesso = clienteModelo.atualizar(id, login, email, nome, endereco);
        }

        if (sucesso) {
            request.setAttribute("mensagem", "Dados alterados com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível atualizar os dados");
        }
        
        if (session.getAttribute("cliente") != null) {
            request.getRequestDispatcher("/jsps/cliente/meuPerfil.jsp").forward(request, response);
            System.out.println("entrou aqui");
        }
        else if (session.getAttribute("admin") != null) {
            request.getRequestDispatcher("/jsps/administrador/gerenciarCadastros.jsp").forward(request, response);
        }
    }
}
