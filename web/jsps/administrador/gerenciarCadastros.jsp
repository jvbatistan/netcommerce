<%@page import="modelo.cliente.ClienteModelo"%>
<%@page import="modelo.administrador.AdministradorModelo"%>
<%@page import="modelo.administrador.Administrador"%>
<% Administrador admin = (Administrador) session.getAttribute("admin");
    if (admin != null) {%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> <%= admin.getNome()%> - Gerenciar Cadastros - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/administrador.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/gerenciarCadastro.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>

    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Todos os Clientes e Administradores Cadastrados </h2>
                </header>
            </section>

            <section>
                <section>
                    <header>
                        <h2> Administradores </h2>
                    </header>
                    <% AdministradorModelo adminModelo = new AdministradorModelo();
                        List<Administrador> administradores = adminModelo.recuperarDadosAdmin();
                        for (Administrador a : administradores) { %>
                    <div>
                        <form action="/NetCommerce/AtualizarAdminServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                            <section>
                                <input type="hidden" name="idAtualizar" value="<%= a.getId() %>" />
                                <input type="hidden" name="loginAtualizar" value="<%= a.getLogin()%>" />
                                <span> Email: </span>
                                <input type="email" name="emailAtualizar" value="<%= a.getEmail()%>" disabled="true" />
                                <span> Nome: </span>
                                <input type="text" name="nomeAtualizar" value="<%= a.getNome()%>" disabled="true" minlength="3" maxlength="20" />
                            </section>

                            <section class="articleBotaoAcoes">
                                <div>
                                    <a href="#">
                                        <img src="https://workingthemind.files.wordpress.com/2019/10/outline_edit_white_48dp.png" />
                                    </a>
                                </div>

                                <div>
                                    <a href="/NetCommerce/DeletarAdminServlet?id=<%= a.getId()%>">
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
                    </div>
                    <% } %>
                </section>

                <% ClienteModelo clienteModelo = new ClienteModelo();
                    List<Cliente> clientes = clienteModelo.recuperarTodosClientes();
                    if (clientes.size() != 0 && clientes != null) { %>
                <section>
                    <header>
                        <h2> Clientes </h2>
                    </header>

                    <% for (Cliente cliente : clientes) { %>
                    <div>
                        <form action="/NetCommerce/AtualizarClienteServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                            <section>
                                <input type="hidden" name="idAtualizar" value="<%= cliente.getId() %>" />
                                <input type="hidden" name="loginAtualizar" value="<%= cliente.getLogin() %>" />
                                <span> Email: </span>
                                <input type="email" name="emailAtualizar" value="<%= cliente.getEmail() %>" disabled="true" />
                                <span> Nome: </span>
                                <input type="text" name="nomeAtualizar" value="<%= cliente.getNome()%>" disabled="true" />
                                <span> Endereço: </span>
                                <input type="text" name="enderecoAtualizar" value="<%= cliente.getEndereco()%>" disabled="true" />
                            </section>

                            <section class="articleBotaoAcoes">
                                <div>
                                    <a href="#">
                                        <img src="https://workingthemind.files.wordpress.com/2019/10/outline_edit_white_48dp.png" />
                                    </a>
                                </div>

                                <div>
                                    <a href="/NetCommerce/DeletarClienteServlet?id=<%= cliente.getId()%>">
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
                    </div>
                    <% } %>
                </section>
                <% } %>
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
    <script type="text/javascript" src="/NetCommerce/js/funcoesAdministrador/controladorAlterarDados.js"></script>
</html>
<%  } else {
        request.setAttribute("mensagem", "Sua sessão está inválida");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }%>
