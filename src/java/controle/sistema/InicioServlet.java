package controle.sistema;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.carrinhocompra.CarrinhoCompraItem;
import modelo.carrinhocompra.CarrinhoCompraNegocio;
import modelo.cookie.CookieUtils;

public class InicioServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Cookie c = CookieUtils.obterCookie(request);
        String urlRequest = request.getParameter("urlRequest");
        
        if (c == null) {
            c = new Cookie(CookieUtils.COOKIE_KEY, null);
            c.setValue("");
        } else {
            List<CarrinhoCompraItem> carrinhoCompra = CarrinhoCompraNegocio.obterCarrinhoCompra(c.getValue());
            request.setAttribute("carrinhoCompra", carrinhoCompra);
        }
        c.setMaxAge(Integer.MAX_VALUE);
        response.addCookie(c);
        
        if (urlRequest != null) {
            String[] url = urlRequest.split("NetCommerce/");
            request.getRequestDispatcher(url[1]).forward(request, response);
        }
        else {
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}
