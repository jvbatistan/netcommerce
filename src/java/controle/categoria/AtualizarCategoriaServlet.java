package controle.categoria;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.categoria.CategoriaModelo;

public class AtualizarCategoriaServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("idAtualizar"));
        String descricao = request.getParameter("descricaoAtualizar");
        
        CategoriaModelo cn = new CategoriaModelo();
        boolean sucesso = cn.atualizar(id, descricao);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Categoria atualizada com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível atualizar a categoria");
        }
        
        request.getRequestDispatcher("/jsps/administrador/categoria/categorias.jsp").forward(request, response);
    }
}
