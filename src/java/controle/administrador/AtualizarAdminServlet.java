package controle.administrador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.administrador.AdministradorModelo;

public class AtualizarAdminServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        AdministradorModelo adminModelo = new AdministradorModelo();
        
        int id = Integer.parseInt(request.getParameter("idAtualizar"));
        String login = request.getParameter("loginAtualizar");
        String email = request.getParameter("emailAtualizar");
        String nome = request.getParameter("nomeAtualizar");
        
        boolean sucesso = false;

        if (id > 0 && !login.isEmpty() && !email.isEmpty() && !nome.isEmpty()) {
            sucesso = adminModelo.atualizar(id, login, email, nome);
        }

        if (sucesso) {
            request.setAttribute("mensagem", "Dados alterados com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível atualizar os dados");
        }

        request.getRequestDispatcher("/jsps/administrador/gerenciarCadastros.jsp").forward(request, response);
    }
}
