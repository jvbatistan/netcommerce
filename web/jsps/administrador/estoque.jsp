<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.produto.Produto"%>
<%@page import="modelo.produto.ProdutoDAO"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="java.util.List"%>
<%@page import="modelo.categoria.CategoriaDAO"%>
<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) {%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Estoque - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/estoque.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <nav class="menuEstoque">
            <ul>
                <li><a href="/NetCommerce/jsps/administrador/produto/cadastrarProduto.jsp"> Cadastrar Produto </a></li>
                <li><a href="/NetCommerce/jsps/administrador/categoria/categorias.jsp"> Cadastrar Categoria </a></li>
            </ul>
        </nav>

        <main>
            <section>
                <header>
                    <h2> Todos os Produtos Cadastrados </h2>
                </header>
            </section>

            <section>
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
                        <div class="articleBotaoAcoes">
                            <div>
                                <a href="#">
                                    <img src="https://workingthemind.files.wordpress.com/2019/10/outline_edit_white_48dp.png" />
                                </a>
                            </div>

                            <div>
                                <a href="/NetCommerce/DeletarProdutoServlet?id=<%= produto.getId()%>">
                                    <img src="https://workingthemind.files.wordpress.com/2019/10/outline_delete_white_48dp.png" />
                                </a>
                            </div>  
                        </div>
                    </div>
                </article>

                <div class="formAlterarProduto">
                    <form action="/NetCommerce/AlterarProdutoServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                        <section>
                            <input type="hidden" name="id" value="<%= produto.getId()%>" />
                            <span> Descrição: </span>
                            <input type="text" name="descricaoAlterar" value="<%= produto.getDescricao()%>" />
                            <span> Quantidade: </span>
                            <input type="text" name="quantidadeAlterar" value="<%= produto.getQuantidade()%>" />
                            <span> Preço: </span>
                            <input type="text" name="precoAlterar" value="<%= produto.getPreco()%>" />
                            <span> Caminho da Imagem: </span>
                            <input type="text" name="imagemAlterar" value="<%= produto.getImagem()%>" />
                            <span> Categoria </span>
                            
                            <div>
                                <% CategoriaModelo categoriaModelo = new CategoriaModelo();
                                    for (Categoria categoria : categoriaModelo.listar()) {
                                        boolean temCategoria = false;
                                        for (int c = 0; c < produto.getCategorias().size(); c++) {
                                            if (categoria.getDescricao().equals(produto.getCategorias().get(c).getDescricao())) {
                                                temCategoria = true; %>
                                <div>
                                    <input type="checkbox" name="categoriaAlterar" value="<%= categoria.getDescricao()%>" checked="true"/>
                                    <span> <%= categoria.getDescricao()%> </span>
                                </div>
                                <% break;
                                            }
                                        }
                                        if (!temCategoria) { %>
                                <div>
                                    <input type="checkbox" name="categoriaAlterar" value="<%= categoria.getDescricao()%>" />
                                    <span> <%= categoria.getDescricao()%> </span>
                                </div>
                                <% }
                                } %>
                            </div>
                        </section>

                        <section>
                            <input type="submit" value="Alterar">
                        </section>
                    </form>
                </div>
                <% } %>
                <% } else { %>
                <div>
                    <span> Nenhum produto cadastrado ainda. 
                        <a href="/NetCommerce/jsps/administrador/produto/cadastrarProduto.jsp"> Clique aqui </a>
                        para cadastrar um novo produto.
                    </span>
                </div>
                <% } %>
                <% } else { %>
                <div>
                    <span> Nenhum produto cadastrado ainda. 
                        <a href="/NetCommerce/jsps/administrador/produto/cadastrarProduto.jsp"> Clique aqui </a>
                        para cadastrar um novo produto.
                    </span>
                </div>
                <% } %>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/functions.js"></script>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
%>