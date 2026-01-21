<%@page import="modelo.cliente.ClienteModelo"%>
<%@page import="java.util.List"%>
<%@page import="modelo.compra.Compra"%>
<%@page import="modelo.compra.CompraDAO"%>
<% Cliente cliente = (Cliente) session.getAttribute("cliente");
    if (cliente != null) { %>
<%@page import="modelo.cliente.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> <%= cliente.getNome()%> - Meu Perfil - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cliente.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/meuPerfil.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header> 
                    <h3> Minhas Compras </h3>
                </header>
            </section>


            <section>
                <form action="/NetCommerce/AtualizarClienteServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                    <% ClienteModelo clienteModelo = new ClienteModelo();
                        Cliente c = clienteModelo.recuperarDadosCliente(cliente.getId()); %>
                    <section>
                        <input type="hidden" name="idAtualizar" value="<%= c.getId()%>" />
                        <input type="hidden" name="loginAtualizar" value="<%= c.getLogin()%>" />
                        <span> Email: </span>
                        <input type="email" name="emailAtualizar" value="<%= c.getEmail()%>" disabled="true" />
                        <span> Nome: </span>
                        <input type="text" name="nomeAtualizar" value="<%= c.getNome()%>" disabled="true" />
                        <span> Endereço: </span>
                        <input type="text" name="enderecoAtualizar" value="<%= c.getEndereco()%>" disabled="true" />
                    </section>

                    <section class="articleBotaoAcoes">
                        <div>
                            <a href="#">
                                <img src="https://workingthemind.files.wordpress.com/2019/10/outline_edit_white_48dp.png" />
                            </a>
                        </div>

                        <div>
                            <a href="/NetCommerce/DeletarClienteServlet?id=<%= c.getId()%>">
                                <img src="https://workingthemind.files.wordpress.com/2019/10/outline_delete_white_48dp.png" />
                            </a>
                        </div>
                    </section>

                    <section class="articleBotaoAlterar">
                        <div>
                            <input type="submit" value="Atualizar" />
                        </div>

                        <div>
                            <a href="#"> Cancelar </a>
                        </div>
                    </section>
                </form>
            </section>
            <% String mensagem = (String) request.getAttribute("mensagem");
            if (mensagem != null && mensagem.trim().length() > 0) { %>
            <script text="text/javascript"> window.alert("<%= mensagem%>")</script>
            <% } %>
        </main>

        <%@include file="/templates/footer.jsp"%>
    </body>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/configuracaoAmbiente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/controladorMenuCliente.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/mostrarQuantidadeCompras.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/alimentarCarrinhoCompras.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesCliente/functions.js"></script>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
%>