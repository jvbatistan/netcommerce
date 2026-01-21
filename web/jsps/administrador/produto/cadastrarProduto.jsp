<%@page import="java.util.List"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="modelo.categoria.CategoriaModelo"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
   if (admin != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/produto.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
        <title> Cadastrar Produto - NetCommerce </title>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Informações do Novo Produto! </h2>
                </header>
            </section>

            <section>
                <form action="/NetCommerce/CadastrarProdutoServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                    <section>
                        <span> Descrição: </span>
                        <input type="text" name="descricaoCadastro" />
                        <span> Quantidade: </span>
                        <input type="text" name="quantidadeCadastro" />
                        <span> Preço: </span>
                        <input type="text" name="precoCadastro" />
                        <span> Caminho da Imagem: </span>
                        <input type="text" name="imagemCadastro" />
                        <span> Categoria </span>
                        
                        <div id="categoriasEscolha">
                            <% CategoriaModelo categoriaModelo = new CategoriaModelo();
                               List<Categoria> categorias = categoriaModelo.listar();

                               for (Categoria categoria : categorias) { %>
                            <div id="categoria">
                                <input type="checkbox" name="categoriaCadastro" value="<%= categoria.getDescricao() %>" />
                                <span> <%= categoria.getDescricao() %> </span>
                            </div>
                            <% } %>
                        </div>
                    </section>

                    <section>
                        <input type="submit" value="Cadastrar">
                        <a href="/NetCommerce/jsps/administrador/estoque.jsp"> Estoque </a>
                    </section>
                </form>
            </section>
            
            <% String mensagem = (String) request.getAttribute("mensagem");
               if (mensagem != null && mensagem.trim().length() > 0) { %>
            <script text="text/javascript"> window.alert("<%= mensagem %>") </script>
            <% } %>
        </main>
        
        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
%>