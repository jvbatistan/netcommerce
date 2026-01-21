<%@page import="java.util.List"%>
<%@page import="modelo.categoria.CategoriaModelo"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) {%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/categoria.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
        <title> Categorias - NetCommerce </title>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Categorias Cadastradas! </h2>
                </header>
            </section>


            <section>
                <% CategoriaModelo categoriaModelo = new CategoriaModelo();
                    List<Categoria> categorias = categoriaModelo.listar();

                    if (categorias != null && categorias.size() != 0) {
                        for (Categoria categoria : categorias) {%>

                <article>
                    <div class="articleOutrasInformacoes">
                        <!--CATEGORIAS E PRECO-->
                        <div class="articleCategorias">
                            <div>
                                <span> <%= categoria.getDescricao()%> </span>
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
                                <a href="/NetCommerce/DeletarCategoriaServlet?id=<%= categoria.getId()%>">
                                    <img src="https://workingthemind.files.wordpress.com/2019/10/outline_delete_white_48dp.png" />
                                </a>
                            </div>  
                        </div>
                    </div>
                </article>
                
                <div class="formAtualizarCategoria">
                    <form action="/NetCommerce/AtualizarCategoriaServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                        <section>
                            <input type="hidden" value="<%= categoria.getId() %>" name="idAtualizar" />
                            <span> Descrição: </span>
                            <input type="text" name="descricaoAtualizar" value="<%= categoria.getDescricao()%>" disabled="true" />
                        </section>

                        <section>
                            <input type="submit" value="Alterar">
                            <a href="#"> Voltar </a>
                        </section>
                    </form>
                </div>
                <% } %>
                <nav class='cadastrarNovaCategoria'>
                    <ul>
                        <li><a href="#"> Cadastrar </a></li>
                        <li><a href="/NetCommerce/jsps/administrador/estoque.jsp"> Estoque </a></li>
                    </ul>
                </nav>
                <% } else { %>
                <div class="semCategoria">
                    <span> Ainda não há nenhuma categoria cadastrada. 
                        <a href="#"> Clique aqui </a>
                        Para cadastrar uma nova categoria
                    </span>
                </div>
                <% } %>

                <div class="formCadastroCategoria">
                    <form action="/NetCommerce/CadastrarCategoriaServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                        <section>
                            <span> Descrição: </span>
                            <input type="text" name="descricaoCadastro" />
                        </section>

                        <section>
                            <input type="submit" value="Cadastrar">
                        </section>
                    </form>
                </div>
            </section>

            <% String mensagem = (String) request.getAttribute("mensagem");
                if (mensagem != null && mensagem.trim().length() > 0) { %>
            <script text="text/javascript"> window.alert("<%= mensagem%>")</script>
            <% } %>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>

    <script type="text/javascript" src="/NetCommerce/js/funcoesCadastroCategoria/administradorCategoria.js"></script>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    } %>