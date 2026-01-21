<%@page import="modelo.cliente.Cliente"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente");
    if (cliente != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title><%= cliente.getNome()%> - NetCommerce</title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Principais ofertas do dia! </h2>
                </header>
            </section>
            
            <section>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/mostrarQuantidadeCompras.js"></script>
    
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/alimentarImagensCliente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
</html>
<%  } 
else {
    request.setAttribute("mensagem", "Sua sessão está inválida");
    request.getRequestDispatcher("/index.jsp").forward(request, response);
} %>