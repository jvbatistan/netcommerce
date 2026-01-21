package controle.compra;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.compra.CompraDAO;

public class DeletarCompraServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idCompra = Integer.parseInt(request.getParameter("idCompra"));
        CompraDAO compraDAO = new CompraDAO();
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") != null) {
            boolean resultado = compraDAO.deletarCompra(idCompra);
            
            if (resultado) {
                request.setAttribute("mensagem", "Compra excluída com sucesso");
            }
            else {
                request.setAttribute("mensagem", "Não foi possível excluir a compra");
            }
            
            request.getRequestDispatcher("/jsps/administrador/todasCompras.jsp").forward(request, response);
        }
        else if (session.getAttribute("cliente") != null) {
            boolean resultado = compraDAO.deletarCompra(idCompra);
            
            if (resultado) {
                request.setAttribute("mensagem", "Compra excluída com sucesso");
            }
            else {
                request.setAttribute("mensagem", "Não foi possível excluir a compra");
            }
            
            request.getRequestDispatcher("ListarComprasServlet").forward(request, response);
        }
    }
}
