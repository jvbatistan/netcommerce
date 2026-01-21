<%@page import="modelo.cliente.ClienteDAO"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="modelo.compra.CompraDAO"%>
<%@page import="modelo.compra.Compra"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) {
       %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Administrador - Lista de Todas As Compras</title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/minhasCompras.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>
        <% DecimalFormat formatarMoeda = new DecimalFormat("#,##0.00");
            SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
            CompraDAO compraDAO = new CompraDAO();
            ClienteDAO clienteDAO = new ClienteDAO();
            List<Compra> listaCompras = compraDAO.listarTodasCompras();
        %>
        <main>

            <section>
                <header>
                    <h2> Minhas Compras </h2>
                </header>
            </section>

            <section>
                <% if (listaCompras != null && listaCompras.size() > 0) {
                        for (Compra compra : listaCompras) {
                            Cliente recuperarCliente = clienteDAO.listar(compra.getIdCliente());
                            if (recuperarCliente != null) {
                %>
                <div>
                    <header>
                        <h3>ID COMPRA: <%= compra.getId()%></h3>
                        <h3>Data da Compra: <%= dateFormat.format(compra.getData())%></h3>
                        <h3>Nome do Cliente: <%= recuperarCliente.getNome()%></h3>
                    </header>

                    <form action="/NetCommerce/DeletarCompraServlet">
                        <input type="hidden" value="<%= compra.getId()%>" name="idCompra" />
                        <input type="submit" value="Deletar Compra" /> 
                    </form>
                </div>
                <% } %>
                <% } %>
                <% } else { %>
                <div>Você ainda não realizou nenhuma compra</div>
                <% }%>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
        <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
    </body>
</html>
<% } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }%>