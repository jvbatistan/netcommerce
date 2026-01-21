<%@page import="modelo.cliente.Cliente"%>
<% Cliente ch = (Cliente) session.getAttribute("cliente");
    if (ch != null) { %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<section id="sectionCliente">
    <header>
        <h3> <%= ch.getNome() %> </h3>
    </header>

    <section>
        <ul>
            <li><a href="/NetCommerce/ListarComprasServlet"> Minhas Compras </a></li>
            <li><a href="/NetCommerce/jsps/cliente/meuPerfil.jsp"> Meu Perfil </a></li>
            <li><a href="/NetCommerce/LogoutServlet"> Sair </a></li>
        </ul>
    </section>
</section>
<% } %>