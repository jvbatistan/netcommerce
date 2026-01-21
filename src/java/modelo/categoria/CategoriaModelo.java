package modelo.categoria;

import java.util.List;

public class CategoriaModelo {
    public boolean cadastrar(Categoria categoria){
        if(categoria.getId() > 0 && categoria.getDescricao() != null && categoria.getDescricao().trim().length() > 0){
            CategoriaDAO categoriaDAO = new CategoriaDAO();
            
            return categoriaDAO.cadastrar(categoria);
        }
        return false;
    }
    
    public List<Categoria> listar(){
        CategoriaDAO categoriaDAO = new CategoriaDAO();
        return categoriaDAO.listar();
    }
    
    public Categoria listar(int id) {
        CategoriaDAO categoriaDAO = new CategoriaDAO();
        return categoriaDAO.listar(id);
    }
    
    public Categoria listar(String descricao) {
        CategoriaDAO categoriaDAO = new CategoriaDAO();
        return categoriaDAO.listar(descricao);
    }
    
    public List<Categoria> listarCategoriasProduto(int idProduto) {
        CategoriaDAO categoriaDAO = new CategoriaDAO();
        
        return categoriaDAO.listarCategoriasProduto(idProduto);
    }
    
    public boolean atualizar(int id, String descricao){
        if(id>0 && descricao != null && descricao.trim().length() > 0){
            CategoriaDAO categoriaDAO = new CategoriaDAO();
            
            return categoriaDAO.atualizar(id, descricao);
        }
        return false;
    }
    
    public boolean deletar(int id){
        if(id > 0){
            CategoriaDAO categoriaDAO = new CategoriaDAO();
            
            return categoriaDAO.deletar(id);
        }
        return false;
    }
}
