package controle.carrinhocompra;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.carrinhocompra.CarrinhoCompraNegocio;
import modelo.cookie.CookieUtils;

public class RemoverProdutoCarrinhoCompraServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idProduto = Integer.parseInt(request.getParameter("idProduto"));
        
        Cookie c = CookieUtils.obterCookie(request);
        String novoValor = CarrinhoCompraNegocio.removerItem(idProduto, c.getValue());
        c.setValue(novoValor);

        request.getRequestDispatcher("CarrinhoComprasServlet").forward(request, response);
    }

}
