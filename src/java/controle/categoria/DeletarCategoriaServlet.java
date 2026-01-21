package controle.categoria;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.categoria.CategoriaModelo;

public class DeletarCategoriaServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        CategoriaModelo categoriaModelo = new CategoriaModelo();
        
        boolean sucesso = categoriaModelo.deletar(id);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Categoria deletada com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível deletar a categoria");
        }
        
        request.getRequestDispatcher("/jsps/administrador/categoria/categorias.jsp").forward(request, response);
    }
}
