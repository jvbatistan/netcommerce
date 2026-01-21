<%@page import="java.util.ArrayList"%>
<%@page import="modelo.carrinhocompra.CarrinhoCompraNegocio"%>
<%@page import="modelo.cookie.CookieUtils"%>
<%@page import="modelo.carrinhocompra.CarrinhoCompraItem"%>
<%@page import="java.util.List"%>
<%@page import="modelo.administrador.Administrador"%>
<%@page import="modelo.cliente.Cliente"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<header id="header">
    <h1>
        <a href="<%= request.getContextPath() %>/index.jsp">NetCommerce</a>
    </h1>

    <% Administrador adminHeader = (Administrador) session.getAttribute("admin");
        Cliente clienteHeader = (Cliente) session.getAttribute("cliente");
        
        Cookie cookie = CookieUtils.obterCookie(request);
        List<CarrinhoCompraItem> nItensTotal = new ArrayList<CarrinhoCompraItem>();
        int totalItens = 0;
        
        if (cookie != null) {
            nItensTotal = CarrinhoCompraNegocio.obterCarrinhoCompra(cookie.getValue());
        }
        
        for (CarrinhoCompraItem ci : nItensTotal) {
            totalItens += ci.getQuantidade();
        }
        if (adminHeader == null) { %>
    <section id="sectionCarrinhoCompras">
        <figure>
            <a href="<%= request.getContextPath() %>/CarrinhoComprasServlet">
                <img src="<%= request.getContextPath() %>/img/material_icons/outline_shopping_cart_white_48dp.png" alt="imagem carrinho"/>
            </a>
        </figure>
        <span> <%= totalItens %></span>
    </section>
    <% }
        if (adminHeader != null) { %>
    <%@include file="/templates/headerAdmin.jsp"%>
    <%  } else if (clienteHeader != null) {
    %>
    <%@include file="/templates/headerCliente.jsp"%>
    <%  } else { %>
    <%@include file="/templates/headerNormal.jsp"%>
    <%  }%>
</header>