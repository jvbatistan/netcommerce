package controle.administrador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.administrador.AdministradorModelo;

public class DeletarAdminServlet extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        AdministradorModelo categoriaModelo = new AdministradorModelo();
        
        boolean sucesso = categoriaModelo.deletar(id);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Administrador deletado com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível deletar o administrador");
        }
        
        request.getRequestDispatcher("/jsps/administrador/gerenciarCadastros.jsp").forward(request, response);
    }
}
