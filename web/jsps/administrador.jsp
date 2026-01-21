<%@page import="modelo.produto.Produto"%>
<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<title>Administrador - NetCommerce</title>
	<link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/todosProdutos.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>
    
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>
        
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
                            <h3> <%= categoria.getDescricao() %> </h3>
                        </header>
                    </section>

                    <section>
                        <div class="slider">
                        <% ProdutoModelo produtoModelo = new ProdutoModelo();
                        List<Produto> produtos = produtoModelo.listarTodosProdutos();

                        if (produtos != null) {
                            if (produtos.size() != 0) {
                                for (Produto produto : produtos) {%>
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
                                                    <span> R$ <%= produto.getPreco()%> </span>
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
                                                    <span> <%= produto.getQuantidade()%> restantes </span>
                                                </div>
                                            </div>

                                            <!--BOTAO ADICIONAR AO CARRINHO-->
                                            <div class="articleBotaoAddCarrinho">
                                                <input type="submit" value="Adicionar ao Carrinho" />
                                            </div>
                                        </div>
                                    </article>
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
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesTodosProdutos/alimentarImagensTodosProdutos.js"></script>
</html>
<% } 
    else {
    request.setAttribute("mensagem", "Sua sessão está inválida");
    request.getRequestDispatcher("/index.jsp").forward(request, response);
    } %>