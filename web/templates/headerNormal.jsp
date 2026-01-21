<%@page contentType="text/html" pageEncoding="UTF-8"%>
<section id="sectionFazerLogin">
    <header>
        <h3>Faça o seu login</h3>
    </header>

    <form action="/NetCommerce/LoginServlet" method="POST">
        <section>
            <span> Login: </span>
            <input type="text" name="loginCadastradoAcesso" required="true" />
            <span> Senha: </span>
            <input type="password" name="senhaCadastradoAcesso" required="true" />
        </section>

        <section>
            <input type="submit" value="Entrar" />
            <a href="#"> Esqueceu a senha? </a>
        </section>

        <section>
            <span> Ainda não tem uma conta? </span>
            <a href="/NetCommerce/jsps/cadastro.jsp"> Cadastre-se agora! </a>
        </section>
    </form>
</section>