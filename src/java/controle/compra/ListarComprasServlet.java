package controle.compra;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.administrador.Administrador;
import modelo.cliente.Cliente;
import modelo.compra.Compra;
import modelo.compra.CompraDAO;

public class ListarComprasServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        CompraDAO compraDAO = new CompraDAO();
        HttpSession session = request.getSession();
        String url = "";
        
        if (session.getAttribute("cliente") != null) {
            Cliente cliente = (Cliente) session.getAttribute("cliente");
            List<Compra> resultado = compraDAO.listar(cliente.getId());
            request.setAttribute("resultado", resultado);
            url = "/jsps/cliente/minhasCompras.jsp";
        }
        
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
    }
}
