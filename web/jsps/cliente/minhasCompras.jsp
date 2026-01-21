<%@page import="modelo.produto.Produto"%>
<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.compraProduto.CompraProduto"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.List"%>
<%@page import="modelo.compra.Compra"%>
<%@page import="modelo.compra.CompraDAO"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente");
    if (cliente != null) {
        CompraDAO compraDAO = new CompraDAO();

        DecimalFormat formatarMoeda = new DecimalFormat("#,##0.00");
        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
        List<Compra> resultado = (List<Compra>) request.getAttribute("resultado");
        ProdutoModelo produtoModelo = new ProdutoModelo();%>
<%@page import="modelo.cliente.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> <%= cliente.getNome()%> - Minhas Compras - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/minhasCompras.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>

            <section>
                <header>
                    <h2> Minhas Compras </h2>
                </header>
            </section>

            <section>
                <% if (resultado != null && resultado.size() > 0) {
                        for (Compra c : resultado) {%>
                <div>
                    <header>
                        <h3>ID COMPRA: <%= c.getId()%></h3>
                        <h3>Data da Compra: <%= dateFormat.format(c.getData())%></h3>
                    </header>

                    <hr />

                    <% double total = 0;
                        for (CompraProduto cp : c.getCompraProduto()) {
                            Produto p = produtoModelo.listarProduto(cp.getIdProduto());%>
                    <article>
                        <%--<figure>
                            <img src="" />
                        </figure>--%>

                        <div>
                            <span> Descrição: <%= p.getDescricao()%> </span>
                        </div>

                        <div>
                            <div>
                                <p> Preço: R$ <%= formatarMoeda.format(p.getPreco())%> </p>
                            </div>

                            <div>
                                <span> Quantidade adquirida:  <%= cp.getQuantidade()%> </span>
                            </div>
                        </div>
                        <% total += cp.getQuantidade() * p.getPreco(); %>
                    </article>
                    <% }%>
                    <div> 
                        <span>Total R$: <%= formatarMoeda.format(total)%></span>
                    </div>
                    
                    <form action="/NetCommerce/DeletarCompraServlet">
                        <input type="hidden" value="<%= c.getId()%>" name="idCompra" />
                        <input type="submit" value="Deletar Compra" /> 
                    </form>
                </div>
                
                <% } %>
                <% } else { %>
                <div>Você ainda não realizou nenhuma compra</div>
                <% } %>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
</html>
<% } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }%>
