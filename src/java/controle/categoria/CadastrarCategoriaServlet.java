/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controle.categoria;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.categoria.Categoria;
import modelo.categoria.CategoriaModelo;

/**
 *
 * @author aluno
 */
public class CadastrarCategoriaServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String descricao = request.getParameter("descricaoCadastro");
        
        CategoriaModelo categoriaModelo = new CategoriaModelo();
        Categoria categoria = new Categoria();
        
        categoria.setId(99999);
        categoria.setDescricao(descricao);
        
        boolean sucesso = categoriaModelo.cadastrar(categoria);
        
        if (sucesso) {
            request.setAttribute("mensagem", "Categoria inserida com sucesso");
        }
        else {
            request.setAttribute("mensagem", "Não foi possível inserir a categoria");
        }
        
        request.getRequestDispatcher("/jsps/administrador/categoria/categorias.jsp").forward(request, response);
    }
}
