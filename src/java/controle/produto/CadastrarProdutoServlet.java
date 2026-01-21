package controle.produto;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.produto.Produto;
import modelo.produto.ProdutoModelo;

public class CadastrarProdutoServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        ProdutoModelo produtoModelo = new ProdutoModelo();
        Produto produto = new Produto();
        
        String descricao = request.getParameter("descricaoCadastro");
        int quantidade = Integer.parseInt(request.getParameter("quantidadeCadastro"));
        double preco = Double.parseDouble(request.getParameter("precoCadastro"));
        String imagem = request.getParameter("imagemCadastro");
        String[] categorias = request.getParameterValues("categoriaCadastro");
        
        boolean sucesso = produtoModelo.cadastrar(descricao, quantidade, preco, imagem, categorias);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Produto inserido com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível inserir o produto");
        }
        
        request.getRequestDispatcher("/jsps/administrador/estoque.jsp").forward(request, response);
    }
}
