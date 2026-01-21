package controle.compra;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.carrinhocompra.CarrinhoCompraItem;
import modelo.carrinhocompra.CarrinhoCompraNegocio;
import modelo.cliente.Cliente;
import modelo.compra.CompraDAO;
import modelo.cookie.CookieUtils;

public class FinalizarCompraServlet extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        RequestDispatcher rd = null;

        if (session != null) {
            if (session.getAttribute("cliente") != null) {
                Cliente cliente = (Cliente) session.getAttribute("cliente");
                Cookie c = CookieUtils.obterCookie(request);
                List<CarrinhoCompraItem> carrrinhoCompraItems = CarrinhoCompraNegocio.obterCarrinhoCompra(c.getValue());
                CompraDAO compraDAO = new CompraDAO();
                boolean sucessoInserir = compraDAO.cadastrar(carrrinhoCompraItems, cliente.getId());

                if (sucessoInserir) {
                    request.setAttribute("mensagem", "Compra finalizada com sucesso");
                    c.setValue("");
                    c.setMaxAge(Integer.MAX_VALUE);
                    response.addCookie(c);
                } else {
                    request.setAttribute("mensagem", "Não foi possível finalizar este pedido, por favor verifique se as quantidade dos produtos solicitados existem em estoque");
                }

                rd = request.getRequestDispatcher("ListarComprasServlet");
            } else {
                request.setAttribute("mensagem", "Sua sessão está inválida");
                rd = request.getRequestDispatcher("/index.jsp");
            }
        } else {
            request.setAttribute("mensagem", "Sua sessão está inválida");
            rd = request.getRequestDispatcher("/index.jsp");
        }

        rd.forward(request, response);
    }
}
