<%@page import="modelo.produto.Produto"%>
<%@page import="java.util.List"%>
<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.categoria.CategoriaModelo"%>
<%@page import="modelo.administrador.Administrador"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente");
    Administrador admin = (Administrador) session.getAttribute("admin"); 
    CategoriaModelo categoriaModelo = new CategoriaModelo(); %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Produtos - Informática - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/categoriaProduto.css" />
        <% if (cliente != null) { %>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
        <% } else if (admin != null) { %>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <% } %>
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>
        <main>
            <section>
                <header>
                    <h2> Informática </h2>
                </header>
            </section>
            
            <section>
                <% ProdutoModelo produtoModelo = new ProdutoModelo();
                List<Produto> produtos = produtoModelo.listarProdutosCategoria(categoriaModelo.listar("Informática").getId());

                if (produtos != null) {
                    if (produtos.size() != 0) {
                        for (Produto produto : produtos) { %>
                <article>
                    <!--IMAGEM DO PRODUTO COM DESCRICAO-->
                    <div class="articleImage">
                        <figure>
                            <img src="<%= produto.getImagem() %>">
                            <figcaption> <%= produto.getDescricao() %> </figcaption>
                        </figure>
                    </div>
                    
                    <!--ORGANIZACAO DAS OUTRAS INFORMACOES E BOTOES DE ACAO-->
                    <div class="articleOutrasInformacoes">
                        <!--CATEGORIAS E PRECO-->
                        <div class="articleCategorias">
                            <div>
                            <% for (int c = 0; c < produto.getCategorias().size(); c++) {
                                if (c != (produto.getCategorias().size() - 1)) { %> 
                                <span> <%= produto.getCategorias().get(c).getDescricao() %>, </span>
                                <% }
                                    else { %>
                                <span> <%= produto.getCategorias().get(c).getDescricao() %> </span>
                                <% } %> 
                            <% } %> 
                            
                            </div>
                            
                            <div>
                                <span> R$ <%= produto.getPreco() %> </span>
                            </div>
                        </div>
                        
                        <!--BOTOES DE ACOES E QUANTIDADE RESTANTE-->
                        <div class="articleBotoesEscolha">
                            <div>
                                <div>
                                    <input type="submit" value="<" />
                                </div>

                                <div>
                                    <input type="text" value="0" />
                                </div>

                                <div>
                                    <input type="submit" value=">" />
                                </div>
                            </div>

                            <div>
                                <span> <%= produto.getQuantidade() %> restantes </span>
                            </div>
                        </div>
                        
                        <!--BOTAO ADICIONAR AO CARRINHO-->
                        <div class="articleBotaoAddCarrinho">
                            <input type="submit" value="Adicionar ao Carrinho" />
                        </div>
                    </div>
                </article>
                    <% } %>
                <% } 
                    else { %>
                <div>
                    <span> Por enquanto estamos sem produtos :( </span>
                </div>
                <% } %>
            <% }
                else { %>
                <div>
                    <span> Por enquanto estamos sem produtos :( </span>
                </div>
            <% } %>
            </section>
            
        </main>
        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <% if (admin != null) { %>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <% }
        else { %>
        <% if (cliente != null) { %>
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
        <% } else { %>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoLogin.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/functionFazerLogin.js"></script>
        <% } %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/mostrarQuantidadeCompras.js"></script>
    <% } %>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
</html>
