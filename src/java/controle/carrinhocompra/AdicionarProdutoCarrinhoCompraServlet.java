package controle.carrinhocompra;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.carrinhocompra.CarrinhoCompraNegocio;
import modelo.cookie.CookieUtils;

public class AdicionarProdutoCarrinhoCompraServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idProduto = Integer.parseInt(request.getParameter("idProduto"));
        int quantidadeEscolhida = Integer.parseInt(request.getParameter("quantidadeEscolhida"));
        String urlRequest = request.getParameter("urlRequest");
        
        Cookie c = CookieUtils.obterCookie(request);
        
        String novoValor = CarrinhoCompraNegocio.adicionarItem(idProduto, quantidadeEscolhida, c.getValue());
        c.setValue(novoValor);
        
        request.setAttribute("urlRequest", urlRequest);
        request.getRequestDispatcher("InicioServlet").forward(request, response);
    }
}
