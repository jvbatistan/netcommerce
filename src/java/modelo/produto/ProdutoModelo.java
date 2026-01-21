package modelo.produto;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.List;
import modelo.categoria.Categoria;
import modelo.categoria.CategoriaModelo;

public class ProdutoModelo {
    public boolean cadastrar(String descricao, int quantidade, double preco, String caminhoImagem, String[] categorias)  {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        Produto produto = new Produto();
        
        CategoriaModelo categoriaModelo = new CategoriaModelo();
        List<Categoria> categoriasProduto = new ArrayList<Categoria>();
        
        produto.setId(0);
        produto.setDescricao(descricao);
        produto.setQuantidade(quantidade);
        produto.setPreco(preco);
        produto.setImagem(caminhoImagem);
        
        for (String c : categorias) {
            categoriasProduto.add(categoriaModelo.listar(c));
        }
        
        produto.setCategorias(categoriasProduto);
        
        return produtoDAO.cadastrar(produto);
    }
    
    public Produto listarProduto(int idProduto) {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        
        return produtoDAO.listar(idProduto);
    }
    
    public List<Produto> listarTodosProdutos() {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        List<Produto> produtos = produtoDAO.listarTodosProduto();
        
        return produtos;
    }
    
    public List<Produto> listarTodosProdutos(double preco) {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        List<Produto> produtos = produtoDAO.listarTodosProduto(preco);
        
        return produtos;
    }
    
    public List<Produto> listarProdutosCategoria(int idCategoria) {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        List<Produto> produtos = produtoDAO.listarProdutosCategoria(idCategoria);
        
        return produtos;
    }
    
    public boolean alterarProduto(Produto produto) {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        
        return produtoDAO.alterar(produto);
    }
    
    public boolean deletarProduto(int idProduto) {
        ProdutoDAO produtoDAO = new ProdutoDAO();
        
        return produtoDAO.deletar(idProduto);
    }
}
