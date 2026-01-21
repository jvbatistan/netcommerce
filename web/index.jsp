<%@page import="java.util.ArrayList"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="modelo.produto.Produto"%>
<%@page import="java.util.List"%>
<%@page import="modelo.produto.ProdutoModelo"%>
<%@page import="modelo.administrador.Administrador"%>
<%@page import="modelo.cliente.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Bem-vindo ao NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/index.css" />
        <% Cliente cliente = (Cliente) session.getAttribute("cliente");
            Administrador admin = (Administrador) session.getAttribute("admin");
            if (cliente != null) { %>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/cliente.css" />
        <% } else if (admin != null) { %>
        <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/administrador.css" />
        <% }%>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/jquery-3.4.1.js"></script>
    </head>
    <body>
        <%@include file="templates/header.jsp" %>
        <%@include file="templates/menu.jsp"%>
        <% DecimalFormat formatarMoeda = new DecimalFormat("#,##0.00"); %>
        <main>
            <section>
                <header>
                    <h2> Principais ofertas do dia! </h2>
                </header>
            </section>

            <section>
                <% ProdutoModelo produtoModelo = new ProdutoModelo();
                    List<Produto> produtos = produtoModelo.listarTodosProdutos(1000.00);
                    if (produtos != null) {
                        if (produtos.size() != 0) {
                            List<List<Produto>> linhasProduto = new ArrayList<List<Produto>>();

                            int condicao = 5;
                            int cL = 0;

                            for (int lP = 0; lP < produtos.size(); lP += 5) {
                                List<Produto> colunaProduto = new ArrayList<Produto>();
                                for (int cP = cL; cP < condicao; cP++) {
                                    colunaProduto.add(produtos.get(cP));
                                }
                                linhasProduto.add(colunaProduto);

                                if ((produtos.size() - condicao) < 5) {
                                    cL = condicao;
                                    condicao = condicao + (produtos.size() - condicao);
                                } else {
                                    condicao += 5;
                                    cL = (condicao - 5);
                                }
                            }

                            for (int l = 0; l < linhasProduto.size(); l++) { %>
                <div>
                    <% for (int col = 0; col < linhasProduto.get(l).size(); col++) {%>
                    <form action="AdicionarProdutoCarrinhoCompraServlet">
                        <input type="hidden" value="<%= request.getRequestURL() %>" name="urlRequest" />
                        <input type="hidden" value="<%= linhasProduto.get(l).get(col).getId()%>" name="idProduto" />
                        <article>
                            <!--IMAGEM DO PRODUTO COM DESCRICAO-->
                            <div class="articleImage">
                                <figure>
                                    <img src="<%= linhasProduto.get(l).get(col).getImagem()%>">
                                    <figcaption> <%= linhasProduto.get(l).get(col).getDescricao()%> </figcaption>
                                </figure>
                            </div>

                            <!--ORGANIZACAO DAS OUTRAS INFORMACOES E BOTOES DE ACAO-->
                            <div class="articleOutrasInformacoes">
                                <!--CATEGORIAS E PRECO-->
                                <div class="articleCategorias">
                                    <div>
                                        <% for (int categoria = 0; categoria < linhasProduto.get(l).get(col).getCategorias().size(); categoria++) {
                                                if (categoria != (linhasProduto.get(l).get(col).getCategorias().size() - 1)) {%> 
                                        <span> <%= linhasProduto.get(l).get(col).getCategorias().get(categoria).getDescricao()%>, </span>
                                        <% } else {%>
                                        <span> <%= linhasProduto.get(l).get(col).getCategorias().get(categoria).getDescricao()%> </span>
                                        <% } %> 
                                        <% }%>
                                    </div>

                                    <div>
                                        <span> R$ <%= formatarMoeda.format(linhasProduto.get(l).get(col).getPreco())%> </span>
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
                                        <span> <%= linhasProduto.get(l).get(col).getQuantidade()%> restantes </span>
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
                </div>
                <% } %>
                <%  } else { %>
                <div>
                    <span> Por enquanto estamos sem produtos :( </span>
                </div>
                <% } %>
                <% } else { %>
                <div>
                    <span> Por enquanto estamos sem produtos :( </span>
                </div>
                <% } %>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
        <% String mensagem = (String) request.getAttribute("mensagem");
            if (mensagem != null && mensagem.trim().length() > 0) {%>
        <script text="text/javascript">window.alert("<%= mensagem%>");</script>
        <% } %>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/configuracaoAmbiente.js"></script>
        <% if (admin != null) { %>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
        <% } else { %>
        <% if (cliente != null) { %>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesCliente/controladorMenuCliente.js"></script>
        <% } else { %>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/controladorBotaoLogin.js"></script>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/functionFazerLogin.js"></script>
        <% } %>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
        <% }%>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/controladorSubmenu.js"></script>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/controladorContato.js"></script>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/functions.js"></script>
        <script type="text/javascript" src="<%= request.getContextPath() %>/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
    </body>
</html>
