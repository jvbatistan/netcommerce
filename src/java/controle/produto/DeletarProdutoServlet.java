package controle.produto;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.produto.ProdutoModelo;

public class DeletarProdutoServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        
        ProdutoModelo produtoModelo = new ProdutoModelo();
        
        boolean sucesso = produtoModelo.deletarProduto(id);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Produto deletado com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível deletar este produto");
        }
        
        request.getRequestDispatcher("/jsps/administrador/estoque.jsp").forward(request, response);
    }
}
