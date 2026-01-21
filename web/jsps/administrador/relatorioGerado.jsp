<%@page import="modelo.produto.Produto"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.sql.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) {
        DecimalFormat formatarMoeda = new DecimalFormat("#,##0.00");
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Relatório </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/relatorioGerado.css" />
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
                <% if (request.getAttribute("comprasCliente") != null) {
                        List<String> resultado = (List<String>) request.getAttribute("resultado");

                        if (!resultado.isEmpty() && resultado != null && resultado.size() != 0) {
                            for (int s = 0; s < resultado.size(); s++) {
                                String[] r = resultado.get(s).split(";");%>
                <div>
                    <div>
                        <span> <%= (s + 1)%> </span>
                    </div>

                    <div>
                        <span> ID Cliente: </span>
                        <span> <%= r[0]%> </span>
                    </div>

                    <div>
                        <span> Quantidade de Compras: </span>
                        <span> <%= r[1]%> </span>
                    </div>

                    <div>
                        <span> Nome Cliente: </span>
                        <span> <%= r[2]%> </span>
                    </div>
                </div>
                <% if (s != resultado.size() - 1) { %>
                <hr />
                <% } %>
                <% } %>
                <% } %>
                <% } else if (request.getAttribute("valorRecebido") != null) {
                    List<String> resultado = (List<String>) request.getAttribute("valores");
                    SimpleDateFormat formato = new SimpleDateFormat("dd/MM/yyyy");

                    if (!resultado.isEmpty() && resultado != null && resultado.size() != 0) {
                        for (int s = 0; s < resultado.size(); s++) {
                            String[] r = resultado.get(s).split(";");%>
                <div>
                    <div>
                        <span> <%= (s + 1)%> </span>
                    </div>

                    <div>
                        <span> Valor: </span>
                        <span> R$ <%= formatarMoeda.format(Double.valueOf(r[0]))%> </span>
                    </div>

                    <div>
                        <span> Data: </span>
                        <span> <%= formato.format(Date.valueOf(r[1]))%> </span>
                    </div>
                </div>
                <% if (s != resultado.size() - 1) { %>
                <hr />
                <% } %>
                <% } %>
                <% } %>
                <% }
                    else if (request.getAttribute("faltaEstoque") != null) {
                        List<Produto> resultado = (List<Produto>) request.getAttribute("resultado");

                        if (!resultado.isEmpty() && resultado != null && resultado.size() != 0) {
                            for (int s = 0; s < resultado.size(); s++) { %>
                <div>
                    <div>
                        <span> <%= (s + 1)%> </span>
                    </div>

                    <div>
                        <span> ID Produto: </span>
                        <span> <%= resultado.get(s).getId() %> </span>
                    </div>

                    <div>
                        <span> Descrição: </span>
                        <span> <%= resultado.get(s).getDescricao() %> </span>
                    </div>

                    <div>
                        <span> Preço: </span>
                        <span> R$ <%= formatarMoeda.format(resultado.get(s).getPreco()) %> </span>
                    </div>
                </div>
                <% if (s != resultado.size() - 1) { %>
                <hr />
                <% } %>
                <% } %>
                <% } %>
                <% } %>
            </section>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorMenuAdministracao.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <% String mensagem = (String) request.getAttribute("mensagem");
        if (mensagem != null && mensagem.trim().length() > 0) {%>
    <script text="text/javascript">window.alert("<%= mensagem%>");</script>
    <% } %>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
%>