package controle.relatorio;

import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.compra.CompraDAO;

public class RelatorioCompraClienteServlet extends HttpServlet {
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String dataInicio = request.getParameter("dataDe");
        String dataFim = request.getParameter("dataAte");
        
        request.setAttribute("dataDe", dataInicio);
        request.setAttribute("dataAte", dataFim);
        
        CompraDAO compraDAO = new CompraDAO();
        
        List<String> resultado = compraDAO.listarComprasCliente(Date.valueOf(dataInicio), Date.valueOf(dataFim));
        
        if (resultado != null && resultado.size() != 0) {
            request.setAttribute("comprasCliente", "comprasCliente");
            request.setAttribute("resultado", resultado);
            request.getRequestDispatcher("/jsps/administrador/relatorioGerado.jsp").forward(request, response);
        }
        else {
            request.setAttribute("mensagem", "Não há compras registradas nesse período.");
            request.getRequestDispatcher("/jsps/administrador/relatorios.jsp").forward(request, response);
        }
    }
}
