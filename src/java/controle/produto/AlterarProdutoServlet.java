package controle.produto;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.categoria.Categoria;
import modelo.categoria.CategoriaModelo;
import modelo.produto.Produto;
import modelo.produto.ProdutoModelo;

public class AlterarProdutoServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        ProdutoModelo produtoModelo = new ProdutoModelo();
        Produto produto = new Produto();
        
        int id = Integer.parseInt(request.getParameter("id"));
        String descricao = request.getParameter("descricaoAlterar");
        int quantidade = Integer.parseInt(request.getParameter("quantidadeAlterar"));
        double preco = Double.parseDouble(request.getParameter("precoAlterar"));
        String imagem = request.getParameter("imagemAlterar");
        String[] categorias = request.getParameterValues("categoriaAlterar");
        
        produto.setId(id);
        produto.setDescricao(descricao);
        produto.setQuantidade(quantidade);
        produto.setPreco(preco);
        produto.setImagem(imagem);
            
        CategoriaModelo categoriaModelo = new CategoriaModelo();
        List<Categoria> categoriasProduto = new ArrayList<Categoria>();

        for (String c : categorias) {
            categoriasProduto.add(categoriaModelo.listar(c));
        }

        produto.setCategorias(categoriasProduto);
        
        boolean sucesso = produtoModelo.alterarProduto(produto);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Produto alterado com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível alterar este produto");
        }
        
        request.getRequestDispatcher("/jsps/administrador/estoque.jsp").forward(request, response);
    }
}
