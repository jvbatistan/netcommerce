<%@page import="java.text.DecimalFormat"%>
<%@page import="modelo.carrinhocompra.CarrinhoCompraItem"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente"); %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Seu carrinho - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/carrinhoCompras.css" />
        <% if (cliente != null) { %>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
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
                    <h2> Seu carrinho </h2>
                </header>
            </section>

            <section>
                <% List<CarrinhoCompraItem> carrinhoCompraItens = (List<CarrinhoCompraItem>) request.getAttribute("carrinhoCompra");

                    if (carrinhoCompraItens != null && carrinhoCompraItens.size() > 0) {

                        double total = 0; %>
                <div class="paineis">
                    <div class="produtos">
                        <% for (CarrinhoCompraItem c : carrinhoCompraItens) {
                                total += c.getQuantidade() * c.getProduto().getPreco(); %>
                        <article>
                            <div class="infoProduto">
                                <!--IMAGEM DO PRODUTO COM DESCRICAO-->
                                <div class="articleImage">
                                    <figure>
                                        <img src="<%= c.getProduto().getImagem()%>">
                                    </figure>
                                </div>

                                <!--ORGANIZACAO DAS OUTRAS INFORMACOES E BOTOES DE ACAO-->
                                <div class="articleOutrasInformacoes">
                                    <!--CATEGORIAS E PRECO-->
                                    <div class="articleCategorias">
                                        <div>
                                            <span><%= c.getProduto().getDescricao()%></span>
                                        </div>

                                        <div>
                                            <% for (int categoria = 0; categoria < c.getProduto().getCategorias().size(); categoria++) {
                                                    if (categoria != (c.getProduto().getCategorias().size() - 1)) {%> 
                                            <span> Categorias:  <%= c.getProduto().getCategorias().get(categoria).getDescricao()%>, </span>
                                            <% } else {%>
                                            <span> Categoria:  <%= c.getProduto().getCategorias().get(categoria).getDescricao()%> </span>
                                            <% } %> 
                                            <% }%>
                                        </div>

                                        <div>
                                            <span> R$ <%= formatarMoeda.format(c.getProduto().getPreco())%> </span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="botoes">
                                <!--BOTOES DE ACOES E QUANTIDADE RESTANTE-->
                                <div class="articleBotoesEscolha">
                                    <div>
                                        <div>
                                            <input type="submit" value="<" />
                                        </div>

                                        <div>
                                            <input type="text" value="<%= c.getQuantidade()%>" />
                                        </div>

                                        <div>
                                            <input type="submit" value=">" />
                                        </div>
                                    </div>

                                    <div>
                                        <span> <%= c.getProduto().getQuantidade()%> restantes </span>
                                    </div>
                                </div>

                                <!--BOTAO ADICIONAR AO CARRINHO-->
                                <div class="articleBotaoAddCarrinho">
                                    <form action="RemoverProdutoCarrinhoCompraServlet">
                                        <input type="hidden" value="<%= c.getProduto().getId()%>" name="idProduto" />
                                        <input type="submit" value="Retirar Produto" />
                                    </form>
                                </div>
                            </div>
                        </article>
                        <% }%>
                    </div>

                    <div id="precoTotal">
                        <div>
                            <span> Número total de produtos: <%= totalItens %> </span>
                        </div>

                        <div>
                            <span> Total R$ <%= formatarMoeda.format(total) %> </span>
                        </div>

                        <div>
                            <a href="FinalizarCompraServlet"> Efetuar Compra </a>
                        </div>
                    </div>
                    <% } else { %>
                    <div>
                        <span> Seu carrinho ainda está vazio.
                            <a href="/NetCommerce/jsps/todosProdutos.jsp"> Clique aqui </a>
                            para abastecê-lo =D
                        </span>
                    </div>
                    <% } %>
                </div>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
        <% if (cliente != null) { %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
        <% } else { %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoLogin.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/functionFazerLogin.js"></script>
        <% }%>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/functions.js"></script>
    </body>
</html>