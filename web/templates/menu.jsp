<%@page import="java.util.List"%>
<%@page import="modelo.categoria.Categoria"%>
<%@page import="modelo.categoria.CategoriaModelo"%>
<%--<% CategoriaModelo categoriaModelo = new CategoriaModelo();
    List<Categoria> categorias = categoriaModelo.listar(); %>--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<nav id="menu">
    <ul>
        <li> <a href="<%= request.getContextPath() %>/index.jsp"> Página Inicial </a> </li>
        <li>
            <section>
                <section>
                    <a href="#"> Categorias ▼ </a>
                </section>

                <section id="submenuCategorias">
                    <ul>
                        <%-- <% for (Categoria categoria: categorias) { %> --%>
                        <li> <a href="<%= request.getContextPath() %>/jsps/categoria/informatica.jsp"> Informática </a></li>
                        <li> <a href="<%= request.getContextPath() %>/jsps/categoria/celularesTelefonia.jsp"> Celulares e Telefones </a></li>
                        <li> <a href="<%= request.getContextPath() %>/jsps/categoria/games.jsp"> Games </a></li>
                        <%-- <% } %> --%>
                    </ul>
                </section>
            </section>
        </li>
        <li> <a href="<%= request.getContextPath() %>/jsps/todosProdutos.jsp"> Todos os Produtos </a> </li>
        <li>
            <section>
                <section>
                    <a href="#"> Contato ▼ </a>
                </section>

                <section id="submenuContato">
                    <form method="POST">
                        <section>
                            <span> Nome: </span>
                            <input type="text" name="nomeContato" required="true" />
                            <span> Email: </span>
                            <input type="email" name="emailContato" required="true" />
                        </section>
                        <section>
                            <span> Dúvida: </span>
                            <textarea name="nomeContato" required="true" placeholder="Escreva sua dúvida..."></textarea>
                        </section>
                        <section>
                            <input type="submit" value="Enviar">
                        </section>
                    </form>
                </section>
            </section>
        </li>
    </ul>
</nav>
