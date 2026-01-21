<%@page import="modelo.administrador.Administrador"%>
<% Administrador ah = (Administrador) session.getAttribute("admin");
    if (ah != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<section id="sectionAdmin">
    <header>
        <h3> Administrador - <%= ah.getNome()%> </h3>
    </header>

    <section>
        <ul>
            <li><a href="/NetCommerce/jsps/administrador/estoque.jsp"> Estoque </a></li>
            <li><a href="/NetCommerce/jsps/administrador/gerenciarCadastros.jsp"> Gerenciar Cadastros </a></li>
            <li><a href="/NetCommerce/jsps/administrador/relatorios.jsp"> Relatórios </a></li>
            <li><a href="/NetCommerce/jsps/administrador/todasCompras.jsp"> Todas as Compras </a></li>
            <li><a href="/NetCommerce/LogoutServlet"> Sair </a></li>
        </ul>
    </section>
</section>
<%
    }
%>
