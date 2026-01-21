<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title> Cadastre-se - NetCommerce </title>
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/padrao.css" />
        <link rel="stylesheet" type="text/css" href="/NetCommerce/css/cadastro.css" />
        <script type="text/javascript" src="/NetCommerce/js/jquery-3.4.1.js"></script>
    </head>
    <body>
        <%@include file="/templates/header.jsp"%>
        <%@include file="/templates/menu.jsp"%>

        <main>
            <section>
                <header>
                    <h2> Cadastre-se agora, não perca tempo! </h2>
                </header>
            </section>

            <section>
                <form action="/NetCommerce/CadastrarClienteServlet" method="POST" accept-charset="iso-8859-1,utf-8">
                    <section>
                        <span> Login: </span>
                        <input type="text" name="loginCadastro" />
                        <span> Email: </span>
                        <input type="email" name="emailCadastro" />
                        <span> Senha: </span>
                        <input type="password" name="senhaCadastro" />
                        <span> Nome: </span>
                        <input type="text" name="nomeCadastro" />
                        <span> Endereço: </span>
                        <input type="text" name="enderecoCadastro" />
                    </section>

                    <section>
                        <input type="submit" value="Cadastrar-se">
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
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoLogin.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorSubmenu.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorContato.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/controladorBotaoCarrinho.js"></script>
    <script type="text/javascript" src="/NetCommerce/js/funcoesPadroes/functionFazerLogin.js"></script>
    
    <script type="text/javascript" src="/NetCommerce/js/funcoesCadastro/autenticarDados.js"></script>
</html>
