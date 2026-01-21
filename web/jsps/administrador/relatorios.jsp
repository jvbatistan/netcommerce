<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Relatórios - NetCommerce</title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/relatorios.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Relatórios </h2>
                </header>
            </section>

            <section>
                <nav>
                    <ul>
                        <li><a href="#">Total de compras por cliente</a></li>
                        <li><a href="/NetCommerce/RelatorioFaltaProdutosServlet">Produtos em falta</a></li>
                        <li><a href="#">Valor recebido por dia</a></li>
                    </ul>
                </nav>

                <div class="relatorioCompras">
                    <header>
                        <h3>Total de compras por cliente</h3>
                    </header>

                    <form action="/NetCommerce/RelatorioCompraClienteServlet">
                        <div>
                            <div>
                                <div>
                                    <span>De:</span>
                                    <input type="date" name="dataDe" />
                                </div>
                                <div>
                                    <span>Até:</span>
                                    <input type="date" name="dataAte" />
                                </div>
                            </div>
                            <div>
                                <input type="submit" value="Gerar" />
                            </div>
                        </div>
                    </form>
                </div>
                
                <div class="relatorioCompras">
                    <header>
                        <h3>Valor recebido por dia</h3>
                    </header>

                    <form action="/NetCommerce/RelatorioValorRecebidoDiaServlet">
                        <div>
                            <div>
                                <div>
                                    <span>De:</span>
                                    <input type="date" name="dataDe" />
                                    <input type="date" name="dataAte" />
                                </div>
                            </div>
                            <div>
                                <input type="submit" value="Gerar" />
                            </div>
                        </div>
                    </form>
                </div>

            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
        <% String mensagem = (String) request.getAttribute("mensagem");
            if (mensagem != null && mensagem.trim().length() > 0) {%>
        <script text="text/javascript">window.alert("<%= mensagem%>");</script>
        <% } %>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
        <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    </body>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
%>