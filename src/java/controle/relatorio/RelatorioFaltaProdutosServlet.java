package controle.relatorio;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.produto.Produto;
import modelo.produto.ProdutoDAO;

public class RelatorioFaltaProdutosServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        
        List<Produto> resultado = produtoDAO.listarProdutosFaltaEstoque();
        
        if (resultado != null && resultado.size() != 0) {
            request.setAttribute("faltaEstoque", "faltaEstoque");
            request.setAttribute("resultado", resultado);
            request.getRequestDispatcher("/jsps/administrador/relatorioGerado.jsp").forward(request, response);
        }
        else {
            request.setAttribute("mensagem", "Nenhum produto faltante no estoque.");
            request.getRequestDispatcher("/jsps/administrador/relatorios.jsp").forward(request, response);
        }
    }
}
