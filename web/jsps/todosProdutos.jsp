<%@page import="java.util.ArrayList"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="modelo.categoria.CategoriaModelo"%>
<%@page import="java.util.List"%>
<%@page import="modelo.produto.Produto"%>
<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.administrador.Administrador"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente");
    Administrador admin = (Administrador) session.getAttribute("admin"); %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Todos os Produtos - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/todosProdutos.css" />
        <% if (cliente != null) { %>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
        <% } else if (admin != null) { %>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <% }%>
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>
        <% DecimalFormat formatarMoeda = new DecimalFormat("#,##0.00"); %>
        <main>
            <section>
                <header>
                    <h2> Todos os Produtos! </h2>
                </header>
            </section>

            <section>

                <% CategoriaModelo categoriaModelo = new CategoriaModelo();
                    for (Categoria categoria : categoriaModelo.listar()) {%>

                <section>
                    <section>
                        <header>
                            <h3> <%= categoria.getDescricao()%> </h3>
                        </header>
                    </section>

                    <section>
                        <div class="slider">
                            <% ProdutoModelo produtoModelo = new ProdutoModelo();
                                List<Produto> produtos = produtoModelo.listarProdutosCategoria(categoria.getId());
                                if (produtos != null) {
                                    if (produtos.size() != 0) {
                                        for (Produto produto : produtos) { %>
                            <form action="/NetCommerce/AdicionarProdutoCarrinhoCompraServlet">
                                <input type="hidden" value="<%= request.getRequestURL() %>" name="urlRequest" />
                                <input type="hidden" value="<%= produto.getId()%>" name="idProduto" />
                                <article>
                                    <!--IMAGEM DO PRODUTO COM DESCRICAO-->
                                    <div class="articleImage">
                                        <figure>
                                            <img src="<%= produto.getImagem()%>">
                                            <figcaption> <%= produto.getDescricao()%> </figcaption>
                                        </figure>
                                    </div>

                                    <!--ORGANIZACAO DAS OUTRAS INFORMACOES E BOTOES DE ACAO-->
                                    <div class="articleOutrasInformacoes">
                                        <!--CATEGORIAS E PRECO-->
                                        <div class="articleCategorias">
                                            <div>
                                                <% for (int c = 0; c < produto.getCategorias().size(); c++) {
                                                        if (c != (produto.getCategorias().size() - 1)) {%> 
                                                <span> <%= produto.getCategorias().get(c).getDescricao()%>, </span>
                                                <% } else {%>
                                                <span> <%= produto.getCategorias().get(c).getDescricao()%> </span>
                                                <% } %> 
                                                <% }%> 
                                            </div>

                                            <div>
                                                <span> R$ <%= formatarMoeda.format(produto.getPreco())%> </span>
                                            </div>
                                        </div>

                                        <!--BOTOES DE ACOES E QUANTIDADE RESTANTE-->
                                        <div class="articleBotoesEscolha">
                                            <div>
                                                <div>
                                                    <input type="submit" value="<" />
                                                </div>

                                                <div>
                                                    <input type="text" value="0" name="quantidadeEscolhida" />
                                                </div>

                                                <div>
                                                    <input type="submit" value=">" />
                                                </div>
                                            </div>

                                            <div>
                                                <span> <%= produto.getQuantidade()%> restantes </span>
                                            </div>
                                        </div>

                                        <!--BOTAO ADICIONAR AO CARRINHO-->
                                        <div class="articleBotaoAddCarrinho">
                                            <input type="submit" value="Adicionar ao Carrinho" />
                                        </div>
                                    </div>
                                </article>
                            </form>
                            <% } %>
                            <% } else { %>
                            <div>
                                <span> Por enquanto estamos sem produtos :( </span>
                            </div>
                            <% } %>
                            <% } else { %>
                            <div>
                                <span> Por enquanto estamos sem produtos :( </span>
                            </div>
                            <% } %>
                        </div>
                    </section>
                </section>
                <% } %>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>

        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
        <% if (admin != null) { %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
        <% } else { %>
        <% if (cliente != null) { %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
        <% } else { %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoLogin.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/functionFazerLogin.js"></script>
        <% } %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
        <% }%>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesTodosProdutos/alimentarImagensTodosProdutos.js"></script>
    </body>
</html>